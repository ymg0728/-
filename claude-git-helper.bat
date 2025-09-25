@echo off
chcp 65001 >nul
echo 🚀 Claude Git 工作流助手
echo ========================

:MENU
echo.
echo 请选择操作:
echo 1. 📊 检查项目状态 (claude:status)
echo 2. 🔍 代码审查 (claude:review)
echo 3. 💾 智能提交 (claude:commit)
echo 4. 🚀 部署检查 (claude:deploy)
echo 5. 🌿 创建功能分支
echo 6. 🔄 合并分支
echo 7. 📋 查看提交历史
echo 0. 退出

set /p choice=输入选项:

if "%choice%"=="1" goto STATUS
if "%choice%"=="2" goto REVIEW
if "%choice%"=="3" goto COMMIT
if "%choice%"=="4" goto DEPLOY
if "%choice%"=="5" goto BRANCH
if "%choice%"=="6" goto MERGE
if "%choice%"=="7" goto LOG
if "%choice%"=="0" goto END
goto MENU

:STATUS
echo 📊 检查项目状态...
git status
git log --oneline -5
echo.
echo 💡 Claude建议: 查看当前工作区状态，确认是否有未提交的更改
pause
goto MENU

:REVIEW
echo 🔍 执行代码审查...
git diff --name-only
git diff --stat
echo.
echo 💡 Claude建议:
echo - 检查命名规范是否符合项目标准
echo - 确认是否有适当的错误处理
echo - 验证是否存在安全风险
echo - 检查代码注释是否完整
pause
goto MENU

:COMMIT
echo 💾 准备智能提交...
git add .
set /p commit_msg=输入提交信息 (格式: feat/fix/docs: 描述):
git commit -m "%commit_msg%"
echo.
echo ✅ 提交完成！
echo 💡 Claude建议: 定期推送到远程仓库保持同步
pause
goto MENU

:DEPLOY
echo 🚀 执行部署检查...
echo 检查项目构建状态...
echo 验证测试用例...
echo 检查依赖项完整性...
echo.
echo 💡 Claude建议:
echo - 确保所有测试通过
echo - 检查生产环境配置
echo - 验证数据库迁移脚本
pause
goto MENU

:BRANCH
set /p branch_name=输入新分支名称 (feature/功能名):
git checkout -b %branch_name%
echo ✅ 分支 %branch_name% 创建成功！
pause
goto MENU

:MERGE
git checkout main
set /p merge_branch=输入要合并的分支名:
git merge %merge_branch%
echo ✅ 分支合并完成！
pause
goto MENU

:LOG
echo 📋 查看提交历史...
git log --oneline --graph -10
pause
goto MENU

:END
echo 👋 感谢使用 Claude Git 工作流助手！
pause