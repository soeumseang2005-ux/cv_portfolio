@echo off
cd /d "%~dp0"
if not exist web call flutter create . --platforms=web,windows,android
call flutter pub get
call flutter run -d chrome
pause
