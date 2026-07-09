### User.js

A `user.js` file is a Javascript file in your profile folder used to set preferences for that profile when Firefox starts. You can update the user.js while Firefox is open, it is only read when Firefox starts. If a preference set in `user.js` is changed in <about:config>, it will be overridden back to the value set in `user.js` when Firefox starts next time. Each preference must follow Mozilla's syntax, which is `user_pref("prefname", value);` (note that the semicolon is required), where `prefname` is a string, and there are three main types of values:
- Boolean: `true` or `false` without quotes.
- Integer: a number without quotes, e.g., 6.
- String: a string quoted with `""`, e.g., `"https://www.duckduckgo.com"`.

A line starting with `//` is a single-line comment. Lines quoted with `/*` and `*/` are a multi-line comment. Comments are skipped when loading.

A `user.js` applies prefs in the order they are written. If a preference is listed multiple times, then the last value would override the others.

### Terms

The follwing terms are used accross this repo:
- Firefox is used interchangeably with Firefox-based browsers.
- Chromium is used interchangeably with Chromium-based browsers.
- Dekstop means macOS, Linux, and Windows.

### Targets of combinedfox user.js

The combinedfox `user.js` is designed specifically for Firefox-based browsers on Desktop for daily browsing.

Note that we discourage connecting over Tor on browsers other than Tor Browser and discourage applying any `user.js` on Tor Browser or Mullvad Browser. Use Tor Browser or Mullvad Browser with a truthworthy VPN if your threat model calls for it or for accessing hidden services. Read [Tor Browser](#tor-browser) and [Mullvad Browser](#mullvad-browser) sections for more information.

Note that Enhanced Tracking Protection (ETP) is set to Strict mode in arkenfox user.js with `user_pref("browser.contentblocking.category", "strict");` and overriding it is not supported.

Note that Firefox for Android (Fenix) and its forks are not supported. However, you can apply the preferences manually in <about:config> and UI in forks that don't disable access to <about:config>, such as Fennec F-Droid and IronFox. Read [Fennec F-Droid](#fennec-fdroid) and [IronFox](#ironfox) sections for more information. Note that not all preferences can be changed in <about:config>. Read [IronFox Documentation Why are certain preferences locked?](https://ironfoxoss.org/docs/faq/#why-are-certain-preferences-locked) before using <about:config> on Android.

### Content of combinedfox user.js

combinedfox contains the following content applied in the following order (the later overrides the former):
- [arkenfox user.js](https://raw.githubusercontent.com/arkenfox/user.js/refs/heads/master/user.js)
- [Betterfox Peskyfox.js](https://github.com/yokoffing/Betterfox/raw/refs/heads/main/Peskyfox.js)
- [combinedfox overrides for arkenfox user.js arkenfox-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/arkenfox-overrides.js)
- [combinedfox overrides for Betterfox Peskyfox.js Peskyfox-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/Peskyfox-overrides.js)
- [combinedfox extra overrides extra-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/extra-overrides.js)
- Your overrides.

### Target of combinedfox instructions and extensions settings

The combinedfox instructions and extensions settings in this wiki cover both desktop and Android. For iOS user, most of them don't apply. For those differ accross Enhanced Tracking Protection (ETP) modes, Strict Mode is assumed if not otherwise specified.

Next: [Backup](https://github.com/Willie169/combinedfox/wiki/Backup)
