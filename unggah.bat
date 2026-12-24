@echo off
cd /d "%~dp0"
set /p URL=Tempel link repo GitHub kosong: 
if not exist test\widget_test.dart echo File tes tidak ditemukan
call flutter create . || goto gagal
git init || goto gagal
git add . || goto gagal
git commit -m "Sprint 1: rangka aplikasi RecipeMe" || goto gagal
git branch -M main
git remote add origin %URL% || goto gagal
git push -u origin main || goto gagal
echo Selesai. Setor link ini ke LMS: %URL%
pause
exit /b
:gagal
echo Gagal. Foto pesan error di atas.
pause
