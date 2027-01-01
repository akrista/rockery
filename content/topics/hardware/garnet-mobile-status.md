---
title: "garnet: Installed Apps & Phone Status"
date: 2026-10-12
tags:
  - smartphones
  - android-systems
  - hardware-projects
  - lineageos
  - tinkering
---

Live inventory of the **Redmi Note 13 Pro 5G ([[redmi-note-13-pro-5g|garnet]])**: installed apps with descriptions, phone status snapshotted over ADB, and mobile lines.

## Phone Status

Snapshot taken **2027-01-01** via `dumpsys` / `getprop` (previous snapshots 2026-12-20, 2026-11-29, 2026-11-15 and 2026-10-12) — session details in [[setup-magisk-play-integrity-garnet]].

| Property       | Value                                                                                                                                                                                                                                                                                                                                         |
| -------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| OS             | LineageOS 24.0 (Android 17, SDK 37), patch `2026-12-01`, build `CP2A.260605.016` / `99fae6616c` (fingerprint base `BP2A.250605.031.A3`)                                                                                                                                                                                                       |
| Kernel         | Linux `5.10.269-gki-g5914233baabc` (`aarch64`)                                                                                                                                                                                                                                                                                                |
| Active slot    | `_a` (ROM + MindTheGapps 17.0.0-20261127 on `_a`; Magisk-patched boot flashed to **both** slots)                                                                                                                                                                                                                                              |
| SoC            | Snapdragon 7s Gen 2 (`SM7435`, `qcom`)                                                                                                                                                                                                                                                                                                        |
| Battery        | 100 %, charging (AC)                                                                                                                                                                                                                                                                                                                          |
| Battery health | 4,855 / 5,100 mAh charge counter (**95.2 %**, 2027-01-01)                                                                                                                                                                                                                                                                                     |
| Storage        | 171 GB used / 462 GB total (37 %)                                                                                                                                                                                                                                                                                                             |
| Uptime         | 11 d 21 h                                                                                                                                                                                                                                                                                                                                     |
| Root           | Magisk 31.0 (`31000`) + PIF v19 (felix_beta canary, expiry 2027-01-26) + Tricky Store v1.4.1 with **RKP-provisioned keybox** (leaf expires 2027-01-01) + BKI v1.6.1; **Zygisk via Zygisk Next** (built-in zygisk OFF, denylist=1, Shamiko stealth); app hidden as stub `xol.ckhirluiykrpj` (launcher label "Settings", renamed 2027-01-01) |
| Play Integrity | **`MEETS_DEVICE_INTEGRITY`** (SPIC 2026-12-20 — first full pass since the Dec-6 regression; the legacy keybox was revoked per Google's CRL); **restored 2027-01-01** — re-provisioned a fresh RKP keybox (leaf O=TEE, CN=ff1722af..., expires 2027-01-14 20:55 UTC) after the old leaf expired; verdict verified with SPIC the same day                                                                                                |
| Remote access  | ADB over USB (`5d7f0a9e`); LAN Wi-Fi `192.168.7.2` (`adb_wifi_enabled=0`)                                                                                                                                                                                                                                                                     |

## Mobile Lines

| Slot | Carrier                         | Status           | Notes             |
| ---- | ------------------------------- | ---------------- | ----------------- |
| 1    | **Movistar** (VE, PLMN `73404`) | Registered, HSPA | VE voice/SMS line |
| 2    | **Digitel** (VE, PLMN `73402`)  | Registered, LTE  | VE line           |

- Both VE lines moved to garnet in the December 2026 SIM reshuffle; the international lines (**Personal** AR, **Orange** ES) live on the [[redmi-note-9s]].

## Installed Apps

234 third-party packages as of 2026-11-29 (up from 175 on 2026-10-12); **222 as of 2027-01-01** — see [[#Hygiene]] for the diff (the tables below still show the 2026-11-29 inventory). Grouped by purpose; package id kept for adb references. Descriptions marked **(?)** were inferred from the package id.

### Termux / device tooling

| App / Package                                                        | Description                                            |
| -------------------------------------------------------------------- | ------------------------------------------------------ |
| Termux · `com.termux`                                                | Linux terminal environment, the automation backbone    |
| Termux:API · `com.termux.api`                                        | Bridge between Termux and Android APIs                 |
| Termux:Boot · `com.termux.boot`                                      | Run scripts at device boot                             |
| Termux:Widget · `com.termux.widget`                                  | Shortcuts to Termux scripts on launcher                |
| Termux:Tasker · `com.termux.tasker`                                  | Run Termux scripts from Tasker                         |
| Termux:Window · `com.termux.window`                                  | Floating terminal window                               |
| TermuxHub · `com.maazm7d.termuxhub`                                  | Termux script manager                                  |
| PuppyGit Pro · `com.catpuppyapp.puppygit.play.pro`                   | Git client for Termux/Android                          |
| PlainApp · `com.ismartcoding.plain`                                  | Web-based file/device manager                          |
| Material Files · `me.zhanghai.android.files`                         | Open-source file manager                               |
| Shizuku · `moe.shizuku.privileged.api`                               | Privileged API access without root                     |
| Dhizuku · `com.rosan.dhizuku`                                        | Delegates device-owner privileges to other apps        |
| Aves · `deckers.thibault.aves`                                       | Gallery app with strong metadata support               |
| Hail · `com.aistra.hail`                                             | App hider / freezer                                    |
| APK Extractor · `axp.tool.apkextractor`                              | Export installed APKs                                  |
| Aurora Store · `com.aurora.store`                                    | FOSS Play Store client                                 |
| Droid-ify · `com.looker.droidify`                                    | F-Droid client                                         |
| F-Droid · `org.fdroid.fdroid`                                        | F-Droid catalog                                        |
| Project Toolbox (?) · `com.wstxda.toolkit`                           | Multi-tool utilities                                   |
| PDF Reader+ · `com.foobnix.pro.pdf.reader`                           | PDF reader                                             |
| MJ PDF · `com.gitlab.mudlej.MjPdfReader`                             | Lightweight PDF reader (Moon+ based?)                  |
| Kde Connect · `org.kde.kdeconnect_tp`                                | Phone ↔ desktop sync                                   |
| LocalSend · `org.localsend.localsend_app`                            | LAN file transfer                                      |
| Syncthing-Fork · `com.github.catfriend1.syncthingfork`               | Continuous P2P folder sync (private vault folder)      |
| RustDesk · `com.carriez.flutter_hbb`                                 | Remote desktop                                         |
| AnyDesk · `com.anydesk.anydeskandroid` / `com.anydesk.adcontrol.ad1` | Remote desktop and input control plugin                |
| Kvaesitso · `de.mm20.launcher2.release`                              | Search-focused FOSS launcher                           |
| Markor · `net.gsantner.markor`                                       | Markdown and plain-text editor                         |
| FFShare · `com.caydey.ffshare`                                       | Compress media via FFmpeg before sharing               |
| DigiPaws · `nethical.digipaws`                                       | FOSS screen-time and focus blocker                     |
| Syncplay · `com.yuroyami.syncplay`                                   | Synchronized media watching                            |
| SD Maid SE · `eu.darken.sdmse`                                       | Storage cleaner                                        |
| Amarok (FOSS) · `deltazero.amarok.foss`                              | Hider for privacy apps                                 |
| ProofMode · `org.witness.proofmode`                                  | Cryptographic media attestation                        |
| Key Attestation · `io.github.vvb2060.keyattestation`                 | Hardware key attestation check                         |
| Play Integrity Checker · `com.henrikherzig.playintegritychecker`     | Verifies Integrity verdict status                      |
| Network Scanner (?) · `com.victorb.androidnetworkscanner`            | LAN device scanner                                     |
| Ning · `de.csicar.ning`                                              | Port/network scanner                                   |
| WiFi Analyzer · `com.vrem.wifianalyzer`                              | Wi-Fi spectrum analyzer                                |
| NFC Tools / NFC Tasks · `com.wakdev.wdnfc` / `com.wakdev.nfctasks`   | NFC tag reading and automation                         |
| Rose/App (?) · `com.roxum`                                           | Roxum utility (?)                                      |
| unknown · `uquxesec.yij`, `dev.daily`                                | Sideloaded, unidentified; audit and clean              |
| WebAPKs · `org.chromium.webapk.*` (3×)                               | PWAs auto-generated by Chrome, safe to ignore in lists |

### Communication

| App / Package                                          | Description                                                                                                                                                                                                                                                                                |
| ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| WhatsApp · `com.whatsapp`                              | Main messaging channel                                                                                                                                                                                                                                                                     |
| WhatsApp Business · `com.whatsapp.w4b`                 | Second number / merchant chats                                                                                                                                                                                                                                                             |
| Signal · `org.thoughtcrime.securesms`                  | E2EE messaging                                                                                                                                                                                                                                                                             |
| Telegram · `org.telegram.messenger.web`                | Communities and channels                                                                                                                                                                                                                                                                   |
| Messenger · `com.facebook.orca`                        | Facebook messaging                                                                                                                                                                                                                                                                         |
| Discord · `com.discord`                                | Communities / gaming chats                                                                                                                                                                                                                                                                 |
| KakaoTalk · `com.kakao.talk`                           | Korean contacts                                                                                                                                                                                                                                                                            |
| LINE · `jp.naver.line.android`                         | JP/TW contacts                                                                                                                                                                                                                                                                             |
| Battle.net · `com.blizzard.messenger`                  | Blizzard friends chat                                                                                                                                                                                                                                                                      |
| Snapchat · `com.snapchat.android`                      | Ephemeral social                                                                                                                                                                                                                                                                           |
| Briar · `org.briarproject.briar.android`               | Peer-to-peer offline messaging                                                                                                                                                                                                                                                             |
| Google Messages · `com.google.android.apps.messaging`  | SMS/RCS fallback                                                                                                                                                                                                                                                                           |
| Bitsie (?) · `app.coreply.coreplyapp`                  | Coreply AI reply suggester (v3): Gemini 3.8 Flash drafts next-message suggestions from on-screen text in enabled messaging apps (WhatsApp, WA Business, Telegram, Instagram, LINE, Messenger, Snapchat, Google Messages); accessibility-service based; verified working end-to-end 2026-12 |
| Jomi (?) · `llc.app.jomi.jomi`                         | Unknown / sideloaded                                                                                                                                                                                                                                                                       |
| Meet (Duo) · `com.google.android.apps.tachyon`         | Video calls                                                                                                                                                                                                                                                                                |
| Gmail · `com.google.android.gm`                        | Email                                                                                                                                                                                                                                                                                      |
| Thunderbird · `net.thunderbird.android`                | FOSS email client                                                                                                                                                                                                                                                                          |
| Outlook · `com.microsoft.office.outlook`               | Work email                                                                                                                                                                                                                                                                                 |
| Google Contacts · `com.google.android.contacts`        | Contacts                                                                                                                                                                                                                                                                                   |
| Google Translate · `com.google.android.apps.translate` | Translation                                                                                                                                                                                                                                                                                |
| RTranslator · `nie.translator.rtranslator`             | FOSS offline translation                                                                                                                                                                                                                                                                   |
| Microsoft Teams · `com.microsoft.teams`                | Work meetings                                                                                                                                                                                                                                                                              |
| Zoom · `us.zoom.videomeetings`                         | Video conferencing                                                                                                                                                                                                                                                                         |
| Jitsi Meet · `org.jitsi.meet`                          | FOSS video conferencing                                                                                                                                                                                                                                                                    |

### Social / content

| App / Package                                                 | Description                                       |
| ------------------------------------------------------------- | ------------------------------------------------- |
| Instagram · `com.instagram.android`                           | Social                                            |
| Threads · `com.instagram.barcelona`                           | Text-based Meta network                           |
| Facebook · `com.facebook.katana`                              | Social                                            |
| TikTok · `com.zhiliaoapp.musically`                           | Short video                                       |
| Reddit · `com.reddit.frontpage`                               | Forums                                            |
| X (Twitter) · `com.twitter.android`                           | Microblogging                                     |
| Grok · `ai.x.grok`                                            | X's AI assistant                                  |
| Grok Companion · `ai.x.grok.bot`                              | xAI companion bot                                 |
| LinkedIn · `com.linkedin.android`                             | Professional network                              |
| Medium · `com.medium.reader`                                  | Long-form articles                                |
| Wikipedia · `org.wikipedia`                                   | Offline-friendly encyclopedia                     |
| Duolingo · `com.duolingo`                                     | Language learning                                 |
| Twitch · `tv.twitch.android.app`                              | Live streaming                                    |
| YouTube · `com.google.android.youtube`                        | Video                                             |
| YouTube Music · `com.google.android.apps.youtube.music`       | Music                                             |
| Google TV · `com.google.android.videos`                       | Movies and TV library                             |
| Google Photos · `com.google.android.apps.photos`              | Photo library                                     |
| Google One · `com.google.android.apps.subscriptions.red`      | Cloud storage subscription manager                |
| Shazam · `com.shazam.android`                                 | Music recognition                                 |
| FUTO PlatformPlayer · `com.futo.platformplayer`               | Self-hosted video/podcast player                  |
| FUTO Harbor (?) · `org.futo.harbor_flutter`                   | FUTO ecosystem companion (?)                      |
| FreeTube-type (?) · `dev.twilitrealm.dusk`                    | Unknown / sideloaded                              |
| Gemini · `com.google.android.apps.bard`                       | Google AI assistant                               |
| NotebookLM · `com.google.android.apps.labs.language.tailwind` | Google AI research notebook                       |
| Google Whisk · `com.google.android.apps.labs.whisk`           | Google Labs image remix tool                      |
| Claude · `com.anthropic.claude`                               | AI assistant                                      |
| Claude Aibo · `com.anthropic.aibo`                            | Anthropic mobile companion                        |
| DeepSeek · `com.deepseek.chat`                                | AI assistant                                      |
| Luma · `com.luma.mobile`                                      | AI video generation                               |
| Clarity (?) · `com.microsoft.clarity`                         | Analytics SDK; likely unused, candidate to remove |

### Banking / payments (VE + AR)

> Low-privilege list because of Play Integrity bypass (see [[setup-magisk-play-integrity-garnet]]).

| App / Package                                          | Description                       |
| ------------------------------------------------------ | --------------------------------- |
| Mercado Pago · `com.mercadopago.wallet`                | AR/VE payments; needs root hiding |
| Brubank · `com.brubank`                                | AR digital bank                   |
| Uala · `ar.com.bancar.uala`                            | AR fintech wallet                 |
| Takenos · `com.takenos`                                | Cross-border USD/ARS wallet       |
| Meru · `com.getmeru.app`                               | USD account and remittances       |
| Banco de Venezuela · `com.bancodevenezuela.bdvdigital` | VE banking                        |
| Banesco · `com.banesco.samfbancamovilunificada`        | VE banking                        |
| Mercantil Banco · `com.mercantilbanco.mercantilmovil`  | VE banking                        |
| Mercantil Seguros · `com.mercantilseguros.client`      | VE insurance                      |
| Bancaribe · `com.bancaribe.compraacuotas`              | VE banking                        |
| Bancamiga · `com.bancamiga`                            | VE banking                        |
| Banplus Pay · `com.asociadosgerenciales.banpluspay`    | VE payments                       |
| Cashea · `com.cashea.app`                              | VE buy-now-pay-later              |
| Ubii App · `ubii.ubiipagos.com.ubiiapp`                | VE mobile payments                |
| WallyTech · `com.kinpos.wallytech`                     | USD prepaid wallet                |
| Todoticket Movil · `com.mobileTTK.app`                 | VE employee benefit cards         |
| Applemon Cash (?) · `com.applemoncash`                 | VE cash app                       |
| Kontigo · `com.kontigo.lat`                            | USD remittances                   |
| Zinli · `com.zinli.app`                                | VE digital wallet                 |
| FinityPay (?) · `com.finitypay`                        | VE payments                       |
| Facebank (?) · `com.facebank2.mobile`                  | US/VE international banking       |
| Card Suite Lite · `com.fis.cardsuitelite`              | Card controls for Facebank        |
| Binance · `com.binance.dev`                            | Crypto exchange                   |
| MetaMask · `io.metamask`                               | Crypto wallet                     |
| Uphold · `com.uphold.wallet`                           | Multi-asset wallet                |
| Google Wallet · `com.google.android.apps.walletnfcrel` | NFC payments                      |

### Shopping / food / mobility (AR/VE)

| App / Package                                        | Description                          |
| ---------------------------------------------------- | ------------------------------------ |
| Mercado Libre · `com.mercadolibre`                   | Marketplace                          |
| Carrefour · `ar.com.carrefourargentina.app`          | AR supermarket                       |
| Bandana (?) · `com.bandana.bandana`                  | AR shopping app                      |
| Farmatodo · `com.farmatodo.app.ve`                   | VE pharmacy                          |
| PedidosYa · `com.pedidosya`                          | Food delivery                        |
| Morfy · `com.clubdelbajon.morfy`                     | AR dining discounts and guide        |
| Yummy Customer · `com.yummy.customer`                | VE food delivery                     |
| Google Maps · `com.google.android.apps.maps`         | Navigation and local transit         |
| Organic Maps · `app.organicmaps`                     | Offline OpenStreetMap navigation     |
| Uber · `com.ubercab`                                 | Mobility                             |
| Cabify · `com.cabify.rider`                          | Mobility                             |
| DiDi · `com.didiglobal.passenger`                    | Mobility                             |
| Yummy Rides · `com.yummyrides`                       | VE ride-hailing                      |
| Ridery · `com.ridery`                                | VE ride-share                        |
| Yellw (?) · `co.yellw.yellowapp`                     | Mobility / service app (?)           |
| Personal · `ar.com.personal` / `com.orange.miorange` | Carrier apps                         |
| Movistar · `com.telefonica.movistar`                 | Carrier app                          |
| Digitel · `com.moonshot.digitel.app`                 | VE carrier app                       |
| Sube · `com.sube.app`                                | AR transit card                      |
| Mi Argentina · `ar.gob.argentinagobar`               | Official AR digital ID and documents |
| Avellaneda A Toque (?) · `com.avellanedaaltoque.aat` | Local municipal app                  |
| Prex · `air.PrexArgentina`                           | AR/UY payments                       |
| Eventbrite · `com.eventbrite.attendee`               | Event tickets                        |
| Pasito (?) · `ar.pasito.pasito`                      | AR local / events app (?)            |
| Bumeran · `com.bumex.android.bumeran`                | AR job board                         |
| Computrabajo · `com.redarbor.computrabajo`           | LATAM job board                      |
| Tiendanube · `com.nuvemshop.admin`                   | E-commerce storefront admin          |

### Media / files / cloud

| App / Package                                                 | Description              |
| ------------------------------------------------------------- | ------------------------ |
| Spotify · `com.spotify.music`                                 | Streaming music          |
| Fossify Music Player · `org.fossify.musicplayer`              | Local music              |
| Fossify Voice Recorder · `org.fossify.voicerecorder`          | Recorder                 |
| Transistor · `org.y20k.transistor`                            | FOSS radio streaming     |
| mpv · `is.xyz.mpv`                                            | Video player             |
| VLC · `org.videolan.vlc`                                      | Video player             |
| Kodi · `org.xbmc.kodi`                                        | Media center             |
| Kotatsu · `io.github.kotatsuredo.kotatsu`                     | Manga reader             |
| Immich · `app.alextran.immich`                                | Self-hosted photo backup |
| Google Drive · `com.google.android.apps.docs`                 | Cloud storage            |
| Google Sheets · `com.google.android.apps.docs.editors.sheets` | Spreadsheets             |
| OneDrive · `com.microsoft.skydrive`                           | Cloud storage            |
| MEGA · `mega.privacy.android.app`                             | Cloud storage            |
| BitTorrent (?) · `com.bittorrent.client`                      | Torrent client           |
| Files by Google · `com.google.android.apps.nbu.files`         | File manager             |
| Brave · `com.brave.browser`                                   | Chromium browser         |
| Chrome · `com.android.chrome`                                 | Chromium browser         |
| Firefox · `org.mozilla.firefox`                               | Gecko browser            |
| Kiwix · `org.kiwix.kiwixmobile.standalone`                    | Offline Wikipedia reader |

### VPN / privacy / security

| App / Package                                           | Description                             |
| ------------------------------------------------------- | --------------------------------------- |
| WireGuard · `com.wireguard.android`                     | Fast VPN tunnel                         |
| Pangolin · `net.pangolin.Pangolin`                      | Zero-trust WireGuard tunnel mesh client |
| Mullvad · `net.mullvad.mullvadvpn`                      | Anonymous VPN                           |
| OpenVPN · `net.openvpn.openvpn`                         | Legacy VPN                              |
| Shadowsocks · `com.github.shadowsocks`                  | Proxy client                            |
| Tor Browser · `org.torproject.torbrowser`               | Censorship-resistant browsing           |
| Bitwarden · `com.x8bit.bitwarden`                       | Password manager                        |
| Bitwarden Authenticator · `com.bitwarden.authenticator` | TOTP                                    |
| SecScanQR · `de.t_dankworth.secscanqr`                  | QR scanner                              |

### Remote / gaming

| App / Package                                                                          | Description                                        |
| -------------------------------------------------------------------------------------- | -------------------------------------------------- |
| Limelight · `com.limelight`                                                            | Sunshine/GameStream client — streams desktop games |
| Steam Link · `com.valvesoftware.steamlink`                                             | Steam remote play                                  |
| Moonlight-adjacent?? · `com.xiaoji.xtouch.google`                                      | GameSir-ish controller tool (?)                    |
| Flipper Zero · `com.flipperdevices.app`                                                | Multi-tool device companion                        |
| Xbox · `com.microsoft.xboxone.smartglass`                                              | Xbox companion                                     |
| Steam · `com.valvesoftware.android.steam.community`                                    | Steam mobile                                       |
| Steam Friends (website?) · `com.valvesoftware.android.steam.friendsui`                 | Steam friends list                                 |
| Epic Games · `com.epicgames.portal`                                                    | Fortnite store                                     |
| Warframe Mobile · `com.digitalextremes.warframemobile`                                 | Crossplay shooter                                  |
| Warframe Companion · `com.digitalextremes.warframenexus`                               | Companion app                                      |
| Helltaker (NeutroTeam) · `com.NeutroTeam.Helltaker`                                    | Puzzle game port                                   |
| Awaria (NeutroTeam) · `com.NeutroTeam.Awaria`                                          | Puzzle game port (?), sideloaded                   |
| MechaBreak/Exo?? (?) · `com.bifrosttech.jump`                                          | Unknown / sideloaded                               |
| PPSSPP · `org.ppsspp.ppsspp`                                                           | PSP emulator                                       |
| RetroArch · `com.retroarch`                                                            | Multi-console emulator                             |
| SuperTuxKart · `org.supertuxkart.stk`                                                  | FOSS kart racer                                    |
| Breakout (?) · `me.lecaro.breakout`                                                    | Casual breakout                                    |
| FNF (?) · `me.funkin.fnf`                                                              | Friday Night Funkin mobile                         |
| CrossCode · `de.radicalfishgames.crosscode`                                            | Action RPG port                                    |
| Snake Reborn (?) · `com.snakereborn.app`                                               | Casual snake                                       |
| 2048 · `org.andstatus.game2048`                                                        | Sliding puzzle                                     |
| Mental Math · `com.helddertierwelt.mentalmath`                                         | Brain training                                     |
| Forkyz · `app.crossword.yourealwaysbe.forkyz`                                          | Crossword/Cryptic source pack                      |
| SGTPuzzles · `name.boyle.chris.sgtpuzzles`                                             | Simon Tatham's puzzle collection port              |
| Doodle · `xyz.zedler.patrick.doodle`                                                   | FOSS drawing app                                   |
| Memeboard (?) · `com.bluefirestudios.memeboard`                                        | Meme keyboard                                      |
| OMG Soundboard · `audio.omgsoundboard`                                                 | Sound board                                        |
| Google Calendar · `com.google.android.calendar`                                        | Planner                                            |
| Google Keep · `com.google.android.keep`                                                | Notes                                              |
| Trail Sense · `com.kylecorry.trail_sense`                                              | Outdoor toolkit (compass, barometer)               |
| Stride · `org.stridetasks.stride`                                                      | Task tracker                                       |
| Kanade · `io.alexrintt.kanade`                                                         | Unknown, sideloaded                                |
| Termix · `com.karmaa.termix`                                                           | Termux alternative (?)                             |
| LibreCuts · `com.tharunbirla.librecuts`                                                | Unknown, sideloaded                                |
| Podroid · `com.excp.podroid`                                                           | Podcast app, sideloaded                            |
| Connect Enduser · `com.connect.enduser`                                                | Unknown runtime/service, sideloaded                |
| PhotosWoooper · `com.example.photoswooper`                                             | Self-compiled dev build (`com.example.*`); review  |
| GCam (Shamim) · `com.shamim.cam`                                                       | Google Camera port                                 |
| Gboard · `com.google.android.inputmethod.latin`                                        | Keyboard                                           |
| ARCore · `com.google.ar.core`                                                          | AR runtime                                         |
| Play/Android services · `com.google.android.{safetycore,contactkeys,verifier,webview}` | System/Play user-space packages, not cleanup items |
| Office · `com.microsoft.office.officehubrow`                                           | MS Office suite                                    |

### Cloud consoles / dev

| App / Package                                        | Description                |
| ---------------------------------------------------- | -------------------------- |
| GCP Console · `com.google.android.apps.cloudconsole` | Google Cloud admin         |
| Google Cloud (?) · `com.google.android.apps.giant`   | Smart device companion (?) |
| Azure (?) · `com.microsoft.azure`                    | Azure management           |
| Authenticator · `com.azure.authenticator`            | Microsoft MFA              |
| GitHub · `com.github.android`                        | Repos and PRs              |

## Hygiene

Every routine snapshot uses `adb shell dumpsys battery` for battery state, `adb shell getprop gsm.sim.operator.alpha` for active carriers, and `adb shell pm list packages -3` for the app list. Apps found under `com.example.*` or with unreadable package names are flagged — they usually come from personal dev builds or sideloading and should be reviewed (and usually removed).

**2027-01-01 diff** vs the 2026-11-29 inventory (23 removed, 10 added, live count 222): removed **Uala**, **Takenos**, **Meru**, **Prex**, **FinityPay**, **Applemon Cash**, **Ubii**, **Todoticket**, **Card Suite Lite**, **Mercantil Seguros** (AR/VE fintech cleanup during the December reshuffle), plus **Carrefour**, **Eventbrite**, **KakaoTalk**, **LINE**, **Brave**, **Claude Aibo**, **Grok Companion**, **Yellw**, **MechaBreak/Exo**, **Snake Reborn**, **Doodle**, and unknown `uquxesec.yij`. Added: **BVC Móvil** `com.bvcmovil` (VE bank), **Fitbit** `com.fitbit.FitbitMobile`, Google Fit `com.google.android.apps.fitness`, **DroidPod** `me.hyunseob.droidpod`, **OpenCode mobile** (?) `ai.opencode.mobilecode`, and unidentified `com.macadamapp`, `me.peanut.wallet`, `net.oxog.phonebox.deskpanel` (removed 2027-01-01). Kept: **Sesame** `com.sesame.consumer` (v53.0, launcher search) and `com.application.krece` (v3.3.8, unidentified — audit).

## Related

- [[redmi-note-13-pro-5g]] — hardware reference
- [[setup-magisk-play-integrity-garnet]] — why bank/watch apps need special handling
- [[wifi-pentesting-basics]] — Wi-Fi-side security work
