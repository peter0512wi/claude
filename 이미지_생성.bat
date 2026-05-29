@echo off
chcp 65001 > nul
echo 인포그래픽 이미지 생성 중...

set BLOG_DIR=%~dp0
set CHROME="C:\Program Files\Google\Chrome\Application\chrome.exe"
if not exist %CHROME% set CHROME="C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
if not exist %CHROME% (
  echo Chrome을 찾을 수 없습니다. Chrome이 설치되어 있는지 확인해주세요.
  pause
  exit
)

echo [1/3] 썸네일 이미지 생성 중...
%CHROME% --headless --screenshot="%BLOG_DIR%블로그_01_썸네일.png" --window-size=1200,630 --hide-scrollbars "file:///%BLOG_DIR%infographic_01_thumbnail.html"
timeout /t 2 > nul

echo [2/3] PAO 유통기한 인포그래픽 생성 중...
%CHROME% --headless --screenshot="%BLOG_DIR%블로그_02_PAO유통기한.png" --window-size=1200,700 --hide-scrollbars "file:///%BLOG_DIR%infographic_02_pao.html"
timeout /t 2 > nul

echo [3/3] 균번식 습관 인포그래픽 생성 중...
%CHROME% --headless --screenshot="%BLOG_DIR%블로그_03_균번식습관.png" --window-size=1200,750 --hide-scrollbars "file:///%BLOG_DIR%infographic_03_habits.html"
timeout /t 2 > nul

echo.
echo 완료! 블로그 폴더에 PNG 3장이 생성되었습니다.
echo   - 블로그_01_썸네일.png
echo   - 블로그_02_PAO유통기한.png
echo   - 블로그_03_균번식습관.png
echo.
pause
