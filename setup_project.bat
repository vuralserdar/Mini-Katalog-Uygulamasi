@echo off
setlocal
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter bulunamadi. Once Flutter SDK kurulumunu tamamlayin.
  exit /b 1
)

if exist _project_backup rmdir /s /q _project_backup
mkdir _project_backup
xcopy lib _project_backup\lib\ /E /I /Q >nul
xcopy assets _project_backup\assets\ /E /I /Q >nul
xcopy test _project_backup\test\ /E /I /Q >nul
xcopy screenshots _project_backup\screenshots\ /E /I /Q >nul
copy pubspec.yaml _project_backup\ >nul
copy analysis_options.yaml _project_backup\ >nul
copy README.md _project_backup\ >nul
copy .gitignore _project_backup\ >nul

flutter create --platforms=android --project-name mini_katalog_app .
if errorlevel 1 exit /b 1

rmdir /s /q lib assets test screenshots
xcopy _project_backup\lib lib\ /E /I /Q >nul
xcopy _project_backup\assets assets\ /E /I /Q >nul
xcopy _project_backup\test test\ /E /I /Q >nul
xcopy _project_backup\screenshots screenshots\ /E /I /Q >nul
copy _project_backup\pubspec.yaml . >nul
copy _project_backup\analysis_options.yaml . >nul
copy _project_backup\README.md . >nul
copy _project_backup\.gitignore . >nul
rmdir /s /q _project_backup

flutter pub get

echo Proje hazir. AndroidManifest.xml icinde INTERNET iznini kontrol edin.
echo Calistirmak icin: flutter run
endlocal
