@echo off
echo 선크림 인포그래픽 이미지 생성 중...
set DIR=%~dp0

"C:\Program Files\Google\Chrome\Application\chrome.exe" --headless --screenshot="%DIR%선크림_01_썸네일.png" --window-size=1200,630 "%DIR%선크림_01_썸네일.html"
echo 01 썸네일 완료

"C:\Program Files\Google\Chrome\Application\chrome.exe" --headless --screenshot="%DIR%선크림_02_핵심정보.png" --window-size=1200,700 "%DIR%선크림_02_핵심정보.html"
echo 02 핵심정보 완료

"C:\Program Files\Google\Chrome\Application\chrome.exe" --headless --screenshot="%DIR%선크림_03_체크리스트.png" --window-size=1200,750 "%DIR%선크림_03_체크리스트.html"
echo 03 체크리스트 완료

"C:\Program Files\Google\Chrome\Application\chrome.exe" --headless --screenshot="%DIR%선크림_04_의학일러스트.png" --window-size=1200,800 "%DIR%선크림_의학일러스트.html"
echo 04 의학일러스트 완료

echo.
echo 이미지 생성 완료! 블로그 폴더를 확인하세요.
pause
