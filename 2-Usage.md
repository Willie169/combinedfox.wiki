### Introduction

It is highly recommended to read [combinedfox wiki](https://github.com/Willie169/combinedfox/wiki) and [arkenfox wiki](https://github.com/arkenfox/user.js/wiki) and recommended to read all files listed in [contents of combinedfox user.js](https://github.com/Willie169/combinedfox/wiki/1-Basics#contents-of-combinedfox-userjs) before using combinedfox `user.js`.

To apply combinedfox `user.js`, you can either use a new profile, which can be created in the Profiles entry or the entry whose name is current profile name of Firefox application menu at the top right, or an existing profile.

To go to the profile folder, go to `about:support` in Firefox, find the **Profile Directory** or **Profile Folder** item in the **Application Basics**, which is typically about 9th to 11th, and click **Open Directory** or **Open Folder** button.

If you are using an existing profile, [Backup](#backup) first.

To steps to apply or update combinedfox `user.js` for a profile is as follows:
1. [Prepare Scripts](#prepare-scripts)
2. [Cleanup](#cleanup)
3. Write your [Overrides](#overrides)
4. [Compose `user-overrides.js`](#compose-user-overridesjs)
5. [Compose `user.js`](#compose-userjs)

Upon each release of arkenfox, Betterfox, or combinedfox, and upon any modification to your overrides,
1. Check for the latest [changelog of arkenfox](https://github.com/arkenfox/user.js/issues?utf8=%E2%9C%93&q=is%3Aissue+label%3Achangelog)
2. Check for the latest [release notes of Betterfox](https://github.com/yokoffing/Betterfox/releases)
3. Check for the latest [release notes of combinedfox](https://github.com/yokoffing/combinedfox/releases)
4. Update combinedfox `user.js`

For security reason, always update browser as soon as possible. Do not wait on arkenfox, Betterfox, or combinedfox.

Refer to [arkenfox wiki 3.4 Apply & Update & Maintain](https://github.com/arkenfox/user.js/wiki/3.4-Apply-&-Update-&-Maintain) for more information.

### Backup

The easiest and complete way to backup is to copy and paste your entire profile folder when Firefox is closed. Just backing up `prefs.js` file is not enough and not recommended.

It is recommended to rename your copied folder to something meaningful and keep the original name (for an easy rollback). For example, if the profile folder is called `jiu9k8gm.default`, a backup copy might be called `jiu9k8gm.default-backup`, `jiu9k8gm.default-pre-combinedfox`, or `jiu9k8gm.default-$(date +"%Y-%m-%d_%H%M")`.

It is recommended to backup before any big change to a profile, such as applying a `user.js`.

Be aware that this is your entire profile, so keep it secret. Rolling back will also rollback cookies, saved passwords, bookmarks, extensions, etc.

### Prepare Scripts

This is needed for the first application. When updating, the existing scripts will update themselves. Thus there is no need to re-download them during updates unless they are missing.

#### For macOS and Linux

Download the following files to the profile folder:
- [`prefsCleaner.sh`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.sh)
- [`overrides-updater.sh`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/overrides-updater.sh)
- [`updater.sh`](https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.sh)
and make them executable:
```
chmod +x prefsCleaner.sh
chmod +x overrides-updater.sh
chmod +x updater.sh
```
Or execute the following in the profile folder (wget required):
```
wget https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.sh
wget https://github.com/Willie169/combinedfox/raw/refs/heads/main/overrides-updater.sh
wget https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.sh
chmod +x prefsCleaner.sh
chmod +x overrides-updater.sh
chmod +x updater.sh
```
Or execute the following in the profile folder (curl required):
```
curl -O https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.sh
curl -O https://github.com/Willie169/combinedfox/raw/refs/heads/main/overrides-updater.sh
curl -O https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.sh
chmod +x prefsCleaner.sh
chmod +x overrides-updater.sh
chmod +x updater.sh
```

#### For Windows

Download the following files to the profile folder:
- [`prefsCleaner.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.bat)
- [`updater.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.bat)

### Overrides

combinedfox includes hundreds of preference changes from various sources. Since everybody has their own mileage, threat model, and habits, almost everyone will need some overrides.

Remember that if a preference is listed multiple times, then the last value would override the others. Your overrides are applied the last, which means that they will override values in combinedfox and be the final values.

#### For macOS and Linux

Create your overrides file in the profile folder. The default custom overrides file name is `custom-overrides.js`, you can also use other file names, use multiple files, or use all files with extension `.js` in a folder by specifying them later when running `overrides-updater.sh` when [composing `user-overrides.js`](#compose-user-overridesjs). Do not use the name `user-overrides.js` for your custom overrides. It is reserved for combinedfox as an intermediate file before combined with arkenfox user.js.

#### For Windows

Currently there is no automation script equivalent to `overrides-updater.sh`, so you have to manually append all your overrides to `user-overides.js` later when [composing `user-overrides.js`](#compose-user-overridesjs). However, it's still recommended to keep your custom overrides in separate file(s) for an easy backup and update.

#### What to Override

It is recommended to read the files listed in [contents of combinedfox user.js](https://github.com/Willie169/combinedfox/wiki/1-Basics#contents-of-combinedfox-userjs) and reverse changes you don't want in your overrides file and read
- [Explanations](https://github.com/Willie169/combinedfox/wiki/6-Explanations)
- [arkenfox wiki 3.2 Overrides [Common]](https://github.com/arkenfox/user.js/wiki/3.2-Overrides-%5BCommon%5D)
- [arkenfox wiki 3.3 Overrides [To RFP or Not]](https://github.com/arkenfox/user.js/wiki/3.3-Overrides-%5BTo-RFP-or-Not%5D)
- [Betterfox wiki Common Overrides](https://github.com/yokoffing/Betterfox/wiki/Common-Overrides)
for more overrides.

arkenfox and combinedfox both set Enhanced Tracking Protection (ETP) Strict mode with `user_pref("browser.contentblocking.category", "strict");` and overriding it is not supported.

### Cleanup

Execute [`prefsCleaner.sh`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.sh) for macOS and Linux and [`prefsCleaner.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/prefsCleaner.bat) for Windows to cleanup the preferences. Do not delete `user.js` before cleanup when updating. The scripts depend on it. Read [arkenfox wiki 3.5 prefsCleaner](https://github.com/arkenfox/user.js/wiki/3.5-prefsCleaner) for more instructions.

### Compose `user-overrides.js`

#### For macOS and Linux

<ol>
<li>Go to the profile folder.</li>
<li>Execute <code>./overrides-updater.sh -h</code> and read the instructions. The instruction is also available here:
<pre><code>Usage: ./overrides-updater.sh [-bcdhlnsuv] [-p PROFILE] [-o OVERRIDE]

Optional Arguments:
    -h           Show this help message and exit.
    -p PROFILE   Path to your Firefox profile (if different than the dir of this script)
                 IMPORTANT: If the path contains spaces, wrap the entire argument in quotes.
    -l           Choose your Firefox profile from a list
    -u           Update overrides-updater.sh and execute silently.  Do not seek confirmation.
    -d           Do not look for updates to overrides-updater.sh.
    -s           Silently update user-overrides.js.  Do not seek confirmation.
    -b           Only keep one backup of each file.
    -c           Create a diff file comparing old and new user-overrides.js within useroverridesjs_diffs.
    -o OVERRIDE  Filename or path to overrides file (if different than custom-overrides.js).
                 If used with -p, paths should be relative to PROFILE or absolute paths
                 If given a directory, all files inside will be appended recursively.
                 You can pass multiple files or directories by passing a comma separated list.
                     Note: If a directory is given, only files inside ending in the extension .js are appended
                     IMPORTANT: Do not add spaces between files/paths.  Ex: -o file1.js,file2.js,dir1
                     IMPORTANT: If any file/path contains spaces, wrap the entire argument in quotes.
                         Ex: -o "override folder"
    -n           Do not combine files to user-overrides.js.
    -v           Open the resulting user-overrides.js file.
</code></pre></li>
<li>Execute <code>overrides-updater.sh</code> with the option you want. Remember to specify your overrides file if it's not <code>custom-overrides.js</code>.</li>
</ol>

#### For Windows

1. Download [`user-overrides.js`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/user-overrides.js) to the profile folder.
2. Append your overrides to `user-overrides.js` manually.

### Compose `user.js`

### ESR Users

Read [arkenfox wiki 3.4 Apply & Update & Maintain](https://github.com/arkenfox/user.js/wiki/3.4-Apply-&-Update-&-Maintain#-esr-users).

#### For macOS and Linux

1. Go to the profile folder.
2. Execute `./updater.sh -h` and read the instructions. The instruction is also available at [arkenfox wiki 5.1 Updater [Options]](https://github.com/arkenfox/user.js/wiki/5.1-Updater-%5BOptions%5D).
3. Execute `updater.sh` with the option you want. There is no need to specify overrides if you follow [Compose `user-overrides.js`](#compose-user-overridesjs) section previously since it's the default `user-overrides.js` as generated by `overrides-updater.sh`.

#### For Windows

Read [arkenfox wiki 5.1 Updater [Options]](https://github.com/arkenfox/user.js/wiki/5.1-Updater-%5BOptions%5D#-windows) and execute `updater.bat` accordingly. There is no need to specify overrides if you follow [Compose `user-overrides.js`](#compose-user-overridesjs) section previously since it's the default `user-overrides.js`. 

### Update One-liner

For macOS and Linux, running the following one-liner in the profile folder will [cleanup](#cleanup), [compose `user-overrides.js`](#compose-user-overridesjs), and [compose `user.js`](#compose-userjs) silently. Only run this whem you know what you're doing.
```
./prefsCleaner.sh -s && ./overrides-updater.sh -su && ./updater.sh -su
```

Next: [3. Extensions](https://github.com/Willie169/combinedfox/wiki/3-Extensions)
