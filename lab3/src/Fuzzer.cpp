/**
 * @file Fuzzer.cpp
 * @brief Main driver for Fuzzer.
 */

/**
 * NOTE: You are free to modify any content in this .cpp file. This means you
 * can change almost everything, as long as fuzzer runs with same CLI interface.
 * If you're satisfied with some of provided default implementations, you don't
 * need to modify them.
 */

#include <algorithm>
#include <cstdio>
#include <sys/wait.h>
#include <signal.h>
#include <cerrno>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <stdio.h>
#include <string>
#include <sys/stat.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

#include "Utils.h"

/**
 * @def ARG_EXIST_CHECK(Name, Arg)
 * @brief Verify file existence and assign its name to a string.
 *
 * @param Name String to hold file name.
 * @param Arg File name to check.
 */
#define ARG_EXIST_CHECK(Name, Arg)                                             \
  {                                                                            \
    struct stat Buffer;                                                        \
    if (stat(Arg, &Buffer)) {                                                  \
      fprintf(stderr, "%s not found\n", Arg);                                  \
      return 1;                                                                \
    }                                                                          \
  }                                                                            \
  std::string Name(Arg);

/**
 * @def DBG
 * @brief Debug macro to output current filename and line number.
 */
#define DBG                                                                    \
  std::cout << "Hit F::" << __FILE__ << " ::L" << __LINE__ << std::endl

/**
 * @typedef MutationFn
 * @brief Type Signature of Mutation Function.
 */
typedef std::string MutationFn(std::string);

/**
 * @struct RunInfo
 * @brief Holds useful information about one run of program.
 *
 * @param Passed       Did a program run without crashing?
 * @param Mutation     Mutation function used for this run.
 * @param Input        Parent input used for generating input for this run.
 * @param MutatedInput Input string for this run.
 */
struct RunInfo {
  bool Passed;
  MutationFn *Mutation;
  std::string Input, MutatedInput;
};

/************************************************/
/*            Global state variables            */
/************************************************/
/**
 * Note: Feel free to add/remove/change any of following variables.
 * Depending on what you want to keep track of during fuzzing.
 */

/**
 * @brief Collection of strings used to generate inputs.
 */
std::vector<std::string> SeedInputs;

// Keep a bounded, diverse corpus and cumulative location/edge feedback.
constexpr size_t MaxInput = 16384;
std::set<std::string> Features, Corpus;
std::vector<double> Rewards(8, 1.0), Trials(8, 1.0);
size_t Strategy = 0, Round = 0;

std::string selectInput(const RunInfo &) {
  // Favor recent discoveries without starving older seeds.
  size_t n = SeedInputs.size();
  size_t start = rand() % 2 ? (n > 32 ? n - 32 : 0) : 0;
  return SeedInputs[start + rand() % (n - start)];
}

char randomByte() {
  static const std::string alphabet =
      "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 \n\t+-/%";
  return rand() % 5 ? alphabet[rand() % alphabet.size()] : char(rand() % 256);
}
std::string insertBytes(std::string s) {
  size_t pos = rand() % (s.size() + 1);
  size_t count = rand() % 2 ? 1 : 1 + rand() % 256;
  s.insert(pos, count, randomByte());
  return s.substr(0, MaxInput);
}
std::string eraseBytes(std::string s) {
  if (!s.empty()) {
    size_t pos = rand() % s.size();
    s.erase(pos, 1 + rand() % (s.size() - pos));
  }
  return s;
}
std::string replaceBytes(std::string s) {
  if (s.empty()) return insertBytes(s);
  for (int i = 0, n = 1 + rand() % 8; i < n; ++i)
    s[rand() % s.size()] = randomByte();
  return s;
}
std::string arithmetic(std::string s) {
  if (s.empty()) return insertBytes(s);
  size_t pos = rand() % s.size();
  s[pos] = static_cast<unsigned char>(s[pos]) + (rand() % 2 ? 1 : -1);
  return s;
}
std::string swapBytes(std::string s) {
  if (s.size() > 1) {
    size_t pos = rand() % (s.size() - 1);
    std::swap(s[pos], s[pos + 1]);
  }
  return s;
}
std::string duplicateBytes(std::string s) {
  if (s.empty()) return insertBytes(s);
  size_t pos = rand() % s.size();
  std::string block = s.substr(pos, 1 + rand() % (s.size() - pos));
  s.insert(rand() % (s.size() + 1), block);
  return s.substr(0, MaxInput);
}
// Mutate one line independently, preserving progress on other input fields.
std::string resizeLine(std::string s) {
  std::vector<size_t> starts{0};
  for (size_t i = 0; i < s.size(); ++i)
    if (s[i] == '\n' && i + 1 < s.size()) starts.push_back(i + 1);
  size_t start = starts[rand() % starts.size()];
  size_t end = s.find('\n', start);
  if (end == std::string::npos) end = s.size();
  size_t length = rand() % 513;
  std::string line = s.substr(start, end - start);
  line.resize(length, char('a' + rand() % 26));
  s.replace(start, end - start, line);
  if (s.size() < MaxInput && rand() % 3 == 0)
    s.insert(rand() % (s.size() + 1), 1, '\n');
  return s.substr(0, MaxInput);
}
std::string numberToken(std::string s) {
  static const char *values[] = {"0", "1", "-1", "2", "10", "127", "128",
      "255", "256", "32767", "65535", "2147483647", "-2147483648"};
  size_t pos = rand() % (s.size() + 1), end = pos;
  while (end < s.size() && s[end] >= '0' && s[end] <= '9') ++end;
  s.replace(pos, end - pos, values[rand() % 13]);
  return s.substr(0, MaxInput);
}
std::vector<MutationFn *> MutationFns = {insertBytes, eraseBytes, replaceBytes,
    arithmetic, swapBytes, duplicateBytes, resizeLine, numberToken};

MutationFn *selectMutationFn(RunInfo &) {
  // Explore every operator, then use feedback-weighted sampling with a floor.
  if (Round < MutationFns.size()) Strategy = Round;
  else {
    double weights[8], total = 0;
    for (size_t i = 0; i < 8; ++i) {
      weights[i] = 1.0 + 20.0 * Rewards[i] / Trials[i];
      total += weights[i];
    }
    double pick = (double(rand()) / (double(RAND_MAX) + 1)) * total;
    Strategy = 7;
    for (size_t i = 0; i < 8; ++i)
      if ((pick -= weights[i]) < 0) { Strategy = i; break; }
  }
  ++Round;
  return MutationFns[Strategy];
}

void feedBack(std::string &Target, RunInfo &Info) {
  std::vector<std::string> coverage;
  readCoverageFile(Target, coverage);
  bool novel = false;
  std::string prev = "entry";
  for (const auto &location : coverage) {
    novel |= Features.insert("L:" + location).second;
    novel |= Features.insert("E:" + prev + ":" + location).second;
    prev = location;
  }
  novel |= Features.insert(prev + (Info.Passed ? ":pass" : ":fail")).second;
  Trials[Strategy] += 1;
  if (novel) Rewards[Strategy] += Info.Passed ? 1 : 2;
  // Occasionally retain neutral mutations to cross coverage plateaus.
  if ((novel || rand() % 100 == 0) && SeedInputs.size() < 4096 &&
      Corpus.insert(Info.MutatedInput).second)
    SeedInputs.push_back(Info.MutatedInput);
}

int Freq = 1000;
int Count = 0;
int PassCount = 0;

/**
 * @brief Test target program with given input and handle coverage and crash
 * data.
 *
 * @param Target Path to the target program to be tested.
 * @param Input Input string to be fed to target program.
 * @param OutDir Dir where results (passing and crashing inputs) are stored.
 * @return true if target program ran without crashing, false otherwise.
 */
bool test(std::string &Target, std::string &Input, std::string &OutDir) {
  // Construct path for coverage data file.
  const std::string CoveragePath = Target + ".cov";
  // Remove any existing coverage data file before running target.
  std::remove(CoveragePath.c_str());

  // Increment count of tests run.
  ++Count;
  // Run target program with given input and capture its return code.
  FILE *in = tmpfile();
  if (!in) { perror("tmpfile"); exit(1); }
  if (fwrite(Input.data(), 1, Input.size(), in) != Input.size()) {
    perror("write input"); exit(1);
  }
  rewind(in);
  pid_t pid = fork();
  if (pid < 0) { perror("fork"); exit(1); }
  if (pid == 0) {
    dup2(fileno(in), STDIN_FILENO);
    freopen("/dev/null", "w", stdout);
    freopen("/dev/null", "w", stderr);
    alarm(1);
    execl(Target.c_str(), Target.c_str(), static_cast<char *>(nullptr));
    _exit(127);
  }
  fclose(in);
  int status;
  while (waitpid(pid, &status, 0) < 0) {
    if (errno != EINTR) { perror("waitpid"); exit(1); }
  }
  const int ReturnCode = WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status);

  // Check if target program was not found and exit if so.
  if (ReturnCode == 127) {
    fprintf(stderr, "%s not found\n", Target.c_str());
    exit(1);
  }


  // If return code is non-zero, it indicates a crash.
  if (ReturnCode != 0) {
    // Store input that caused crash.
    storeCrashingInput(Input, OutDir);
    // Print number of inputs tried and number of crashes found so far.
    fprintf(stderr, "\e[A\rTried %d inputs, %d crashes found\n", Count,
      failureCount);
    return false;
  }

  // Print number of inputs tried and number of crashes found so far.
  fprintf(stderr, "\e[A\rTried %d inputs, %d crashes found\n", Count,
    failureCount);

  // Store passing inputs at a specified frequency.
  if (PassCount++ % Freq == 0) {
    storePassingInput(Input, OutDir);
  }

  return true;
}

/**
 * @brief Fuzz target program and store results to OutDir.
 *
 * @param Target Target (instrumented) program binary.
 * @param OutDir Dir to store fuzzing results.
 */
void fuzz(std::string Target, std::string OutDir) {
  struct RunInfo Info{};
  while (true) {
    std::string Input = selectInput(Info);
    Info = RunInfo();
    Info.Input = Input;
    Info.Mutation = selectMutationFn(Info);
    Info.MutatedInput = Info.Mutation(Info.Input);
    Info.Passed = test(Target, Info.MutatedInput, OutDir);
    feedBack(Target, Info);
  }
}

/**
 * @brief Main function.
 * Usage:
 * ./fuzzer [target] [seed input dir] [output dir] [frequency] [random seed]
 *
 * @param argc Argument count.
 * @param argv Argument value.
 * @return 0 if successful, 1 for errors.
 */
int main(int argc, char **argv) {
  // Check for minimum required arguments.
  if (argc < 4) {
    printf("usage %s [target] [seed input dir] [output dir] [frequency "
           "(optional)] [seed (optional arg)]\n",
           argv[0]);
    return 1;
  }

  // Check for existence of target and directories.
  ARG_EXIST_CHECK(Target, argv[1]);
  ARG_EXIST_CHECK(SeedInputDir, argv[2]);
  ARG_EXIST_CHECK(OutDir, argv[3]);

  // Set frequency if provided.
  if (argc >= 5) {
    Freq = strtol(argv[4], NULL, 10);
  }

  // Set random seed for fuzzing.
  int RandomSeed = argc > 5 ? strtol(argv[5], NULL, 10) : (int)time(NULL);
  srand(RandomSeed);
  storeSeed(OutDir, RandomSeed);
  initialize(OutDir);

  // Read seed inputs.
  if (readSeedInputs(SeedInputs, SeedInputDir)) {
    fprintf(stderr, "Cannot read seed input directory\n");
    return 1;
  }

  if (SeedInputs.empty()) SeedInputs.push_back("\n");
  std::sort(SeedInputs.begin(), SeedInputs.end());
  for (auto &seed : SeedInputs) {
    seed.resize(std::min(seed.size(), MaxInput));
    Corpus.insert(seed);
  }
  if (Freq <= 0) Freq = 1000;

  // Start fuzzing.
  fprintf(stderr, "Fuzzing %s...\n\n", Target.c_str());
  fuzz(Target, OutDir);

  return 0;
}
