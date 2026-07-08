### 6. Apply and Update

A [Cleanup](https://github.com/Willie169/combinedfox/wiki/4-Cleanup) is necessary before Update.

For the initial Apply, either use a new profile, which can be created in New or Profiles entry of Firefox application menu at the top right, or do a [Cleanup](https://github.com/Willie169/combinedfox/wiki/4-Cleanup).

The Apply and Update of combinedfox are the same and have two stages.

Upon each release of arkenfox, Betterfox, or combinedfox, and upon any modification to your overrides,
1. Check for the latest [changelog of arkenfox](https://github.com/arkenfox/user.js/issues?utf8=%E2%9C%93&q=is%3Aissue+label%3Achangelog)
2. Check for the latest [release notes of Betterfox](https://github.com/yokoffing/Betterfox/releases)
3. Check for the latest [release notes of combinedfox](https://github.com/yokoffing/combinedfox/releases)
4. [Cleanup](https://github.com/Willie169/combinedfox/wiki/4-Cleanup#4-cleanup)
5. Update

Always update Firefox as soon as possible. Do not wait on arkenfox, Betterfox, or combinedfox.

#### Stage 1

In stage 1, we will compose the intermediate file `user-overrides.js`.

##### For macOS and Linux

1. Download [`overrides-updater.sh`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/overrides-updater.sh). Downloading to the profile folder is recommended.
2. Make it executable: `chmod +x overrides-updater.sh`.
3. Read the instructions: `./overrides-updater.sh -h`.
4. Execute with the option you want. Remember to specify your overrides file if it's not `custom-overrides.js`.

##### For Windows

1. Download [`user-overrides.js`](https://github.com/Willie169/combinedfox/raw/refs/heads/main/user-overrides.js) to the profile folder.
2. Append your overrides to `user-overrides.js`.

#### Stage 2

In stage 2, we will compose the final `user.js` using arkenfox's updater with overrides file `user-overrides.js` generated in stage 1. Refer to [arkenfox wiki 3.4 Apply & Update & Maintain](https://github.com/arkenfox/user.js/wiki/3.4-Apply-&-Update-&-Maintain) and [arkenfox wiki 5.1 Updater [Options]](https://github.com/arkenfox/user.js/wiki/5.1-Updater-%5BOptions%5D) for more information. A simplified procedure is listed below.

##### For macOS and Linux

1. Download [`updater.sh`](https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.sh). Downloading to the profile folder is recommended.
2. Make it executable: `chmod +x updater.sh`.
3. Read [arkenfox wiki 5.1 Updater [Options]](https://github.com/arkenfox/user.js/wiki/5.1-Updater-%5BOptions%5D).
4. Execute with the option you want. There is not need to specify overrides file(s) since it's the default `user-overrides.js` as generated in stage 1.

##### For Windows

1. Download [`updater.bat`](https://github.com/arkenfox/user.js/raw/refs/heads/master/updater.bat). Downloading to the profile folder is recommended.
2. Read [arkenfox wiki 5.1 Updater [Options]](https://github.com/arkenfox/user.js/wiki/5.1-Updater-%5BOptions%5D).
3. Execute with the option you want. If you get an `Update failed. Make sure Powershell is allowed internet access` error, run as administrator. If you still get the error, run `Get-ChildItem env:\__PSLockDownPolicy`, and if you have a PSLockDownPolicy, change it to `Full Language Mode` (value 8) according to <https://stackoverflow.com/questions/57032747/how-to-change-powershell-mode-to-fulllanguage-mode-from-constrained-mode#57032893>.

Next: [Extensions](https://github.com/Willie169/combinedfox/wiki/7-Extensions)
