@echo off
rem Simuladores: gera o site e empacota o jar que o Painel roda. Mesmo padrao do Kanban
rem (SysmoDev\task\build.cmd):
rem   1. npm run build  -> backend\src\main\resources\META-INF\resources
rem   2. mvnw package   -> backend\target\quarkus-app\quarkus-run.jar, com o site dentro
rem O Painel roda o jar, e nao o quarkus:dev: subir nao chama o Maven, e o .m2 so e
rem tocado aqui - um build por vez (ver README do Painel).
rem JDK 17 sempre: o JAVA_HOME do Windows pode ser outro (aqui e o 11). Mesma variavel
rem JDK17 e mesmo padrao do Painel (painel.jdk17).
setlocal
if not defined JDK17 set "JDK17=C:\Program Files\Eclipse Adoptium\jdk-17.0.6.10-hotspot"
set "JAVA_HOME=%JDK17%"

pushd "%~dp0frontend" || exit /b 1
call npm run build || (popd & exit /b 1)
popd

pushd "%~dp0backend" || exit /b 1
call mvnw.cmd -B -ntp package || (popd & exit /b 1)
popd

echo.
echo Pronto: backend\target\quarkus-app\quarkus-run.jar - o site abre em http://localhost:5001
