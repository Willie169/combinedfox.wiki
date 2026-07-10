### General

- The instructions don't apply on iOS.
- For security reason, always update browser as soon as possible. Do not wait on arkenfox, Betterfox, or combinedfox.
- For security reason, always use browsers that update frequently enough. If the fork you like applies security patches too late, you may try to apply their changes via `user.js`, settings, etc.
- On Linux, for security reason, it's recommended to install browsers managed by native package manager such as APT and DNF instead of Snap or Flatpak.
- We discourage connecting over Tor on browsers other than Tor Browser and discourage applying any `user.js` on Tor Browser or Mullvad Browser. Use Tor Browser or Mullvad Browser with a truthworthy VPN if your threat model calls for it or for accessing hidden services. Read [Tor Browser](#tor-browser) and [Mullvad Browser](#mullvad-browser) sections for more information.
- For people with higher threat models, note that Firefox-based browsers are less secure than Chromium-based browsers in terms of sandboxing on Linux and Android and exploit mitigations. Refer to [madaidans](https://madaidans-insecurities.github.io/firefox-chromium.html) and [GrapheneOS](https://grapheneos.org/usage#web-browsing) for more information. However, Chromium-based browsers might lack enough privacy features for some people.

### Android

The following stores can be used to install and update browsers on Android:
- [FFUpdater](https://github.com/Tobi823/ffupdater) (`de.marmaro.krt.ffupdater`) from [F-Droid](https://f-droid.org/packages/de.marmaro.krt.ffupdater): Install and update browsers.
- [F-Droid](https://gitlab.com/fdroid/fdroidclient) from [F-Droid](https://f-droid.org/en/packages/org.fdroid.fdroid), [F-Droid Basic](https://gitlab.com/fdroid/fdroidclient) from [F-Droid](https://f-droid.org/en/packages/org.fdroid.basic), [Droid-fy](https://github.com/Droid-ify/client) (`com.looker.droidify`) from [F-Droid](https://f-droid.org/packages/com.looker.droidify): Install and update apps from F-Droid repositories.
- [Obtainium](https://github.com/ImranR98/Obtainium) (`dev.imranr.obtainium`): Install and update apps from multiple sources such as GitHub and GitLab releases.
- [Google Play Store](https://play.google.com): Requiring a Google account.
- [Aurora Store](https://gitlab.com/AuroraOSS/AuroraStore) (`com.aurora.store`) from [F-Droid](https://f-droid.org/packages/com.aurora.store): Unofficial, FOSS client to Google Play Store without requiring login to a Google account.

Since Firefox Multi-Account Containers (MAC) doesn't support Android due to <a href="https://bugzilla.mozilla.org/show_bug.cgi?id=1807456">Bug 1807456</a>, you can use multiple browsers to achieve similar functionality. Besides different apps, work profile (in contrast to Personal Profile) can provide a second instance for each app. I recommend using [Insular](https://gitlab.com/secure-system/Insular) (`com.oasisfeng.island.fdroid`) from [F-Droid](https://f-droid.org/packages/com.oasisfeng.island.fdroid) or [Shelter](https://gitea.angry.im/PeterCxy/Shelter) (`net.typeblog.shelter`) from [F-Droid](https://droidify.app/app/?id=net.typeblog.shelter&repo_address=https://fdroid.typeblog.net) to manage work profile.

### Tor Browser

Tor Browser is available on both desktop and Android.

<blockquote>Tor Browser is a privacy-focused web browser that routes your traffic through the Tor network, hiding your real IP address, preventing tracking, and protecting you against surveillance and censorship. Tor Browser uses the Tor network to protect your privacy and anonymity.

Tor is a program you can run on your computer that helps keep you safe on the Internet. It protects you by bouncing your communications around a distributed network of relays run by volunteers all around the world: it prevents somebody watching your Internet connection from learning what sites you visit, and it prevents the sites you visit from learning your physical location. This set of volunteer relays is called the Tor network.</blockquote>

Tor Browser uses resistfingeprinting (RFP) and letterboxing as well as other anti-fingerprinting features to mitigate browser fingerprinting and protect user privacy and achieve nearly identical fingerprint across its users. Refer to [Firefox Fingerprint](#firefox-fingerprint) for more information. Expect site-breakings when using it.

Tor Browser includes NoScript Security Suite by default to help control JavaScript. It's strongly discouraged to install new add-ons or change configs in Tor Browser because they can compromise your privacy and security by making your fingerprint unique.

Refer to [Tor Project](www.torproject.org) for more information.

### Mullvad Browser

Mullvad Browser is only available on desktop.

<blockquote>By using a trustworthy VPN in combination with a privacy-focused browser, you can put up a better resistance against the mass surveillance of today. That's why Mullvad partnered with the Tor Project to develop Mullvad Browser – a browser designed to minimize tracking and fingerprints.</blockquote>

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

IronFox is only available on Android.

<blockquote>IronFox is a fork of [Divested Computing Group](https://divested.dev/)'s [Mull Browser](https://web.archive.org/web/20250113132510/https://divestos.org/pages/our_apps#mull), based on [Mozilla Firefox](https://www.firefox.com/). Our goal is to continue the legacy of Mull by providing a free and open source, privacy and security-oriented web browser for daily use.

All users are HIGHLY recommended to take a look at our [documentation](https://ironfoxoss.org/docs/), ESPECIALLY the [Limitations](https://ironfoxoss.org/docs/limitations/) and [Frequently Asked Questions](https://ironfoxoss.org/docs/faq/) pages!

IronFox uses configs from [Phoenix](https://phoenix.celenity.dev/) as well as IronFox-specific changes to harden and configure Gecko’s preferences. For more information on Phoenix’s features, please see [the documentation here](https://codeberg.org/celenity/Phoenix/wiki/Features).</blockquote>

Refer to [IronFox documentation](https://ironfoxoss.org/docs) and [repo](https://gitlab.com/ironfox-oss/IronFox) for more information.

### Fennec F-Droid

Fennec F-Droid is only available on Android.

Fennec F-Droid browser is based on the latest Mozilla Firefox release. It has proprietary bits and telemetry removed, but still connects to various Mozilla services that can track users.

Next: [Extensions](https://github.com/Willie169/combinedfox/wiki/Extensions)
