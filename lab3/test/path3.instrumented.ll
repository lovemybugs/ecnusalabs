; ModuleID = 'path3.ll'
source_filename = "path3.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@stdin = external global ptr, align 8
@.str = private unnamed_addr constant [12 x i8] c"%d, %d, %d\0A\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1, !dbg !7

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !22 {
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
  tail call void @llvm.dbg.declare(metadata ptr %x, metadata !27, metadata !DIExpression()), !dbg !28
  tail call void @llvm.dbg.declare(metadata ptr %y, metadata !29, metadata !DIExpression()), !dbg !30
  tail call void @llvm.dbg.declare(metadata ptr %z, metadata !31, metadata !DIExpression()), !dbg !32
  tail call void @llvm.dbg.declare(metadata ptr %buf0, metadata !33, metadata !DIExpression()), !dbg !37
  tail call void @llvm.dbg.declare(metadata ptr %buf1, metadata !38, metadata !DIExpression()), !dbg !39
  tail call void @llvm.dbg.declare(metadata ptr %buf2, metadata !40, metadata !DIExpression()), !dbg !41
  tail call void @llvm.dbg.declare(metadata ptr %a, metadata !42, metadata !DIExpression()), !dbg !43
  call void @__coverage__(i32 7, i32 7)
  store i32 0, ptr %a, align 4, !dbg !43
  tail call void @llvm.dbg.declare(metadata ptr %r, metadata !44, metadata !DIExpression()), !dbg !45
  call void @__coverage__(i32 8, i32 7)
  store i32 43, ptr %r, align 4, !dbg !45
  call void @__coverage__(i32 9, i32 9)
  %arraydecay = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !46
  call void @__coverage__(i32 9, i32 29)
  %0 = load ptr, ptr @stdin, align 8, !dbg !47
  call void @__coverage__(i32 9, i32 3)
  %call = call ptr @fgets(ptr noundef %arraydecay, i32 noundef 6000, ptr noundef %0), !dbg !48
  call void @__coverage__(i32 10, i32 9)
  %arraydecay1 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !49
  call void @__coverage__(i32 10, i32 29)
  %1 = load ptr, ptr @stdin, align 8, !dbg !50
  call void @__coverage__(i32 10, i32 3)
  %call2 = call ptr @fgets(ptr noundef %arraydecay1, i32 noundef 6000, ptr noundef %1), !dbg !51
  call void @__coverage__(i32 11, i32 9)
  %arraydecay3 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !52
  call void @__coverage__(i32 11, i32 29)
  %2 = load ptr, ptr @stdin, align 8, !dbg !53
  call void @__coverage__(i32 11, i32 3)
  %call4 = call ptr @fgets(ptr noundef %arraydecay3, i32 noundef 6000, ptr noundef %2), !dbg !54
  tail call void @llvm.dbg.declare(metadata ptr %b, metadata !55, metadata !DIExpression()), !dbg !56
  call void @__coverage__(i32 12, i32 7)
  store i32 0, ptr %b, align 4, !dbg !56
  call void @__coverage__(i32 13, i32 33)
  %arraydecay5 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !57
  call void @__coverage__(i32 13, i32 26)
  %call6 = call i64 @strlen(ptr noundef %arraydecay5) #4, !dbg !58
  call void @__coverage__(i32 13, i32 47)
  %arraydecay7 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !59
  call void @__coverage__(i32 13, i32 40)
  %call8 = call i64 @strlen(ptr noundef %arraydecay7) #4, !dbg !60
  call void @__coverage__(i32 13, i32 61)
  %arraydecay9 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !61
  call void @__coverage__(i32 13, i32 54)
  %call10 = call i64 @strlen(ptr noundef %arraydecay9) #4, !dbg !62
  call void @__coverage__(i32 13, i32 3)
  %call11 = call i32 (ptr, ...) @printf(ptr noundef @.str, i64 noundef %call6, i64 noundef %call8, i64 noundef %call10), !dbg !63
  call void @__coverage__(i32 14, i32 14)
  %arraydecay12 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !64
  call void @__coverage__(i32 14, i32 7)
  %call13 = call i64 @strlen(ptr noundef %arraydecay12) #4, !dbg !66
  call void @__coverage__(i32 14, i32 20)
  %cmp = icmp ult i64 %call13, 100, !dbg !67
  call void @__coverage__(i32 14, i32 7)
  br i1 %cmp, label %if.then, label %if.end68, !dbg !68

if.then:                                          ; preds = %entry
  call void @__coverage__(i32 15, i32 16)
  %arraydecay14 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !69
  call void @__coverage__(i32 15, i32 9)
  %call15 = call i64 @strlen(ptr noundef %arraydecay14) #4, !dbg !71
  call void @__coverage__(i32 15, i32 22)
  %cmp16 = icmp ugt i64 %call15, 10, !dbg !72
  call void @__coverage__(i32 15, i32 9)
  br i1 %cmp16, label %if.then17, label %if.end67, !dbg !73

if.then17:                                        ; preds = %if.then
  call void @__coverage__(i32 16, i32 18)
  %arraydecay18 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !74
  call void @__coverage__(i32 16, i32 11)
  %call19 = call i64 @strlen(ptr noundef %arraydecay18) #4, !dbg !76
  call void @__coverage__(i32 16, i32 24)
  %cmp20 = icmp ult i64 %call19, 70, !dbg !77
  call void @__coverage__(i32 16, i32 11)
  br i1 %cmp20, label %if.then21, label %if.end66, !dbg !78

if.then21:                                        ; preds = %if.then17
  call void @__coverage__(i32 17, i32 20)
  %arraydecay22 = getelementptr inbounds [6000 x i8], ptr %buf0, i64 0, i64 0, !dbg !79
  call void @__coverage__(i32 17, i32 13)
  %call23 = call i64 @strlen(ptr noundef %arraydecay22) #4, !dbg !81
  call void @__coverage__(i32 17, i32 26)
  %cmp24 = icmp ugt i64 %call23, 20, !dbg !82
  call void @__coverage__(i32 17, i32 13)
  br i1 %cmp24, label %if.then25, label %if.end65, !dbg !83

if.then25:                                        ; preds = %if.then21
  call void @__coverage__(i32 18, i32 22)
  %arraydecay26 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !84
  call void @__coverage__(i32 18, i32 15)
  %call27 = call i64 @strlen(ptr noundef %arraydecay26) #4, !dbg !86
  call void @__coverage__(i32 18, i32 28)
  %cmp28 = icmp ult i64 %call27, 250, !dbg !87
  call void @__coverage__(i32 18, i32 15)
  br i1 %cmp28, label %if.then29, label %if.end64, !dbg !88

if.then29:                                        ; preds = %if.then25
  call void @__coverage__(i32 19, i32 24)
  %arraydecay30 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !89
  call void @__coverage__(i32 19, i32 17)
  %call31 = call i64 @strlen(ptr noundef %arraydecay30) #4, !dbg !91
  call void @__coverage__(i32 19, i32 30)
  %cmp32 = icmp ult i64 %call31, 200, !dbg !92
  call void @__coverage__(i32 19, i32 17)
  br i1 %cmp32, label %if.then33, label %if.end63, !dbg !93

if.then33:                                        ; preds = %if.then29
  call void @__coverage__(i32 20, i32 26)
  %arraydecay34 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !94
  call void @__coverage__(i32 20, i32 19)
  %call35 = call i64 @strlen(ptr noundef %arraydecay34) #4, !dbg !96
  call void @__coverage__(i32 20, i32 32)
  %cmp36 = icmp ugt i64 %call35, 20, !dbg !97
  call void @__coverage__(i32 20, i32 19)
  br i1 %cmp36, label %if.then37, label %if.end62, !dbg !98

if.then37:                                        ; preds = %if.then33
  call void @__coverage__(i32 21, i32 28)
  %arraydecay38 = getelementptr inbounds [6000 x i8], ptr %buf1, i64 0, i64 0, !dbg !99
  call void @__coverage__(i32 21, i32 21)
  %call39 = call i64 @strlen(ptr noundef %arraydecay38) #4, !dbg !101
  call void @__coverage__(i32 21, i32 34)
  %cmp40 = icmp ugt i64 %call39, 30, !dbg !102
  call void @__coverage__(i32 21, i32 21)
  br i1 %cmp40, label %if.then41, label %if.end61, !dbg !103

if.then41:                                        ; preds = %if.then37
  call void @__coverage__(i32 22, i32 30)
  %arraydecay42 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !104
  call void @__coverage__(i32 22, i32 23)
  %call43 = call i64 @strlen(ptr noundef %arraydecay42) #4, !dbg !106
  call void @__coverage__(i32 22, i32 36)
  %cmp44 = icmp ult i64 %call43, 350, !dbg !107
  call void @__coverage__(i32 22, i32 23)
  br i1 %cmp44, label %if.then45, label %if.end60, !dbg !108

if.then45:                                        ; preds = %if.then41
  call void @__coverage__(i32 23, i32 32)
  %arraydecay46 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !109
  call void @__coverage__(i32 23, i32 25)
  %call47 = call i64 @strlen(ptr noundef %arraydecay46) #4, !dbg !111
  call void @__coverage__(i32 23, i32 38)
  %cmp48 = icmp ult i64 %call47, 300, !dbg !112
  call void @__coverage__(i32 23, i32 25)
  br i1 %cmp48, label %if.then49, label %if.end59, !dbg !113

if.then49:                                        ; preds = %if.then45
  call void @__coverage__(i32 24, i32 34)
  %arraydecay50 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !114
  call void @__coverage__(i32 24, i32 27)
  %call51 = call i64 @strlen(ptr noundef %arraydecay50) #4, !dbg !116
  call void @__coverage__(i32 24, i32 40)
  %cmp52 = icmp ugt i64 %call51, 100, !dbg !117
  call void @__coverage__(i32 24, i32 27)
  br i1 %cmp52, label %if.then53, label %if.end58, !dbg !118

if.then53:                                        ; preds = %if.then49
  call void @__coverage__(i32 25, i32 36)
  %arraydecay54 = getelementptr inbounds [6000 x i8], ptr %buf2, i64 0, i64 0, !dbg !119
  call void @__coverage__(i32 25, i32 29)
  %call55 = call i64 @strlen(ptr noundef %arraydecay54) #4, !dbg !121
  call void @__coverage__(i32 25, i32 42)
  %cmp56 = icmp ugt i64 %call55, 120, !dbg !122
  call void @__coverage__(i32 25, i32 29)
  br i1 %cmp56, label %if.then57, label %if.end, !dbg !123

if.then57:                                        ; preds = %if.then53
  call void @__coverage__(i32 26, i32 29)
  store i32 1, ptr %b, align 4, !dbg !124
  call void @__coverage__(i32 26, i32 27)
  br label %if.end, !dbg !125

if.end:                                           ; preds = %if.then57, %if.then53
  call void @__coverage__(i32 25, i32 44)
  br label %if.end58, !dbg !126

if.end58:                                         ; preds = %if.end, %if.then49
  call void @__coverage__(i32 24, i32 42)
  br label %if.end59, !dbg !127

if.end59:                                         ; preds = %if.end58, %if.then45
  call void @__coverage__(i32 23, i32 40)
  br label %if.end60, !dbg !128

if.end60:                                         ; preds = %if.end59, %if.then41
  call void @__coverage__(i32 22, i32 38)
  br label %if.end61, !dbg !129

if.end61:                                         ; preds = %if.end60, %if.then37
  call void @__coverage__(i32 21, i32 36)
  br label %if.end62, !dbg !130

if.end62:                                         ; preds = %if.end61, %if.then33
  call void @__coverage__(i32 20, i32 34)
  br label %if.end63, !dbg !131

if.end63:                                         ; preds = %if.end62, %if.then29
  call void @__coverage__(i32 19, i32 32)
  br label %if.end64, !dbg !132

if.end64:                                         ; preds = %if.end63, %if.then25
  call void @__coverage__(i32 18, i32 30)
  br label %if.end65, !dbg !133

if.end65:                                         ; preds = %if.end64, %if.then21
  call void @__coverage__(i32 17, i32 28)
  br label %if.end66, !dbg !134

if.end66:                                         ; preds = %if.end65, %if.then17
  call void @__coverage__(i32 16, i32 26)
  br label %if.end67, !dbg !135

if.end67:                                         ; preds = %if.end66, %if.then
  call void @__coverage__(i32 15, i32 24)
  br label %if.end68, !dbg !136

if.end68:                                         ; preds = %if.end67, %entry
  call void @__coverage__(i32 27, i32 7)
  %3 = load i32, ptr %b, align 4, !dbg !137
  call void @__coverage__(i32 27, i32 7)
  %tobool = icmp ne i32 %3, 0, !dbg !137
  call void @__coverage__(i32 27, i32 7)
  br i1 %tobool, label %if.then69, label %if.end71, !dbg !139

if.then69:                                        ; preds = %if.end68
  call void @__coverage__(i32 28, i32 20)
  %4 = load i32, ptr %r, align 4, !dbg !140
  call void @__coverage__(i32 28, i32 24)
  %5 = load i32, ptr %a, align 4, !dbg !141
  call void @__sanitize__(i32 %5, i32 28, i32 22)
  call void @__coverage__(i32 28, i32 22)
  %div = sdiv i32 %4, %5, !dbg !142
  call void @__coverage__(i32 28, i32 5)
  %call70 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %div), !dbg !143
  call void @__coverage__(i32 28, i32 5)
  br label %if.end71, !dbg !143

if.end71:                                         ; preds = %if.then69, %if.end68
  call void @__coverage__(i32 29, i32 3)
  ret i32 0, !dbg !144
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
!llvm.module.flags = !{!14, !15, !16, !17, !18, !19, !20}
!llvm.ident = !{!21}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 13, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "path3.c", directory: "/lab3/test", checksumkind: CSK_MD5, checksum: "3149a783c9020eb120f4952d304b17cf")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 12)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 28, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 4)
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !13, splitDebugInlining: false, nameTableKind: None)
!13 = !{!0, !7}
!14 = !{i32 7, !"Dwarf Version", i32 5}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"PIE Level", i32 2}
!19 = !{i32 7, !"uwtable", i32 2}
!20 = !{i32 7, !"frame-pointer", i32 2}
!21 = !{!"Ubuntu clang version 19.0.0 (++20240301064251+dd426fa5f931-1~exp1~20240301184412.1845)"}
!22 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 4, type: !23, scopeLine: 4, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !26)
!23 = !DISubroutineType(types: !24)
!24 = !{!25}
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{}
!27 = !DILocalVariable(name: "x", scope: !22, file: !2, line: 5, type: !25)
!28 = !DILocation(line: 5, column: 7, scope: !22)
!29 = !DILocalVariable(name: "y", scope: !22, file: !2, line: 5, type: !25)
!30 = !DILocation(line: 5, column: 10, scope: !22)
!31 = !DILocalVariable(name: "z", scope: !22, file: !2, line: 5, type: !25)
!32 = !DILocation(line: 5, column: 13, scope: !22)
!33 = !DILocalVariable(name: "buf0", scope: !22, file: !2, line: 6, type: !34)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48000, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 6000)
!37 = !DILocation(line: 6, column: 8, scope: !22)
!38 = !DILocalVariable(name: "buf1", scope: !22, file: !2, line: 6, type: !34)
!39 = !DILocation(line: 6, column: 20, scope: !22)
!40 = !DILocalVariable(name: "buf2", scope: !22, file: !2, line: 6, type: !34)
!41 = !DILocation(line: 6, column: 32, scope: !22)
!42 = !DILocalVariable(name: "a", scope: !22, file: !2, line: 7, type: !25)
!43 = !DILocation(line: 7, column: 7, scope: !22)
!44 = !DILocalVariable(name: "r", scope: !22, file: !2, line: 8, type: !25)
!45 = !DILocation(line: 8, column: 7, scope: !22)
!46 = !DILocation(line: 9, column: 9, scope: !22)
!47 = !DILocation(line: 9, column: 29, scope: !22)
!48 = !DILocation(line: 9, column: 3, scope: !22)
!49 = !DILocation(line: 10, column: 9, scope: !22)
!50 = !DILocation(line: 10, column: 29, scope: !22)
!51 = !DILocation(line: 10, column: 3, scope: !22)
!52 = !DILocation(line: 11, column: 9, scope: !22)
!53 = !DILocation(line: 11, column: 29, scope: !22)
!54 = !DILocation(line: 11, column: 3, scope: !22)
!55 = !DILocalVariable(name: "b", scope: !22, file: !2, line: 12, type: !25)
!56 = !DILocation(line: 12, column: 7, scope: !22)
!57 = !DILocation(line: 13, column: 33, scope: !22)
!58 = !DILocation(line: 13, column: 26, scope: !22)
!59 = !DILocation(line: 13, column: 47, scope: !22)
!60 = !DILocation(line: 13, column: 40, scope: !22)
!61 = !DILocation(line: 13, column: 61, scope: !22)
!62 = !DILocation(line: 13, column: 54, scope: !22)
!63 = !DILocation(line: 13, column: 3, scope: !22)
!64 = !DILocation(line: 14, column: 14, scope: !65)
!65 = distinct !DILexicalBlock(scope: !22, file: !2, line: 14, column: 7)
!66 = !DILocation(line: 14, column: 7, scope: !65)
!67 = !DILocation(line: 14, column: 20, scope: !65)
!68 = !DILocation(line: 14, column: 7, scope: !22)
!69 = !DILocation(line: 15, column: 16, scope: !70)
!70 = distinct !DILexicalBlock(scope: !65, file: !2, line: 15, column: 9)
!71 = !DILocation(line: 15, column: 9, scope: !70)
!72 = !DILocation(line: 15, column: 22, scope: !70)
!73 = !DILocation(line: 15, column: 9, scope: !65)
!74 = !DILocation(line: 16, column: 18, scope: !75)
!75 = distinct !DILexicalBlock(scope: !70, file: !2, line: 16, column: 11)
!76 = !DILocation(line: 16, column: 11, scope: !75)
!77 = !DILocation(line: 16, column: 24, scope: !75)
!78 = !DILocation(line: 16, column: 11, scope: !70)
!79 = !DILocation(line: 17, column: 20, scope: !80)
!80 = distinct !DILexicalBlock(scope: !75, file: !2, line: 17, column: 13)
!81 = !DILocation(line: 17, column: 13, scope: !80)
!82 = !DILocation(line: 17, column: 26, scope: !80)
!83 = !DILocation(line: 17, column: 13, scope: !75)
!84 = !DILocation(line: 18, column: 22, scope: !85)
!85 = distinct !DILexicalBlock(scope: !80, file: !2, line: 18, column: 15)
!86 = !DILocation(line: 18, column: 15, scope: !85)
!87 = !DILocation(line: 18, column: 28, scope: !85)
!88 = !DILocation(line: 18, column: 15, scope: !80)
!89 = !DILocation(line: 19, column: 24, scope: !90)
!90 = distinct !DILexicalBlock(scope: !85, file: !2, line: 19, column: 17)
!91 = !DILocation(line: 19, column: 17, scope: !90)
!92 = !DILocation(line: 19, column: 30, scope: !90)
!93 = !DILocation(line: 19, column: 17, scope: !85)
!94 = !DILocation(line: 20, column: 26, scope: !95)
!95 = distinct !DILexicalBlock(scope: !90, file: !2, line: 20, column: 19)
!96 = !DILocation(line: 20, column: 19, scope: !95)
!97 = !DILocation(line: 20, column: 32, scope: !95)
!98 = !DILocation(line: 20, column: 19, scope: !90)
!99 = !DILocation(line: 21, column: 28, scope: !100)
!100 = distinct !DILexicalBlock(scope: !95, file: !2, line: 21, column: 21)
!101 = !DILocation(line: 21, column: 21, scope: !100)
!102 = !DILocation(line: 21, column: 34, scope: !100)
!103 = !DILocation(line: 21, column: 21, scope: !95)
!104 = !DILocation(line: 22, column: 30, scope: !105)
!105 = distinct !DILexicalBlock(scope: !100, file: !2, line: 22, column: 23)
!106 = !DILocation(line: 22, column: 23, scope: !105)
!107 = !DILocation(line: 22, column: 36, scope: !105)
!108 = !DILocation(line: 22, column: 23, scope: !100)
!109 = !DILocation(line: 23, column: 32, scope: !110)
!110 = distinct !DILexicalBlock(scope: !105, file: !2, line: 23, column: 25)
!111 = !DILocation(line: 23, column: 25, scope: !110)
!112 = !DILocation(line: 23, column: 38, scope: !110)
!113 = !DILocation(line: 23, column: 25, scope: !105)
!114 = !DILocation(line: 24, column: 34, scope: !115)
!115 = distinct !DILexicalBlock(scope: !110, file: !2, line: 24, column: 27)
!116 = !DILocation(line: 24, column: 27, scope: !115)
!117 = !DILocation(line: 24, column: 40, scope: !115)
!118 = !DILocation(line: 24, column: 27, scope: !110)
!119 = !DILocation(line: 25, column: 36, scope: !120)
!120 = distinct !DILexicalBlock(scope: !115, file: !2, line: 25, column: 29)
!121 = !DILocation(line: 25, column: 29, scope: !120)
!122 = !DILocation(line: 25, column: 42, scope: !120)
!123 = !DILocation(line: 25, column: 29, scope: !115)
!124 = !DILocation(line: 26, column: 29, scope: !120)
!125 = !DILocation(line: 26, column: 27, scope: !120)
!126 = !DILocation(line: 25, column: 44, scope: !120)
!127 = !DILocation(line: 24, column: 42, scope: !115)
!128 = !DILocation(line: 23, column: 40, scope: !110)
!129 = !DILocation(line: 22, column: 38, scope: !105)
!130 = !DILocation(line: 21, column: 36, scope: !100)
!131 = !DILocation(line: 20, column: 34, scope: !95)
!132 = !DILocation(line: 19, column: 32, scope: !90)
!133 = !DILocation(line: 18, column: 30, scope: !85)
!134 = !DILocation(line: 17, column: 28, scope: !80)
!135 = !DILocation(line: 16, column: 26, scope: !75)
!136 = !DILocation(line: 15, column: 24, scope: !70)
!137 = !DILocation(line: 27, column: 7, scope: !138)
!138 = distinct !DILexicalBlock(scope: !22, file: !2, line: 27, column: 7)
!139 = !DILocation(line: 27, column: 7, scope: !22)
!140 = !DILocation(line: 28, column: 20, scope: !138)
!141 = !DILocation(line: 28, column: 24, scope: !138)
!142 = !DILocation(line: 28, column: 22, scope: !138)
!143 = !DILocation(line: 28, column: 5, scope: !138)
!144 = !DILocation(line: 29, column: 3, scope: !22)
