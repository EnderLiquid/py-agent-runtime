@echo off
setlocal
uv run --project "%~dp0." python %*
exit /b %ERRORLEVEL%
