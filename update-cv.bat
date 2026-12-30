@echo off
chcp 65001 >nul
rem Copies the 8 site CVs from "CV and docs" into assets\cv, commits and pushes. Vercel redeploys automatically.
cd /d "%~dp0"
set "S=%USERPROFILE%\OneDrive\Рабочий стол\CV and docs"
set "D=%~dp0assets\cv"
copy /y "%S%\HW\Updated\Dmitrii Sergeev Hardware Design Engineer CV.pdf" "%D%\Dmitrii_Sergeev_CV_Hardware_Design.pdf" || goto err
copy /y "%S%\HW\Updated\Dmitrii Sergeev PCB Design Engineer CV.pdf" "%D%\Dmitrii_Sergeev_CV_PCB_Design.pdf" || goto err
copy /y "%S%\Automation&Test\Updated\Dmitrii Sergeev Test & Validation Engineer CV.pdf" "%D%\Dmitrii_Sergeev_CV_Test_Validation.pdf" || goto err
copy /y "%S%\Embedded\Updated\Dmitrii Sergeev Embedded Software Development CV.pdf" "%D%\Dmitrii_Sergeev_CV_Embedded.pdf" || goto err
copy /y "%S%\FPGA\Updated\Dmitrii Sergeev FPGA & Digital Design Engineer CV.pdf" "%D%\Dmitrii_Sergeev_CV_FPGA.pdf" || goto err
copy /y "%S%\IC design\Updated\Dmitrii Sergeev IC Design & Layout Engineer CV.pdf" "%D%\Dmitrii_Sergeev_CV_IC_Design.pdf" || goto err
copy /y "%S%\RF\Updated\Dmitrii Sergeev RF Design Engineer CV.pdf" "%D%\Dmitrii_Sergeev_CV_RF_Design.pdf" || goto err
copy /y "%S%\SW\Updated\Dmitrii Sergeev Software Development CV.pdf" "%D%\Dmitrii_Sergeev_CV_Software.pdf" || goto err
git add assets/cv
git diff --cached --quiet && (echo No CV changes. & pause & exit /b 0)
git commit -m "Update CVs"
git push
echo.
echo Done. The site will update in about a minute.
pause
exit /b 0
:err
echo.
echo ERROR: a CV file was not found. Check the names in update-cv.bat.
pause
exit /b 1
