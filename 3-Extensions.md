### Introduction

Here, suggested extensions for Firefox-based browsers for desktop and Android are listed. My Settings and Remarks columns contain my settings file and remarks such as what my settings do and what extensions are replaced by that extension.

For Android, if an extension is shown as un available, click Desktop site and ensure the link starts with `https://addons.mozilla.org/en-US/firefox` instead of `https://addons.mozilla.org/en-US/android` (en-US may be replaced with other languages), then the Add to Firefox button may become clickable. Those need this will be labeled Android (Desktop) below. However, Firefox for Android lacks many APIs needed by some extensions. Thus, being able to be added doesn't imply being able to function.

### Security

According to [arkenfox wiki 4.1 Extensions](https://github.com/arkenfox/user.js/wiki/4.1-Extensions),

> We recommend keeping extensions to a minimum: they have [privileged access](https://blog.mozilla.org/attack-and-defense/2020/06/10/understanding-web-security-checks-in-firefox-part-1/) within your browser, require you to trust the developer, can make you [stand out](https://en.wikipedia.org/wiki/Device_fingerprint#Browser_fingerprint), and [weaken](https://groups.google.com/a/chromium.org/g/chromium-extensions/c/0ei-UCHNm34/m/lDaXwQhzBAAJ) site isolation. For those interested, [here](https://palant.info/categories/extension-security-basics/) is an ongoing series on the basics of browser extension security by Wladimir Palant.

The following extensions or functionalities of extensions should not be used:

- Privacy Badger: It sends Do Not Track (DNT) HTTP header and is redundant with Enhanced Tracking Protection (ETP) Strict mode and uBlock Origin. Refer to [Do Not Track (DNT) and Global Privacy Control (GPC)](#do-not-track-dnt-and-global-privacy-control-gpc) section for more information.
- Cookie or supercookie-related ones that don't work well with Total Cookie Protection (TCP) / dynamic First Party Isolation (dFPI), State Partitioning, and/or Multi-Account Containers, such as Cookie AutoDelete: I recommend using Cookie Manager instead. Refer to [Cookie Manager](#cookie-manager) and [Cookies and Supercookies](#cookies-and-supercookies) section for more information.
- uMatrix: It is no longer maintained and redundant with uBlock Origin and Header Editor. Refer to [uBlock Origin](#ublock-origin) and [Header Editor](#header-editor) for more information.
- Ghostery – Privacy Ad Blocker, Disconnect, AdGuard AdBlocker, and other advertising, trackers, and/or pop-ups blockers: They are redundant with Enhanced Tracking Protection (ETP) Strict mode and uBlock Origin.
- Fingerprint protection ones except CanvasBlocker: They may be fingerprinted and may break sites and functionalites, but most of them can't protect what they're trying to protect. Also, using more than one methods to protect one metric can cause significant performance issue. Refer to [Fingerprint Protection Extensions](#fingerprint-protection-extensions) for more information.
- LocalCDN, Decentraleyes, and other Content Delivery Network (CDN) emulation ones: They may break some sites and may be fingerprinted [according to cypherpunks, a Tor Project developer](https://gitlab.torproject.org/tpo/applications/tor-browser/-/work_items/22089#note_2639594).

Refer to [Extension-Security-Basics by Wladimir Palant](https://palant.info/categories/extension-security-basics) for more information.

Regarding Content-Security-Policy (CSP) headers confliction among extensions that you may see from some sources, the bug has been resolved. Refer to [Bug 1462989](https://bugzilla.mozilla.org/show_bug.cgi?id=1462989), [Bug 1477696](https://bugzilla.mozilla.org/show_bug.cgi?id=1477696), and [CanvasBlocker issue 214](https://github.com/kkapsner/CanvasBlocker/issues/214) for more information.

### uBlock Origin

uBlock Origin is a must.

<table>
<tr><th>Name</th><th>Source Code</th><th>Desktop</th><th>Android</th><th>My Settings and Remarks</th><th>Self Description</th></tr>
<tr><td>uBlock Origin</td><td><a href="https://github.com/gorhill/uBlock">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/ublock-origin">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/ublock-origin">Android</a></td><td>My settings is <a href="my-ublock-backup.txt">my-ublock-backup.txt</a>, which uses <a href="https://github.com/gorhill/uBlock/wiki/Dynamic-filtering:-Benefits-of-blocking-3rd-party-iframe-tags">dynamic filtering of third-party iframe tags</a> enhanced easy mode to avoid site breaking, <a href="https://gitlab.com/celenityy/BadBlock/-/raw/pages/hardened/block-page-visibility.txt">Block Page Visibility</a> to allow background audio/vedio playback, [combinedfox filters - social media](https://raw.githubusercontent.com/wiki/Willie169/combinedfox/filterlists/social-media.txt), and more. A lot of lists including some large and complex lists are used in it, which may slow down site loading for devices with limited resources. Try to disable some lists if you encounter performance issue. For people with higher threat model, consider [higher blocking mode of uBlock Origin](https://github.com/gorhill/uBlock/wiki/Blocking-mode) but expect some site breakings. Refer to <a href="https://github.com/gorhill/uBlock/wiki">uBlock Origin wiki</a> for more information.</td><td>Finally, an efficient wide-spectrum content blocker. Easy on CPU and memory.</td></tr>
</table>

### Fingerprint Protection Extensions

CanvasBlocker extension can be used to spoof more metrics than built-in Fingerprinting Protection (FPP).

<table>
<tr><th>Name</th><th>Source Code</th><th>Desktop</th><th>Android</th><th>My Settings and Remarks</th><th>Self Description</th></tr>
<tr><td>CanvasBlocker</td><td><a href="https://github.com/kkapsner/CanvasBlocker">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/canvasblocker">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/canvasblocker">Android</a></td><td><a href="CanvasBlocker-settings.json">CanvasBlocker-settings.json</a> is my settings. To apply it, go to <a href="https://github.com/Willie169/combinedfox/raw/refs/heads/main/CanvasBlocker-settings.json">https://github.com/Willie169/combinedfox/raw/refs/heads/main/CanvasBlocker-settings.json</a> to download the file, go to options page by clicking the hyperlink in the welcome page or clicking Preferences of the extension, click Load in CanvasBlocker settings export, and select the file.</td><td>Alters some JS APIs to prevent fingerprinting.</td></tr>
</table>

Reasons of using and not using each CanvasBlocker option in my settings:
- Canvas API except WebGL (not used): It is already covered by CanvasRandomization and EfficientCanvasRandomization of fingerprintingProtection / Fingerprinting Protection (FPP).
- WebGL in Canvas API (used):
  > webgl, like canvas, is the intersection of a lot of entropy (math, gpu, anything fonts, anything css eg colors, etc) along with other entropy such as your graphics card info, parameters and values.
  according to [arkenfox issue 1657](https://github.com/arkenfox/user.js/issues/1657) and [1804](https://github.com/arkenfox/user.js/issues/1804), and that WebGL is enabled by default and not disabled by default in arkenfox (pref 4520) and combinedfox.
- Audio API (used): It is fingerprintable according to [Princeton Web Census](https://webtransparency.cs.princeton.edu/webcensus/#audio-fp). Do not use if you're using resistfingeprinting / Resist Fingerprinting (RFP) since <q>The Audio Context latency is fixed, and the number of maximum channels is reported as 2.</q> in it, which makes audio metrics equivalent to your machine architecture, which can't be spoofed with JavaScript enabled, and thus spoofing audio API can actually move you to a smaller bucket, according to [arkenfox issue 1701](https://github.com/arkenfox/user.js/issues/1701).
- History API (not used): It doesn't help privacy, security, anonymity, etc. and is remove from arkenfox, according to [arkenfox issue 808](https://github.com/arkenfox/user.js/issues/808).
- Window API (not used): `window.opener` is already protected by Firefox according to [About rel=noopener by Mathias Bynens](https://mathiasbynens.github.io/rel-noopener). `window.name` is already protected by Firefox according to [PrivacyTests.org](https://privacytests.org).
- DOMRect API and TextMetrics API (not used): They are already covered by FontVisibilityLangPack of fingerprintingProtection / Fingerprinting Protection (FPP).
- SVG API (not used): Spoofing it breaks some sites.
- Navigator API (not used): It is already covered by NavigatorHWConcurrencyTiered of fingerprintingProtection / Fingerprinting Protection (FPP).
- Screen API (not used): It is already covered by ScreenAvailToResolution of fingerprintingProtection / Fingerprinting Protection (FPP).
- Block data URL pages (not used): CanvasBlocker settings page claims that
  > Data URL pages cannot be protected against fingerprinting (see https://bugzilla.mozilla.org/show_bug.cgi?id=1475831). Blocking them prevents the real fingerprint to reach any server.
  but [Bug 1475831](https://bugzilla.mozilla.org/show_bug.cgi?id=1475831) has actually been resolved.

The built-in fingerprintingProtection / Fingerprinting Protection (FPP) is more robust and performant and defeats naive scripts, according to [arkenfox issue 1775](https://github.com/arkenfox/user.js/issues/1775). resistfingeprinting / Resist Fingerprinting (RFP) is more powerful by standarding fingerprints of its users to fewer buckets with the cost of breaking some sites. Thus, we should not use extensions to handle those covered in them when using them. Refer to [Fingerprint](#fingerprint) section for more information.

This is also consistent with arkenfox's recommendation before FPP is used, at which it recommends using CanvasBlocker and

> Randomize canvas and audio, maybe webgl if you use that: the rest is not needed

according to [arkenfox wiki 4.1 Extensions at commit a13507d59fcdda5494684b601c333a2467403417](https://github.com/arkenfox/user.js/wiki/4.1-Extensions/a13507d59fcdda5494684b601c333a2467403417).

### Optional

<table>
<tr><th>Name</th><th>Source Code</th><th>Desktop</th><th>Android</th<th>My Settings and Remarks</th><th>Self Description</th></tr>
<tr><td>Bitwarden Password Manager</td><td><a href="https://github.com/bitwarden/clients">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/bitwarden-password-manager">Desktop</a></td><td>No need on Android. Use <a href="https://github.com/bitwarden/android">native app</a> from <a href="https://droidify.app/app/?id=com.x8bit.bitwarden&repo_address=https://mobileapp.bitwarden.com/fdroid/repo">F-Droid</a> or <a href="https://play.google.com/store/apps/details?id=com.x8bit.bitwarden">Google Play Store</a> instead.</td><td>Do not use the browsers' built-in password managers. They are not as secure as dedicated password managers. I recommend those recommended by <a href="https://www.privacyguides.org/en/passwords">Privacy Guides</a>.</td><td>At home, at work, or on the go, Bitwarden easily secures all your passwords, passkeys, and sensitive information.</td></tr>
<tr><td>ClearURLs</td><td><a href="https://github.com/ClearURLs/Addon">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/clearurls">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/clearurls">Android</a></td><td></td><td>Removes tracking elements from URLs.</td></tr>
<tr id="cookie-manager"><td>Cookie Manager</td><td><a href="https://github.com/Rob--W/cookie-manager">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/a-cookie-manager">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/a-cookie-manager">Android</a></td><td><blockquote>
By default, the Cookie Manager opens when the extension starts up. You can also turn off the automatic opening.

Supported features:
<ul>
<li>Viewing all cookies</li>
<li>Querying cookies by any combination of url, domain, path, cookie content (name/value), httpOnly/secure/sameSite/session flags, expiration time range.</li>
<li>Recognizes cookie jars (default, private browsing mode, container tabs aka userContext).</li>
<li>Allows you to remove individual cookies, or all matching cookies with one click.</li>
<li>Supports Firefox for Android (Fenix)</li>
<li>Supports the TOR Browser (and first-party domain cookies)</li>
<li>Supports partitioned cookies (known as State Partitioning or Total Cookie Protection)</li>
<li>Add cookies</li>
<li>Edit cookies</li>
<li>Import / export cookies
<ul>
<li>JSON format for backup and restoration purposes.</li>
<li>Netscape HTTP Cookie File format for use with other tools like curl and wget.</li>
</ul>
</li>
<li>Copying cookies to a different cookie jar</li>
<li>Whitelisting cookies</li>
</ul>
</blockquote>
<p>Refer to <a href="#cookies-and-supercookies">Cookies and Supercookies</a> section.</p></td><td>An efficient cookie manager. View, edit, delete and search for cookies. Supports private mode and Firefox mobile too. Designed for privacy and security aware users. Enable this extension to open the cookie manager, disable it if you are done.</td></tr>
<tr><td>Copy Link Text</td><td><a href="https://github.com/AbdellahSlimani/copy-link-text">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/copy-link-text-sytelix">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/copy-link-text-sytelix">Android</a></td><td></td><td>The only extension that lets you effortlessly copy link text on both desktop and mobile—via right-click, Alt+C shortcut, or Copy mode activation.</td></tr>
<tr><td>Ctrl + Shift + C Should Copy</td><td><a href="https://github.com/jscher2000/Ctrl-Shift-C-Should-Copy">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/ctrl-shift-c-should-copy">Desktop</a></td><td>No need on Android.</td><td>Use if you want Ctrl+Shift+C to copy.</td><td>Intercepts Ctrl+Shift+C, blocks opening developer tools, and copies the selection to the clipboard.</td></tr>
<tr><td>Download All Images</td><td><a href="https://github.com/belaviyo/save-images">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/save-all-images-webextension">Desktop</a></td><td>Not available on Android.</td><td></td><td>Easily save images with a wide range of customization features, such as file size, dimensions, and image type.</td></tr>
<tr><td>Firefox Multi-Account Containers</td><td><a href="https://github.com/mozilla/multi-account-containers">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/multi-account-containers">Desktop</a></td><td>Not available on Android due to <a href="https://bugzilla.mozilla.org/show_bug.cgi?id=1807456">Bug 1807456</a>. See <a href="#android-browsers"</a>Android Browsers</a> for instructions.</td><td>Use if you want to keep different set of cookies such as login info for a site. Refer to <a href="#cookies-and-supercookies">Cookies and Supercookies</a> section.</td><td>Firefox Multi-Account Containers lets you keep parts of your online life separated into color-coded tabs. Cookies are separated by container, allowing you to use the web with multiple accounts and integrate Mozilla VPN for an extra layer of privacy.</td></tr>
<tr><td>Firefox Relay</td><td><a href="https://github.com/mozilla/fx-private-relay-add-on">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/private-relay">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/private-relay">Android</a></td><td>Need login to Mozilla account.</td><td>Firefox Relay lets you generate email aliases that forward to your real inbox. Use it to hide your real email address and protect yourself from hackers and unwanted mail.</td></tr>
<tr><td>floccus</td><td><a href="https://github.com/floccusaddon/floccus">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/floccus">Desktop</a></td><td><blockquote>Floccus requires specific bookmarks APIs, however, which have not been implemented in Firefox for Android yet. So, we still wait, but the waiting won't be long.</blockquote></td><td>You can sync with Nextcloud Bookmarks (cannot make use of end-to-end encryption), with Linkwarden (cannot make use of end-to-end encryption and does not support keeping the order of bookmarks across syncs), with Karakeep (cannot make use of end-to-end encryption and does not support keeping the order of bookmarks across syncs), via WebDAV (can choose to use end-to-end encryption), via Git over HTTPS (can not make use of end-to-end encryption and currently not available in the mobile app), and via Google Drive (can choose to use end-to-end encryption), and via Dropbox (can choose to use end-to-end encryption).

The Android app floccus bookmark sync is available on [F-Droid](https://f-droid.org/packages/org.handmadeideas.floccus), [GitHub release](https://github.com/floccusaddon/floccus/releases), and [Google Play Store](https://play.google.com/store/apps/details?id=org.handmadeideas.floccus).</td><td>Securely synchronize bookmarks across Chrome, Firefox, Edge, and more using your own cloud storage.</td></tr>
<tr><td>Force Copy</td><td><a href="https://github.com/WindrunnerMax/TKScript">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/force-copy">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/force-copy">Android</a></td><td>Do not use Start since it may break some sites. It's recommended to use Once when you need.</td><td>Force Copy professionally circumvents limitations pertaining to Web Copying, Keyboard Usage, and Right-click Functionalities, facilitating an unhindered browsing experience. Open Source Project: https://github.com/WindrunnerMax/TKScript.</td></tr>
<tr id="header-editor"><td>Header Editor</td><td><a href="https://github.com/FirefoxBar/HeaderEditor">GitHub</a><td><a href="https://addons.mozilla.org/en-US/firefox/addon/header-editor">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/header-editor">Android (Desktop)</a></td><td>My rules are in <a href"HE.json">HE.json</a>, which contains the following rules:
<ul>
<li>Redirect X to XCancel: Redirect x.com and twitter.com to xcancel.com.</li>
<li>Brave Search Disable AI: Disable AI summary in Brave Search unless summary parameter is already set.</li>
<li>Google Search Disable AI: Disable AI Overviews in Google Search unless udm parameter is already set.</li>
<li>YouTube User-Agent Spoof to Windows Chrome: Spoof User-Agent to Windows Chrome on YouTube.</li>
</ul>
</td><td>It can replace domain-based redirecting extensions and User-Agent changing extensions with more powerful features such as regular expression matching. Be careful to not unwantedly alter your fingerprints.</td><td>Manage browser's requests, include modify the request headers and response headers, redirect requests, cancel requests</td></tr>
<tr><td>MobiDevTools</td><td><a href="https://sourceforge.net/projects/mobidevtools">SourceForge</a></td><td>No need on desktop.</td><td><a href="https://addons.mozilla.org/en-US/android/addon/mobidevtools">Android</a></td><td></td><td>an extension that adds Eruda developer tools to Firefox Android. Lets you use the console, inspect elements, and network monitor on your phone</td></tr>
<tr><td>NoScript Security Suite</td><td><a href="https://github.com/hackademix/noscript">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/noscript">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/noscript">Android</a></td><td>Despite that its functionality is largely covered by uBlock Origin and preferences, when your intended behavior is simply block unless manually allowed, NoScript Security Suite may be easier to use. If that's not what you want, you probably should not use this extension and should use uBlock Origin instead.</td><td>The best security you can get in a web browser! Allow potentially malicious web content to run only from sites you trust. Protect yourself against XSS other web security exploits.</td>
<tr><td>Plasma Integration</td><td><a href="https://invent.kde.org/plasma/plasma-browser-integration">KDE's GitLab</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/plasma-integration">Desktop</a></td><td>No need on Android.</td><td>Use if you are use KDE Plasma desktop environment. No need otherwise.</td><td>Multitask efficiently by controlling browser functions from the Plasma desktop.</td></tr>
<tr><td>Read Aloud: A Text to Speech Voice Reader</td><td><a href="https://github.com/ken107/read-aloud">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/read-aloud">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/read-aloud">Android</a></td><td></td><td>Read out loud the current web-page article with one click. Supports 40+ languages.</td></tr>
<tr><td>Redirect AMP to HTML</td><td><a href="https://github.com/da2x/amp2html">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/amp2html">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/amp2html">Android</a></td><td></td><td>Automatically redirects AMP pages to the regular web page variant.</td></tr>
<tr><td>Return YouTube Dislike</td><td><a href="https://github.com/Anarios/return-youtube-dislike">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/return-youtube-dislikes">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/return-youtube-dislikes">Android (Desktop)</a></td><td></td><td>Returns ability to see dislike statistics on youtube</td></tr>
<tr><td>Search by Image</td><td><a href="https://github.com/dessant/search-by-image">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/search_by_image">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/search_by_image">Android</a></td><td></td><td>A powerful reverse image search tool, with support for various search engines, such as Google, Bing, Yandex, Baidu and TinEye.</td></tr>
<tr><td>TWP - Translate Web Pages</td><td><a href="https://github.com/FilipePS/Traduzir-paginas-web">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/traduzir-paginas-web">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/traduzir-paginas-web">Android</a></td><td><blockquote>Privacy policy: We do not collect any information. However, to translate, the contents of the web pages will be sent to Google or Yandex servers.</blockquote></td><td>Translate your page in real time using Google, Bing or Yandex. It is not necessary to open new tabs.</td></tr>
<tr><td>Ultra Volume Booster</td><td><a href="https://github.com/R3DHULK/Ultra-Volume-Booster">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/ultra-volume-booster">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/ultra-volume-booster">Android</a></td><td></td><td>Boost audio volume up to 1000% with a sleek dark glassmorphism UI</td></tr>
<tr><td>Violentmonkey</td><td><a href="https://github.com/Violentmonkey/Violentmonkey">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/violentmonkey">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/violentmonkey">Android</a></td><td><p>My settings and installed scripts are in <a href="violentmonkey.zip">violentmonkey.zip</a>, which includes installed scripts <a href="https://greasyfork.org/zh-CN/scripts/378351-csdngreener-csdn%E5%B9%BF%E5%91%8A%E5%AE%8C%E5%85%A8%E8%BF%87%E6%BB%A4-%E5%85%8D%E7%99%BB%E5%BD%95-%E4%B8%AA%E6%80%A7%E5%8C%96%E6%8E%92%E7%89%88-%E6%9C%80%E5%BC%BA%E8%80%81%E7%89%8C%E8%84%9A%E6%9C%AC-%E6%8C%81%E7%BB%AD%E6%9B%B4%E6%96%B0">最强的老牌脚本CSDNGreener：CSDN广告完全过滤、人性化脚本优化</a> (homepage: <a href="https://github.com/adlered/CSDNGreener">CSDNGreener GitHub</a>) and <a href="https://userscripts.adtidy.org/release/adguard-extra/1.0/adguard-extra.user.js">AdGuard Extra</a> (homepage: <a href="https://github.com/AdguardTeam/AdGuardExtra">AdGuardExtra GitHub</a>).</p><p>This is my only recommended extension for userscript support since many userscripts don't function correctly under Greasemonkey, and Tampermonkey is no longer open source.</p></td><td>Userscript support for browsers, open source.</td></tr>
<tr><td>Web Archives</td><td><a href="https://github.com/dessant/web-archives">GitHub</a></td><td><a href="https://addons.mozilla.org/en-US/firefox/addon/view-page-archive">Desktop</a></td><td><a href="https://addons.mozilla.org/en-US/android/addon/view-page-archive">Android</a></td><td></td><td>View archived and cached versions of web pages on various search engines, such as the Wayback Machine and Archive․is.</td></tr>
</table>

Next: [4. Search Engines](https://github.com/Willie169/combinedfox/wiki/4-Search-Engines)
