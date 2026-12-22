#!/bin/sh
cd "$(dirname "$0")"
[ -f three.min.js ] || curl -L -o three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js
[ -f peerjs.min.js ] || curl -L -o peerjs.min.js https://cdnjs.cloudflare.com/ajax/libs/peerjs/1.5.4/peerjs.min.js
(xdg-open index.html || open index.html) >/dev/null 2>&1
