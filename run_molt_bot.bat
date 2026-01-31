@echo off
echo Starting LM Studio Server...
lms server start

echo.
echo Setting OpenClaw configuration...
set OPENCLAW_CONFIG_PATH=C:\Users\ACER\.openclaw\moltbot.json

echo.
echo Starting Molt Bot Gateway (WhatsApp Integration)...
call npx openclaw gateway

echo.
echo Session ended.
pause
