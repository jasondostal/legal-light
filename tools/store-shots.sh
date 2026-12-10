#!/bin/zsh
# App Store screenshots (6.9", 1320x2868) from the booted iPhone Pro Max simulator.
# Debug launch flags fake the time and spot (-now, -place, -rules); the status bar is
# overridden to match. Output: tools/shots/store/NN-name.png
set -e
SIM=${SIM:-booted}
BID=dev.ducktyping.shootinghours
OUT=${0:A:h}/shots/store; mkdir -p $OUT
APP=${0:A:h}/../DerivedData-sim/Build/Products/Debug-iphonesimulator/ShootingHours.app
xcrun simctl install $SIM $APP
xcrun simctl spawn $SIM defaults write $BID seenDisclaimer -bool YES
shot() { # name time layer args...
  local name=$1 t=$2 layer=$3; shift 3
  xcrun simctl spawn $SIM defaults write $BID map.layer $layer
  xcrun simctl status_bar $SIM override --time "$t" --batteryState charged --batteryLevel 100 \
    --cellularMode active --cellularBars 3 --wifiBars 0 --dataNetwork lte
  xcrun simctl terminate $SIM $BID 2>/dev/null || true
  xcrun simctl launch $SIM $BID -store -layer $layer -seenDisclaimer YES -seenWhatsNew.1.2 YES -seenWhatsNew.1.3 YES -seenWhatsNew.1.4 YES -hero countdown "$@" >/dev/null
  sleep 4
  xcrun simctl io $SIM screenshot $OUT/$name.png >/dev/null 2>&1
  echo "  $name"
}
# 1.4: all 50 states. Montana Zone 1 deer opener at Missoula, before legal light
shot 01-mt-deer 6:40 hours -place "MT:Missoula" -rules deer -now 2026-10-24T06:40:12-06:00
# Utah shooting-hours bands (+5 / 0 / -5 / -10) on the map
shot 02-ut-map 6:30 ut_bands -place "UT:St. George" -rules turkey -now 2027-05-01T06:30:00-06:00 -scroll daybar
# the state list: all 50
shot 03-states 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00 -statemenu
# Washington East/West Cascade Crest split on the map
shot 04-wa-map 6:20 wa_region -place "WA:Spokane" -rules waterfowl -now 2026-11-25T06:20:00-08:00 -scroll daybar
# Minnesota North/Central/South duck zones on the map
shot 05-mn-map 6:20 mn_duck -place "MN:Brainerd" -rules waterfowl -now 2026-10-12T06:20:00-05:00 -scroll daybar
# Wisconsin deer opener, 24 minutes before legal light at Stevens Point (zone C, opens 6:31)
shot 06-deer-opener 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00
# the week: New Jersey waterfowl, Sunday closed
shot 07-week 12:30 hours -place "NJ:Trenton" -rules waterfowl -now 2026-11-10T12:30:00-05:00 -scroll week
# main display looks and icons
shot 08-looks 12:30 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T12:30:00-06:00 -settings
xcrun simctl status_bar $SIM clear
