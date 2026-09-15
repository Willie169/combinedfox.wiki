## Combinedfox User.js 

### User.js

A `user.js` file is a Javascript file in your profile folder used to set preferences for that profile when Firefox starts. You can update the user.js while Firefox is open, it is only read when Firefox starts. If a preference set in `user.js` is changed in `about:config`, it will be overridden back to the value set in `user.js` when Firefox starts next time. Each preference must follow Mozilla's syntax, which is `user_pref("prefname", value);` (note that the semicolon is required), where `prefname` is a string, and there are three main types of values:
- Boolean: `true` or `false` without quotes.
- Integer: a number without quotes, e.g., 6.
- String: a string quoted with `""`, e.g., `"https://www.duckduckgo.com"`.

A line starting with `//` is a single-line comment. Lines quoted with `/*` and `*/` are a multi-line comment. Comments are skipped when loading.

A `user.js` applies prefs in the order they are written. If a preference is listed multiple times, then the last value would override the others.

Refer to [arkenfox wiki 2.1 User.js](https://github.com/arkenfox/user.js/wiki/2.1-User.js) for more information.

### Contents

combinedfox `user.js` contains the following contents applied in the following order (the later overrides the former):
- arkenfox user.js [Thorin-Oakenpants-patch-1](https://raw.githubusercontent.com/arkenfox/user.js/refs/heads/Thorin-Oakenpants-patch-1/user.js) used when available and [master](https://raw.githubusercontent.com/arkenfox/user.js/refs/heads/master/user.js) as fallback
- [Betterfox Peskyfox.js](https://github.com/yokoffing/Betterfox/raw/refs/heads/main/Peskyfox.js)
- [combinedfox overrides for arkenfox user.js arkenfox-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/arkenfox-overrides.js)
- [combinedfox overrides for Betterfox Peskyfox.js Peskyfox-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/Peskyfox-overrides.js)
- [combinedfox extra overrides extra-overrides.js](https://github.com/Willie169/combinedfox/raw/refs/heads/main/extra-overrides.js)

### First Run

It is highly recommended to read [combinedfox wiki](https://github.com/Willie169/combinedfox/wiki) and [arkenfox wiki](https://github.com/arkenfox/user.js/wiki) and recommended to read all files listed in [Contents](#contents) before using combinedfox `user.js`.

To go to the profile folder, go to `about:support` in Firefox, find the **Profile Directory** or **Profile Folder** item in the **Application Basics**, which is typically about 9th to 11th, and click **Open Directory** or **Open Folder** button.

1. To apply combinedfox `user.js`, you can either use a new profile, which can be created in the Profiles entry or the entry whose name is current profile name of Firefox application menu at the top right, or an existing profile. If you are using an existing profile, [Backup](#backup) first.
2. [Prepare Scripts](#prepare-scripts)
3. [Overrides](#overrides)
4. Run the [Updater](#updater)

### Update

1. Check for the [changelogs and diffs of arkenfox](https://github.com/arkenfox/user.js/issues?q=is%3Aissue%20label%3Achangelog%20OR%20label%3Adiffs), [release notes of Betterfox](https://github.com/yokoffing/Betterfox/releases), and [combinefox wiki changes](https://github.com/Willie169/combinedfox/wiki/2-Usage).
2. Run the [Updater](#updater).
3. Run the [prefsCleaner](#prefscleaner).

Run the following one-liner in the profile folder to run the updater and prefsCleaner for macOS and Linux. Execute it only if you know what you're doing.
```
./prefsCleaner.sh -s && ./updater.sh -su
```

### Backup

The easiest and complete way to backup is to copy and paste your entire profile folder when Firefox is closed. Just backing up `prefs.js` file is not enough and not recommended.

It is recommended to rename your copied folder to something meaningful and keep the original name (for an easy rollback). For example, if the profile folder is called `jiu9k8gm.default`, a backup copy might be called `jiu9k8gm.default-backup`, `jiu9k8gm.default-pre-combinedfox`, or `jiu9k8gm.default-$(date +"%Y-%m-%d_%H%M")`.

It is recommended to backup before any big change to a profile, such as applying a `user.js`.

Be aware that this is your entire profile, so keep it secret. Rolling back will also rollback cookies, saved passwords, bookmarks, extensions, etc.

### Prepare Scripts

This is only needed for the first run. When updating, the existing scripts will update themselves. Thus there is no need to re-download them during updates unless they are missing.

#### MacOS and Linux

Download the following files to the profile folder
- [`prefsCleaner.sh`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/prefsCleaner.sh)
- [`updater.sh`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/updater.sh)
or execute the following in the profile folder (wget required):
```
wget https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.sh
wget https://github.com/Willie169/combinedfox/raw/refs/heads/main/updater.sh
```
and make them executable:
```
chmod +x prefsCleaner.sh
chmod +x updater.sh
```

#### Windows

Download the following files to the profile folder:
- [`prefsCleaner.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.bat)
- [`updater.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.bat)

### Overrides

combinedfox includes hundreds of preference changes from various sources. Since everybody has their own mileage, threat model, and habits, almost everyone will need some overrides.

#### How to Override

Remember that if a preference is listed multiple times, then the last value would override the others. Your overrides are applied the last, which means that they will override values in combinedfox and be the final values.

Create your overrides file in the profile folder. The default custom overrides file name is `user-overrides.js`, you can also use other file names, use multiple files, or use all files with extension `.js` in a folder by specifying them later when running the updater during [Update](#update).

#### What to Override

It is recommended to read the files listed in [Contents](#contents) and reverse changes you don't want in your overrides file and read
- [Explanations](https://github.com/Willie169/combinedfox/wiki/6-Explanations)
- [arkenfox wiki 3.2 Overrides [Common]](https://github.com/arkenfox/user.js/wiki/3.2-Overrides-%5BCommon%5D)
- [arkenfox wiki 3.3 Overrides [To RFP or Not]](https://github.com/arkenfox/user.js/wiki/3.3-Overrides-%5BTo-RFP-or-Not%5D)
- [Betterfox wiki Common Overrides](https://github.com/yokoffing/Betterfox/wiki/Common-Overrides)
for more overrides.

arkenfox and combinedfox both set Enhanced Tracking Protection (ETP) Strict mode with `user_pref("browser.contentblocking.category", "strict");` and overriding it is not supported.

### Updater

Execute [`updater.sh`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/updater.sh) for macOS and Linux and [`updater.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.bat) for Windows. The scripts is modified from that of arkenfox with only `user.js` download links changed. Thus, refer to [arkenfox wiki 5.1 Updater [Options]](https://github.com/arkenfox/user.js/wiki/5.1-Updater-%5BOptions%5D) for the instructions.

### prefsCleaner

Execute [`prefsCleaner.sh`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.sh) for macOS and Linux and [`prefsCleaner.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.bat) for Windows. Do not delete `user.js` before execution since the scripts depend on it. Refer to [arkenfox wiki 3.5 prefsCleaner](https://github.com/arkenfox/user.js/wiki/3.5-prefsCleaner) for the instructions.

### Migrate from 1.x

#### MacOS and Linux

1. Go to the profile folder.
2. Optionally remove old backups
    ```
    rm -rf userjs_backups useroverridesjs_backups
    ```





Next: [3. Extensions](https://github.com/Willie169/combinedfox/wiki/3-Extensions)
