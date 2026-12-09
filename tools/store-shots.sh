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
  xcrun simctl launch $SIM $BID -store -layer $layer -seenDisclaimer YES -seenWhatsNew.1.2 YES -seenWhatsNew.1.3 YES -hero countdown "$@" >/dev/null
  sleep 4
  xcrun simctl io $SIM screenshot $OUT/$name.png >/dev/null 2>&1
  echo "  $name"
}
# 1.3: forty states. Texas spring turkey opener in the Hill Country, before legal light
shot 01-tx-turkey 6:40 tx_turkey -place "TX:Kerrville" -rules turkey -now 2027-04-03T06:40:12-05:00
# the Texas turkey zones, the spot in the North Zone
shot 02-tx-map 6:40 tx_turkey -place "TX:Kerrville" -rules turkey -now 2027-04-03T06:40:12-05:00 -scroll daybar
# the state list: forty
shot 03-states 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00 -statemenu
# Colorado light geese east of I-25, the zone line along the interstate
shot 04-co-map 6:20 co_i25 -place "CO:Sterling" -rules lightgoose -now 2026-12-12T06:20:00-07:00 -scroll daybar
# Arkansas ducks at Stuttgart, before legal light (a Central-time spot: the simulator's clock is Central)
shot 05-ar-ducks 6:20 hours -place "AR:Stuttgart" -rules waterfowl -now 2026-12-12T06:20:00-06:00
# Wisconsin deer opener, 24 minutes before legal light at Stevens Point (zone C, opens 6:31)
shot 06-deer-opener 6:07 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T06:07:18-06:00
# the week: Pennsylvania waterfowl, Sunday closed
shot 07-week 12:30 hours -place "PA:Harrisburg" -rules waterfowl -now 2026-11-10T12:30:00-05:00 -scroll week
# main display looks and icons
shot 08-looks 12:30 hours -place "Stevens Point" -rules smallgame -now 2026-11-21T12:30:00-06:00 -settings
xcrun simctl status_bar $SIM clear
