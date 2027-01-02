<a id="top"></a>

<p align="center">
  <a href="README.md"><img src="images/lang-ru.png" width="120" alt="Русский"></a>
  &nbsp;&nbsp;
  <a href="README.en.md"><img src="images/lang-en.png" width="120" alt="English"></a>
</p>

<p align="center">
  <img src="images/banner-en.png" width="100%" alt="Fixer TV">
</p>

<p align="center">Решала ТВ · an app for Android TV and TV boxes</p>

<p align="center">
  <a href="#donate"><img src="images/donate-en.png" width="580" alt="❤️ Support the project"></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android_TV-7.0%2B-3DDC84?logo=android&logoColor=white" alt="Android TV 7.0+">
  <img src="https://img.shields.io/badge/arm64--v8a_%7C_armeabi--v7a-555" alt="arm64-v8a | armeabi-v7a">
  <img src="https://img.shields.io/badge/ads-none-brightgreen" alt="no ads">
  <img src="https://img.shields.io/badge/price-free-blue" alt="free">
</p>

<p align="center">
  <a href="https://github.com/traf666/fixer-tv/releases/latest"><img src="https://img.shields.io/badge/Download-64--bit-4C8BF5?style=for-the-badge&logo=android&logoColor=white" alt="Download — 64-bit"></a>
  <a href="https://github.com/traf666/fixer-tv/releases/latest"><img src="https://img.shields.io/badge/Download-32--bit-4C8BF5?style=for-the-badge&logo=android&logoColor=white" alt="Download — 32-bit"></a>
  <a href="https://4pda.to/forum/index.php?showtopic=1127834"><img src="https://img.shields.io/badge/%F0%9F%92%AC_Discussion-on_4PDA-F57C00?style=for-the-badge" alt="Discussion on 4PDA"></a>
</p>

<p align="center">
  <a href="#why">Why</a> •
  <a href="#advantages">Advantages</a> •
  <a href="#features">Features</a> •
  <a href="#gallery">Screenshots</a> •
  <a href="#install">Installation</a> •
  <a href="#donate">Support</a>
</p>

> [!NOTE]
> Current release — **0.12.295** (Download buttons above). What changed in each version — on the [releases page](https://github.com/traf666/fixer-tv/releases).

<a id="why"></a>

## 🎯 Why this app

I made Fixer TV first of all for myself and my family. The goal is to gather as many free, publicly available video
sources in different quality as possible in one app. Then there is no need to hunt for movies across sites and browsers
and sit through their ads.

- **Free and without ads.** There are no ads in the app, and I do not plan to add any.
- **Donations are optional.** The big «Support the project» button is for those who can and want to help. It is a
  voluntary gift (by Russian or international bank card, PayPal, YooMoney, Lava.top or crypto), not a purchase: it unlocks nothing, and the app works the same without it.
- **I am not abandoning the app.** I fix bugs and release updates when time allows. I promise no deadlines or new features.

## 📺 About

| | |
|---|---|
| **Compatibility** | TVs and TV boxes with Android 7.0 or newer: Android TV, Google TV or plain Android |
| **Architecture** | `arm64-v8a` (64-bit) and `armeabi-v7a` (32-bit) |
| **APK size** | ~32 MB (compact build with a unified built-in player and lightweight embedded modules) |
| **Languages** | Russian and English |
| **Control** | remote, touch, mouse and air mouse |
| **Price** | free, no ads, every feature open to everyone |

<a id="advantages"></a>

## 🏆 Advantages

- 📌 **Remembers everything you watched — in any source.** Season, episode, the minute you stopped and «watched» marks are
  kept on the TV box and tied to the movie, not to a site: start in one source, continue in another or in a torrent — from
  the same moment. A source closed or went paid — your history stays. Backups and home-network sync between TV boxes are included.
- 🔔 **Tells you about new episodes by itself.** By default, the app tracks series from the selected «Bookmarks» folders
  (tracking «Continue watching» can be enabled separately). The check mode is configurable: «Periodically» (catches up on a missed check automatically),
  «Only on open», or «Manually only». A minimum quality threshold is available («Any», «720p+», «1080p+»). New episodes
  appear in «New episodes» (with an indicator dot in the sidebar menu) and in the «New episodes» row on the Android TV home screen; completed series whose last aired episode is older than 90 days are hidden automatically.
- **Completely free.** No ads, no subscriptions, no paid tiers — everything is open to everyone.
- **Switches sources and backup video servers by itself.** If a video does not start or stops midway, the app tries a backup
  video server and continues in the next source from the same moment. Nothing to pick by hand. Sources are tested on fresh
  films and episodes with real stream speed measurement — slow ones are tried after fast ones.
- **Torrents with no setup.** Lightweight built-in TorrServer MatriX.153 is bundled inside the app, updates together with it, starts automatically and shuts itself down after 10 minutes idle,
  freeing memory. By default the cache stays in RAM (like standard TorrServer); optionally you can keep a 5–30 minute video buffer on internal storage or on a USB drive (1–8 GB limit; disconnecting a USB drive never silently falls back to internal storage), deleted after watching.
  You can save up to two custom TorrServer addresses per profile, hand off playback to an external TorrServe MatriX app from any section, or open releases in any installed torrent client; if a custom server
  does not respond, the app falls back to the built-in one.
- **Control from your phone and browser.** A web panel and full-featured `/watch` browser viewing on the home network (Windows, macOS, Linux, Android, iPhone, iPad): watch with TV-synced appearance and filters, sign in to sites, adjust all settings with quick search, upload custom backgrounds, search from your phone, use the report wizard, view logs, manage backups and support links (YooMoney, Lava.top and local QR codes in the web panel and `/watch`) — opened via a QR code on the screen.
- 👨‍👩‍👧 **A profile for everyone in the family.** Each has its own watch history, bookmarks, new episodes, appearance and settings.
  A kids profile has an allowed age, a parent PIN and a daily time limit.
- **Protected updates with automatic backup.** Before installing an in-app update, the app automatically creates a backup.
  Every release is signed: the app verifies the digital signature and checksum and will not install a replaced file.

<a id="features"></a>

## ✨ Features

Tap an item to open its description with a screenshot and the path in the app.

- 🎬 [**Catalog**](#f-catalog) — 4 sections, 4 direct site new-release shelves, unified «Filter and order» on 11 screens (top «Apply» button, 3 modes for «Long press OK in filter»), Android TV channels («Main», «New episodes», «Continue watching»).
- 🔎 [**Search**](#f-search) — suggestions, «е/ё» equivalence, auto-selection when returning focus, fallback search across enabled sources, clear history, unified clipboard menu for air mouse and remote, voice input and typing from your phone via QR.
- 🎞️ [**Movie page**](#f-page) — description, TMDB, Kinopoisk and IMDb ratings, age rating, cast, franchise parts, tabbed reviews, trailer picker (Rutube and YouTube), bookmarks.
- 🔀 [**Several video sources**](#f-sources) — 17 online sources for movies, series and anime, backup video servers, real-stream self-check, custom server and voice-over filtering.
- 📂 [**Seasons, episodes and voice-overs**](#f-episodes) — episode lists filled in from sources, titles from HDrezka schedule, accurate multi-season matching, episode-count mismatch protection during auto-switch, voice-over shares.
- ▶️ [**Player**](#f-player) — unified built-in Media3 player with expanded FFmpeg (LGPL-2.1) for uncommon video, audio formats and containers (plus external players), speed 0.50× to 2.50× (0.05× step), 5.1 & stereo speech boost, AFR, seek thumbnails, playback clock, optional Up/Down volume control, long-OK without pausing, text scaling up to 150%, smart autoplay and intro skip.
- ⏯️ [**Continue watching, Bookmarks, New episodes**](#f-continue) — initial focus on the first card, resume where you stopped, dedicated «Folders» button and custom folders with long-OK exclusion, minimum quality and auto-hiding of old finished series (>90 days) in New episodes, home-network sync between TV boxes.
- ⬇️ [**Downloads**](#f-downloads) — download movies, episodes and seasons for offline viewing, own filter and cover ratings.
- 🧲 [**Torrents**](#f-torrents) — lightweight built-in TorrServer MatriX.153 (RAM cache by default, updated together with the app) with auto-shutdown, handoff to TorrServe MatriX or any torrent client, magnet link launching, updatable mirrors, fallback catalogs, optional search result storage and two-row filters.
- 🧒 [**Kids mode**](#f-kids) — age limit, parent PIN, kids profiles with time limits, hidden countries, content types and individual titles.
- 👥 [**Profiles**](#f-profiles) — for everyone in the family: own history, bookmarks, appearance, site sign-ins and settings.
- 🎨 [**Appearance**](#f-look) — 10 themes, 6 highlight colors, custom background image, «Fill / Outline», 4 text sizes (up to 150%), 2 or 3 full rows, country/age/quality badges, dimming watched posters, clock, 4 splash screens («New Year 2027» by default), quick settings search on TV.
- 📱 [**Web panel and `/watch` browser viewing**](#f-panel) — settings search, all settings, background upload, search, magnet link launching, reports, backups, support links and full browser viewing on any device on your home network.
- 💾 [**Backup and restore**](#f-backup) — manual and automatic backups (including before every update), «Merge / Replace» modes and automatic transfer on reinstall.
- 🔄 [**App update**](#f-update) — auto-check at startup, backup before installing, digital signature verification and «App cache» cleanup.

<a id="gallery"></a>

<p align="center">
  <a href="https://traf666.github.io/fixer-tv/gallery/?lang=en"><img src="https://img.shields.io/badge/%F0%9F%96%BC_All_screenshots-45_%C2%B7_swipe_through-F5B700?style=for-the-badge" alt="All screenshots — swipe through"></a>
</p>

## 📖 In detail

<a id="f-catalog"></a>
<details>
<summary><b>🎬 Catalog</b></summary>

Home is a grid of poster tiles. Sections are clearly separated: «Movies» (live-action), «Series», «Cartoons» (with a «Format» filter: «Feature films» and «Animated series»), and «Anime» (series and feature films). Home offers 4 direct site shelves: «Filmix New Releases», «HDrezka New Releases», «Hot new releases on HDrezka», and «Latest additions on HDrezka» (available even with the TMDB catalog enabled, for both guests and signed-in accounts); «Collections» labels whether each shelf comes from TMDB or HDrezka.

The left sidebar menu can overlay content or shift it to the right, and can auto-collapse after opening a section; the «New episodes» menu item displays an indicator dot when new episodes are waiting. The unified «Filter and order» dialog works across all 11 screens («Home», «Movies», «Series», «Cartoons», «Anime», «New episodes», «Continue watching», «Bookmarks», «Search», «Person», «Downloads»): collection, type (including «Show»), multiple countries at once, year range or checkboxes, genres (long OK excludes a genre), title language («All / Russian / Foreign»), rating source («Auto · TMDB · Kinopoisk · IMDb»), hiding unreleased titles, and a unified «Folder» row (short OK selects multiple folders, long OK excludes a folder, and general sections keep «Not in bookmarks»). More cards load automatically as you scroll, with a live status bar at the top featuring «Stop filtering» and «Load more». A quick «Apply» button at the top of «Filter and order» closes the panel in one press without scrolling down; «Long press OK in filter» offers three modes: «Exclude folders and genres» (default), «Always apply filter», and «Off» (the top «Apply» button stays available in every mode); long Right on a tile opens the filter right away. An air mouse never shifts focus on pointer hover, while click-and-drag scrolling works across lists, grids, Settings and player side panels with jitter-tolerant clicks preserved. Back-button behavior in root sections is configurable (exit immediately with double Back or open the left menu first), while holding Back on any nested screen outside the player jumps straight to the left menu.

In «Settings → Catalog Storage» you can enable an optional local cache of public catalog data in internal storage or on USB/SD with size and age limits. A «Search» button at the top of TV «Settings» finds items by name or keyword (including aliases such as `AFR`) with their full section path and jumps directly to the target row with focus and highlight (respecting kids mode and PIN protection). On Android TV 8+, the home screen supports «Main», «New episodes», an optional separate «Continue watching» row, and the system «Watch Next» row — posters show properly in third-party launchers and persist after a reboot, and launching an episode opens the player straight away without flashing lists.
**Where:** Home · menu — Left · «Filter and order» · Settings → Home and menu · Catalog Storage.

<img src="images/en/01-glavnaya.jpg" width="100%" alt="Home">
<p>
  <img src="images/en/01b-menyu.jpg" width="49%" alt="Menu">
  <img src="images/en/01c-filtr.jpg" width="49%" alt="Filter and order">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-search"></a>
<details>
<summary><b>🔎 Search</b></summary>

Suggestions as you type, «е/ё» equivalence for Russian queries, auto-selection when returning focus to a non-empty search box (typing immediately replaces the previous query while pressing Right places the cursor at the end without accidentally opening the clipboard menu), fallback search across enabled source sites (when a title is missing in TMDB), recent queries with a «Clear search history» button for the current profile and a hint that long-pressing OK removes an individual entry, its own «Filter and order», and two layouts to choose from in settings: «Search A» (result tiles below across the full width) or «Search B» (tiles on the right so the on-screen keyboard does not cover results). Across all text inputs in the app (Search, text dialogs, profiles, cards and voice-over filters), a floating clipboard bar («Select all / Copy / Cut / Paste / Clear») opens on air-mouse long-press (without dropping selection or the on-screen keyboard, suppressing the system floating toolbar and auto-closing on typing or screensaver, while mouse and air-mouse drag inside a field smoothly selects part of a word without accidentally opening the clipboard menu) and a unified text-actions dialog opens on remote long OK (password fields allow paste and clear only without the system menu, and PIN fields disable both clipboard actions and the system menu completely). Voice search (including Android TV 14 with a fallback system recognizer) jumps focus straight to the first found card, and pressing Up from the first row focuses the microphone without opening the on-screen keyboard; initial search focus can be configured (input field or microphone). «Type on phone» opens QR input with confirmation on the TV screen. You can also search from other apps and via Android TV global search — year and type are matched accurately.
**Where:** Menu → Search · Settings → Home and menu.

<img src="images/en/02-poisk.jpg" width="100%" alt="Search">

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-page"></a>
<details>
<summary><b>🎞️ Movie page</b></summary>

A large poster (classic layout by default or compact «Auto fit» in «Settings → Appearance») with priority loading for the main poster and visible covers, three title display modes in the header («App language only», «Both titles», «Original only»), description, TMDB age rating, TMDB, Kinopoisk (loaded from an exact HDrezka match when missing in TMDB) and IMDb ratings (order customizable via long OK), and for series a status line: airing or ended, how many episodes are out, and when the next one comes (without prematurely showing unreleased episodes lacking air dates). When the page is ready, remote focus always lands on the main «Watch» / «Continue» button, showing what will play: source, voice-over and quality (or the selected torrent track and subtitles).

Card buttons: download, «Where to watch» (sources and releases), «Search torrents», «Description», reviews (including HDrezka, Filmix and Seasonvar without sign-in, with source tabs when multiple sites respond and inline spoilers), bookmarks (highlighted with the accent color when saved), a trailer picker dialog on OK with 16:9 previews (Rutube in the built-in player and YouTube), and your TMDB rating. Card buttons and bottom rows can be customized and hidden in «Settings → Home and menu». An «Actors and directors» row with photos and roles (including Filmix cards) opens the Person page with a large portrait, initial focus on the biography (including TMDB biography enrichment with namesake verification when opened from HDrezka cards, plus a dedicated scrollable «Read full biography» dialog for 150% text scale) with age and life dates, a full grid of works (4 to 8 columns or «Same as Home»), «All / Movies / Series / Director» tabs, and «Refresh order» to apply newly loaded ratings. There is also a «Similar» row (its «All» grid matches Home columns) and an extended «Franchise parts» row (with Wikidata support) sorted by release date. When scrolled down, the first short Back press smoothly returns to the top header and focuses «Watch», while a second press closes the card. Long OK on a tile → «Select»: pick several titles at once to mark as watched, sort into bookmark folders, or hide.
**Where:** tile → OK.

<img src="images/en/03-kartochka.jpg" width="100%" alt="Movie page">
<p>
  <img src="images/en/03b-kartochka-seriala.jpg" width="49%" alt="Series page">
  <img src="images/en/09-akter.jpg" width="49%" alt="Actor">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-sources"></a>
<details>
<summary><b>🔀 Several video sources</b></summary>

Supports **17 online sources** for movies, series and anime: HDrezka, CVH, Filmix, Alloha, Vibix, Collaps, AniLibria, Gencit, AniBoom, AniDub, DreamCast, Kodik, AnimeVost, Amedia, HDVB, Seasonvar and Kinoteatr.kg (the list on a card depends on the title, region and profile settings). Sources are queried in parallel, and the «Sources» window shows quality and voice-over counts; long OK picks a specific quality for that launch, and settings let you choose whether online sources or torrents appear first. Alloha, AniLibria and HDrezka guest mirrors use backup video servers with fast auto-switching; if a video does not start or stops midway, the app continues in the next source from the same moment.

«Settings → Sources» offers real-stream self-checks (filters out empty responses and HTML placeholders, showing an intermediate yellow status when a stream could not be tested), source reordering via long OK, and convenient voice-over management: search by name, «All / Show / Hide / Favorites» filters, long OK on a voice-over («Mark as favorite» / «Hide voice-over»), and bulk «Enable all / Disable all» buttons with confirmation while preserving favorites.

- **HDrezka:** curated built-in mirror list (31 active mirrors), Anubis verification and mirror health tracking; a custom mirror works without signing in (and is selected right after adding). If a signed-in account hits a subscription page, «Continue watching» and «Bookmarks» are preserved and playback automatically tries working guest mirrors. (Guest playback depends on mirror availability and some voice-overs may require Premium.)
- **Filmix:** sign in with a 4-digit code and QR (on TV and from your phone) or username and password (with an explicit warning about HTTP transmission). Free signed-in accounts play up to 720p, PRO up to 1080p, PRO+ up to 4K (including HEVC and AC3 audio); temporary server failures no longer silently downgrade signed-in accounts to ad-supported 480p guest streams. Supports a per-profile «Custom mirror», a single «Channel for Filmix» setting («Auto / Direct internet / Backup channel» for site, sign-in, posters and video), and bookmark sync («Favorites» and «Watch later»). Filmix catalogs, filters, the Home new-releases shelf and direct title cards run over mobile API v2 (`filmixapp.cyou` with `fxapp.biz` as an automatic backup host while preserving device binding and custom mirrors, automatic fallback to the backup channel and region rotation on rate limits). Guest series playback filters out 56-minute promo stubs, and direct series cards load episode lists and the «Episodes» button in the background without short timeouts or reopening the card.
- **Seasonvar:** optional «Watch later» folder sync (off by default). If a Filmix, Seasonvar or HDrezka sign-in expires, a warning appears in «Services», «Where to watch» and the web panel.
- **Network:** «Settings → Network» separates the connection mode («Direct», «Auto», «Always via selected server») from the server («Fixer TV backup channel» or «My server» — link, manual entry, text/Base64/YAML subscription or SOCKS5, using local device DNS and automatic compatibility tuning). Server lists skip broken entries and fall back to the last working copy, and servers returning a 403 protection page for Filmix are filtered out. The lightweight built-in backup channel module is bundled inside the app and updates together with it without separate online downloads. «Routes and diagnostics» shows per-site routes and speed measurements.
**Where:** Movie page → Where to watch · Settings → Sources · Settings → Services · Settings → Network.

<img src="images/en/04-istochniki.jpg" width="100%" alt="Movie sources">
<p>
  <img src="images/en/04b-istochniki-seriala.jpg" width="49%" alt="Series sources">
  <img src="images/en/26-istochniki-nastrojki.jpg" width="49%" alt="Sources in settings">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-episodes"></a>
<details>
<summary><b>📂 Seasons, episodes and voice-overs</b></summary>

Seasons, episode order (oldest first, newest first, or by date), and how much is left to watch; incomplete TMDB episode lists are automatically supplemented with released episodes from sources, and episode titles are pulled from the HDrezka schedule. Multi-season series and anime with shifted numbering are matched accurately; for completed seasons, the app remembers the season episode count and prioritizes matching sources during auto-switch (prompting with a warning instead of silently switching to a source with a different episode count). Opening «Select episode» focuses the current episode right away, pressing Right from the season list jumps to the relevant episode, and the left column is widened for three-digit episode numbers (100–999) and long titles. Long OK on an episode opens its sources, «watched up to this episode», and download actions. Voice-overs show their share of episodes and latest released episode (percentages can be hidden in «Settings → Player → Sound & Subtitles»).
**Where:** Series page → Episodes · Sources → series source.

<p>
  <img src="images/en/07-serii.jpg" width="49%" alt="Episodes">
  <img src="images/en/07b-ozvuchki.jpg" width="49%" alt="Voice-overs">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-player"></a>
<details>
<summary><b>▶️ Player</b></summary>

A single unified built-in Media3 player powered by an expanded free FFmpeg build (LGPL-2.1) — plus an external player option separately for online sources and torrents: when launching video from a title card in an external player (online sources, site streams and torrents from a card — broadened discovery of installed external video players including Viy, Vimu, MX Player, external VLC, Nova, Just Player and others), the app passes the resume position, reads back the stop position and completion mark, and updates «Continue watching» (standalone torrents from «Downloads» remain excluded from «Continue watching»). Fast playback launch from already loaded card data and instant opening of «Source and voice-over» (long OK picks a specific quality). On the player panel: subtitles, **speed from 0.50× to 2.50× in 0.05× steps**, «Sound» button (live volume levelling, 5.1 and stereo speech boost, general boost up to +20 dB, or Dolby/DTS passthrough to a receiver or soundbar), zoom, **refresh rate matching (auto frame rate, AFR)**, **playback clock** («With backdrop», «Plain», or «Off»), sleep timer, «ends at …», «To start», actual frame dimensions and quality label.

Hardware decoding remains the default for standard video, while the expanded bundled software FFmpeg build (LGPL-2.1) kicks in automatically for uncommon and legacy video formats (`XviD`/`DivX`, `MPEG-1`/`MPEG-2`, `WMV1–3`, `VC-1`, `RV30`/`RV40`, `FLV`, `MJPEG`, `H.264 Hi10P`), audio formats (`AC3`, `E-AC3`, `DTS`, `WMA`, `MLP`/`TrueHD`), and uncommon containers (Blu-ray `M2TS`, DVD `VOB`/`MPEG-PS`, `AVI`, `ASF`/`WMV`, `RM`, `FLV`), as well as on system decoder error (code 4003) or prolonged AC3/E-AC3 silence on Android 9 and earlier; decoder priority is configurable on TV, in the web panel and in backups. Smart autoplay checks the next episode 2–3 minutes before the end (including other sources and rewatching already completed series), asks before changing voice-overs or lowering quality, and avoids false transitions after long pauses, screensavers, or unreleased calendar dates. Intro and recap marks (AniLibria and AniSkip for anime) offer a «Skip» button (or automatic skipping); credits can be skipped with a button, and custom intro length can be set per series right in the player.

Visible panel buttons are customizable (with edge arrows and subtle fade indicators when buttons overflow in the bottom bar), along with arrow step, tap acceleration, hold mode, **seek thumbnails** (3 sizes), **mouse-wheel seeking**, touch scrubbing, air-mouse drag scrolling in side panels without hover focus jumps, headphone/remote media keys, and double-Back exit. Subtitle font size stays fixed when the control bar appears, the seek-bar marker row keeps a fixed height without vertical jumps, and the app text scale up to 150% smoothly scales round buttons and icons alongside labels across controls, hints and side panels (without clipping edge labels in ten-button rows). In «Settings → Player → General» (web panel and backup), Up/Down keys when controls are hidden can be set to «Open controls» (default) or «Volume» with an on-screen bar, automatic software-volume fallback on fixed HDMI output, and a brief hint when passthrough audio is active; short OK pauses and opens controls, while long OK opens controls without pausing. A speed watchdog waits through startup/seek ramp-up before reacting, switching away from stalled routes or sources. The built-in player handles video files and links from other apps via «Open with». Player settings are organized into «General», «Built-in player», and «Sound & Subtitles». The video buffer can live in memory, on internal storage, or in a custom folder (e.g. a USB stick) with a chosen limit. If the TV turns off mid-movie, turning it back on opens the movie page with «Continue».
**Where:** while watching — Down · Settings → Player.

<img src="images/en/05-pleer.jpg" width="100%" alt="Player">
<p>
  <img src="images/en/06-pleer-ozvuchka.jpg" width="49%" alt="Source and voice-over in the player">
  <img src="images/en/25-pleer-nastrojki.jpg" width="49%" alt="Player settings">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-continue"></a>
<details>
<summary><b>⏯️ Continue watching, Bookmarks, New episodes</b></summary>

«Continue watching» opens with initial focus straight on the first card, remembers where you stopped (showing the selected torrent audio track and subtitles), displays the watch date separately and hints at confirmed new episodes; with high watched thresholds and after skipping credits, finished episodes count accurately without getting stuck in «New episodes» or showing a stale «New» badge. A «Clear all» button is also available with a confirmation dialog, initial focus on «Cancel», and a 3-second activation delay. Progress and source badges outside «Continue watching» can be toggled in «Settings → Appearance». «Hide watched» hides completed series without new episodes while keeping series that have newly released episodes. Watched status (dimmed covers, marks, and filters) is unified across «New episodes», «Continue watching», catalogs, Android TV channels, and `/watch` browser viewing: unfinished series stay undimmed, and watched covers highlight on hover and focus. Starting directly in «Continue watching» parses pages and lists in the background without freezing on large histories.

In «Bookmarks», you can create, rename and delete custom folders, move cards between them, switch folders quickly via a dedicated «Folders» button next to «Filter and order» (with item counts, automatically hiding the redundant «In app only» label when external folders and sync are unused), jump straight into any folder containing a card and return to «All folders»; the «HDrezka» folder label appears only while site sync is active. In «Continue watching» and «New episodes», long OK toggles bookmark folders without closing the menu; all three sections share the unified «Folder» filter row (long OK to exclude) and the «Voice-overs» filter.

By default, «New episodes» tracks selected «Bookmarks» folders (tracking «Continue watching» is a separate toggle). Check modes include «Periodically» (with automatic catch-up after missed runs), «Only on open», and «Manually only», plus a «Check new episodes now» button and a minimum quality threshold («Any», «720p+», «1080p+») for the list, notifications and «Watch» button; completed series whose last aired episode is older than 90 days are hidden automatically (across TV, Android TV channels, notifications, and `/watch`), and changing site sign-ins never wipes discovered new episodes.

In «Settings → Services → Other TV boxes at home», watch positions, «watched» marks, **bookmarks and local folders** can be shared profile-to-profile with other TV boxes on your home network — paired by a code with no external servers, with separate sync modes («Auto», «Manual only», «Off») for «Continue watching» and «Bookmarks».
**Where:** Menu → Continue watching · Bookmarks · New episodes · Settings → New episodes · Services → Other TV boxes at home.

<img src="images/en/10-dosmotret.jpg" width="100%" alt="Continue watching">
<p>
  <img src="images/en/11-zakladki.jpg" width="49%" alt="Bookmarks">
  <img src="images/en/12-obnovleniya.jpg" width="49%" alt="New episodes">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-downloads"></a>
<details>
<summary><b>⬇️ Downloads</b></summary>

Movies, episodes and full seasons are saved by the built-in or an external downloader to the folder you choose, with space and speed limits, progress, speed, ETA, pause and retry. Downloaded series play reliably offline. Sorted newest first by default, with its own «Filter and order» and cover ratings. If a file is already gone from disk, its entry is removed cleanly, and stale or unverified entries can be cleared via «Remove entry from list» without touching files on disk or a disconnected USB drive.
**Where:** Movie page → Download · Menu → Downloads · Settings → Downloads.

<img src="images/en/29-zagruzki-nastrojki.jpg" width="100%" alt="Downloads">

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-torrents"></a>
<details>
<summary><b>🧲 Torrents</b></summary>

Releases appear as the «Torrents» row in «Sources». Lightweight built-in **TorrServer MatriX.153** is bundled inside the app, updates together with it (without separate online module updates), starts automatically when needed and **shuts down after 10 minutes idle** to save memory. Settings let you control upload («Off», «Limited» with a speed cap, or «Unlimited»). By default the video cache stays in RAM («Keep in memory, like standard TorrServer»); optionally you can pick device storage or a custom folder (e.g. a USB drive) with a 5–30 minute buffer and a 1–8 GB limit (disconnecting a USB drive never silently falls back to internal storage), deleted after watching. Up to **two custom TorrServer addresses** can be saved per profile (pick primary, secondary or built-in), hand off releases to an external **TorrServe MatriX** app («Prepare in TorrServe MatriX» now works when resuming remembered torrents from «Continue watching», title cards, episode lists, «New episodes» and Android TV home channels, saving the title and episode to «Continue watching» while standalone torrents from «Downloads» remain excluded; playback stop time is not returned from TorrServe MatriX), or hand off any release to any installed torrent client via «Open in torrent client» in the context menu (Android's standard chooser for SeedPipe, TorrServe MatriX and others, respecting kids modes and strict network mode).

Multi-tier torrent search runs by film ID and title: an updatable signed mirror list with automatic cooldown for failing addresses (reset on network change), fallback independent catalogs (Torrentio, RuTor, Knaben, plus AniLiberty and Nyaa for anime with automatic backup-channel fallback on network restrictions), and improved matching for anime series and short titles. You can add a custom search server (Jackett or JacRed) with simplified URL entry (no scheme needed, `:443` hidden, «Clear key» button) — results merge without duplicates. Optional «Search result storage» (off by default, internal storage or USB, 1 MB–4 GB, 1–180 days) shows saved lists instantly while a fresh search runs.

The «Torrents» window displays release tags and a two-row filter bar: select multiple qualities at once (e.g. 1080p and 4K), «HDR / SDR / All», size (including manual From–To), voice-over (including «Original»), season, date, sorting by seeds, date and size, in-list search and reorderable top buttons. If a release has no peers for 15 s, the app moves to the next one. Subtitles (.srt, .ass) attach automatically, and selected audio tracks and subtitles are remembered in the player and displayed in «Continue watching». Multi-part DVDs play continuously. While a release prepares (including before an external player launches), speed, video bitrate and peers are shown; long OK saves a release to TorrServer and adds a «Torrents» menu section. You can also launch and add torrents from magnet links in «Torrents» on the TV box (from the clipboard or manual entry) or via the phone web panel, with format validation and strict enforcement of both child modes, TorrServer save settings, and strict network mode.
**Where:** Movie page → Where to watch → Torrents · Settings → Torrents.

<img src="images/en/29b-torrenty-nastrojki.jpg" width="100%" alt="Torrents">

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-kids"></a>
<details>
<summary><b>🧒 Kids mode</b></summary>

The allowed age is protected with a parent PIN (separate from a profile sign-in PIN). Tightening restrictions immediately updates Android TV home rows, cards, episodes, downloads and bookmarks; site new-release shelves without confirmed age ratings are hidden; torrent search, restoring other profiles' backups and installing updates require the parent PIN. External players and trailers are unavailable in kids profiles. Under «Settings → Hidden», you can hide specific countries, **content types** and individual titles (applies across search, filmographies, notifications and TV home rows).

A kids profile always has kids mode on: daily time limit and allowed hours, a warning 5 minutes before time is up, and only an adult with the PIN can extend time or switch profiles; the phone web panel shows daily screen time and history.
**Where:** Settings → Kids mode · Settings → Hidden · kids profile → Settings → Kids mode.

<p>
  <img src="images/en/27-detskij-rezhim.jpg" width="49%" alt="Kids mode">
  <img src="images/en/28-skrytye-strany.jpg" width="49%" alt="Hidden countries">
  <img src="images/en/14e-detskaya-zapis.jpg" width="49%" alt="Kids profile and time limit">
  <img src="images/en/14f-vremya-zakonchilos.jpg" width="49%" alt="Time is up for today">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-profiles"></a>
<details>
<summary><b>👥 Profiles</b></summary>

«Who is watching?» — a profile is created on first launch, and each has its own history, resume points, bookmarks, new episodes, appearance, background image, site sign-ins and settings (device-wide settings are labeled separately). Adult or kids (with an age). A profile can also be created from a phone via a QR code; deleting a profile keeps a separate backup copy.
**Where:** Menu → Profiles · long press OK on a profile — edit.

<img src="images/en/14-uchetnye-zapisi.jpg" width="100%" alt="Profiles">
<p>
  <img src="images/en/14c-sozdanie-zapisi.jpg" width="49%" alt="New profile">
  <img src="images/en/14d-izmenit-zapis.jpg" width="49%" alt="Edit a profile">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-look"></a>
<details>
<summary><b>🎨 Appearance</b></summary>

**10 color themes** (including OLED black and light), **6 highlight colors**, focus style («Fill» or «Outline»), **background image** (built-in presets or upload your own from the box, USB or phone web panel), and poster backdrop (pre-blurred in the background for smooth scrolling). **4 text sizes (100%–150%)**, **4–8 columns** (plus a separate 4–8 column setting for the full actors and directors grid), and «Full rows on screen» («As before», «2 rows», or «3 rows» — auto-sizing tiles so the bottom row is never clipped).

On covers: TMDB, Kinopoisk and IMDb ratings (any combination, reorderable via long OK), «Country on posters» («Hide», «Flag only», «Name only», «Flag and name»), age badge, «Quality badges on covers» (Alloha and Filmix — 4K, BDRip, WEB-DL, SD, TS; does not apply to torrents), «Last episode and date on posters», «Dim watched posters» (keeps the checkmark either way), «Progress and source on tiles», and label position (on or below the cover). On title pages: poster size («Large» or «Auto fit») and 3 header title modes. Also: **clock in sections and title pages**, **4 splash screens** («New Year 2027» by default) or «No splash screen», Russian and English languages, plus customization for the menu, top catalog buttons, card buttons and rows, search layout and Back button behavior.
**Where:** Settings → Appearance · Home and menu.

<p>
  <img src="images/en/20-vneshnij-vid.jpg" width="49%" alt="Appearance">
  <img src="images/en/21-temy.jpg" width="49%" alt="Themes">
</p>
<p>
  <img src="images/en/21b-svetlaya-tema.jpg" width="49%" alt="Light theme">
  <img src="images/en/22-yazyk.jpg" width="49%" alt="Language">
</p>

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-panel"></a>
<details>
<summary><b>📱 Web panel</b></summary>

Point your phone camera at the QR code — the box panel opens on your home network: site sign-in (including Filmix 4-digit code and username/password), all settings with a quick search filter (including «Catalog Storage», 3 modes for «Long press OK in filter», player Up/Down key action, FFmpeg decoder, Filmix «Custom mirror» and bookmark sync, bulk «Enable all / Disable all» voice-overs, cache cleanup), **custom background image upload**, magnet link launching, search from your phone with TV confirmation, daily kids screen time and history, guided support report wizard, backup and restore, plus one-tap links to support the project (**YooMoney and Lava.top**). All settings and phone search are strictly bound to the active profile on the TV. On first use, the phone pairs with a code shown on the TV (already embedded in the QR): an unpaired phone sees and changes nothing, and passwords and PINs are encrypted in transit to the box. To unpair all phones, use «Paired phones» on the TV.

A dedicated responsive **`/watch` (“Watch”)** page brings full Fixer TV browsing and playback to Windows, macOS, Linux, Android, iPhone, and iPad browsers on your home network — completely self-contained with zero external scripts and no exposed ports (remote access works over your own private connection to the home network). It automatically inherits the TV theme, accent color, tile size, column count, start section, collapsed sidebar state, and saved section filters (with a «Browser view» drawer and one-click «Match TV» reset). Browse all 10 catalog sections, Downloads, Person pages, Franchise collections, search, and torrents, with a slide-over «Filter & sort» drawer (including genre search and exclude), `⋮` tile context menus, a guarded «Clear all» in Continue Watching (3-second delay), and cached box-routed covers with lazy loading and retry. Profiles are selected independently in the browser (with PIN when required) without switching the active TV profile, while profile isolation and both kids modes are strictly enforced on the server. Local bookmark folders (including an «Open» button and clickable folder titles), a «Support the project» button and section at the top of the left rail with local SVG QR codes and public offer details (completely hidden in kids modes), and unified TV-synced watched status are available across «New episodes», «Continue watching», and catalogs. The built-in web player relays streams and subtitles through the box (HLS/MP4, embedded HLS, DASH, and native browser subtitle tracks, live stream resolution readout `4K`/`1080p`/`720p`, overlay controls with reliable fullscreen idle and cursor auto-hide even after dropdown selection, a Fit / Fill aspect toggle, voice/quality/subtitle/speed selection, intro and credits skip, automatic stream recovery, per-profile offline progress queue, non-sticking loading indicator, and smooth mobile scrubbing), plus external player launch for torrents and heavy formats.
**Where:** Settings → Web panel.

<img src="images/en/32-veb-panel.jpg" width="100%" alt="Web panel">

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-backup"></a>
<details>
<summary><b>💾 Backup and restore</b></summary>

Back up history, bookmarks, settings and background images — manually or automatically, to any folder or a USB drive (with confirmation that the USB copy succeeded), keeping from 1 latest up to 7 latest and 4 weekly copies. An automatic backup is created before every in-app update (if it fails, installation stops). Restoring takes priority over background new-episode checks and supports target profile selection, «Merge» or «Replace» modes, automatic transfer into the current profile when moving boxes or reinstalling, and a clear summary dialog; deleted profiles retain a separate backup. All-files access is properly supported on Android 11–12 TV.
**Where:** Settings → Backup and restore.

<img src="images/en/33-bekap.jpg" width="100%" alt="Backup">

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<a id="f-update"></a>
<details>
<summary><b>🔄 App update</b></summary>

The app automatically checks for a new version at startup (can be turned off; manual check is always available), clears all temporary app cache before checking free space (showing a scrollable hint when internal storage is low), downloads the APK from this page (automatically reconnecting and re-checking routes and mirrors if download speed stalls, with privacy-safe update progress lines in diagnostic reports), creates a backup, verifies the digital signature and checksum, and opens the Android installer for confirmation (including reliable upgrades on Android 9). This section also houses **«App cache»** (shows temporary cache size and safely clears poster/catalog caches without touching profiles, bookmarks, history or settings; poster cache capped at up to 10% of free space, 64–512 MB), plus the license, GitHub link and TMDB details.
**Where:** Settings → About → App update · App cache.

<img src="images/en/35-o-programme.jpg" width="100%" alt="About">

<p align="right"><a href="#features">↑ to features</a> · <a href="#top">⬆️ back to top</a></p>

</details>

<p align="center">
  <a href="#features">↑ back to features</a> •
  <a href="https://traf666.github.io/fixer-tv/gallery/?lang=en">🖼 all screenshots</a>
</p>

<p align="right"><a href="#top">⬆️ back to top</a></p>

<a id="install"></a>

## 📥 Installation

1. Pick the file for your installed **Android** architecture (not just the CPU): **64-bit** for most modern boxes, **32-bit** for Mi Box, sticks and older models.
   Not sure — try 64-bit; if Android says the app is not compatible, take 32-bit. On a normal update, you do not need to uninstall the previous version.
2. Copy the file to the TV box in any way you like:
   - with the **Downloader** app right on the TV;
   - from your phone with **Send Files to TV**;
   - from a USB drive.
3. Open the file and allow installing from unknown sources if Android asks.
4. On first launch, accept the license agreement and create a profile (or restore from your backup) — no account on any source site is required.

**Why the app asks for permissions:**
- **Internet and network state** — movies, the catalog, updates; the log notes when the network dropped.
- **Local network** (`ACCESS_LOCAL_NETWORK` on newer Android versions) — connecting with other TV boxes at home and running the web panel.
- **Microphone** — only for voice search when you press the microphone button; everything else works without it.
- **Install apps** — only for its own update (Settings → About); the file is verified before installing.
- **All files access** (Android 11+; storage write on Android 7–10; companion read permission on Android 11–12 TV) — backups to a folder you choose and to a USB drive, finding your old backups after reinstalling. Without it, backups stay in the app's own storage.
- **Background work, start on boot, notifications** — the web panel, downloads and new-episode checks keep working while the TV shows something else; Android requires a notification icon for this.
- **Read system logs** — never granted by itself, only with `adb shell pm grant reshala.tv.app android.permission.READ_LOGS`. Needed only to investigate sound problems: decoder messages go into the debug log. Everything works without it.

**Questions and bugs** — in the [app thread on 4PDA](https://4pda.to/forum/index.php?showtopic=1127834). «Settings → Debug log» includes a guided ZIP report builder (download via QR or save to USB) that automatically attaches playback startup stages, sanitized freeze/crash stack traces and unexpected process exit reasons (including on Android 7–10) without personal data.

**Updates:** Settings → About → App update. The app checks for updates at startup (can be disabled), downloads the new version from this page, creates a backup, and verifies the digital signature and checksum before installing.

<p align="right"><a href="#top">⬆️ back to top</a></p>

<a id="donate"></a>

## ❤️ Support the project

Fixer TV is a free app without ads. If you like it and want to help its development, you can make a voluntary gift
in any convenient way below. A donation unlocks nothing and changes nothing in the app: every feature is equally open to
everyone. Pick a method — a page with one QR code and a link or address will open. The same methods are in the app («Settings → Support the project») and in the Web panel on your phone.

<p align="center">
  <a href="donate/en/yoomoney.md"><img src="images/btn-yoomoney-en.png" width="300" alt="YooMoney · Russian bank card or wallet"></a>
  <a href="donate/en/lavatop.md"><img src="images/btn-lavatop-en.png" width="300" alt="Lava.top · cards, PayPal, Apple Pay"></a>
</p>

> [!WARNING]
> For USDT transfers, send funds **only in the network shown on the wallet button** — a transfer in another network will not arrive.

<p align="center">
  <a href="donate/en/trc20.md"><img src="images/btn-trc20-en.png" width="300" alt="USDT trc20"></a>
  <a href="donate/en/ton.md"><img src="images/btn-ton-en.png" width="300" alt="USDT ton"></a><br>
  <a href="donate/en/polygon.md"><img src="images/btn-polygon-en.png" width="300" alt="USDT polygon"></a>
  <a href="donate/en/bep20.md"><img src="images/btn-bep20-en.png" width="300" alt="USDT bep20"></a><br>
</p>

## ⚠️ Important

The app stores and hosts nothing: it shows what is available on third-party sites and services. Their owners are
responsible for the content. Official builds are published only here on GitHub and in the 4PDA thread. The full license text is in the app: Settings → About → License agreement.

Open-source patches and rebuild instructions for the bundled free third-party components (FFmpeg LGPL-2.1, lightweight builds of TorrServer and the backup channel module) are published in [third_party/](third_party/).

Posters, descriptions and ratings — [TMDB](https://www.themoviedb.org/).
This product uses the TMDB API but is not endorsed or certified by TMDB.

<p align="right"><a href="#top">⬆️ back to top</a></p>
