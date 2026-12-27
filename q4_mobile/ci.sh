#!/usr/bin/env bash
# เปิด Appium แล้วรัน Robot (emulator ต้องบูตแล้ว)
set -euo pipefail
appium --log appium.log > /dev/null 2>&1 &
APPIUM_PID=$!
trap 'kill $APPIUM_PID' EXIT
timeout 60 sh -c 'until curl -sf http://127.0.0.1:4723/status; do sleep 2; done'
robot --outputdir results q4_mobile/tests
