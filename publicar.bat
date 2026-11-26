@echo off
rem Publica o app no GitHub Pages (precisa de git e gh com "gh auth login" feito)
cd /d "%~dp0"
git init -b main
git add index.html README.md LICENSE publicar.bat
git commit -m "App de integracao numerica"
gh repo create app-integracao --public --source=. --push
gh api -X POST repos/Tennysonbaum/app-integracao/pages -f "source[branch]=main" -f "source[path]=/"
echo.
echo Pronto: https://tennysonbaum.github.io/app-integracao/ (aguarde 1 ou 2 minutos)
pause
