@echo off
echo Iniciando o script gestor_arquivos.bat...
pause

:: VARIÁVEIS PRINCIPAIS
set "BASE=C:\GestorArquivos"
set "DOCS=%BASE%\Documentos"
set "LOGS=%BASE%\Logs"
set "BACKUP=%BASE%\Backups"
set "LOGFILE=%LOGS%\atividade.log"
setlocal enabledelayedexpansion

:: Contadores
set /a pastas_criadas=0
set /a arquivos_criados=0

:: Função para registrar log
:log
set datahora=%date% %time%
echo [%datahora%] %~1 - %~2>> "%LOGFILE%"
goto :eof

:: 1. CRIAÇÃO DE DIRETÓRIOS
echo Criando pastas...

for %%D in ("%BASE%" "%DOCS%" "%LOGS%" "%BACKUP%") do (
    if not exist "%%~D" (
        mkdir "%%~D"
        if !errorlevel! equ 0 (
            echo Pasta criada: %%~D
            call :log "Criacao de pasta" "%%~D - Sucesso"
            set /a pastas_criadas+=1
        ) else (
            echo ERRO ao criar pasta: %%~D
            call :log "Criacao de pasta" "%%~D - Falha"
        )
    ) else (
        echo Pasta ja existe: %%~D
        call :log "Verificacao de pasta" "%%~D - Ja existia"
    )
)


:: 2. CRIAÇÃO E MANIPULAÇÃO DE ARQUIVOS
echo Criando arquivos...

(
echo Relatorio de atividades do sistema
echo Sistema de Gestao de Arquivos - Exemplo
) > "%DOCS%\relatorio.txt"
if %errorlevel%==0 (
    set /a arquivos_criados+=1
    call :log "Criacao de arquivo" "relatorio.txt - Sucesso"
)

(
echo nome,idade,cidade
echo Ana,25,Brasilia
echo Bruno,30,Sao Paulo
echo Carla,28,Rio de Janeiro
) > "%DOCS%\dados.csv"
if %errorlevel%==0 (
    set /a arquivos_criados+=1
    call :log "Criacao de arquivo" "dados.csv - Sucesso"
)

(
echo [Geral]
echo versao=1.0
echo modo=automatico
) > "%DOCS%\config.ini"
if %errorlevel%==0 (
    set /a arquivos_criados+=1
    call :log "Criacao de arquivo" "config.ini - Sucesso"
)

:: 3. SIMULAÇÃO DE BACKUP
echo Fazendo backup...
xcopy "%DOCS%\*" "%BACKUP%\" /Y /Q >nul
if %errorlevel% leq 1 (
    call :log "Backup" "Arquivos copiados para pasta de backup - Sucesso"
) else (
    call :log "Backup" "Falha ao copiar arquivos"
)

set "DATA_BACKUP=%date% %time%"
echo Backup realizado em: %DATA_BACKUP% > "%BACKUP%\backup_completo.bak"
call :log "Backup completo" "backup_completo.bak criado - Sucesso"

:: 4. RELATÓRIO FINAL
echo Gerando resumo de execução...
(
echo RELATÓRIO DE EXECUÇÃO
echo ----------------------
echo Total de arquivos criados: %arquivos_criados%
echo Total de pastas criadas: %pastas_criadas%
echo Data/Hora do backup: %DATA_BACKUP%
) > "%BASE%\resumo_execucao.txt"

call :log "Resumo" "resumo_execucao.txt gerado - Sucesso"

echo.
echo ===========================================
echo    PROCESSO CONCLUÍDO COM SUCESSO!
echo ===========================================
echo Arquivos e logs foram salvos em: %BASE%

