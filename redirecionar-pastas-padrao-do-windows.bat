@echo off
setlocal EnableDelayedExpansion

:: Altere esta linha para o local de destino
set "DESTINO=D:\"

:: Lista de pastas padrão
set folders=Documents Pictures Videos Music Downloads

:: Caminho do usuário atual
set "USERFOLDER=%USERPROFILE%"

echo =========================================
echo Redirecionando pastas padrão do Windows
echo Novo local: %DESTINO%
echo =========================================

for %%F in (%folders%) do (

    set "OLDPATH=!USERFOLDER!\%%F"
    set "NEWPATH=!DESTINO!\%%F"

    echo.
    echo Processando: %%F
    echo De: !OLDPATH!
    echo Para: !NEWPATH!

    :: Cria a nova pasta
    if not exist "!NEWPATH!" (
        mkdir "!NEWPATH!"
        echo Pasta criada: !NEWPATH!
    )

    :: Move arquivos
    if exist "!OLDPATH!" (
        echo Movendo arquivos...
        robocopy "!OLDPATH!" "!NEWPATH!" /MOVE /E
        rmdir "!OLDPATH!"
    )

    :: Cria link simbólico
    mklink /D "!OLDPATH!" "!NEWPATH!"
)

echo.
echo Concluído com sucesso!
pause
