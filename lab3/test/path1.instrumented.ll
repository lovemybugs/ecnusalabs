; ModuleID = 'path1.ll'
source_filename = "path1.c"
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
  tail call void @llvm.dbg.declare(metadata ptr %input, metadata !15, metadata !DIExpression()), !dbg !20
  call void @__coverage__(i32 6, i32 9)
  %arraydecay = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !21
  call void @__coverage__(i32 6, i32 31)
  %0 = load ptr, ptr @stdin, align 8, !dbg !22
  call void @__coverage__(i32 6, i32 3)
  %call = call ptr @fgets(ptr noundef %arraydecay, i32 noundef 65536, ptr noundef %0), !dbg !23
  tail call void @llvm.dbg.declare(metadata ptr %x, metadata !24, metadata !DIExpression()), !dbg !25
  call void @__coverage__(i32 7, i32 7)
  store i32 0, ptr %x, align 4, !dbg !25
  tail call void @llvm.dbg.declare(metadata ptr %y, metadata !26, metadata !DIExpression()), !dbg !27
  call void @__coverage__(i32 8, i32 7)
  store i32 2, ptr %y, align 4, !dbg !27
  tail call void @llvm.dbg.declare(metadata ptr %z, metadata !28, metadata !DIExpression()), !dbg !29
  call void @__coverage__(i32 10, i32 14)
  %arraydecay1 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !30
  call void @__coverage__(i32 10, i32 7)
  %call2 = call i64 @strlen(ptr noundef %arraydecay1) #4, !dbg !32
  call void @__coverage__(i32 10, i32 21)
  %cmp = icmp ugt i64 %call2, 50, !dbg !33
  call void @__coverage__(i32 10, i32 7)
  br i1 %cmp, label %if.then, label %if.end47, !dbg !34

if.then:                                          ; preds = %entry
  call void @__coverage__(i32 11, i32 16)
  %arraydecay3 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !35
  call void @__coverage__(i32 11, i32 9)
  %call4 = call i64 @strlen(ptr noundef %arraydecay3) #4, !dbg !38
  call void @__coverage__(i32 11, i32 23)
  %cmp5 = icmp ugt i64 %call4, 60, !dbg !39
  call void @__coverage__(i32 11, i32 9)
  br i1 %cmp5, label %if.then6, label %if.end46, !dbg !40

if.then6:                                         ; preds = %if.then
  call void @__coverage__(i32 12, i32 18)
  %arraydecay7 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !41
  call void @__coverage__(i32 12, i32 11)
  %call8 = call i64 @strlen(ptr noundef %arraydecay7) #4, !dbg !44
  call void @__coverage__(i32 12, i32 25)
  %cmp9 = icmp ugt i64 %call8, 70, !dbg !45
  call void @__coverage__(i32 12, i32 11)
  br i1 %cmp9, label %if.then10, label %if.end45, !dbg !46

if.then10:                                        ; preds = %if.then6
  call void @__coverage__(i32 13, i32 20)
  %arraydecay11 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !47
  call void @__coverage__(i32 13, i32 13)
  %call12 = call i64 @strlen(ptr noundef %arraydecay11) #4, !dbg !50
  call void @__coverage__(i32 13, i32 27)
  %cmp13 = icmp ugt i64 %call12, 80, !dbg !51
  call void @__coverage__(i32 13, i32 13)
  br i1 %cmp13, label %if.then14, label %if.end44, !dbg !52

if.then14:                                        ; preds = %if.then10
  call void @__coverage__(i32 14, i32 22)
  %arraydecay15 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !53
  call void @__coverage__(i32 14, i32 15)
  %call16 = call i64 @strlen(ptr noundef %arraydecay15) #4, !dbg !56
  call void @__coverage__(i32 14, i32 29)
  %cmp17 = icmp ugt i64 %call16, 90, !dbg !57
  call void @__coverage__(i32 14, i32 15)
  br i1 %cmp17, label %if.then18, label %if.end43, !dbg !58

if.then18:                                        ; preds = %if.then14
  call void @__coverage__(i32 15, i32 24)
  %arraydecay19 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !59
  call void @__coverage__(i32 15, i32 17)
  %call20 = call i64 @strlen(ptr noundef %arraydecay19) #4, !dbg !62
  call void @__coverage__(i32 15, i32 31)
  %cmp21 = icmp ugt i64 %call20, 100, !dbg !63
  call void @__coverage__(i32 15, i32 17)
  br i1 %cmp21, label %if.then22, label %if.end42, !dbg !64

if.then22:                                        ; preds = %if.then18
  call void @__coverage__(i32 16, i32 26)
  %arraydecay23 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !65
  call void @__coverage__(i32 16, i32 19)
  %call24 = call i64 @strlen(ptr noundef %arraydecay23) #4, !dbg !68
  call void @__coverage__(i32 16, i32 33)
  %cmp25 = icmp ugt i64 %call24, 110, !dbg !69
  call void @__coverage__(i32 16, i32 19)
  br i1 %cmp25, label %if.then26, label %if.end41, !dbg !70

if.then26:                                        ; preds = %if.then22
  call void @__coverage__(i32 17, i32 28)
  %arraydecay27 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !71
  call void @__coverage__(i32 17, i32 21)
  %call28 = call i64 @strlen(ptr noundef %arraydecay27) #4, !dbg !74
  call void @__coverage__(i32 17, i32 35)
  %cmp29 = icmp ugt i64 %call28, 120, !dbg !75
  call void @__coverage__(i32 17, i32 21)
  br i1 %cmp29, label %if.then30, label %if.end40, !dbg !76

if.then30:                                        ; preds = %if.then26
  call void @__coverage__(i32 18, i32 30)
  %arraydecay31 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !77
  call void @__coverage__(i32 18, i32 23)
  %call32 = call i64 @strlen(ptr noundef %arraydecay31) #4, !dbg !80
  call void @__coverage__(i32 18, i32 37)
  %cmp33 = icmp ugt i64 %call32, 130, !dbg !81
  call void @__coverage__(i32 18, i32 23)
  br i1 %cmp33, label %if.then34, label %if.end39, !dbg !82

if.then34:                                        ; preds = %if.then30
  call void @__coverage__(i32 19, i32 32)
  %arraydecay35 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !83
  call void @__coverage__(i32 19, i32 25)
  %call36 = call i64 @strlen(ptr noundef %arraydecay35) #4, !dbg !86
  call void @__coverage__(i32 19, i32 39)
  %cmp37 = icmp ugt i64 %call36, 140, !dbg !87
  call void @__coverage__(i32 19, i32 25)
  br i1 %cmp37, label %if.then38, label %if.end, !dbg !88

if.then38:                                        ; preds = %if.then34
  call void @__coverage__(i32 20, i32 27)
  %1 = load i32, ptr %y, align 4, !dbg !89
  call void @__coverage__(i32 20, i32 31)
  %2 = load i32, ptr %x, align 4, !dbg !91
  call void @__sanitize__(i32 %2, i32 20, i32 29)
  call void @__coverage__(i32 20, i32 29)
  %div = sdiv i32 %1, %2, !dbg !92
  call void @__coverage__(i32 20, i32 25)
  store i32 %div, ptr %z, align 4, !dbg !93
  call void @__coverage__(i32 21, i32 21)
  br label %if.end, !dbg !94

if.end:                                           ; preds = %if.then38, %if.then34
  call void @__coverage__(i32 22, i32 19)
  br label %if.end39, !dbg !95

if.end39:                                         ; preds = %if.end, %if.then30
  call void @__coverage__(i32 23, i32 17)
  br label %if.end40, !dbg !96

if.end40:                                         ; preds = %if.end39, %if.then26
  call void @__coverage__(i32 24, i32 15)
  br label %if.end41, !dbg !97

if.end41:                                         ; preds = %if.end40, %if.then22
  call void @__coverage__(i32 25, i32 13)
  br label %if.end42, !dbg !98

if.end42:                                         ; preds = %if.end41, %if.then18
  call void @__coverage__(i32 26, i32 11)
  br label %if.end43, !dbg !99

if.end43:                                         ; preds = %if.end42, %if.then14
  call void @__coverage__(i32 27, i32 9)
  br label %if.end44, !dbg !100

if.end44:                                         ; preds = %if.end43, %if.then10
  call void @__coverage__(i32 28, i32 7)
  br label %if.end45, !dbg !101

if.end45:                                         ; preds = %if.end44, %if.then6
  call void @__coverage__(i32 29, i32 5)
  br label %if.end46, !dbg !102

if.end46:                                         ; preds = %if.end45, %if.then
  call void @__coverage__(i32 30, i32 3)
  br label %if.end47, !dbg !103

if.end47:                                         ; preds = %if.end46, %entry
  call void @__coverage__(i32 31, i32 3)
  ret i32 0, !dbg !104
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
!1 = !DIFile(filename: "path1.c", directory: "/lab3/test", checksumkind: CSK_MD5, checksum: "65d02c9d2b07c389d28ab13885a61975")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)"}
!10 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 4, type: !11, scopeLine: 4, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!11 = !DISubroutineType(types: !12)
!12 = !{!13}
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !{}
!15 = !DILocalVariable(name: "input", scope: !10, file: !1, line: 5, type: !16)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 524288, elements: !18)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !{!19}
!19 = !DISubrange(count: 65536)
!20 = !DILocation(line: 5, column: 8, scope: !10)
!21 = !DILocation(line: 6, column: 9, scope: !10)
!22 = !DILocation(line: 6, column: 31, scope: !10)
!23 = !DILocation(line: 6, column: 3, scope: !10)
!24 = !DILocalVariable(name: "x", scope: !10, file: !1, line: 7, type: !13)
!25 = !DILocation(line: 7, column: 7, scope: !10)
!26 = !DILocalVariable(name: "y", scope: !10, file: !1, line: 8, type: !13)
!27 = !DILocation(line: 8, column: 7, scope: !10)
!28 = !DILocalVariable(name: "z", scope: !10, file: !1, line: 9, type: !13)
!29 = !DILocation(line: 9, column: 7, scope: !10)
!30 = !DILocation(line: 10, column: 14, scope: !31)
!31 = distinct !DILexicalBlock(scope: !10, file: !1, line: 10, column: 7)
!32 = !DILocation(line: 10, column: 7, scope: !31)
!33 = !DILocation(line: 10, column: 21, scope: !31)
!34 = !DILocation(line: 10, column: 7, scope: !10)
!35 = !DILocation(line: 11, column: 16, scope: !36)
!36 = distinct !DILexicalBlock(scope: !37, file: !1, line: 11, column: 9)
!37 = distinct !DILexicalBlock(scope: !31, file: !1, line: 10, column: 27)
!38 = !DILocation(line: 11, column: 9, scope: !36)
!39 = !DILocation(line: 11, column: 23, scope: !36)
!40 = !DILocation(line: 11, column: 9, scope: !37)
!41 = !DILocation(line: 12, column: 18, scope: !42)
!42 = distinct !DILexicalBlock(scope: !43, file: !1, line: 12, column: 11)
!43 = distinct !DILexicalBlock(scope: !36, file: !1, line: 11, column: 29)
!44 = !DILocation(line: 12, column: 11, scope: !42)
!45 = !DILocation(line: 12, column: 25, scope: !42)
!46 = !DILocation(line: 12, column: 11, scope: !43)
!47 = !DILocation(line: 13, column: 20, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !1, line: 13, column: 13)
!49 = distinct !DILexicalBlock(scope: !42, file: !1, line: 12, column: 31)
!50 = !DILocation(line: 13, column: 13, scope: !48)
!51 = !DILocation(line: 13, column: 27, scope: !48)
!52 = !DILocation(line: 13, column: 13, scope: !49)
!53 = !DILocation(line: 14, column: 22, scope: !54)
!54 = distinct !DILexicalBlock(scope: !55, file: !1, line: 14, column: 15)
!55 = distinct !DILexicalBlock(scope: !48, file: !1, line: 13, column: 33)
!56 = !DILocation(line: 14, column: 15, scope: !54)
!57 = !DILocation(line: 14, column: 29, scope: !54)
!58 = !DILocation(line: 14, column: 15, scope: !55)
!59 = !DILocation(line: 15, column: 24, scope: !60)
!60 = distinct !DILexicalBlock(scope: !61, file: !1, line: 15, column: 17)
!61 = distinct !DILexicalBlock(scope: !54, file: !1, line: 14, column: 35)
!62 = !DILocation(line: 15, column: 17, scope: !60)
!63 = !DILocation(line: 15, column: 31, scope: !60)
!64 = !DILocation(line: 15, column: 17, scope: !61)
!65 = !DILocation(line: 16, column: 26, scope: !66)
!66 = distinct !DILexicalBlock(scope: !67, file: !1, line: 16, column: 19)
!67 = distinct !DILexicalBlock(scope: !60, file: !1, line: 15, column: 38)
!68 = !DILocation(line: 16, column: 19, scope: !66)
!69 = !DILocation(line: 16, column: 33, scope: !66)
!70 = !DILocation(line: 16, column: 19, scope: !67)
!71 = !DILocation(line: 17, column: 28, scope: !72)
!72 = distinct !DILexicalBlock(scope: !73, file: !1, line: 17, column: 21)
!73 = distinct !DILexicalBlock(scope: !66, file: !1, line: 16, column: 40)
!74 = !DILocation(line: 17, column: 21, scope: !72)
!75 = !DILocation(line: 17, column: 35, scope: !72)
!76 = !DILocation(line: 17, column: 21, scope: !73)
!77 = !DILocation(line: 18, column: 30, scope: !78)
!78 = distinct !DILexicalBlock(scope: !79, file: !1, line: 18, column: 23)
!79 = distinct !DILexicalBlock(scope: !72, file: !1, line: 17, column: 42)
!80 = !DILocation(line: 18, column: 23, scope: !78)
!81 = !DILocation(line: 18, column: 37, scope: !78)
!82 = !DILocation(line: 18, column: 23, scope: !79)
!83 = !DILocation(line: 19, column: 32, scope: !84)
!84 = distinct !DILexicalBlock(scope: !85, file: !1, line: 19, column: 25)
!85 = distinct !DILexicalBlock(scope: !78, file: !1, line: 18, column: 44)
!86 = !DILocation(line: 19, column: 25, scope: !84)
!87 = !DILocation(line: 19, column: 39, scope: !84)
!88 = !DILocation(line: 19, column: 25, scope: !85)
!89 = !DILocation(line: 20, column: 27, scope: !90)
!90 = distinct !DILexicalBlock(scope: !84, file: !1, line: 19, column: 46)
!91 = !DILocation(line: 20, column: 31, scope: !90)
!92 = !DILocation(line: 20, column: 29, scope: !90)
!93 = !DILocation(line: 20, column: 25, scope: !90)
!94 = !DILocation(line: 21, column: 21, scope: !90)
!95 = !DILocation(line: 22, column: 19, scope: !85)
!96 = !DILocation(line: 23, column: 17, scope: !79)
!97 = !DILocation(line: 24, column: 15, scope: !73)
!98 = !DILocation(line: 25, column: 13, scope: !67)
!99 = !DILocation(line: 26, column: 11, scope: !61)
!100 = !DILocation(line: 27, column: 9, scope: !55)
!101 = !DILocation(line: 28, column: 7, scope: !49)
!102 = !DILocation(line: 29, column: 5, scope: !43)
!103 = !DILocation(line: 30, column: 3, scope: !37)
!104 = !DILocation(line: 31, column: 3, scope: !10)
