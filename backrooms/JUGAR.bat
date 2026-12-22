@echo off
cd /d "%~dp0"
if not exist three.min.js (
  echo Descargando three.js, solo la primera vez...
  powershell -NoProfile -Command "Invoke-WebRequest https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js -OutFile three.min.js"
)
if not exist peerjs.min.js (
  echo Descargando peerjs, solo la primera vez...
  powershell -NoProfile -Command "Invoke-WebRequest https://cdnjs.cloudflare.com/ajax/libs/peerjs/1.5.4/peerjs.min.js -OutFile peerjs.min.js"
)
start "" "index.html"
