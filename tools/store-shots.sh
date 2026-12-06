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
  xcrun simctl launch $SIM $BID -store -layer $layer -seenDisclaimer YES -seenWhatsNew.1.2 YES -hero countdown "$@" >/dev/null
  sleep 4
  xcrun simctl io $SIM screenshot $OUT/$name.png >/dev/null 2>&1
  echo "  $name"
}
# 1.2: thirteen states. Deer opener, 24 minutes before legal light at Stevens Point (zone C, opens 6:31)
shot 01-deer-opener 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00
# Pennsylvania's firearms deer opener, Eastern time, from the state's table
shot 02-pa-deer 6:20 hours -place "PA:State College" -rules deer -now 2026-11-28T06:20:10-05:00
# Kentucky dove opener in a Central-time county: the 11 a.m. start and the Land switch
shot 03-ky-dove 10:20 hours -place "KY:Bowling Green" -rules dove -now 2026-09-01T10:20:00-05:00
# the state list: thirteen
shot 04-states 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00 -statemenu
# Illinois: on Batchtown, the 3:30 p.m. close, and the Mississippi River sites hatched on the map
shot 05-il-sites 8:02 hours -at 39.0443,-90.7034 -rules waterfowl -now 2026-12-05T08:02:00-06:00 -scroll daybar -mapzoom 5
# Wisconsin ducks at Horicon, the duck-zone map
shot 06-duck-map 7:42 duck -place Horicon -rules waterfowl -now 2026-11-07T07:42:05-06:00 -scroll daybar
# the week: Pennsylvania waterfowl, Sunday closed
shot 07-week 12:30 hours -place "PA:Harrisburg" -rules waterfowl -now 2026-11-10T12:30:00-05:00 -scroll week
# main display looks and icons
shot 08-looks 12:30 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T12:30:00-06:00 -settings
xcrun simctl status_bar $SIM clear
