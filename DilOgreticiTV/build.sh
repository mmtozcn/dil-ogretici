#!/bin/bash
# Android Studio olmadan derler: ./build.sh  -> build/DilOgreticiTV.apk
set -e
cd "$(dirname "$0")"
export JAVA_HOME=${JAVA_HOME:-/opt/homebrew/opt/openjdk@17}
SDK=${ANDROID_HOME:-$HOME/Library/Android/sdk}
BT=$SDK/build-tools/34.0.0
JAR=$SDK/platforms/android-34/android.jar
rm -rf build && mkdir -p build/classes build/dex
$BT/aapt2 compile --dir res -o build/res.zip
$BT/aapt2 link -I $JAR --manifest AndroidManifest.xml -A assets -o build/unsigned.apk build/res.zip --java build/gen
$JAVA_HOME/bin/javac -source 11 -target 11 -classpath $JAR -d build/classes $(find src build/gen -name '*.java')
$BT/d8 --min-api 29 --lib $JAR --output build/dex $(find build/classes -name '*.class')
cp build/unsigned.apk build/aligned-src.apk
(cd build/dex && zip -q ../aligned-src.apk classes.dex)
$BT/zipalign -f 4 build/aligned-src.apk build/aligned.apk
KS=$HOME/.android/debug.keystore
[ -f $KS ] || $JAVA_HOME/bin/keytool -genkeypair -keystore $KS -storepass android -alias androiddebugkey -keypass android -keyalg RSA -validity 10000 -dname "CN=Android Debug,O=Android,C=US"
$BT/apksigner sign --ks $KS --ks-pass pass:android --out build/DilOgreticiTV.apk build/aligned.apk
echo "OK: build/DilOgreticiTV.apk"
