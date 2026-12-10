# Lite Social

A stripped-down way to use social media. Lite Social opens a platform's real
mobile website inside a controlled in-app browser and removes the addictive
parts (Reels, the algorithmic feed, Explore, suggestions, endless scroll), while
keeping the useful ones: DMs, profiles, notifications, search, and posting.

Instagram runs in that filtered browser. YouTube is different: Google blocks signing in inside embedded
browsers, so Lite Social has its own small YouTube client instead (no account, no ads, no Shorts, only your
subscriptions, background play and downloads). The browser design makes adding Facebook (Reels), TikTok and
others mostly a configuration change.

## Install on your Android phone

1. On the phone, open the latest release: https://github.com/jarod85/SocialLiteClone/releases/latest and tap
   `LiteSocial-<version>.apk` to download it.
2. Open the download and tap **Install**. Allow "Install unknown apps" for your browser or My Files when asked.
3. Samsung: if installation is refused, turn off **Settings → Security and privacy → Auto Blocker** while you
   install, then turn it back on. Google Play Protect may ask you to scan the app; that's normal for apps not
   from the Play Store.
4. Open Lite Social, tap Instagram and log in on Instagram's own login page.

From then on, updates arrive in the app (see [Updating the app](#updating-the-app)); no cable or computer needed.

Versions up to 1.3.0 were signed with a different key: if one of those is installed, uninstall it first (Android
refuses to install over it). You'll need to log in to Instagram again and re-add YouTube channels once.

With a USB cable you can also run `adb install -r release\LiteSocial-<version>.apk`.

## Install on your iPhone

There's no App Store version. Either install the release with SideStore (no Mac needed), or build it on a Mac and
install it over a cable. Both work with a free Apple ID and need iOS 16.4 or later.

### With SideStore

[SideStore](https://sidestore.io) installs the IPA from the GitHub release and signs it with your own Apple ID. A
computer (Windows, Mac or Linux) is needed once, to put SideStore on the iPhone. SideStore's own guide:
https://docs.sidestore.io/docs/installation/install

1. On the computer, install **iloader** from https://iloader.app (on Windows, install iTunes first). Connect the
   iPhone with a cable, unlock it and tap **Trust**.
2. In iloader, sign in with your Apple ID, select the iPhone and choose **Install SideStore (Stable)**.
3. On the iPhone: **Settings → General → VPN & Device Management** → your Apple ID → **Trust** (on iOS 18: **Allow &
   Restart**). Then **Settings → Privacy & Security → Developer Mode** → on, and restart when asked.
4. Install **LocalDevVPN** from the App Store, open it and tap **Connect** (allow the VPN configuration). SideStore
   needs it connected whenever it installs or refreshes an app.
5. Open SideStore, sign in with the same Apple ID, go to **My Apps** and tap the **7 DAYS** counter next to SideStore
   (accept if it offers to refresh or make a new certificate).
6. In Safari, open https://github.com/jarod85/SocialLiteClone/releases/latest and download `LiteSocial-<version>.ipa`.
   In SideStore → **My Apps** → **+**, pick it from Downloads.
7. Open Lite Social, tap Instagram and log in on Instagram's own login page.

With a free Apple ID, apps stay signed for **7 days**. SideStore refreshes them on the phone (Wi-Fi, LocalDevVPN
connected); you can also tap the counter in **My Apps**. A free Apple ID allows 3 sideloaded apps at a time,
SideStore included. There are no in-app updates on the iPhone: download the new IPA from the latest release and
install it the same way (step 6), over the installed one.

### Built on a Mac over a cable

1. On the Mac, install **Xcode** from the App Store, open it once and let it install the iOS platform. Install
   CocoaPods (`brew install cocoapods`), clone this repository and run `npm install` in it.
2. Xcode → **Settings → Accounts** → **+** → Apple ID, and sign in.
3. Connect the iPhone with a cable, unlock it and tap **Trust** for the Mac.
4. On the iPhone: **Settings → Privacy & Security → Developer Mode** → on, and restart when asked. (The switch shows
   up once the iPhone has been connected to a Mac with Xcode.)
5. In the repository: `npx expo run:ios --device --configuration Release` and pick your iPhone. The first build takes
   several minutes. If it stops because signing needs a team, open `ios/LiteSocial.xcworkspace` in Xcode, select the
   LiteSocial target → **Signing & Capabilities** → Team: your Apple ID, and run the command again.
6. On the iPhone: **Settings → General → VPN & Device Management** → your Apple ID → **Trust**. Open Lite Social, tap
   Instagram and log in on Instagram's own login page.

With a free Apple ID the app stops opening after **7 days**: connect the iPhone and run step 5 again (logins,
settings and YouTube channels stay). A paid Apple Developer account makes that a year. The iPhone gets no in-app
updates: `git pull` and run step 5 again.

## What it does

| Setting (Instagram) | Default | What it does |
| --- | --- | --- |
| Block Reels | On | Removes the Reels tab, collapses Reels/videos in the feed and on profiles, blocks opening any Reel |
| Watch shared reels | On | With Block Reels on, a single reel sent to you in a DM, on a profile or in a post still opens and plays. The Reels tab and its swipe-for-more viewer stay blocked |
| Reels from people you follow | On | With Block Reels on, reels in the home feed from accounts you follow play in the feed. Suggested and sponsored reels stay collapsed |
| Full-screen reels | On | Tapping a reel you can watch (in the feed, on a post, or a reel link in a DM or on a profile) opens it full screen, like the Instagram app: tap to pause, hold to pause while you look, slide a finger up or down along the left side for 0.5× to 2× speed, drag the bottom bar to seek, swipe down or Back to close. The page underneath stays where it was |
| Pinch to zoom | On | Two fingers on a photo or video (in the feed, on a post, a profile or in a DM) zoom it up to 5×, like the Instagram app: it follows your fingers, one finger keeps moving it, and it springs back when you let go. Instagram's site otherwise can't be zoomed at all |
| Hide Explore | On | Search keeps working; the grid of recommended posts under it is hidden |
| Hide suggestions | On | Hides "Suggested for you" posts and the suggested-accounts carousel |
| Following feed | On | Opens Instagram's chronological feed of accounts you follow |
| Stop the feed | On, 30 posts | Ends the home feed with a "you're all caught up" card (10/20/30/50) |
| Stories at the top | On | Adds a Stories tray above the Following feed, which Instagram leaves out, laid out like Instagram's: "Your story" first (with + to add one), coloured rings for unwatched stories, green for Close Friends, grey for watched (does nothing while Hide Stories is on) |
| Hide Stories | Off | Blocks opening stories; hides the tray where it can be found |
| Daily time limit | Off | 15–120 min/day; then a break screen, with one "5 more minutes" per day |

**Calls.** Instagram's audio and video call buttons show at the top of a DM conversation. Instagram only
offers calls to browsers it doesn't take for a phone, so DM pages (`/direct/…`, `/call/…`) load with the same
browser identity minus its "Mobile" token, the way Chrome on a tablet sends it (on iPhone: Safari on a Mac, the way
Safari on an iPad sends it), and the page reloads once when you go in or out of DMs. A call opens in a full-screen
window (Back hangs up; on iPhone the ✕ at the top). The first call asks for camera and microphone access. Incoming
calls only ring while a DM page is open. This comes from a small patch to react-native-webview (`patches/`, applied
by `npm install`).

### Instagram notifications

Lite Social can't receive Instagram's push notifications: the site runs in a WebView, and Android's WebView has no
web push. So Lite Social checks Instagram itself, in the background, with the login from its in-app browser. It
calls the same web API instagram.com calls (its `PolarisDirectInboxQuery` GraphQL query for messages, with the older
`/api/v1/direct_v2/inbox/` as a second try, `/api/v1/direct_v2/get_badge_count/` for the unread count and
`/api/v1/news/inbox/` for activity), and needs no Instagram app.

1. Open Instagram in Lite Social and log in.
2. **Settings → Instagram notifications**: turn it on and allow notifications. "Check now" runs a check right away
   and shows what it found (or what went wrong, e.g. "Not logged in").
3. Tap **Allow background checks** (battery optimization off), or Android may hold the checks back for hours.

From then on, every conversation with new messages gets a notification in Android's chat style: who wrote
("Full Name (@username)") with their picture, and the text of their last few messages (photos, reels, voice messages
and the like are described); group chats show the group's name and each sender. Tapping it opens that conversation
in Lite Social. On the lock screen, Android's "hide content" setting still applies. Likes, comments, follows and mentions get their own notifications that open your
activity page. Once a conversation is read (anywhere), its notification disappears at the next check.

Limits: Android runs background work at most every **15 minutes** (choose 15/30/60), so alerts aren't instant, and
Doze can delay them further while the phone lies still. Muted chats and message requests don't alert. If the inbox
can't be read either way, the unread-messages count is the fallback ("3 unread messages"), and Settings says why
("Only the unread count is available. web inbox: …"). The code is a small native module in
`modules/instagram-alerts/` (an alarm plus a WorkManager job; the logic is in `InstagramChecker.kt`, the inbox
parsing in `DirectInbox.kt`). The GraphQL query is named by an id (`INBOX_DOC_ID`) that Instagram changes now and
then; when it goes stale, the older inbox is tried, and failing both, the unread count.

**On iPhone** the same checks run in TypeScript (`src/features/instagramAlerts/checker/`), and a small Swift module
in `modules/instagram-alerts/ios/` sends the requests with the in-app browser's Instagram login (its cookies only
ever go to www.instagram.com and never reach the JavaScript side). iOS decides when background checks run: at most
every 15 minutes, often less, and never after you swipe Lite Social away; "Check now" works any time. Notifications
have no sender picture, and there's no battery setting.

### YouTube

YouTube is a native screen, not the website: Google blocks signing in inside embedded browsers, so there is no
YouTube account in Lite Social. It's built on [NewPipe Extractor](https://github.com/TeamNewPipe/NewPipeExtractor)
(the library behind the NewPipe app), which reads YouTube directly from the phone.

| Feature | How |
| --- | --- |
| Only your subscriptions | The home screen is the newest uploads of channels you subscribe to *in Lite Social*. No home page, trending, related videos or autoplay (except through your own playlists). Search exists so you can find channels (and a specific video). |
| Subscriptions | Stored on the phone. Add them with Search → Subscribe, or import Google Takeout's `subscriptions.csv` (takeout.google.com → "YouTube and YouTube Music" → subscriptions) or a NewPipe export. |
| No Shorts | The feed uses each channel's *Videos* tab, which never contains Shorts. Shorts are also dropped from search, and a Shorts link shows "Shorts are hidden". |
| No ads | The player plays the video's own streams (DASH, up to 1080p H.264). Ads are never requested. |
| Watch history | Every video you open, newest first (Today, Yesterday, This week, Earlier), with how far you got: a red bar on its thumbnail in every list, and the video continues where you stopped. The clock button on the Subscriptions screen, or Settings → YouTube → Watch history. Press and hold to remove one; the bin clears it all. Stored on the phone only (last 500 videos). |
| Zoom | Pinch the video to zoom in (up to 5×), in the normal view and full screen; drag to look around. Pinch back or tap the "2.0× · Reset" chip to see all of it. The controls and captions keep their size. |
| Player options | Buttons on the video (top right, shown while paused or after a touch) and in the row under it: **Captions** (every caption track the video has, e.g. Chinese (Simplified), English (auto-generated); the language is turned on again in the next videos that have it), **Quality** (Auto, or any resolution the video has, kept for the next videos; default in Settings), **Full screen** (sideways without system bars, with the same buttons; turning the phone upright or Back leaves it) and **Loop** (for the current video). YouTube's auto-translated captions aren't offered: YouTube refuses them to apps like this one. |
| Playlists | Your own, stored on the phone (not YouTube's: there's no account). Save a video with the playlist button next to it in any list (or hold the video), or **Save to playlist** under the player. A playlist plays its videos in order: **Autoplay** starts the next one when one ends, **Loop playlist** goes from the last back to the first, both kept for every playlist. Previous / Next under the video and Next in the mini player; reorder, remove, rename and delete on the playlist's screen. |
| Background and screen-off play | One shared player keeps playing when you leave the video, the app or turn the screen off, with lock-screen and notification controls. A mini player shows while you browse. |
| Download MP4 | Best H.264 video up to your chosen quality plus AAC audio, joined on the phone (MediaMuxer), saved to **Movies/Lite Social**. If the video has captions, you pick a language (or none) first; the last choice is offered next time. They go into the MP4 as a subtitle track (3GPP timed text, what ffmpeg calls mov_text) and next to it as an `.srt` with the same name, which Samsung's video player and most others pick up. |
| Download MP3 | AAC audio decoded and encoded to MP3 on the phone (pure-Java LAME), tagged with title, channel and cover art, and saved into your **Musicolet music folder**. You pick that folder once (Android's folder picker, it starts in Music) and choose or create the subfolder for every song. |
| YouTube links | Tapping a YouTube link in another app offers "Open with Lite Social". |

Downloads run in a foreground service (progress notification), so they finish with the app closed. Musicolet scans
its folders itself: if a new song doesn't show up, pull down in Musicolet's folder view or use its rescan option.

**On iPhone** YouTube is read by Lite Social's own client for the same YouTube endpoints
(`src/features/youtube/innertube/`) instead of NewPipe Extractor, which only runs on Android. The differences:

- The player plays YouTube's HLS stream (up to 1080p) and draws the captions over the video itself.
- Downloads are **MP4** and **M4A** (the audio as YouTube sends it, instead of MP3: no conversion and no Musicolet
  folder). They're saved in the Files app under **On My iPhone → Lite Social → Downloads**; an MP4's captions go
  only into the `.srt` next to it.
- Downloads run while Lite Social is open and for the short time iOS allows after you leave it. One that's cut off
  shows "Interrupted. Start it again."
- Full screen has no brightness and volume swipes.

Also: "Open in app" banners are hidden, links that try to switch to the Instagram
app are ignored, links to other sites open in your normal browser, videos don't
autoplay, and the flag button in the toolbar records a **leak report** when
something slips through.

## How blocking works

Each layer alone is brittle, so there are three:

```
           ┌───────────────────────── app (React Native) ─────────────────────────┐
           │ Layer 1: onShouldStartLoadWithRequest → core/navigationPolicy        │
           │   full page loads: block /reels/, /reel/…, deny instagram://, …      │
           └──────────────────────────────────┬───────────────────────────────────┘
                                              │ injects (before + after load)
           ┌──────────────────────────────────▼─────── page (WebView) ────────────┐
           │ Layer 2: stylesheet from core/cssBuilder                             │
           │   a[href^="/reels/"], article:has(video) … {display:none}            │
           │ Layer 3: src/injected/engine.ts                                      │
           │   MutationObserver (debounced, no polling): "Suggested for you",     │
           │   feed limit · history.pushState/replaceState/popstate +             │
           │   Navigation API: in-page route changes to Reels                     │
           └──────────────────────────────────────────────────────────────────────┘
```

- **Layer 1** sees real page loads. It can't see single-page-app navigation (tapping the Reels tab only calls
  `history.pushState`).
- **Layer 2** hides things by CSS before the page paints. Selectors match **where links point**
  (`a[href*="/reel/"]`) and **structure** (`article:has(video)`), never Instagram's generated class names,
  which change constantly.
- **Layer 3** catches what CSS can't express (text such as "Suggested for you", counting feed posts) and
  intercepts in-page navigation. It also pauses any video that starts playing inside something it hid.

The route matcher (`src/core/routeMatcher.ts`) is shared: the same code runs in the app and, bundled by
esbuild, in the page, so both layers always agree.

Everything **fails open**: a broken selector drops only that one CSS rule, every engine step is wrapped in
try/catch, login, 2FA and DMs are on a `neverBlock` list no rule can override, and a redirect-loop guard gives
up rather than reloading forever.

## Privacy

- No fake login: you sign in on the real site inside the WebView.
- The app never reads, stores or transmits credentials, messages or page content. The session lives in the
  WebView's own cookie store (Instagram notifications below are the one exception).
- The injected script reads the page only to decide what to hide. All it sends back to the app is "blocked
  rule X on path Y" (path only, no query), for leak reports, how many elements each rule matched, and for a reel
  you tap (Full-screen reels), what the player shows: the video and cover addresses on Instagram's CDN, the
  account's name and picture, and the caption. The app plays only videos from Instagram's CDN.
- Besides the platforms, the app itself only downloads the public rules file and checks GitHub for app updates.
  Neither request carries account or browsing data. No analytics.
- Stored on the phone: settings, today's total minutes, leak reports, YouTube subscriptions, playlists, feed cache
  and watch history.
- Instagram notifications (off by default) are the one place the app reads the in-app browser's cookies: the
  background check sends your Instagram login cookies to instagram.com (and only there) to ask for new messages and
  activity, as the site itself would. Sender names, previews and activity texts go straight into notifications.
  Nothing is stored or sent anywhere else.
- Camera and microphone are used only for Instagram calls, and only after you allow them when the first call
  starts.
- YouTube needs no account. Searches, channels, feeds and videos are requested from YouTube directly by the phone;
  the subscription list, cached feed and downloads stay on the phone.

## Project structure

```
src/
  app/                 Expo Router screens: picker, browse/[platformId], youtube/*, settings, leaks, privacy
  platforms/           Code-side platform configs (instagram.ts), registry, toggle defaults
  core/                Pure logic shared by app and page: URLs, route matcher, navigation policy, CSS builder, types
  injected/            In-page engine (engine.ts) and its generated bundle (generated/engineSource.ts)
  rules/               Rules validation (schema.ts) and loading/updating (rulesStore.ts)
  webview/             PlatformWebView (all three layers), toolbar, overlays, UA handling, page bridge
  features/timeLimit/  Daily limit tracking and the break screen
  features/instagramAlerts/ JS side of Instagram notifications (status, settings)
  features/youtube/    YouTube client: native bridge, stores, player, downloads, components
  state/               Persisted stores: settings, usage, leak reports
  ui/                  Theme and shared components
modules/instagram-alerts/ Native Android module: background Instagram check (WorkManager) and its notifications
modules/youtube/       Native Android module: NewPipe Extractor, DASH playback manifests, downloads, MP3 encoding
modules/app-updater/   Native Android module: downloads, verifies and installs app updates
rules/rules.json       Blocking rules: bundled with the app AND fetched remotely
scripts/               build-engine.js (bundles the injected script), build-android.ps1 / .sh (builds the APK
                       on Windows / macOS), build-ios.sh (builds the unsigned IPA on a Mac), publish-release.ps1
                       / .sh (publishes them as an update)
tests/                 Jest tests (route matching, navigation policy, CSS, rules validation, engine in jsdom)
docs/TESTING_CHECKLIST.md
```

## Development

Requirements: Node.js 22+. For quick iteration you can use Expo Go:

```sh
npm install
npx expo start          # scan the QR code with Expo Go (use --tunnel on restrictive Wi-Fi)
```

Checks:

```sh
npm run check           # typecheck + lint + tests
npm run build:engine    # after changing src/injected/ or src/core/ (a test fails if you forget)
```

## Building the APK

On Windows, without Android Studio:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\build-android.ps1
```

The build pulls NewPipe Extractor from JitPack and sets `minSdkVersion` 33 (Android 13+) for it. Needs Node.js on PATH, JDK 17 (`JAVA_HOME`, or a `jdk-17*` folder in `%LOCALAPPDATA%\Programs`) and the Android SDK
(`ANDROID_HOME`, or `%LOCALAPPDATA%\Android\Sdk`) with platform 36, build-tools 36.0.0, NDK 27.1.12297006 and
CMake 3.22.1. React Native's native build breaks on paths with spaces and on Windows' 260-character path limit,
so the script mirrors the source into a short folder (`%USERPROFILE%\lsb`) and builds there, and
`plugins/withCMakeObjectPathMax.js` makes CMake shorten its deepest object-file paths. The first build takes
20–40 minutes; later ones are much faster. It builds for arm64 phones only (pass `-Architectures "arm64-v8a,x86_64"` for emulators) and
writes `release\LiteSocial-<version>.apk`, signed with your private release key (below). Bump
`version`/`android.versionCode` in `app.json` for each release.

On macOS (or Linux), also without Android Studio:

```sh
scripts/build-android.sh
```

It does the same as the Windows script (mirrors the source into `~/lsb`, Expo prebuild, Gradle release build,
`release/LiteSocial-<version>.apk`) and takes `--architectures`, `--build-dir`, `--signing` and `--debug-signing`.
It finds JDK 17 with `/usr/libexec/java_home -v 17` (or `JAVA_HOME`) and the SDK at `~/Library/Android/sdk` (or
`ANDROID_HOME`). To set those up on a Mac with Apple silicon, once:

1. JDK 17: download Temurin 17 for macOS aarch64 (`.tar.gz`) from adoptium.net and unpack it into
   `~/Library/Java/JavaVirtualMachines/` (rename the folder to `temurin-17.jdk`).
2. Android SDK: download the "Command line tools only" zip for Mac from developer.android.com/studio and unpack it
   so that `~/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager` exists.
3. Install the packages the build needs (about 2.5 GB). Installing them accepts Google's Android SDK License
   Agreement (developer.android.com/studio/terms):

```sh
export JAVA_HOME=$(/usr/libexec/java_home -v 17)
~/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager "platform-tools" "platforms;android-36" "build-tools;36.0.0" "ndk;27.1.12297006" "cmake;3.22.1"
```

### Signing key

Release builds are signed with your own key, not Expo's public debug key (anyone could sign an APK with that one
and your phone would accept it as an update). `plugins/withReleaseSigning.js` reads the key from the properties
file in `LITESOCIAL_SIGNING`; the build script points it at `%USERPROFILE%\.litesocial\signing.properties`
(`storeFile`, `storePassword`, `keyAlias`, `keyPassword`), next to `release.keystore`. Neither is in the repository.
On macOS the build script uses `~/.litesocial/signing.properties`.

**Building on a second computer:** copy the whole `.litesocial` folder from the first one (e.g. from
`%USERPROFILE%\.litesocial\` on Windows to `~/.litesocial/` on a Mac) instead of making a new key, or phones won't take
the update. If `storeFile` still names the old computer's path, the keystore of that name next to
`signing.properties` is used. On a Mac, `chmod 700 ~/.litesocial` so only you can read it.

**Back up `%USERPROFILE%\.litesocial\`.** Android only installs an update signed with the same key. Lose it and
the next version can only be installed after uninstalling (losing logins and settings).

To create a key on a new computer (once):

```powershell
$d = "$env:USERPROFILE\.litesocial"; mkdir $d -Force
keytool -genkeypair -keystore $d\release.keystore -storetype PKCS12 -alias litesocial -keyalg RSA -keysize 4096 -validity 36500 -dname "CN=Lite Social, O=jarod85"
# then write $d\signing.properties with storeFile=..., storePassword=..., keyAlias=litesocial, keyPassword=<same>
```

The build refuses to run without the key; `-DebugSigning` builds with the debug key instead (for testing only: it
won't install over a release-signed app).

## Updating the app

New versions go out as GitHub Releases, and the app installs them itself:

1. Make the change, bump `version` and `android.versionCode` in `app.json`, commit and `git push`.
2. `powershell -ExecutionPolicy Bypass -File scripts\build-android.ps1` (macOS: `scripts/build-android.sh`)
3. `powershell -ExecutionPolicy Bypass -File scripts\publish-release.ps1 -Notes "What changed"`
   (macOS: `scripts/publish-release.sh --notes "What changed"`)

For iPhones, also build the IPA on a Mac with `scripts/build-ios.sh` (Xcode, CocoaPods, `npm install` done) before
step 3: it writes an unsigned `release/LiteSocial-<version>.ipa`, and `publish-release.sh` uploads it next to the APK.
If the release was published without it (e.g. from Windows), build it and run `scripts/publish-release.sh` again to
add it. SideStore signs it on each iPhone, so no Apple Developer account is needed.

On the phone, Lite Social checks GitHub a few times a day (and from **Settings → App updates → Check for updates**).
When there's a newer version, the start screen shows "Lite Social X is available" → **Install update**: it downloads
the APK, checks it's a newer Lite Social signed with the same key, and opens Android's installer. The first time,
Android asks to allow Lite Social to install apps. Logins, settings and YouTube channels stay.

`publish-release.ps1` (and `.sh`) uses `GITHUB_TOKEN` if set, otherwise the GitHub login Git already has for this
repository (on a Mac, the one in the keychain).
The update check reads `https://api.github.com/repos/jarod85/SocialLiteClone/releases/latest` (override with
`EXPO_PUBLIC_RELEASES_URL`); it needs the repository to be public. When that API refuses (it allows 60 calls an hour
per network), the app reads the version from where `github.com/<repo>/releases/latest` redirects instead, so the
APK must keep the name `LiteSocial-<version>.apk` that `publish-release.ps1` gives it. The code is in `modules/app-updater/` and
`src/features/updates/`.

## Updating the blocking rules (no app update needed)

When Instagram changes its markup and something leaks through:

1. Find what broke. In the app, tap the **flag** on the leaking page, then open Settings → Leak reports. A rule
   showing **0** matches is the broken one. To look at the live page, turn on Settings → Advanced → "Allow page
   inspection", connect the phone over USB and open `chrome://inspect` in desktop Chrome.
2. Edit `rules/rules.json`. Prefer link targets (`a[href*="/reel/"]`), ARIA roles and `:has()` structure over
   class names. Each rule's `note` explains its choice.
3. Increase `revision` (the app only takes rules with a higher revision than it has) and update `updated`.
4. Run `npm test` (it validates the file), then commit and push to `main`.

Apps fetch the file on every launch (and via Settings → "Check for rule updates") from
`https://raw.githubusercontent.com/jarod85/SocialLiteClone/main/rules/rules.json`, which only works if the
repository is public. Point `EXPO_PUBLIC_RULES_URL` at any other HTTPS host when building to change it. A
download that fails or doesn't validate changes nothing; the bundled copy is always the fallback.

**Rules are data only.** They contain path patterns, CSS selectors and short texts, never JavaScript or CSS
declarations. The app writes every declaration itself and rejects selectors containing `{ } ; @ \ <`, comments
or `url(`, so a compromised rules URL can at worst hide the wrong things. It can't run code in your logged-in
session or leak page data. Rules can't change which sites load or the `neverBlock` list either; those live in
code.

Rule types (see `src/core/types.ts`):

| Key | Layer | Example |
| --- | --- | --- |
| `routes` | 1 and 3 | `{"id":"reels-pages","toggle":"blockReels","action":"block","paths":["/reels/**","/reel/**"]}` |
| `hide` | 2 | `{"id":"reel-links","toggle":"blockReels","selectors":["a[href*=\"/reel/\"]"]}`; `mode:"collapse"` leaves a labelled bar; `paths` scopes it |
| `textHide` | 3 | `{"match":["Suggested for you"],"containers":["article"]}`: hides the closest container |
| `feedLimit` | 3 | `{"itemSelector":"article","paths":["/"]}` |

Path globs: `*` is one segment, `**` any number. Case and trailing slashes are ignored.

Any rule can have `toggle` (on only when that setting is on) and `unless` (off when that setting is on), e.g.
`"toggle":"blockReels","unless":"allowSharedReels"`. Apps older than engine v2 ignore `unless`, which only makes
them stricter.

## Adding a platform

For a site that only needs the existing rule types (true for YouTube, Facebook, TikTok):

1. Create `src/platforms/<id>.ts` with a `PlatformConfig`: `baseUrl` (the mobile site), `siteHosts`,
   `allowedHosts` (site and login hosts), `neverBlock` (login, 2FA and messaging paths) and its `toggles`.
2. Add it to `src/platforms/registry.ts`.
3. Add a `"<id>"` section to `rules/rules.json` with its routes, selectors and texts, and bump `revision`.
4. `npm test` checks that every toggle a rule references exists. Add a few cases to
   `tests/navigationPolicy.test.ts` for the new URLs.

Example YouTube rules sketch: `routes: [{"id":"shorts","toggle":"blockShorts","action":"block","paths":["/shorts/**"]}]`,
`hide: [{"selectors":["a[href^=\"/shorts\"]","ytm-reel-shelf-renderer"]}]`.

You only need engine code when a site needs a new kind of rule. In that case, bump `ENGINE_VERSION` in
`src/core/types.ts` and set `minEngineVersion` in rules that use it.

## Known limitations

Said plainly, so nothing is oversold:

- **Selectors need tuning on a real device.** The initial Instagram selectors were written from Instagram's URL
  structure and known markup patterns without inspecting a live, logged-in session. Expect one round of fixes
  via leak reports and `rules.json`. The URL-based blocking (`/reels/`, `/reel/…`) is the most reliable part.
- **Text matching is English-only.** "Suggested for you" is found by its text. Add translations to `match`
  if your Instagram is in another language.
- **Reels shared in DMs** (with "Watch shared reels" off): opening them is blocked and links to them are hidden,
  but a preview card in a different format could still show. Its video can't autoplay.
- **Watch shared reels** allows `/reel/<id>` pages. A reel page can link to other single reels, and those open
  too (one tap each); swiping into the endless viewer (`/reels/…`) stays blocked. A shared link in the plural
  `/reels/<id>` form is treated as the viewer and blocked.
- **Reels opened through `/p/` links** look like normal posts by URL; the in-page video check catches them,
  routing doesn't.
- **Hide Stories** reliably blocks *opening* stories. Hiding the tray is best-effort (it has no stable link).
- **Calls**: incoming calls ring only while a DM page is open, since the website gets no call notifications. If
  Instagram changes how its site decides who may call, the buttons disappear again. On iPhone, calls depend on
  Instagram also running them in Safari (WebKit), which its site decides.
- **Feed limit:** Instagram may keep loading posts in the background after the limit card (they stay hidden).
- **Following feed** relies on Instagram's `?variant=following`. If Instagram drops it, you get the normal feed.
- **Stories at the top** reads the tray from Instagram's own `/api/v1/feed/reels_tray/` (and your name and picture
  for "Your story" from `/api/v1/users/<id>/info/`), inside the page with its session (nothing reaches the app). If
  Instagram changes or refuses that request, the tray just doesn't show. Tapping a story opens Instagram's story
  viewer as a new page, so the feed reloads when you come back. "Your story" without a story opens Instagram's
  `/create/story/` page. The tray sits just above Instagram's feed list rather than inside it: Instagram only renders
  the posts near the screen and pads that list for the rest, so anything inside it moved with the posts and made
  the feed jump.
- **Full-screen reels** reads the tapped reel from Instagram's media API (`/api/v1/media/<id>/info/`, with
  `/p/<code>/?__a=1` as a second try) inside the page. If both fail, the tap does what it did before (the reel's
  page opens, or the video in the feed plays). It never opens the swipe-for-more Reels viewer, and with
  "Watch shared reels" off, reel links stay blocked as before.
- **Pinch to zoom** works in the page only: it lays a copy of the photo (the file the page already loaded), or a
  live drawing of the video's frames, over everything while your fingers are down, and hides the original under it.
  Nothing is fetched or sent to the app. Pictures smaller than 120 points (avatars) and hidden posts aren't zoomed,
  and the tap right after a pinch is ignored so it can't like the post by accident.
- **Reels from people you follow** tells them apart by text: a reel whose post shows a "Follow" button, "Sponsored"
  or a "Suggested" label stays collapsed. English only, like the suggestion filter.
- **Android timing:** on Android the script is injected when the page starts loading, which can race
  Instagram's own scripts. CSS is applied a moment later on a cold start, and the Navigation API hook
  covers navigation the history patch might miss.
- **Pull-to-refresh is iOS-only** (a `react-native-webview` limitation); Android has the toolbar reload button.
- **Instagram notifications are checked, not pushed.** Every 15 minutes at best. An alarm triggers the check, so it
  also runs while the phone lies unused (Doze), where WorkManager jobs don't run; there it can only reach Instagram
  with Settings → "Allow background checks" (battery optimization off). Settings shows when a background check
  last ran and can send a test notification. They use Instagram's undocumented web API; if Instagram changes it,
  Settings → "Check now" shows the error and the app needs an update. The messages query's id (`INBOX_DOC_ID` in
  `DirectInbox.kt`) is the part most likely to go stale; then the older inbox endpoint and finally the unread
  count take over.
- **YouTube depends on NewPipe Extractor keeping up with YouTube.** When YouTube changes something, playback or
  downloads can stop until the library (and this app) is updated: bump the version in
  `modules/youtube/android/build.gradle` and rebuild. It's pinned to a dev-branch commit (see the comment there)
  until a release drops the Android client that YouTube bot-checks.
- **YouTube can block a network** with "confirm you're not a bot" (often a shared Wi-Fi; mobile data usually
  works). The app retries once, then offers **Play in YouTube's player**: YouTube's own embedded player in a
  WebView, which passes the checks a real browser passes. It can show ads and doesn't download or play in the
  background. Once chosen, blocked videos open in it until the app restarts.
  There's no account: no likes, comments or members-only videos, and the watch history is Lite Social's own (it doesn't
  sync with YouTube's). Age-restricted videos don't play.
- **YouTube on iPhone** uses the client constants in `src/features/youtube/innertube/clients.ts` (taken from NewPipe
  Extractor). When YouTube changes or blocks that client, update them from NewPipe Extractor's current ones.
- **iPhone installs** last 7 days with a free Apple ID (SideStore refreshes them on the phone) and get no in-app
  updates (see [Install on your iPhone](#install-on-your-iphone)).
- **MP3 conversion takes a moment.** It runs on the phone's CPU (a 4-minute song takes roughly 10–30 seconds).
- **It's not a device-level blocker.** The Instagram and YouTube apps and websites still work outside Lite Social. Blocking
  those needs Screen Time (iOS) or Accessibility/VPN (Android) APIs, a separate project.
- **Platform risk:** Instagram can detect embedded browsers and could degrade the site or block login, and
  app stores may reject apps that modify third-party sites (Apple 5.2.2/4.2). This build is for personal use.

## Licenses

NewPipe Extractor is GPL-3.0 and jump3r (the LAME MP3 encoder in Java) is LGPL. That's fine for building this app
for yourself; handing the APK to others means following those licenses.
