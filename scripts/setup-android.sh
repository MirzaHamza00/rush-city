#!/usr/bin/env bash
# Creates and configures the Android project for Rush City.
# Usage: scripts/setup-android.sh <versionCode> <versionName> <admobAppId>
set -euo pipefail
VCODE="$1"; VNAME="$2"; ADMOB_APP_ID="$3"

npx cap add android

# SDK levels: Google Play needs target API 36 for new apps and updates
sed -i -E 's/minSdkVersion = [0-9]+/minSdkVersion = 24/; s/compileSdkVersion = [0-9]+/compileSdkVersion = 36/; s/targetSdkVersion = [0-9]+/targetSdkVersion = 36/' android/variables.gradle
echo "android.suppressUnsupportedCompileSdk=36" >> android/gradle.properties

# Portrait only
sed -i 's#<activity#<activity android:screenOrientation="portrait"#' android/app/src/main/AndroidManifest.xml

# AdMob app id (required, or the app closes on start)
sed -i "s#<activity#<meta-data android:name=\"com.google.android.gms.ads.APPLICATION_ID\" android:value=\"${ADMOB_APP_ID}\"/>\n        <activity#" android/app/src/main/AndroidManifest.xml

# Version
sed -i -E "s/versionCode [0-9]+/versionCode ${VCODE}/; s/versionName \"[^\"]*\"/versionName \"${VNAME}\"/" android/app/build.gradle

grep -n "screenOrientation\|APPLICATION_ID" android/app/src/main/AndroidManifest.xml
grep -n "versionCode\|versionName" android/app/build.gradle
grep -n "SdkVersion" android/variables.gradle

# Check the AdMob plugin uses the event names the game listens for
for ev in onRewardedVideoAdReward onRewardedVideoAdDismissed onRewardedVideoAdFailedToShow interstitialAdDismissed interstitialAdFailedToShow; do
  grep -rq "\"$ev\"" node_modules/@capacitor-community/admob/dist/esm || { echo "AdMob event $ev not found in plugin"; exit 1; }
done

# Icons and splash (Imaginary Works purple)
npx capacitor-assets generate --android --iconBackgroundColor "#FF6B6B" --splashBackgroundColor "#3B2C85" --splashBackgroundColorDark "#3B2C85"

npx cap sync android
chmod +x android/gradlew
