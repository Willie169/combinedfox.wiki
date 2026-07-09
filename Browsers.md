### General


- For security reason, always update browser as soon as possible. Do not wait on arkenfox, Betterfox, or combinedfox.
- For security reason, always use browsers that update frequently enough. If the fork you like applies security patches too late, you may try to apply their changes via `user.js`, settings, etc.

### Linux General

- For security reason, it's recommended to install browsers managed by native package manager such as APT and DNF instead of Snap or Flatpak.

### Tor Browser

<blockquote>Tor Browser is a privacy-focused web browser that routes your traffic through the Tor network, hiding your real IP address, preventing tracking, and protecting you against surveillance and censorship. Tor Browser uses the Tor network to protect your privacy and anonymity.

Tor is a program you can run on your computer that helps keep you safe on the Internet. It protects you by bouncing your communications around a distributed network of relays run by volunteers all around the world: it prevents somebody watching your Internet connection from learning what sites you visit, and it prevents the sites you visit from learning your physical location. This set of volunteer relays is called the Tor network.</blockquote>

Tor Browser is available on both desktop and Android.

Tor Browser uses resistfingeprinting (RFP) and letterboxing as well as other anti-fingerprinting features to mitigate browser fingerprinting and protect user privacy and achieve nearly identical fingerprint across its users. Refer to [Firefox Fingerprint](#firefox-fingerprint) for more information. Expect site-breakings when using it.

It is recommended to use Tor Browser instead of normal browsers like Firefox and Brave if your thread model calls for it or for accessing hidden services.

Tor Browser includes NoScript Security Suite by default to help control JavaScript. It's strongly discouraged to install new add-ons or change configs in Tor Browser because they can compromise your privacy and security by making your fingerprint unique.

Refer to [Tor Project](www.torproject.org) for more information.

### Mullvad Browser

<blockquote>By using a trustworthy VPN in combination with a privacy-focused browser, you can put up a better resistance against the mass surveillance of today. That's why Mullvad partnered with the Tor Project to develop Mullvad Browser – a browser designed to minimize tracking and fingerprints.</blockquote>

Mullvad Browser is only available on desktop.

Mullvad Browser is roughly the Tor Browser without the Tor Network, typically used with a trustworthy VPN. Mullvad Browser uses resistfingeprinting (RFP) and letterboxing as well as other anti-fingerprinting features to mitigate browser fingerprinting and protect user privacy and achieve nearly identical fingerprint across its users. Refer to [Firefox Fingerprint](#firefox-fingerprint) for more information. Expect site-breakings when using it.

<blockquote>
Differences with Tor Browser:
- No Tor Network patches
- No multilanguage support
- No onboarding patches
- Different branding/installer metadata
- WebRTC is enabled
- Web Audio API is enabled (needed for WebRTC)
- uBlock Origin / Mullvad Browser Extension
- NoScript Cross-tab Identity Leak Protection is disabled by default
- Mullvad DoH
- A Tor Browser specific cryptocurrency targeted protection is removed
- No drag and drop protections (it's a specific proxy-bypass measure)
- No download warning popup (the one that says that you should use Tails to open downloads)
</blockquote>

Refer to [Mullvad](https://mullvad.net/en/browser) and [Tor Project](https://support.torproject.org/mullvad-browser/faqs) for more information.




### IronFox

<blockquote>
Private, secure, user first web browser for Android. https://ironfoxoss.org/

IronFox is a fork of [Divested Computing Group](https://divested.dev/)'s [Mull Browser](https://web.archive.org/web/20250113132510/https://divestos.org/pages/our_apps#mull), based on [Mozilla Firefox](https://www.firefox.com/). Our goal is to continue the legacy of Mull by providing a free and open source, privacy and security-oriented web browser for daily use.

All users are HIGHLY recommended to take a look at our [documentation](https://ironfoxoss.org/docs/), ESPECIALLY the [Limitations](https://ironfoxoss.org/docs/limitations/) and [Frequently Asked Questions](https://ironfoxoss.org/docs/faq/) pages!

IronFox uses configs from [Phoenix](https://phoenix.celenity.dev/) as well as IronFox-specific changes to harden and configure Gecko’s preferences. For more information on Phoenix’s features, please see [the documentation here](https://codeberg.org/celenity/Phoenix/wiki/Features).
</blockquote>

Refer to [IronFox documentation](https://ironfoxoss.org/docs) and [repo](https://gitlab.com/ironfox-oss/IronFox) for more information.



### Android Browsers

The link on the name of a browser is the link to its source code. The link on the store that it comes from is the link to install it.

Stores:
- [FFUpdater](https://github.com/Tobi823/ffupdater) (`de.marmaro.krt.ffupdater`) from [F-Droid](https://f-droid.org/packages/de.marmaro.krt.ffupdater): Install and update browsers. All browsers below can be installed and updated in it.
- [Droid-fy](https://github.com/Droid-ify/client) (`com.looker.droidify`) from [F-Droid](https://f-droid.org/packages/com.looker.droidify): Install apps from F-Droid repositories (hereafter referred to as F-Droid).
- [Google Play Store](https://play.google.com): App store developed by Google.Requiring a Google account. Some browsers below can be installed and updated in it.
- [Aurora Store](https://gitlab.com/AuroraOSS/AuroraStore) (`com.aurora.store`) from [F-Droid](https://f-droid.org/packages/com.aurora.store): Unofficial, FOSS client to Google Play Store without requiring login to a Google account. Some browsers below can be installed and updated in it.

Firefox and its forks:
- [Fennec F-Droid](https://gitlab.com/relan/fennecbuild) (`org.mozilla.fennec_fdroid`) from FFUpdater or [F-Droid](https://f-droid.org/packages/org.mozilla.fennec_fdroid): Based on Mozilla Firefox with proprietary bits and telemetry removed.
- [Firefox Focus](https://www.firefox.com/en-US/mobile/focus) from FFUpdater or [Google Play](https://play.google.com/store/apps/details?id=org.mozilla.focus): Essentially Firefox browser's private browsing tab.
- [Firefox Browser](https://www.mozilla.org/firefox/browsers/mobile/android) from FFUpdater or [Google Play](https://play.google.com/store/apps/details?id=org.mozilla.firefox): Mozilla Firefox. `about:config` not accessible.
- [Firefox Klar](https://support.mozilla.org/en-US/kb/what-firefox-klar-android) from FFUpdater or [Google Play](https://play.google.com/store/apps/details?id=org.mozilla.klar): Firefox Focus with a different name in German and telemetry disabled by default.
- [IronFox](https://gitlab.com/ironfox-oss/IronFox) from FFUpdater: Continuation of Divested Computing Group's Mull Browser, based on Mozilla Firefox. Hardened with [Phonix](https://codeberg.org/celenity/Phoenix) for privacy and security.
- [Tor Browser](https://gitlab.torproject.org/tpo/applications/tor-browser) from FFUpdater, [Google Play](https://play.google.com/store/apps/details?id=org.torproject.torbrowser), or [F-Droid](https://droidify.app/app/?id=org.torproject.torbrowser&repo_address=https://guardianproject.info/fdroid/archive): Based on Mozilla Firefox. For advanced user only. Some sites and functions may break. Refer to [Tor Browser](#tor-browser) section.

Chromium forks:
- [Vanadium](https://github.com/GrapheneOS/Vanadium): Based on Chromium. For GrapheneOS only. Refer to [GrapheneOS](https://grapheneos.org/features#vanadium).
- [Brave Browser](https://brave.com): Based on Chromium. Currently doesn't support extensions.
- [Cromite](https://github.com/uazo/cromite): Based on Chromium. Supports manifest V2 (needed by uBlock Origin) and extensions (experimental).

Since Firefox Multi-Account Containers (MAC) doesn't support Android, you can use multiple browsers to achieve similar functionality. Besides different browsers, Work Profile (in contrast to Personal Profile) can provide the second instance for each browser. I recommend using [Insular](https://gitlab.com/secure-system/Insular) (`com.oasisfeng.island.fdroid`) from [F-Droid](https://f-droid.org/packages/com.oasisfeng.island.fdroid) or [Shelter](https://gitea.angry.im/PeterCxy/Shelter) (`net.typeblog.shelter`) from [F-Droid](https://droidify.app/app/?id=net.typeblog.shelter&repo_address=https://fdroid.typeblog.net) to manage Work Profile.

For people with higher threat models, note that Firefox and its forks on Android are less secure than Chromium-based browsers (refer to [GrapheneOS](https://grapheneos.org/usage#web-browsing) and [madaidans](https://madaidans-insecurities.github.io/firefox-chromium.html)), while Chromium-based browser might lack enough privacy features.

### Desktop Browsers

- [Firefox Browser](https://www.firefox.com): Mozilla Firefox. My default browser. If you are Debian derivatives users, you may want to checkout my [switch-firefox-from-snap-to-deb](https://github.com/Willie169/switch-firefox-from-snap-to-deb) repo.
- [Brave Browser](https://brave.com): Based on Chromium.
- [LibreWolf](https://librewolf.net): Based on Mozilla Firefox. For advanced user only. LibreWolf is designed to increase protection against tracking and fingerprinting techniques, while also including a few security improvements. It has [resistfingeprinting (RFP)](https://support.mozilla.org/en-US/kb/resist-fingerprinting) enabled and sends referrer only when the full hostnames match (`network.http.referer.XOriginPolicy=2`). Some sites and functions may break.
- [Tor Browser](https://torproject.org): Based on Mozilla Firefox. For advanced user only. Some sites and functions may break. Refer to [Tor Browser](#tor-browser) section.
- [Mullvad Browser](https://mullvad.net/en/browser): Based on Mozilla Firefox. For advanced user only. Some sites and functions may break. Refer to [Mullvad Browser](#mullvad-browser) section.

The fingerprint and tracking resistance of Firefox forks is Firefox Browser without Enhanced Tracking Protection (ETP) Strict Mode < Firefox Browser with Enhanced Tracking Protection (ETP) Strict Mode < LibreWolf < Mullvad Browser with a trustworthy VPN = Tor Browser, while the likelihood of breaking sites and functions is the same.

Next: [Extensions](https://github.com/Willie169/combinedfox/wiki/Extensions)
