::Criação de diretórios
@echo off
mkdir c:\TAREFA1
cd c:\TAREFA1
mkdir c:\TAREFA1\Documentos
mkdir c:\TAREFA1\Logs
mkdir c:\TAREFA1\Backups
echo ---------------
echo Estrutura do Projeto criada!!!
echo ---------------
pause  

::Criação e manipulação de arquivos:
echo >> c:\TAREFA1\Documentos\relatorio.txt
echo >> c:\TAREFA1\Documentos\dados.csv
echo >> c:\TAREFA1\Documentos\config.ini

::Registro de atividade (arquivo de log)
@echo off
title Registro de Operacoes
set "log=C:\TAREFA1\Logs\logderegistro.txt"
set "log=C:\TAREFA1\Logs\logdedados.csv"
set "log=C:\TAREFA1\Logs\logdeconfig.ini"
set "operacao=Verificação de Sistema"

:: 2. Simulação da Operação com Pausa
echo Executando %operacao%...
timeout /t 2 /nobreak >nul

:: 3. Define Status baseado no ERRORLEVEL do comando anterior 
if %errorlevel% equ 0 (
    set "status=SUCESSO"
) else (
    set "status=FALHA (código %errorlevel%)"
)

:: 4. Registrar e Exibir
if not exist "C:\TAREFA1\Logs" mkdir "C:\TAREFA1\Logs"

:: Loga a operaÇão no arquivo
echo [%date% - %time%] Operação: %operacao% - Resultado: %status% >> "%log%"

echo ============================================
echo Operação: %operacao%
echo Resultado: %status%
echo Log salvo em: %log%
echo ============================================
pause
exit /b

:: Fazendo o Backup (Versão com XCOPY - Corrigida para criação de destino)

title Backup de Arquivos com XCOPY
set "origem=C:\TAREFA1\Documentos"
set "destino=C:\TAREFA1\Backups"

echo ============================================
echo  Iniciando Backup com XCopy...
echo ============================================

:: 1. Cria o diretório de destino se ele não existir (Melhor que depender apenas do /I)
if not exist "%destino%" mkdir "%destino%"

:: 2. Executa o XCOPY, redirecionando TUDO (stdout e stderr) para o log
xcopy "%origem%" "%destino%" /E /I /H /K /R /Y /C /H /EXCLUDE:*.tmp > "%destino%\log_backup.txt" 2>&1

echo ============================================
echo  Backup concluído!
echo  Verifique o log em "%destino%\log_backup.txt"
echo ============================================
pause

:: Relatorio de Execucao Simplificado
echo RELATORIO DE EXECUCAO > C:\TAREFA1\resumo_execucao.txt
echo - >> C:\TAREFA1\resumo_execucao.txt
echo Total de arquivos criados: X >> C:\TAREFA1\resumo_execucao.txt
echo Total de pastas criadas: Y >> C:\TAREFA1\resumo_execucao.txt
echo Data/Hora do Backup: %date% %time% >> C:\TAREFA1\resumo_execucao.txt
