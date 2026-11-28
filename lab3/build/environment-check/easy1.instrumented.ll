; ModuleID = 'easy1.ll'
source_filename = "/lab3/test/easy1.c"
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
  %rem = urem i64 %call2, 7, !dbg !34
  call void @__coverage__(i32 10, i32 25)
  %cmp = icmp eq i64 %rem, 0, !dbg !35
  call void @__coverage__(i32 10, i32 7)
  br i1 %cmp, label %if.then, label %if.end, !dbg !36

if.then:                                          ; preds = %entry
  call void @__coverage__(i32 11, i32 9)
  %1 = load i32, ptr %y, align 4, !dbg !37
  call void @__coverage__(i32 11, i32 13)
  %2 = load i32, ptr %x, align 4, !dbg !39
  call void @__sanitize__(i32 %2, i32 11, i32 11)
  call void @__coverage__(i32 11, i32 11)
  %div = sdiv i32 %1, %2, !dbg !40
  call void @__coverage__(i32 11, i32 7)
  store i32 %div, ptr %z, align 4, !dbg !41
  call void @__coverage__(i32 12, i32 3)
  br label %if.end, !dbg !42

if.end:                                           ; preds = %if.then, %entry
  call void @__coverage__(i32 13, i32 14)
  %arraydecay3 = getelementptr inbounds [65536 x i8], ptr %input, i64 0, i64 0, !dbg !43
  call void @__coverage__(i32 13, i32 7)
  %call4 = call i64 @strlen(ptr noundef %arraydecay3) #4, !dbg !45
  call void @__coverage__(i32 13, i32 21)
  %rem5 = urem i64 %call4, 13, !dbg !46
  call void @__coverage__(i32 13, i32 26)
  %cmp6 = icmp eq i64 %rem5, 0, !dbg !47
  call void @__coverage__(i32 13, i32 7)
  br i1 %cmp6, label %if.then7, label %if.end9, !dbg !48

if.then7:                                         ; preds = %if.end
  call void @__coverage__(i32 14, i32 9)
  %3 = load i32, ptr %y, align 4, !dbg !49
  call void @__coverage__(i32 14, i32 13)
  %4 = load i32, ptr %x, align 4, !dbg !51
  call void @__coverage__(i32 14, i32 13)
  %inc = add nsw i32 %4, 1, !dbg !51
  call void @__coverage__(i32 14, i32 13)
  store i32 %inc, ptr %x, align 4, !dbg !51
  call void @__sanitize__(i32 %inc, i32 14, i32 11)
  call void @__coverage__(i32 14, i32 11)
  %div8 = sdiv i32 %3, %inc, !dbg !52
  call void @__coverage__(i32 14, i32 7)
  store i32 %div8, ptr %z, align 4, !dbg !53
  call void @__coverage__(i32 15, i32 3)
  br label %if.end9, !dbg !54

if.end9:                                          ; preds = %if.then7, %if.end
  call void @__coverage__(i32 16, i32 3)
  ret i32 0, !dbg !55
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
!1 = !DIFile(filename: "/lab3/test/easy1.c", directory: "/lab3/build/environment-check", checksumkind: CSK_MD5, checksum: "52b2c728f47b5623c3bd75b811a150cf")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)"}
!10 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 4, type: !12, scopeLine: 4, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!11 = !DIFile(filename: "test/easy1.c", directory: "/lab3", checksumkind: CSK_MD5, checksum: "52b2c728f47b5623c3bd75b811a150cf")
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
!35 = !DILocation(line: 10, column: 25, scope: !32)
!36 = !DILocation(line: 10, column: 7, scope: !10)
!37 = !DILocation(line: 11, column: 9, scope: !38)
!38 = distinct !DILexicalBlock(scope: !32, file: !11, line: 10, column: 31)
!39 = !DILocation(line: 11, column: 13, scope: !38)
!40 = !DILocation(line: 11, column: 11, scope: !38)
!41 = !DILocation(line: 11, column: 7, scope: !38)
!42 = !DILocation(line: 12, column: 3, scope: !38)
!43 = !DILocation(line: 13, column: 14, scope: !44)
!44 = distinct !DILexicalBlock(scope: !10, file: !11, line: 13, column: 7)
!45 = !DILocation(line: 13, column: 7, scope: !44)
!46 = !DILocation(line: 13, column: 21, scope: !44)
!47 = !DILocation(line: 13, column: 26, scope: !44)
!48 = !DILocation(line: 13, column: 7, scope: !10)
!49 = !DILocation(line: 14, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !44, file: !11, line: 13, column: 32)
!51 = !DILocation(line: 14, column: 13, scope: !50)
!52 = !DILocation(line: 14, column: 11, scope: !50)
!53 = !DILocation(line: 14, column: 7, scope: !50)
!54 = !DILocation(line: 15, column: 3, scope: !50)
!55 = !DILocation(line: 16, column: 3, scope: !10)
