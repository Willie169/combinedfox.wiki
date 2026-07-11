### User.js

A `user.js` file is a Javascript file in your profile folder used to set preferences for that profile when Firefox starts. You can update the user.js while Firefox is open, it is only read when Firefox starts. If a preference set in `user.js` is changed in <about:config>, it will be overridden back to the value set in `user.js` when Firefox starts next time. Each preference must follow Mozilla's syntax, which is `user_pref("prefname", value);` (note that the semicolon is required), where `prefname` is a string, and there are three main types of values:
- Boolean: `true` or `false` without quotes.
- Integer: a number without quotes, e.g., 6.
- String: a string quoted with `""`, e.g., `"https://www.duckduckgo.com"`.

A line starting with `//` is a single-line comment. Lines quoted with `/*` and `*/` are a multi-line comment. Comments are skipped when loading.

A `user.js` applies prefs in the order they are written. If a preference is listed multiple times, then the last value would override the others.

### Terms

The follwing terms are used accross this repo:
- Firefox may refer to with Firefox-based browsers.
- Chromium may refer to Chromium-based browsers.
- Dekstop refers to macOS, Linux, and Windows.

### Targets of combinedfox user.js

The combinedfox `user.js` is designed specifically for Firefox-based browsers for Desktop for daily browsing for privacy, security, and usability.

We discourage connecting over Tor on browsers other than Tor Browser and discourage applying any `user.js` on Tor Browser or Mullvad Browser. Use Tor Browser or Mullvad Browser with a truthworthy VPN if your threat model calls for it or for accessing hidden services. Read [Tor Browser](#tor-browser) and [Mullvad Browser](#mullvad-browser) sections for more information.

Enhanced Tracking Protection (ETP) is set to Strict mode with `user_pref("browser.contentblocking.category", "strict");` and overriding it is not supported.

Android is not supported. Refer to [Android](https://github.com/Willie169/combinedfox/wiki/Android) for more information.

### Content of combinedfox user.js

combinedfox contains the following content applied in the following order (the later overrides the former):
- [arkenfox user.js](https://raw.githubusercontent.com/arkenfox/user.js/refs/heads/master/user.js)
- [Betterfox Peskyfox.js](https://github.com/yokoffing/Betterfox/raw/refs/heads/main/Peskyfox.js)
- [combinedfox overrides for arkenfox user.js arkenfox-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/arkenfox-overrides.js)
- [combinedfox overrides for Betterfox Peskyfox.js Peskyfox-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/Peskyfox-overrides.js)
- [combinedfox extra overrides extra-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/extra-overrides.js)
- Your overrides.

### Target of combinedfox instructions and extensions settings

The combinedfox instructions and extensions settings in this wiki cover Firefox-based browsers for desktop and Android.

For iOS, most of them don't apply.

For those differ accross Enhanced Tracking Protection (ETP) modes, Strict Mode is assumed if not otherwise specified.


- Always update browser as soon as possible and always use browsers that update frequently enough. Do not wait on arkenfox, Betterfox, or combinedfox. Avoid small forks since they may result in delayed updates and what they accomplish can generally be accomplished through other means such as configs, `user.js`, and extensions. Remember that your browser is one of the most security-sensitive components in your digital life. The most notable secure forks are Tor Browser and Mullvad Browser. Read [Tor Browser](#tor-browser) and [Mullvad Browser](#mullvad-browser) sections for more information. Another exception is Android. The risks still apply, but due to the limitations of what can be configured on Firefox for Android, forks such as such as Fennec F-Droid and IronFox can provide benefits that may offset these risks. Read [Fennec F-Droid](#fennec-fdroid) and [IronFox](#ironfox) sections for more information.
- We discourage connecting over Tor on browsers other than Tor Browser and discourage applying any `user.js` on Tor Browser or Mullvad Browser. Use Tor Browser or Mullvad Browser with a truthworthy VPN if your threat model calls for it or for accessing hidden services. Read [Tor Browser](#tor-browser) and [Mullvad Browser](#mullvad-browser) sections for more information.
- On Linux, it's generally discouraged to install browsers from Snap or Flatpak since sandboxing uses unprivileged user namespaces when creating new processes for enforcing more security, which are not available when installed from Snap or Flatpak.
- For people with higher threat models, note that Firefox-based browsers are less secure than Chromium-based browsers in terms of sandboxing on Linux and Android and exploit mitigations. Refer to [madaidans](https://madaidans-insecurities.github.io/firefox-chromium.html) and [GrapheneOS](https://grapheneos.org/usage#web-browsing) for more information. However, also note that Chromium-based browsers might lack enough privacy features for some people.
- The following stores can be used to install and update browsers on Android:
  - [FFUpdater](https://github.com/Tobi823/ffupdater) (`de.marmaro.krt.ffupdater`) from [F-Droid](https://f-droid.org/packages/de.marmaro.krt.ffupdater): Install and update browsers.
  - [F-Droid](https://gitlab.com/fdroid/fdroidclient) from [F-Droid](https://f-droid.org/en/packages/org.fdroid.fdroid), [F-Droid Basic](https://gitlab.com/fdroid/fdroidclient) from [F-Droid](https://f-droid.org/en/packages/org.fdroid.basic), [Droid-fy](https://github.com/Droid-ify/client) (`com.looker.droidify`) from [F-Droid](https://f-droid.org/packages/com.looker.droidify): Install and update apps from F-Droid repositories.
  - [Obtainium](https://github.com/ImranR98/Obtainium) (`dev.imranr.obtainium`): Install and update apps from multiple sources such as GitHub and GitLab releases.
  - [Google Play Store](https://play.google.com): Requiring a Google account.
  - [Aurora Store](https://gitlab.com/AuroraOSS/AuroraStore) (`com.aurora.store`) from [F-Droid](https://f-droid.org/packages/com.aurora.store): Unofficial, FOSS client to Google Play Store without requiring login to a Google account.
- Since Firefox Multi-Account Containers (MAC) doesn't support Android due to <a href="https://bugzilla.mozilla.org/show_bug.cgi?id=1807456">Bug 1807456</a>, you can use multiple browsers to achieve similar functionality. Besides different apps, work profile (in contrast to Personal Profile) can provide a second instance for each app. I recommend using [Insular](https://gitlab.com/secure-system/Insular) (`com.oasisfeng.island.fdroid`) from [F-Droid](https://f-droid.org/packages/com.oasisfeng.island.fdroid) or [Shelter](https://gitea.angry.im/PeterCxy/Shelter) (`net.typeblog.shelter`) from [F-Droid](https://droidify.app/app/?id=net.typeblog.shelter&repo_address=https://fdroid.typeblog.net) to manage work profile.


Next: [Usage](https://github.com/Willie169/combinedfox/wiki/Usage)
