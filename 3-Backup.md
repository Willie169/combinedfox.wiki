### 3. Backup

The easiest and complete way to backup is to copy and paste your entire profile folder when Firefox is closed. Just backing up `prefs.js` file is not enough and not recommended.

To find your profile folder, go to <about:support> in Firefox, find the **Profile Directory** or **Profile Folder** item in the **Application Basics**, which is typically about 9th to 11th, and click **Open Directory** or **Open Folder** button.

When copying your profile folder, make sure Firefox is closed.

It is recommended to rename your copied folder to something meaningful and keep the original name (for an easy rollback). For example, if the profile folder is called `jiu9k8gm.default`, a backup copy might be called `jiu9k8gm.default-backup`, `jiu9k8gm.default-pre-combinedfox`, or `jiu9k8gm.default-$(date +"%Y-%m-%d_%H%M")`.

It is recommended to backup before any big change to a profile, such as applying a `user.js`.

Be aware that this is your entire profile, so keep it secret. Rolling back will also rollback cookies, saved passwords, bookmarks, extensions etc.

Next: [4. Cleanup](https://github.com/Willie169/combinedfox/wiki/4-Cleanup) 
