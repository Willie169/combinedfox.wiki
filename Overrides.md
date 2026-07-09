combinedfox includes hundreds of preference changes from various sources. Since everybody has their own mileage, threat model, and habits, almost everyone will need some overrides.

Remember that if a preference is listed multiple times, then the last value would override the others. Your overrides are applied the last, which means that they will override values in combinedfox and be the final values.

Create your overrides file in the profile folder.
- For macOS and Linux: The default custom overrides file name is `custom-overrides.js`, you can also use other file names, use multiple files, or use all files with extension `.js` in a folder by specifying them later when running `overrides-updater.sh` in [Apply and Update](https://github.com/Willie169/combinedfox/wiki/6-Apply-and-Update). Do not use the name `user-overrides.js` for your custom overrides. It is reserved for combinedfox as an intermediate file before combined with arkenfox user.js.
- For Windows: Currently there is no automatic script equivalent to `overrides-updater.sh`, so you have to manually append all your overrides in `user-overides.js` later in [Apply and Update](https://github.com/Willie169/combinedfox/wiki/6-Apply-and-Update). However, it's still recommended to keep your custom overrides in separate file(s) for an easy backup and update.

It is recommended to read the files listed in [Content of combinedfox user.js](#content-of-combinedfox-userjs) and reverse changes you don't want in your overrides file and read
- [Explanations](https://github.com/Willie169/combinedfox/wiki/Explanations)
- [arkenfox wiki 3.2 Overrides [Common]](https://github.com/arkenfox/user.js/wiki/3.2-Overrides-%5BCommon%5D)
- [arkenfox wiki 3.3 Overrides [To RFP or Not]](https://github.com/arkenfox/user.js/wiki/3.3-Overrides-%5BTo-RFP-or-Not%5D)
- [Betterfox wiki Common Overrides](https://github.com/yokoffing/Betterfox/wiki/Common-Overrides)
for more overrides.

Note that overriding `user_pref("browser.contentblocking.category", "strict");` is not supported.

Next: [Apply and Update](https://github.com/Willie169/combinedfox/wiki/Apply-and-Update)
