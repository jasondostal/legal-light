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
xcrun simctl spawn $SIM defaults write $BID seenWhatsNew.1.1 -bool YES
shot() { # name time layer args...
  local name=$1 t=$2 layer=$3; shift 3
  xcrun simctl spawn $SIM defaults write $BID map.layer $layer
  xcrun simctl status_bar $SIM override --time "$t" --batteryState charged --batteryLevel 100 \
    --cellularMode active --cellularBars 3 --wifiBars 0 --dataNetwork lte
  xcrun simctl terminate $SIM $BID 2>/dev/null || true
  xcrun simctl launch $SIM $BID -store -layer $layer "$@" >/dev/null
  sleep 4
  xcrun simctl io $SIM screenshot $OUT/$name.png >/dev/null 2>&1
  echo "  $name"
}
# 1.1: five states. Deer opener, 24 minutes before legal light at Stevens Point (zone C, opens 6:31)
shot 01-deer-opener 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00
# North Dakota geese on a Tuesday: legal, and the 2 p.m. close with its reason
shot 02-nd-geese 8:14 hours -place "ND:Devils Lake" -rules geese -now 2026-10-13T08:14:30-05:00
# Michigan on the map: hours zones by county, Eastern time
shot 03-mi-map 6:40 hours -place "MI:Marquette" -rules waterfowl -now 2026-11-10T05:40:00-06:00 -scroll daybar
# Illinois: on Batchtown, the 3:30 p.m. close, and the Mississippi River sites hatched on the map
shot 04-il-sites 8:02 hours -at 39.0443,-90.7034 -rules waterfowl -now 2026-12-05T08:02:00-06:00 -scroll daybar -mapzoom 5
# Wisconsin ducks at Horicon, the duck-zone map
shot 05-duck-map 7:42 duck -place Horicon -rules waterfowl -now 2026-11-07T07:42:05-06:00 -scroll daybar
# the week ahead: North Dakota geese, 2 p.m. closes except Wednesdays and Saturdays
shot 06-week 12:30 hours -place "ND:Devils Lake" -rules geese -now 2026-10-13T12:30:00-05:00 -scroll week
# icons
shot 07-icons 12:30 hours -place "Stevens Point" -rules smallgame -settings
xcrun simctl status_bar $SIM clear
