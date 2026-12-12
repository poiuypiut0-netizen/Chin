#!/bin/bash
set -e
RES=android/app/src/main/res
if [ ! -d "$RES" ]; then echo "::error::android res folder not found"; exit 1; fi
cp -r resources/android/. "$RES"/
echo "Launcher icon files now in the project:"
find "$RES" -name 'ic_launcher*' | sort
