@echo off
cd /d "C:\BE L2\jamin-magazijn"
echo ================================================================
echo  Unit tests - App\Support\Paginering  (BE-opdracht 04)
echo ================================================================
echo.
"C:\wamp64\bin\php\php8.4.15\php.exe" artisan test --filter=PagineringTest
"C:\wamp64\bin\php\php8.4.15\php.exe" artisan test --filter=PagineringTest > "tests\unittest-resultaat.txt" 2>&1
echo.
echo ===================== KLAAR =====================
pause
