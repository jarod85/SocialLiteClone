#!/usr/bin/env bash
#
# Builds an unsigned Lite Social IPA on a Mac, for iPhones that install it with
# SideStore (see README, "Install on your iPhone"). SideStore signs the app with
# the tester's own Apple ID, so no Apple Developer account or certificate is needed here.
#
#   1. Updates the native ios/ project from app.json (Expo prebuild; keeps Pods and
#      the signing team Xcode set for cable installs).
#   2. Builds a Release archive without code signing.
#   3. Packs it as release/LiteSocial-<version>.ipa, which scripts/publish-release.sh
#      uploads next to the APK.
#
# Needs Xcode (with the iOS platform), CocoaPods and Node.js, and `npm install` run once.
#
# Usage: scripts/build-ios.sh

set -euo pipefail

case "${1:-}" in
  '') ;;
  -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
  *) echo "Unknown option: $1 (see --help)" >&2; exit 2 ;;
esac

fail() { printf '\033[31m%s\033[0m\n' "$*" >&2; exit 1; }
step() { printf '\033[36m%s\033[0m\n' "$*"; }

[[ "$(uname)" == Darwin ]] || fail 'iPhone builds need a Mac with Xcode.'
command -v xcodebuild >/dev/null || fail 'Xcode not found. Install it from the App Store and open it once.'
command -v pod >/dev/null || fail 'CocoaPods not found: brew install cocoapods'
command -v node >/dev/null || fail 'Node.js not found on PATH.'

cd "$(dirname "${BASH_SOURCE[0]}")/.."
[[ -d node_modules ]] || fail 'Run npm install first.'
version="$(node -p "require('./app.json').expo.version")"
mkdir -p release
ipa="$PWD/release/LiteSocial-$version.ipa"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

step '1/3 Updating the native iOS project...'
# --no-clean: Expo's default recreates ios/, which loses Pods and the signing team set for cable installs.
CI=1 npx expo prebuild --platform ios --no-clean --no-install
# CocoaPods crashes without a UTF-8 locale (e.g. when run from an app rather than Terminal).
(cd ios && LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 pod install)

step '2/3 Building the Release archive (the first build takes several minutes)...'
xcodebuild archive -quiet \
  -workspace ios/LiteSocial.xcworkspace -scheme LiteSocial -configuration Release \
  -destination 'generic/platform=iOS' -archivePath "$work/LiteSocial.xcarchive" \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY=''

step '3/3 Packing the IPA...'
app="$work/LiteSocial.xcarchive/Products/Applications/LiteSocial.app"
# Fail loudly rather than hand out an app that can't start without a Metro server, or shows an old version.
[[ -f "$app/main.jsbundle" ]] || fail "The build has no JavaScript bundle ($app/main.jsbundle)."
built="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$app/Info.plist")"
[[ "$built" == "$version" ]] || fail "The build says version $built, app.json says $version."
mkdir "$work/Payload"
cp -R "$app" "$work/Payload/"
rm -f "$ipa" # zip adds to an existing archive instead of replacing it
(cd "$work" && zip -qry "$ipa" Payload)
printf '\033[32mDone: %s\033[0m\n' "$ipa"
