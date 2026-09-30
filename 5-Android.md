### `about:config`

combinedfox `user.js` currently doesn't support Android. However, you can apply your preferences manually in `about:config` and UI in forks that don't disable access to <about:config>, such as Fennec F-Droid and IronFox. Note that not all preferences can be effectively changed in <about:config>. Read [IronFox Documentation Why are certain preferences locked?](https://ironfoxoss.org/docs/faq/#why-are-certain-preferences-locked) before using <about:config> on Android. Read [Fennec F-Droid](https://github.com/Willie169/combinedfox/wiki/5-Android#fennec-f-droid) and [IronFox](https://github.com/Willie169/combinedfox/wiki/5-Android#ironfox) sections for more information.

### Debug Menu

To enable Debug menu in Firefox for Android and its forks, go to Settings > About Firefox (or fork's name), and click Firefox's (or fork's) logo five times. Entries such as Install extension from file and Secret Settings will be shown in Settings.

### App Store

The following stores can be used to install and update browsers on Android:
- [FFUpdater](https://github.com/Tobi823/ffupdater) (`de.marmaro.krt.ffupdater`) from [F-Droid](https://f-droid.org/packages/de.marmaro.krt.ffupdater): Install and update browsers.
- [F-Droid](https://gitlab.com/fdroid/fdroidclient) from [F-Droid](https://f-droid.org/en/packages/org.fdroid.fdroid), [F-Droid Basic](https://gitlab.com/fdroid/fdroidclient) from [F-Droid](https://f-droid.org/en/packages/org.fdroid.basic), [Droid-fy](https://github.com/Droid-ify/client) (`com.looker.droidify`) from [F-Droid](https://f-droid.org/packages/com.looker.droidify): Install and update apps from F-Droid repositories.
- [Obtainium](https://github.com/ImranR98/Obtainium) (`dev.imranr.obtainium`): Install and update apps from multiple sources such as GitHub and GitLab releases.
- [Google Play Store](https://play.google.com): Requiring a Google account.
- [Aurora Store](https://gitlab.com/AuroraOSS/AuroraStore) (`com.aurora.store`) from [F-Droid](https://f-droid.org/packages/com.aurora.store): Unofficial, FOSS client to Google Play Store without requiring login to a Google account.

### Firefox Profiles and Containers Alternative

Since Firefox profiles and containers currently don't support Android. You can use multiple browsers to achieve similar functionality. Besides different apps, work profile (in contrast to Personal Profile) can provide a second instance for each app. I recommend using [Insular](https://gitlab.com/secure-system/Insular) (`com.oasisfeng.island.fdroid`) from [F-Droid](https://f-droid.org/packages/com.oasisfeng.island.fdroid) or [Shelter](https://gitea.angry.im/PeterCxy/Shelter) (`net.typeblog.shelter`) from [F-Droid](https://droidify.app/app/?id=net.typeblog.shelter&repo_address=https://fdroid.typeblog.net) to manage work profile.

### Fennec F-Droid

> Fennec F-Droid browser is based on the latest Mozilla Firefox release. It has proprietary bits and telemetry removed, but still connects to various Mozilla services that can track users.

Refer to [Fennec F-Droid on F-Droid](https://f-droid.org/packages/org.mozilla.fennec_fdroid), [its build metadata](https://gitlab.com/fdroid/fdroiddata/-/blob/master/metadata/org.mozilla.fennec_fdroid.yml), and [repo of scripts and patches for the F-Droid flavor of Mozilla Fennec](https://gitlab.com/relan/fennecbuild) for more information.

### IronFox

> IronFox is a fork of [Divested Computing Group](https://divested.dev/)'s [Mull Browser](https://web.archive.org/web/20250113132510/https://divestos.org/pages/our_apps#mull), based on [Mozilla Firefox](https://www.firefox.com/). Our goal is to continue the legacy of Mull by providing a free and open source, privacy and security-oriented web browser for daily use.
>
> All users are HIGHLY recommended to take a look at our [documentation](https://ironfoxoss.org/docs/), ESPECIALLY the [Limitations](https://ironfoxoss.org/docs/limitations/) and [Frequently Asked Questions](https://ironfoxoss.org/docs/faq/) pages!
>
> IronFox uses configs from [Phoenix](https://phoenix.celenity.dev/) as well as IronFox-specific changes to harden and configure Gecko’s preferences. For more information on Phoenix’s features, please see [the documentation here](https://codeberg.org/celenity/Phoenix/wiki/Features).

If adding extension redirects to download, go to IronFox settings, turn off Allow installation of add-ons and turn on again.

Refer to [IronFox documentation](https://ironfoxoss.org/docs) and [repo](https://gitlab.com/ironfox-oss/IronFox) for more information.

#### WebExtension Content Security Policy (CSP)

[Phoenix](https://codeberg.org/celenity/Phoenix) and [IronFox](https://gitlab.com/ironfox-oss/IronFox) set the following preferences about WebExtension Content Security Policy (CSP):
```
defaultPref("extensions.webextensions.base-content-security-policy", "script-src 'self' 'wasm-unsafe-eval' 'unsafe-inline'; upgrade-insecure-requests;"); // [ANDROID]
defaultPref("extensions.webextensions.base-content-security-policy", "script-src 'self' 'unsafe-inline'; upgrade-insecure-requests;"); // [NO-ANDROID]
defaultPref("extensions.webextensions.base-content-security-policy.v3", "script-src 'self'; upgrade-insecure-requests;");
defaultPref("extensions.webextensions.base-content-security-policy.v3-with-localhost", "script-src 'self'; upgrade-insecure-requests;");
```
To let Manifest V2 extensions work as normal, go to `about:config` and set
```
extensions.webextensions.base-content-security-policy
```
to
```
script-src 'self' https://* http://localhost:* http://127.0.0.1:* moz-extension: blob: filesystem: 'unsafe-eval' 'wasm-unsafe-eval' 'unsafe-inline';
```
To let Manifest V3 extensions on non-localhost work as normal, go to `about:config` and set
```
extensions.webextensions.base-content-security-policy.v3
```
to
```
script-src 'self' 'wasm-unsafe-eval';
```
To let Manifest V3 extensions on localhost work as normal, go to `about:config` and set
```
extensions.webextensions.base-content-security-policy.v3-with-localhost
```
to
```
script-src 'self' 'wasm-unsafe-eval' http://localhost:* http://127.0.0.1:*;
```
Beware to only add extensions you trust. Refer to <a href="https://github.com/Willie169/combinedfox/wiki/3-Extensions#security">Extensions - Security</a> section for more information.

For example, in [Header Editor full/Manifest V2 version](https://addons.mozilla.org/en-US/firefox/addon/header-editor), you need to add back <code>unsafe-eval</code> to <code>extensions.webextensions.base-content-security-policy</code> to unblock functionalities such as custom function, which will show a rule blocked by CSP pop-up when blocked. Refer to <a href="https://github.com/Willie169/combinedfox/wiki/3-Extensions#optional">Extensions - Optional</a> section for more information.

I've reported this to the maintainer, and they say

> we generally do document web compat issues like this, so i will ensure i add this specific case, appreciate you letting us know!
>
> i agree it’s probably worth documenting the csp policies more broadly as well though, so will definitely look into that too. ideally for ironfox i’d like to add a way to control it per-extension at some point, via ui or otherwise.

#### Do Not Track (DNT)

IronFox sends DNT, and you can go to `about:config` and toggle `privacy.donottrackheader.enabled` to false to remove it if you want. Refer to [Do Not Track (DNT) and Global Privacy Control (GPC)](https://github.com/Willie169/combinedfox/wiki/6-Explanations#do-not-track-dnt-and-global-privacy-control-gpc) section for more information.

Next: [6. Explanations](https://github.com/Willie169/combinedfox/wiki/6-Explanations)
