from delta_debugger import run_target


def delta_debug(target: str, input: bytes) -> bytes:
    """Reduce a known crashing input to a 1-minimal subsequence.

    :param target: target program
    :param input: crashing input to be minimized
    :return: 1-minimal crashing input
    """
    empty = input[:0]
    if not input or run_target(target, empty):
        return empty

    current = input
    granularity = 2
    while len(current) > 1:
        size = len(current)
        boundaries = [index * size // granularity for index in range(granularity + 1)]
        chunks = list(zip(boundaries, boundaries[1:]))

        for start, end in chunks:
            candidate = current[start:end]
            if run_target(target, candidate):
                current = candidate
                granularity = 2
                break
        if len(current) < size:
            continue

        # With two chunks, each complement has already been tested as a chunk.
        if granularity > 2:
            for start, end in chunks:
                candidate = current[:start] + current[end:]
                if run_target(target, candidate):
                    current = candidate
                    granularity -= 1
                    break
        if len(current) < size:
            continue

        if granularity == size:
            break
        granularity = min(2 * granularity, size)

    return current
