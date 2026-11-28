; ModuleID = 'path2.ll'
source_filename = "/lab3/test/path2.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@stdin = external global ptr, align 8

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !10 {
entry:
  %retval = alloca i32, align 4
  %input = alloca [65536 x i8], align 16
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  %z = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  tail call void @llvm.dbg.declare(metadata ptr %input, metadata !16, metadata !DIExpression()), !dbg !21
  call void @__coverage__(i32 6, i32 9)
  %arraydecay = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !22
  call void @__coverage__(i32 6, i32 31)
  %0 = load ptr, ptr @stdin, align 8, !dbg !23
  call void @__coverage__(i32 6, i32 3)
  %call = call ptr @fgets(ptr noundef %arraydecay, i32 noundef 65536, ptr noundef %0), !dbg !24
  tail call void @llvm.dbg.declare(metadata ptr %x, metadata !25, metadata !DIExpression()), !dbg !26
  call void @__coverage__(i32 7, i32 7)
  store i32 0, ptr %x, align 4, !dbg !26
  tail call void @llvm.dbg.declare(metadata ptr %y, metadata !27, metadata !DIExpression()), !dbg !28
  call void @__coverage__(i32 8, i32 7)
  store i32 2, ptr %y, align 4, !dbg !28
  tail call void @llvm.dbg.declare(metadata ptr %z, metadata !29, metadata !DIExpression()), !dbg !30
  call void @__coverage__(i32 10, i32 14)
  %arraydecay1 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !31
  call void @__coverage__(i32 10, i32 7)
  %call2 = call i64 @strlen(ptr noundef %arraydecay1) #4, !dbg !33
  call void @__coverage__(i32 10, i32 21)
  %cmp = icmp ugt i64 %call2, 50, !dbg !34
  call void @__coverage__(i32 10, i32 7)
  br i1 %cmp, label %if.then, label %if.end110, !dbg !35

if.then:                                          ; preds = %entry
  call void @__coverage__(i32 11, i32 16)
  %arraydecay3 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !36
  call void @__coverage__(i32 11, i32 9)
  %call4 = call i64 @strlen(ptr noundef %arraydecay3) #4, !dbg !39
  call void @__coverage__(i32 11, i32 23)
  %cmp5 = icmp ugt i64 %call4, 60, !dbg !40
  call void @__coverage__(i32 11, i32 9)
  br i1 %cmp5, label %if.then6, label %if.end109, !dbg !41

if.then6:                                         ; preds = %if.then
  call void @__coverage__(i32 12, i32 18)
  %arraydecay7 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !42
  call void @__coverage__(i32 12, i32 11)
  %call8 = call i64 @strlen(ptr noundef %arraydecay7) #4, !dbg !45
  call void @__coverage__(i32 12, i32 25)
  %cmp9 = icmp ugt i64 %call8, 70, !dbg !46
  call void @__coverage__(i32 12, i32 11)
  br i1 %cmp9, label %if.then10, label %if.end108, !dbg !47

if.then10:                                        ; preds = %if.then6
  call void @__coverage__(i32 13, i32 20)
  %arraydecay11 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !48
  call void @__coverage__(i32 13, i32 13)
  %call12 = call i64 @strlen(ptr noundef %arraydecay11) #4, !dbg !51
  call void @__coverage__(i32 13, i32 27)
  %cmp13 = icmp ugt i64 %call12, 80, !dbg !52
  call void @__coverage__(i32 13, i32 13)
  br i1 %cmp13, label %if.then14, label %if.end107, !dbg !53

if.then14:                                        ; preds = %if.then10
  call void @__coverage__(i32 14, i32 22)
  %arraydecay15 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !54
  call void @__coverage__(i32 14, i32 15)
  %call16 = call i64 @strlen(ptr noundef %arraydecay15) #4, !dbg !57
  call void @__coverage__(i32 14, i32 29)
  %cmp17 = icmp ugt i64 %call16, 90, !dbg !58
  call void @__coverage__(i32 14, i32 15)
  br i1 %cmp17, label %if.then18, label %if.end106, !dbg !59

if.then18:                                        ; preds = %if.then14
  call void @__coverage__(i32 15, i32 24)
  %arraydecay19 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !60
  call void @__coverage__(i32 15, i32 17)
  %call20 = call i64 @strlen(ptr noundef %arraydecay19) #4, !dbg !63
  call void @__coverage__(i32 15, i32 31)
  %cmp21 = icmp ugt i64 %call20, 100, !dbg !64
  call void @__coverage__(i32 15, i32 17)
  br i1 %cmp21, label %if.then22, label %if.end105, !dbg !65

if.then22:                                        ; preds = %if.then18
  call void @__coverage__(i32 16, i32 26)
  %arraydecay23 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !66
  call void @__coverage__(i32 16, i32 19)
  %call24 = call i64 @strlen(ptr noundef %arraydecay23) #4, !dbg !69
  call void @__coverage__(i32 16, i32 33)
  %cmp25 = icmp ugt i64 %call24, 110, !dbg !70
  call void @__coverage__(i32 16, i32 19)
  br i1 %cmp25, label %if.then26, label %if.end104, !dbg !71

if.then26:                                        ; preds = %if.then22
  call void @__coverage__(i32 17, i32 28)
  %arraydecay27 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !72
  call void @__coverage__(i32 17, i32 21)
  %call28 = call i64 @strlen(ptr noundef %arraydecay27) #4, !dbg !75
  call void @__coverage__(i32 17, i32 35)
  %cmp29 = icmp ugt i64 %call28, 120, !dbg !76
  call void @__coverage__(i32 17, i32 21)
  br i1 %cmp29, label %if.then30, label %if.end103, !dbg !77

if.then30:                                        ; preds = %if.then26
  call void @__coverage__(i32 18, i32 30)
  %arraydecay31 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !78
  call void @__coverage__(i32 18, i32 23)
  %call32 = call i64 @strlen(ptr noundef %arraydecay31) #4, !dbg !81
  call void @__coverage__(i32 18, i32 37)
  %cmp33 = icmp ugt i64 %call32, 130, !dbg !82
  call void @__coverage__(i32 18, i32 23)
  br i1 %cmp33, label %if.then34, label %if.end102, !dbg !83

if.then34:                                        ; preds = %if.then30
  call void @__coverage__(i32 19, i32 32)
  %arraydecay35 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !84
  call void @__coverage__(i32 19, i32 25)
  %call36 = call i64 @strlen(ptr noundef %arraydecay35) #4, !dbg !87
  call void @__coverage__(i32 19, i32 39)
  %cmp37 = icmp ugt i64 %call36, 140, !dbg !88
  call void @__coverage__(i32 19, i32 25)
  br i1 %cmp37, label %if.then38, label %if.end101, !dbg !89

if.then38:                                        ; preds = %if.then34
  call void @__coverage__(i32 20, i32 34)
  %arraydecay39 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !90
  call void @__coverage__(i32 20, i32 27)
  %call40 = call i64 @strlen(ptr noundef %arraydecay39) #4, !dbg !93
  call void @__coverage__(i32 20, i32 41)
  %cmp41 = icmp ugt i64 %call40, 150, !dbg !94
  call void @__coverage__(i32 20, i32 27)
  br i1 %cmp41, label %if.then42, label %if.end100, !dbg !95

if.then42:                                        ; preds = %if.then38
  call void @__coverage__(i32 21, i32 36)
  %arraydecay43 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !96
  call void @__coverage__(i32 21, i32 29)
  %call44 = call i64 @strlen(ptr noundef %arraydecay43) #4, !dbg !99
  call void @__coverage__(i32 21, i32 43)
  %cmp45 = icmp ugt i64 %call44, 160, !dbg !100
  call void @__coverage__(i32 21, i32 29)
  br i1 %cmp45, label %if.then46, label %if.end99, !dbg !101

if.then46:                                        ; preds = %if.then42
  call void @__coverage__(i32 22, i32 38)
  %arraydecay47 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !102
  call void @__coverage__(i32 22, i32 31)
  %call48 = call i64 @strlen(ptr noundef %arraydecay47) #4, !dbg !105
  call void @__coverage__(i32 22, i32 45)
  %cmp49 = icmp ugt i64 %call48, 170, !dbg !106
  call void @__coverage__(i32 22, i32 31)
  br i1 %cmp49, label %if.then50, label %if.end98, !dbg !107

if.then50:                                        ; preds = %if.then46
  call void @__coverage__(i32 23, i32 40)
  %arraydecay51 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !108
  call void @__coverage__(i32 23, i32 33)
  %call52 = call i64 @strlen(ptr noundef %arraydecay51) #4, !dbg !111
  call void @__coverage__(i32 23, i32 47)
  %cmp53 = icmp ugt i64 %call52, 180, !dbg !112
  call void @__coverage__(i32 23, i32 33)
  br i1 %cmp53, label %if.then54, label %if.end97, !dbg !113

if.then54:                                        ; preds = %if.then50
  call void @__coverage__(i32 24, i32 42)
  %arraydecay55 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !114
  call void @__coverage__(i32 24, i32 35)
  %call56 = call i64 @strlen(ptr noundef %arraydecay55) #4, !dbg !117
  call void @__coverage__(i32 24, i32 49)
  %cmp57 = icmp ugt i64 %call56, 190, !dbg !118
  call void @__coverage__(i32 24, i32 35)
  br i1 %cmp57, label %if.then58, label %if.end96, !dbg !119

if.then58:                                        ; preds = %if.then54
  call void @__coverage__(i32 25, i32 44)
  %arraydecay59 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !120
  call void @__coverage__(i32 25, i32 37)
  %call60 = call i64 @strlen(ptr noundef %arraydecay59) #4, !dbg !123
  call void @__coverage__(i32 25, i32 51)
  %cmp61 = icmp ugt i64 %call60, 200, !dbg !124
  call void @__coverage__(i32 25, i32 37)
  br i1 %cmp61, label %if.then62, label %if.end95, !dbg !125

if.then62:                                        ; preds = %if.then58
  call void @__coverage__(i32 26, i32 46)
  %arraydecay63 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !126
  call void @__coverage__(i32 26, i32 39)
  %call64 = call i64 @strlen(ptr noundef %arraydecay63) #4, !dbg !129
  call void @__coverage__(i32 26, i32 53)
  %cmp65 = icmp ugt i64 %call64, 210, !dbg !130
  call void @__coverage__(i32 26, i32 39)
  br i1 %cmp65, label %if.then66, label %if.end94, !dbg !131

if.then66:                                        ; preds = %if.then62
  call void @__coverage__(i32 27, i32 48)
  %arraydecay67 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !132
  call void @__coverage__(i32 27, i32 41)
  %call68 = call i64 @strlen(ptr noundef %arraydecay67) #4, !dbg !135
  call void @__coverage__(i32 27, i32 55)
  %cmp69 = icmp ugt i64 %call68, 220, !dbg !136
  call void @__coverage__(i32 27, i32 41)
  br i1 %cmp69, label %if.then70, label %if.end93, !dbg !137

if.then70:                                        ; preds = %if.then66
  call void @__coverage__(i32 28, i32 50)
  %arraydecay71 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !138
  call void @__coverage__(i32 28, i32 43)
  %call72 = call i64 @strlen(ptr noundef %arraydecay71) #4, !dbg !141
  call void @__coverage__(i32 28, i32 57)
  %cmp73 = icmp ugt i64 %call72, 230, !dbg !142
  call void @__coverage__(i32 28, i32 43)
  br i1 %cmp73, label %if.then74, label %if.end92, !dbg !143

if.then74:                                        ; preds = %if.then70
  call void @__coverage__(i32 29, i32 52)
  %arraydecay75 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !144
  call void @__coverage__(i32 29, i32 45)
  %call76 = call i64 @strlen(ptr noundef %arraydecay75) #4, !dbg !147
  call void @__coverage__(i32 29, i32 59)
  %cmp77 = icmp ugt i64 %call76, 240, !dbg !148
  call void @__coverage__(i32 29, i32 45)
  br i1 %cmp77, label %if.then78, label %if.end91, !dbg !149

if.then78:                                        ; preds = %if.then74
  call void @__coverage__(i32 30, i32 47)
  %arrayidx = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 25, !dbg !150
  call void @__coverage__(i32 30, i32 47)
  %1 = load i8, ptr %arrayidx, align 1, !dbg !150
  call void @__coverage__(i32 30, i32 47)
  %conv = sext i8 %1 to i32, !dbg !150
  call void @__coverage__(i32 30, i32 57)
  %cmp79 = icmp eq i32 %conv, 97, !dbg !153
  call void @__coverage__(i32 30, i32 64)
  br i1 %cmp79, label %if.then90, label %lor.lhs.false, !dbg !154

lor.lhs.false:                                    ; preds = %if.then78
  call void @__coverage__(i32 31, i32 47)
  %arrayidx81 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 25, !dbg !155
  call void @__coverage__(i32 31, i32 47)
  %2 = load i8, ptr %arrayidx81, align 1, !dbg !155
  call void @__coverage__(i32 31, i32 47)
  %conv82 = sext i8 %2 to i32, !dbg !155
  call void @__coverage__(i32 31, i32 57)
  %cmp83 = icmp eq i32 %conv82, 98, !dbg !156
  call void @__coverage__(i32 31, i32 64)
  br i1 %cmp83, label %if.then90, label %lor.lhs.false85, !dbg !157

lor.lhs.false85:                                  ; preds = %lor.lhs.false
  call void @__coverage__(i32 32, i32 47)
  %arrayidx86 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 25, !dbg !158
  call void @__coverage__(i32 32, i32 47)
  %3 = load i8, ptr %arrayidx86, align 1, !dbg !158
  call void @__coverage__(i32 32, i32 47)
  %conv87 = sext i8 %3 to i32, !dbg !158
  call void @__coverage__(i32 32, i32 57)
  %cmp88 = icmp eq i32 %conv87, 99, !dbg !159
  call void @__coverage__(i32 30, i32 47)
  br i1 %cmp88, label %if.then90, label %if.end, !dbg !160

if.then90:                                        ; preds = %lor.lhs.false85, %lor.lhs.false, %if.then78
  call void @__coverage__(i32 33, i32 49)
  %4 = load i32, ptr %y, align 4, !dbg !161
  call void @__coverage__(i32 33, i32 53)
  %5 = load i32, ptr %x, align 4, !dbg !163
  call void @__sanitize__(i32 %5, i32 33, i32 51)
  call void @__coverage__(i32 33, i32 51)
  %div = sdiv i32 %4, %5, !dbg !164
  call void @__coverage__(i32 33, i32 47)
  store i32 %div, ptr %z, align 4, !dbg !165
  call void @__coverage__(i32 34, i32 43)
  br label %if.end, !dbg !166

if.end:                                           ; preds = %if.then90, %lor.lhs.false85
  call void @__coverage__(i32 35, i32 41)
  br label %if.end91, !dbg !167

if.end91:                                         ; preds = %if.end, %if.then74
  call void @__coverage__(i32 36, i32 39)
  br label %if.end92, !dbg !168

if.end92:                                         ; preds = %if.end91, %if.then70
  call void @__coverage__(i32 37, i32 37)
  br label %if.end93, !dbg !169

if.end93:                                         ; preds = %if.end92, %if.then66
  call void @__coverage__(i32 38, i32 35)
  br label %if.end94, !dbg !170

if.end94:                                         ; preds = %if.end93, %if.then62
  call void @__coverage__(i32 39, i32 33)
  br label %if.end95, !dbg !171

if.end95:                                         ; preds = %if.end94, %if.then58
  call void @__coverage__(i32 40, i32 31)
  br label %if.end96, !dbg !172

if.end96:                                         ; preds = %if.end95, %if.then54
  call void @__coverage__(i32 41, i32 29)
  br label %if.end97, !dbg !173

if.end97:                                         ; preds = %if.end96, %if.then50
  call void @__coverage__(i32 42, i32 27)
  br label %if.end98, !dbg !174

if.end98:                                         ; preds = %if.end97, %if.then46
  call void @__coverage__(i32 43, i32 25)
  br label %if.end99, !dbg !175

if.end99:                                         ; preds = %if.end98, %if.then42
  call void @__coverage__(i32 44, i32 23)
  br label %if.end100, !dbg !176

if.end100:                                        ; preds = %if.end99, %if.then38
  call void @__coverage__(i32 45, i32 21)
  br label %if.end101, !dbg !177

if.end101:                                        ; preds = %if.end100, %if.then34
  call void @__coverage__(i32 46, i32 19)
  br label %if.end102, !dbg !178

if.end102:                                        ; preds = %if.end101, %if.then30
  call void @__coverage__(i32 47, i32 17)
  br label %if.end103, !dbg !179

if.end103:                                        ; preds = %if.end102, %if.then26
  call void @__coverage__(i32 48, i32 15)
  br label %if.end104, !dbg !180

if.end104:                                        ; preds = %if.end103, %if.then22
  call void @__coverage__(i32 49, i32 13)
  br label %if.end105, !dbg !181

if.end105:                                        ; preds = %if.end104, %if.then18
  call void @__coverage__(i32 50, i32 11)
  br label %if.end106, !dbg !182

if.end106:                                        ; preds = %if.end105, %if.then14
  call void @__coverage__(i32 51, i32 9)
  br label %if.end107, !dbg !183

if.end107:                                        ; preds = %if.end106, %if.then10
  call void @__coverage__(i32 52, i32 7)
  br label %if.end108, !dbg !184

if.end108:                                        ; preds = %if.end107, %if.then6
  call void @__coverage__(i32 53, i32 5)
  br label %if.end109, !dbg !185

if.end109:                                        ; preds = %if.end108, %if.then
  call void @__coverage__(i32 54, i32 3)
  br label %if.end110, !dbg !186

if.end110:                                        ; preds = %if.end109, %entry
  call void @__coverage__(i32 55, i32 3)
  ret i32 0, !dbg !187
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #2

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #3

declare void @__coverage__(i32, i32)

declare void @__sanitize__(i32, i32, i32)

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind willreturn memory(read) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/lab3/test/path2.c", directory: "/lab3/build/environment-check", checksumkind: CSK_MD5, checksum: "aa8994ce83fd194e724a4bf39498a2a9")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)"}
!10 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 4, type: !12, scopeLine: 4, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!11 = !DIFile(filename: "test/path2.c", directory: "/lab3", checksumkind: CSK_MD5, checksum: "aa8994ce83fd194e724a4bf39498a2a9")
!12 = !DISubroutineType(types: !13)
!13 = !{!14}
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !{}
!16 = !DILocalVariable(name: "input", scope: !10, file: !11, line: 5, type: !17)
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 524288, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !{!20}
!20 = !DISubrange(count: 65536)
!21 = !DILocation(line: 5, column: 8, scope: !10)
!22 = !DILocation(line: 6, column: 9, scope: !10)
!23 = !DILocation(line: 6, column: 31, scope: !10)
!24 = !DILocation(line: 6, column: 3, scope: !10)
!25 = !DILocalVariable(name: "x", scope: !10, file: !11, line: 7, type: !14)
!26 = !DILocation(line: 7, column: 7, scope: !10)
!27 = !DILocalVariable(name: "y", scope: !10, file: !11, line: 8, type: !14)
!28 = !DILocation(line: 8, column: 7, scope: !10)
!29 = !DILocalVariable(name: "z", scope: !10, file: !11, line: 9, type: !14)
!30 = !DILocation(line: 9, column: 7, scope: !10)
!31 = !DILocation(line: 10, column: 14, scope: !32)
!32 = distinct !DILexicalBlock(scope: !10, file: !11, line: 10, column: 7)
!33 = !DILocation(line: 10, column: 7, scope: !32)
!34 = !DILocation(line: 10, column: 21, scope: !32)
!35 = !DILocation(line: 10, column: 7, scope: !10)
!36 = !DILocation(line: 11, column: 16, scope: !37)
!37 = distinct !DILexicalBlock(scope: !38, file: !11, line: 11, column: 9)
!38 = distinct !DILexicalBlock(scope: !32, file: !11, line: 10, column: 27)
!39 = !DILocation(line: 11, column: 9, scope: !37)
!40 = !DILocation(line: 11, column: 23, scope: !37)
!41 = !DILocation(line: 11, column: 9, scope: !38)
!42 = !DILocation(line: 12, column: 18, scope: !43)
!43 = distinct !DILexicalBlock(scope: !44, file: !11, line: 12, column: 11)
!44 = distinct !DILexicalBlock(scope: !37, file: !11, line: 11, column: 29)
!45 = !DILocation(line: 12, column: 11, scope: !43)
!46 = !DILocation(line: 12, column: 25, scope: !43)
!47 = !DILocation(line: 12, column: 11, scope: !44)
!48 = !DILocation(line: 13, column: 20, scope: !49)
!49 = distinct !DILexicalBlock(scope: !50, file: !11, line: 13, column: 13)
!50 = distinct !DILexicalBlock(scope: !43, file: !11, line: 12, column: 31)
!51 = !DILocation(line: 13, column: 13, scope: !49)
!52 = !DILocation(line: 13, column: 27, scope: !49)
!53 = !DILocation(line: 13, column: 13, scope: !50)
!54 = !DILocation(line: 14, column: 22, scope: !55)
!55 = distinct !DILexicalBlock(scope: !56, file: !11, line: 14, column: 15)
!56 = distinct !DILexicalBlock(scope: !49, file: !11, line: 13, column: 33)
!57 = !DILocation(line: 14, column: 15, scope: !55)
!58 = !DILocation(line: 14, column: 29, scope: !55)
!59 = !DILocation(line: 14, column: 15, scope: !56)
!60 = !DILocation(line: 15, column: 24, scope: !61)
!61 = distinct !DILexicalBlock(scope: !62, file: !11, line: 15, column: 17)
!62 = distinct !DILexicalBlock(scope: !55, file: !11, line: 14, column: 35)
!63 = !DILocation(line: 15, column: 17, scope: !61)
!64 = !DILocation(line: 15, column: 31, scope: !61)
!65 = !DILocation(line: 15, column: 17, scope: !62)
!66 = !DILocation(line: 16, column: 26, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !11, line: 16, column: 19)
!68 = distinct !DILexicalBlock(scope: !61, file: !11, line: 15, column: 38)
!69 = !DILocation(line: 16, column: 19, scope: !67)
!70 = !DILocation(line: 16, column: 33, scope: !67)
!71 = !DILocation(line: 16, column: 19, scope: !68)
!72 = !DILocation(line: 17, column: 28, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !11, line: 17, column: 21)
!74 = distinct !DILexicalBlock(scope: !67, file: !11, line: 16, column: 40)
!75 = !DILocation(line: 17, column: 21, scope: !73)
!76 = !DILocation(line: 17, column: 35, scope: !73)
!77 = !DILocation(line: 17, column: 21, scope: !74)
!78 = !DILocation(line: 18, column: 30, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !11, line: 18, column: 23)
!80 = distinct !DILexicalBlock(scope: !73, file: !11, line: 17, column: 42)
!81 = !DILocation(line: 18, column: 23, scope: !79)
!82 = !DILocation(line: 18, column: 37, scope: !79)
!83 = !DILocation(line: 18, column: 23, scope: !80)
!84 = !DILocation(line: 19, column: 32, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !11, line: 19, column: 25)
!86 = distinct !DILexicalBlock(scope: !79, file: !11, line: 18, column: 44)
!87 = !DILocation(line: 19, column: 25, scope: !85)
!88 = !DILocation(line: 19, column: 39, scope: !85)
!89 = !DILocation(line: 19, column: 25, scope: !86)
!90 = !DILocation(line: 20, column: 34, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !11, line: 20, column: 27)
!92 = distinct !DILexicalBlock(scope: !85, file: !11, line: 19, column: 46)
!93 = !DILocation(line: 20, column: 27, scope: !91)
!94 = !DILocation(line: 20, column: 41, scope: !91)
!95 = !DILocation(line: 20, column: 27, scope: !92)
!96 = !DILocation(line: 21, column: 36, scope: !97)
!97 = distinct !DILexicalBlock(scope: !98, file: !11, line: 21, column: 29)
!98 = distinct !DILexicalBlock(scope: !91, file: !11, line: 20, column: 48)
!99 = !DILocation(line: 21, column: 29, scope: !97)
!100 = !DILocation(line: 21, column: 43, scope: !97)
!101 = !DILocation(line: 21, column: 29, scope: !98)
!102 = !DILocation(line: 22, column: 38, scope: !103)
!103 = distinct !DILexicalBlock(scope: !104, file: !11, line: 22, column: 31)
!104 = distinct !DILexicalBlock(scope: !97, file: !11, line: 21, column: 50)
!105 = !DILocation(line: 22, column: 31, scope: !103)
!106 = !DILocation(line: 22, column: 45, scope: !103)
!107 = !DILocation(line: 22, column: 31, scope: !104)
!108 = !DILocation(line: 23, column: 40, scope: !109)
!109 = distinct !DILexicalBlock(scope: !110, file: !11, line: 23, column: 33)
!110 = distinct !DILexicalBlock(scope: !103, file: !11, line: 22, column: 52)
!111 = !DILocation(line: 23, column: 33, scope: !109)
!112 = !DILocation(line: 23, column: 47, scope: !109)
!113 = !DILocation(line: 23, column: 33, scope: !110)
!114 = !DILocation(line: 24, column: 42, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !11, line: 24, column: 35)
!116 = distinct !DILexicalBlock(scope: !109, file: !11, line: 23, column: 54)
!117 = !DILocation(line: 24, column: 35, scope: !115)
!118 = !DILocation(line: 24, column: 49, scope: !115)
!119 = !DILocation(line: 24, column: 35, scope: !116)
!120 = !DILocation(line: 25, column: 44, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !11, line: 25, column: 37)
!122 = distinct !DILexicalBlock(scope: !115, file: !11, line: 24, column: 56)
!123 = !DILocation(line: 25, column: 37, scope: !121)
!124 = !DILocation(line: 25, column: 51, scope: !121)
!125 = !DILocation(line: 25, column: 37, scope: !122)
!126 = !DILocation(line: 26, column: 46, scope: !127)
!127 = distinct !DILexicalBlock(scope: !128, file: !11, line: 26, column: 39)
!128 = distinct !DILexicalBlock(scope: !121, file: !11, line: 25, column: 58)
!129 = !DILocation(line: 26, column: 39, scope: !127)
!130 = !DILocation(line: 26, column: 53, scope: !127)
!131 = !DILocation(line: 26, column: 39, scope: !128)
!132 = !DILocation(line: 27, column: 48, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !11, line: 27, column: 41)
!134 = distinct !DILexicalBlock(scope: !127, file: !11, line: 26, column: 60)
!135 = !DILocation(line: 27, column: 41, scope: !133)
!136 = !DILocation(line: 27, column: 55, scope: !133)
!137 = !DILocation(line: 27, column: 41, scope: !134)
!138 = !DILocation(line: 28, column: 50, scope: !139)
!139 = distinct !DILexicalBlock(scope: !140, file: !11, line: 28, column: 43)
!140 = distinct !DILexicalBlock(scope: !133, file: !11, line: 27, column: 62)
!141 = !DILocation(line: 28, column: 43, scope: !139)
!142 = !DILocation(line: 28, column: 57, scope: !139)
!143 = !DILocation(line: 28, column: 43, scope: !140)
!144 = !DILocation(line: 29, column: 52, scope: !145)
!145 = distinct !DILexicalBlock(scope: !146, file: !11, line: 29, column: 45)
!146 = distinct !DILexicalBlock(scope: !139, file: !11, line: 28, column: 64)
!147 = !DILocation(line: 29, column: 45, scope: !145)
!148 = !DILocation(line: 29, column: 59, scope: !145)
!149 = !DILocation(line: 29, column: 45, scope: !146)
!150 = !DILocation(line: 30, column: 47, scope: !151)
!151 = distinct !DILexicalBlock(scope: !152, file: !11, line: 30, column: 47)
!152 = distinct !DILexicalBlock(scope: !145, file: !11, line: 29, column: 66)
!153 = !DILocation(line: 30, column: 57, scope: !151)
!154 = !DILocation(line: 30, column: 64, scope: !151)
!155 = !DILocation(line: 31, column: 47, scope: !151)
!156 = !DILocation(line: 31, column: 57, scope: !151)
!157 = !DILocation(line: 31, column: 64, scope: !151)
!158 = !DILocation(line: 32, column: 47, scope: !151)
!159 = !DILocation(line: 32, column: 57, scope: !151)
!160 = !DILocation(line: 30, column: 47, scope: !152)
!161 = !DILocation(line: 33, column: 49, scope: !162)
!162 = distinct !DILexicalBlock(scope: !151, file: !11, line: 32, column: 65)
!163 = !DILocation(line: 33, column: 53, scope: !162)
!164 = !DILocation(line: 33, column: 51, scope: !162)
!165 = !DILocation(line: 33, column: 47, scope: !162)
!166 = !DILocation(line: 34, column: 43, scope: !162)
!167 = !DILocation(line: 35, column: 41, scope: !152)
!168 = !DILocation(line: 36, column: 39, scope: !146)
!169 = !DILocation(line: 37, column: 37, scope: !140)
!170 = !DILocation(line: 38, column: 35, scope: !134)
!171 = !DILocation(line: 39, column: 33, scope: !128)
!172 = !DILocation(line: 40, column: 31, scope: !122)
!173 = !DILocation(line: 41, column: 29, scope: !116)
!174 = !DILocation(line: 42, column: 27, scope: !110)
!175 = !DILocation(line: 43, column: 25, scope: !104)
!176 = !DILocation(line: 44, column: 23, scope: !98)
!177 = !DILocation(line: 45, column: 21, scope: !92)
!178 = !DILocation(line: 46, column: 19, scope: !86)
!179 = !DILocation(line: 47, column: 17, scope: !80)
!180 = !DILocation(line: 48, column: 15, scope: !74)
!181 = !DILocation(line: 49, column: 13, scope: !68)
!182 = !DILocation(line: 50, column: 11, scope: !62)
!183 = !DILocation(line: 51, column: 9, scope: !56)
!184 = !DILocation(line: 52, column: 7, scope: !50)
!185 = !DILocation(line: 53, column: 5, scope: !44)
!186 = !DILocation(line: 54, column: 3, scope: !38)
!187 = !DILocation(line: 55, column: 3, scope: !10)
