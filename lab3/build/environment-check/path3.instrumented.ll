; ModuleID = 'path3.ll'
source_filename = "/lab3/test/path3.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@stdin = external global ptr, align 8
@.str = private unnamed_addr constant [12 x i8] c"%d, %d, %d\0A\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1, !dbg !7

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !23 {
entry:
  %retval = alloca i32, align 4
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  %z = alloca i32, align 4
  %buf0 = alloca [6000 x i8], align 16
  %buf1 = alloca [6000 x i8], align 16
  %buf2 = alloca [6000 x i8], align 16
  %a = alloca i32, align 4
  %r = alloca i32, align 4
  %b = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  tail call void @llvm.dbg.declare(metadata ptr %x, metadata !28, metadata !DIExpression()), !dbg !29
  tail call void @llvm.dbg.declare(metadata ptr %y, metadata !30, metadata !DIExpression()), !dbg !31
  tail call void @llvm.dbg.declare(metadata ptr %z, metadata !32, metadata !DIExpression()), !dbg !33
  tail call void @llvm.dbg.declare(metadata ptr %buf0, metadata !34, metadata !DIExpression()), !dbg !38
  tail call void @llvm.dbg.declare(metadata ptr %buf1, metadata !39, metadata !DIExpression()), !dbg !40
  tail call void @llvm.dbg.declare(metadata ptr %buf2, metadata !41, metadata !DIExpression()), !dbg !42
  tail call void @llvm.dbg.declare(metadata ptr %a, metadata !43, metadata !DIExpression()), !dbg !44
  call void @__coverage__(i32 7, i32 7)
  store i32 0, ptr %a, align 4, !dbg !44
  tail call void @llvm.dbg.declare(metadata ptr %r, metadata !45, metadata !DIExpression()), !dbg !46
  call void @__coverage__(i32 8, i32 7)
  store i32 43, ptr %r, align 4, !dbg !46
  call void @__coverage__(i32 9, i32 9)
  %arraydecay = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !47
  call void @__coverage__(i32 9, i32 29)
  %0 = load ptr, ptr @stdin, align 8, !dbg !48
  call void @__coverage__(i32 9, i32 3)
  %call = call ptr @fgets(ptr noundef %arraydecay, i32 noundef 6000, ptr noundef %0), !dbg !49
  call void @__coverage__(i32 10, i32 9)
  %arraydecay1 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !50
  call void @__coverage__(i32 10, i32 29)
  %1 = load ptr, ptr @stdin, align 8, !dbg !51
  call void @__coverage__(i32 10, i32 3)
  %call2 = call ptr @fgets(ptr noundef %arraydecay1, i32 noundef 6000, ptr noundef %1), !dbg !52
  call void @__coverage__(i32 11, i32 9)
  %arraydecay3 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !53
  call void @__coverage__(i32 11, i32 29)
  %2 = load ptr, ptr @stdin, align 8, !dbg !54
  call void @__coverage__(i32 11, i32 3)
  %call4 = call ptr @fgets(ptr noundef %arraydecay3, i32 noundef 6000, ptr noundef %2), !dbg !55
  tail call void @llvm.dbg.declare(metadata ptr %b, metadata !56, metadata !DIExpression()), !dbg !57
  call void @__coverage__(i32 12, i32 7)
  store i32 0, ptr %b, align 4, !dbg !57
  call void @__coverage__(i32 13, i32 33)
  %arraydecay5 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !58
  call void @__coverage__(i32 13, i32 26)
  %call6 = call i64 @strlen(ptr noundef %arraydecay5) #4, !dbg !59
  call void @__coverage__(i32 13, i32 47)
  %arraydecay7 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !60
  call void @__coverage__(i32 13, i32 40)
  %call8 = call i64 @strlen(ptr noundef %arraydecay7) #4, !dbg !61
  call void @__coverage__(i32 13, i32 61)
  %arraydecay9 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !62
  call void @__coverage__(i32 13, i32 54)
  %call10 = call i64 @strlen(ptr noundef %arraydecay9) #4, !dbg !63
  call void @__coverage__(i32 13, i32 3)
  %call11 = call i32 (ptr, ...) @printf(ptr noundef @.str, i64 noundef %call6, i64 noundef %call8, i64 noundef %call10), !dbg !64
  call void @__coverage__(i32 14, i32 14)
  %arraydecay12 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !65
  call void @__coverage__(i32 14, i32 7)
  %call13 = call i64 @strlen(ptr noundef %arraydecay12) #4, !dbg !67
  call void @__coverage__(i32 14, i32 20)
  %cmp = icmp ult i64 %call13, 100, !dbg !68
  call void @__coverage__(i32 14, i32 7)
  br i1 %cmp, label %if.then, label %if.end68, !dbg !69

if.then:                                          ; preds = %entry
  call void @__coverage__(i32 15, i32 16)
  %arraydecay14 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !70
  call void @__coverage__(i32 15, i32 9)
  %call15 = call i64 @strlen(ptr noundef %arraydecay14) #4, !dbg !72
  call void @__coverage__(i32 15, i32 22)
  %cmp16 = icmp ugt i64 %call15, 10, !dbg !73
  call void @__coverage__(i32 15, i32 9)
  br i1 %cmp16, label %if.then17, label %if.end67, !dbg !74

if.then17:                                        ; preds = %if.then
  call void @__coverage__(i32 16, i32 18)
  %arraydecay18 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !75
  call void @__coverage__(i32 16, i32 11)
  %call19 = call i64 @strlen(ptr noundef %arraydecay18) #4, !dbg !77
  call void @__coverage__(i32 16, i32 24)
  %cmp20 = icmp ult i64 %call19, 70, !dbg !78
  call void @__coverage__(i32 16, i32 11)
  br i1 %cmp20, label %if.then21, label %if.end66, !dbg !79

if.then21:                                        ; preds = %if.then17
  call void @__coverage__(i32 17, i32 20)
  %arraydecay22 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !80
  call void @__coverage__(i32 17, i32 13)
  %call23 = call i64 @strlen(ptr noundef %arraydecay22) #4, !dbg !82
  call void @__coverage__(i32 17, i32 26)
  %cmp24 = icmp ugt i64 %call23, 20, !dbg !83
  call void @__coverage__(i32 17, i32 13)
  br i1 %cmp24, label %if.then25, label %if.end65, !dbg !84

if.then25:                                        ; preds = %if.then21
  call void @__coverage__(i32 18, i32 22)
  %arraydecay26 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !85
  call void @__coverage__(i32 18, i32 15)
  %call27 = call i64 @strlen(ptr noundef %arraydecay26) #4, !dbg !87
  call void @__coverage__(i32 18, i32 28)
  %cmp28 = icmp ult i64 %call27, 250, !dbg !88
  call void @__coverage__(i32 18, i32 15)
  br i1 %cmp28, label %if.then29, label %if.end64, !dbg !89

if.then29:                                        ; preds = %if.then25
  call void @__coverage__(i32 19, i32 24)
  %arraydecay30 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !90
  call void @__coverage__(i32 19, i32 17)
  %call31 = call i64 @strlen(ptr noundef %arraydecay30) #4, !dbg !92
  call void @__coverage__(i32 19, i32 30)
  %cmp32 = icmp ult i64 %call31, 200, !dbg !93
  call void @__coverage__(i32 19, i32 17)
  br i1 %cmp32, label %if.then33, label %if.end63, !dbg !94

if.then33:                                        ; preds = %if.then29
  call void @__coverage__(i32 20, i32 26)
  %arraydecay34 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !95
  call void @__coverage__(i32 20, i32 19)
  %call35 = call i64 @strlen(ptr noundef %arraydecay34) #4, !dbg !97
  call void @__coverage__(i32 20, i32 32)
  %cmp36 = icmp ugt i64 %call35, 20, !dbg !98
  call void @__coverage__(i32 20, i32 19)
  br i1 %cmp36, label %if.then37, label %if.end62, !dbg !99

if.then37:                                        ; preds = %if.then33
  call void @__coverage__(i32 21, i32 28)
  %arraydecay38 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !100
  call void @__coverage__(i32 21, i32 21)
  %call39 = call i64 @strlen(ptr noundef %arraydecay38) #4, !dbg !102
  call void @__coverage__(i32 21, i32 34)
  %cmp40 = icmp ugt i64 %call39, 30, !dbg !103
  call void @__coverage__(i32 21, i32 21)
  br i1 %cmp40, label %if.then41, label %if.end61, !dbg !104

if.then41:                                        ; preds = %if.then37
  call void @__coverage__(i32 22, i32 30)
  %arraydecay42 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !105
  call void @__coverage__(i32 22, i32 23)
  %call43 = call i64 @strlen(ptr noundef %arraydecay42) #4, !dbg !107
  call void @__coverage__(i32 22, i32 36)
  %cmp44 = icmp ult i64 %call43, 350, !dbg !108
  call void @__coverage__(i32 22, i32 23)
  br i1 %cmp44, label %if.then45, label %if.end60, !dbg !109

if.then45:                                        ; preds = %if.then41
  call void @__coverage__(i32 23, i32 32)
  %arraydecay46 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !110
  call void @__coverage__(i32 23, i32 25)
  %call47 = call i64 @strlen(ptr noundef %arraydecay46) #4, !dbg !112
  call void @__coverage__(i32 23, i32 38)
  %cmp48 = icmp ult i64 %call47, 300, !dbg !113
  call void @__coverage__(i32 23, i32 25)
  br i1 %cmp48, label %if.then49, label %if.end59, !dbg !114

if.then49:                                        ; preds = %if.then45
  call void @__coverage__(i32 24, i32 34)
  %arraydecay50 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !115
  call void @__coverage__(i32 24, i32 27)
  %call51 = call i64 @strlen(ptr noundef %arraydecay50) #4, !dbg !117
  call void @__coverage__(i32 24, i32 40)
  %cmp52 = icmp ugt i64 %call51, 100, !dbg !118
  call void @__coverage__(i32 24, i32 27)
  br i1 %cmp52, label %if.then53, label %if.end58, !dbg !119

if.then53:                                        ; preds = %if.then49
  call void @__coverage__(i32 25, i32 36)
  %arraydecay54 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !120
  call void @__coverage__(i32 25, i32 29)
  %call55 = call i64 @strlen(ptr noundef %arraydecay54) #4, !dbg !122
  call void @__coverage__(i32 25, i32 42)
  %cmp56 = icmp ugt i64 %call55, 120, !dbg !123
  call void @__coverage__(i32 25, i32 29)
  br i1 %cmp56, label %if.then57, label %if.end, !dbg !124

if.then57:                                        ; preds = %if.then53
  call void @__coverage__(i32 26, i32 29)
  store i32 1, ptr %b, align 4, !dbg !125
  call void @__coverage__(i32 26, i32 27)
  br label %if.end, !dbg !126

if.end:                                           ; preds = %if.then57, %if.then53
  call void @__coverage__(i32 25, i32 44)
  br label %if.end58, !dbg !127

if.end58:                                         ; preds = %if.end, %if.then49
  call void @__coverage__(i32 24, i32 42)
  br label %if.end59, !dbg !128

if.end59:                                         ; preds = %if.end58, %if.then45
  call void @__coverage__(i32 23, i32 40)
  br label %if.end60, !dbg !129

if.end60:                                         ; preds = %if.end59, %if.then41
  call void @__coverage__(i32 22, i32 38)
  br label %if.end61, !dbg !130

if.end61:                                         ; preds = %if.end60, %if.then37
  call void @__coverage__(i32 21, i32 36)
  br label %if.end62, !dbg !131

if.end62:                                         ; preds = %if.end61, %if.then33
  call void @__coverage__(i32 20, i32 34)
  br label %if.end63, !dbg !132

if.end63:                                         ; preds = %if.end62, %if.then29
  call void @__coverage__(i32 19, i32 32)
  br label %if.end64, !dbg !133

if.end64:                                         ; preds = %if.end63, %if.then25
  call void @__coverage__(i32 18, i32 30)
  br label %if.end65, !dbg !134

if.end65:                                         ; preds = %if.end64, %if.then21
  call void @__coverage__(i32 17, i32 28)
  br label %if.end66, !dbg !135

if.end66:                                         ; preds = %if.end65, %if.then17
  call void @__coverage__(i32 16, i32 26)
  br label %if.end67, !dbg !136

if.end67:                                         ; preds = %if.end66, %if.then
  call void @__coverage__(i32 15, i32 24)
  br label %if.end68, !dbg !137

if.end68:                                         ; preds = %if.end67, %entry
  call void @__coverage__(i32 27, i32 7)
  %3 = load i32, ptr %b, align 4, !dbg !138
  call void @__coverage__(i32 27, i32 7)
  %tobool = icmp ne i32 %3, 0, !dbg !138
  call void @__coverage__(i32 27, i32 7)
  br i1 %tobool, label %if.then69, label %if.end71, !dbg !140

if.then69:                                        ; preds = %if.end68
  call void @__coverage__(i32 28, i32 20)
  %4 = load i32, ptr %r, align 4, !dbg !141
  call void @__coverage__(i32 28, i32 24)
  %5 = load i32, ptr %a, align 4, !dbg !142
  call void @__sanitize__(i32 %5, i32 28, i32 22)
  call void @__coverage__(i32 28, i32 22)
  %div = sdiv i32 %4, %5, !dbg !143
  call void @__coverage__(i32 28, i32 5)
  %call70 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %div), !dbg !144
  call void @__coverage__(i32 28, i32 5)
  br label %if.end71, !dbg !144

if.end71:                                         ; preds = %if.then69, %if.end68
  call void @__coverage__(i32 29, i32 3)
  ret i32 0, !dbg !145
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare ptr @fgets(ptr noundef, i32 noundef, ptr noundef) #2

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #3

declare void @__coverage__(i32, i32)

declare void @__sanitize__(i32, i32, i32)

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind willreturn memory(read) }

!llvm.dbg.cu = !{!12}
!llvm.module.flags = !{!15, !16, !17, !18, !19, !20, !21}
!llvm.ident = !{!22}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 13, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "test/path3.c", directory: "/lab3", checksumkind: CSK_MD5, checksum: "3149a783c9020eb120f4952d304b17cf")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 12)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 28, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 4)
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !14, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "/lab3/test/path3.c", directory: "/lab3/build/environment-check", checksumkind: CSK_MD5, checksum: "3149a783c9020eb120f4952d304b17cf")
!14 = !{!0, !7}
!15 = !{i32 7, !"Dwarf Version", i32 5}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 4}
!18 = !{i32 8, !"PIC Level", i32 2}
!19 = !{i32 7, !"PIE Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 7, !"frame-pointer", i32 2}
!22 = !{!"Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)"}
!23 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 4, type: !24, scopeLine: 4, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !27)
!24 = !DISubroutineType(types: !25)
!25 = !{!26}
!26 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!27 = !{}
!28 = !DILocalVariable(name: "x", scope: !23, file: !2, line: 5, type: !26)
!29 = !DILocation(line: 5, column: 7, scope: !23)
!30 = !DILocalVariable(name: "y", scope: !23, file: !2, line: 5, type: !26)
!31 = !DILocation(line: 5, column: 10, scope: !23)
!32 = !DILocalVariable(name: "z", scope: !23, file: !2, line: 5, type: !26)
!33 = !DILocation(line: 5, column: 13, scope: !23)
!34 = !DILocalVariable(name: "buf0", scope: !23, file: !2, line: 6, type: !35)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48000, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 6000)
!38 = !DILocation(line: 6, column: 8, scope: !23)
!39 = !DILocalVariable(name: "buf1", scope: !23, file: !2, line: 6, type: !35)
!40 = !DILocation(line: 6, column: 20, scope: !23)
!41 = !DILocalVariable(name: "buf2", scope: !23, file: !2, line: 6, type: !35)
!42 = !DILocation(line: 6, column: 32, scope: !23)
!43 = !DILocalVariable(name: "a", scope: !23, file: !2, line: 7, type: !26)
!44 = !DILocation(line: 7, column: 7, scope: !23)
!45 = !DILocalVariable(name: "r", scope: !23, file: !2, line: 8, type: !26)
!46 = !DILocation(line: 8, column: 7, scope: !23)
!47 = !DILocation(line: 9, column: 9, scope: !23)
!48 = !DILocation(line: 9, column: 29, scope: !23)
!49 = !DILocation(line: 9, column: 3, scope: !23)
!50 = !DILocation(line: 10, column: 9, scope: !23)
!51 = !DILocation(line: 10, column: 29, scope: !23)
!52 = !DILocation(line: 10, column: 3, scope: !23)
!53 = !DILocation(line: 11, column: 9, scope: !23)
!54 = !DILocation(line: 11, column: 29, scope: !23)
!55 = !DILocation(line: 11, column: 3, scope: !23)
!56 = !DILocalVariable(name: "b", scope: !23, file: !2, line: 12, type: !26)
!57 = !DILocation(line: 12, column: 7, scope: !23)
!58 = !DILocation(line: 13, column: 33, scope: !23)
!59 = !DILocation(line: 13, column: 26, scope: !23)
!60 = !DILocation(line: 13, column: 47, scope: !23)
!61 = !DILocation(line: 13, column: 40, scope: !23)
!62 = !DILocation(line: 13, column: 61, scope: !23)
!63 = !DILocation(line: 13, column: 54, scope: !23)
!64 = !DILocation(line: 13, column: 3, scope: !23)
!65 = !DILocation(line: 14, column: 14, scope: !66)
!66 = distinct !DILexicalBlock(scope: !23, file: !2, line: 14, column: 7)
!67 = !DILocation(line: 14, column: 7, scope: !66)
!68 = !DILocation(line: 14, column: 20, scope: !66)
!69 = !DILocation(line: 14, column: 7, scope: !23)
!70 = !DILocation(line: 15, column: 16, scope: !71)
!71 = distinct !DILexicalBlock(scope: !66, file: !2, line: 15, column: 9)
!72 = !DILocation(line: 15, column: 9, scope: !71)
!73 = !DILocation(line: 15, column: 22, scope: !71)
!74 = !DILocation(line: 15, column: 9, scope: !66)
!75 = !DILocation(line: 16, column: 18, scope: !76)
!76 = distinct !DILexicalBlock(scope: !71, file: !2, line: 16, column: 11)
!77 = !DILocation(line: 16, column: 11, scope: !76)
!78 = !DILocation(line: 16, column: 24, scope: !76)
!79 = !DILocation(line: 16, column: 11, scope: !71)
!80 = !DILocation(line: 17, column: 20, scope: !81)
!81 = distinct !DILexicalBlock(scope: !76, file: !2, line: 17, column: 13)
!82 = !DILocation(line: 17, column: 13, scope: !81)
!83 = !DILocation(line: 17, column: 26, scope: !81)
!84 = !DILocation(line: 17, column: 13, scope: !76)
!85 = !DILocation(line: 18, column: 22, scope: !86)
!86 = distinct !DILexicalBlock(scope: !81, file: !2, line: 18, column: 15)
!87 = !DILocation(line: 18, column: 15, scope: !86)
!88 = !DILocation(line: 18, column: 28, scope: !86)
!89 = !DILocation(line: 18, column: 15, scope: !81)
!90 = !DILocation(line: 19, column: 24, scope: !91)
!91 = distinct !DILexicalBlock(scope: !86, file: !2, line: 19, column: 17)
!92 = !DILocation(line: 19, column: 17, scope: !91)
!93 = !DILocation(line: 19, column: 30, scope: !91)
!94 = !DILocation(line: 19, column: 17, scope: !86)
!95 = !DILocation(line: 20, column: 26, scope: !96)
!96 = distinct !DILexicalBlock(scope: !91, file: !2, line: 20, column: 19)
!97 = !DILocation(line: 20, column: 19, scope: !96)
!98 = !DILocation(line: 20, column: 32, scope: !96)
!99 = !DILocation(line: 20, column: 19, scope: !91)
!100 = !DILocation(line: 21, column: 28, scope: !101)
!101 = distinct !DILexicalBlock(scope: !96, file: !2, line: 21, column: 21)
!102 = !DILocation(line: 21, column: 21, scope: !101)
!103 = !DILocation(line: 21, column: 34, scope: !101)
!104 = !DILocation(line: 21, column: 21, scope: !96)
!105 = !DILocation(line: 22, column: 30, scope: !106)
!106 = distinct !DILexicalBlock(scope: !101, file: !2, line: 22, column: 23)
!107 = !DILocation(line: 22, column: 23, scope: !106)
!108 = !DILocation(line: 22, column: 36, scope: !106)
!109 = !DILocation(line: 22, column: 23, scope: !101)
!110 = !DILocation(line: 23, column: 32, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !2, line: 23, column: 25)
!112 = !DILocation(line: 23, column: 25, scope: !111)
!113 = !DILocation(line: 23, column: 38, scope: !111)
!114 = !DILocation(line: 23, column: 25, scope: !106)
!115 = !DILocation(line: 24, column: 34, scope: !116)
!116 = distinct !DILexicalBlock(scope: !111, file: !2, line: 24, column: 27)
!117 = !DILocation(line: 24, column: 27, scope: !116)
!118 = !DILocation(line: 24, column: 40, scope: !116)
!119 = !DILocation(line: 24, column: 27, scope: !111)
!120 = !DILocation(line: 25, column: 36, scope: !121)
!121 = distinct !DILexicalBlock(scope: !116, file: !2, line: 25, column: 29)
!122 = !DILocation(line: 25, column: 29, scope: !121)
!123 = !DILocation(line: 25, column: 42, scope: !121)
!124 = !DILocation(line: 25, column: 29, scope: !116)
!125 = !DILocation(line: 26, column: 29, scope: !121)
!126 = !DILocation(line: 26, column: 27, scope: !121)
!127 = !DILocation(line: 25, column: 44, scope: !121)
!128 = !DILocation(line: 24, column: 42, scope: !116)
!129 = !DILocation(line: 23, column: 40, scope: !111)
!130 = !DILocation(line: 22, column: 38, scope: !106)
!131 = !DILocation(line: 21, column: 36, scope: !101)
!132 = !DILocation(line: 20, column: 34, scope: !96)
!133 = !DILocation(line: 19, column: 32, scope: !91)
!134 = !DILocation(line: 18, column: 30, scope: !86)
!135 = !DILocation(line: 17, column: 28, scope: !81)
!136 = !DILocation(line: 16, column: 26, scope: !76)
!137 = !DILocation(line: 15, column: 24, scope: !71)
!138 = !DILocation(line: 27, column: 7, scope: !139)
!139 = distinct !DILexicalBlock(scope: !23, file: !2, line: 27, column: 7)
!140 = !DILocation(line: 27, column: 7, scope: !23)
!141 = !DILocation(line: 28, column: 20, scope: !139)
!142 = !DILocation(line: 28, column: 24, scope: !139)
!143 = !DILocation(line: 28, column: 22, scope: !139)
!144 = !DILocation(line: 28, column: 5, scope: !139)
!145 = !DILocation(line: 29, column: 3, scope: !23)
