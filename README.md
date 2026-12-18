# Rush City, by Imaginary Works

A bus station rush manager game for Android.

- App name: Rush City
- Package: com.imaginaryworks.rushcity
- The game is one file: `www/index.html`
- Privacy policy: [PRIVACY.md](PRIVACY.md)

## Test builds (APK)

Every push to `main` builds a test APK under **Releases**.

1. Open this repository's **Releases** page.
2. Download the newest `Rush-City-test.apk`.
3. Allow installs from your browser if asked, then Install.

## Play Store builds (AAB)

**Actions > Build Play Store release (AAB) > Run workflow**, enter the version name (for example `1.0.0`). The signed `.aab` appears under the run's **Artifacts**; upload it in Play Console.

The workflow needs these repository secrets (Settings > Secrets and variables > Actions):

| Secret | What it is |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | The upload keystore file, base64 encoded |
| `ANDROID_KEYSTORE_PASSWORD` | Password of the keystore and key |
| `ANDROID_KEY_ALIAS` | Key alias, `upload` |

Keep a copy of the keystore and password somewhere safe. With Play App Signing, a lost upload key can be reset in Play Console, but it takes time.

## Ads

Ads use Google AdMob through `@capacitor-community/admob`.

- AdMob app ID: `ca-app-pub-8492279813789325~5752832500` (release build). Test APKs use Google's test app ID.
- Ad units (in `www/index.html`, `ADS`): rewarded `ca-app-pub-8492279813789325/7589492504`, interstitial `ca-app-pub-8492279813789325/3173257857`.
- Test APKs show Google test ads (`test:true`). The Play release build switches to real ads automatically (`test:false`).

## Before each Play release

- `const TEST=false;` in `www/index.html` (the release build checks this).
