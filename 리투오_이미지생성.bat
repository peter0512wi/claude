@echo off
echo 리투오 의학 일러스트 이미지 생성 중...
set DIR=%~dp0

"C:\Program Files\Google\Chrome\Application\chrome.exe" --headless --screenshot="%DIR%리투오_의학일러스트.png" --window-size=1200,820 "%DIR%리투오_의학일러스트.html"
echo 완료!

echo.
echo 이미지 생성 완료! 블로그 폴더를 확인하세요.
pause
