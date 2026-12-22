#!/usr/bin/env bash
# Creates a permanent signing key the first time, reuses it afterwards, and
# applies it to the Android build so every new APK installs over the old one.
set -e
mkdir -p signing
if [ ! -f signing/release.jks ]; then
  PW=$(openssl rand -hex 12)
  keytool -genkeypair -keystore signing/release.jks -alias eeshani \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$PW" -keypass "$PW" -dname "CN=Eeshani Dental, O=Eeshani, C=IN"
  echo "$PW" > signing/password.txt
  echo new > /tmp/new-signing-key
fi
PW=$(cat signing/password.txt)
python3 - "$PW" <<'PY'
import sys
pw = sys.argv[1]
f = 'android/app/build.gradle'
s = open(f).read()
if 'signingConfigs' not in s:
    blk = '''android {
    signingConfigs {
        debug {
            storeFile file("../../signing/release.jks")
            storePassword "%s"
            keyAlias "eeshani"
            keyPassword "%s"
        }
    }''' % (pw, pw)
    s = s.replace('android {', blk, 1)
    open(f, 'w').write(s)
PY
# stop Android auto-backup from copying app data outside the app's own Backup button
sed -i 's/android:allowBackup="true"/android:allowBackup="false"/' android/app/src/main/AndroidManifest.xml
