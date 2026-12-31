# BakingCore catalogue

The plugins that can be installed from [BakingCore](https://github.com/Quillianne/BakingCore).
Their source code was read before they entered it. This repository builds them from
that code, and signs the list that the app trusts.

One person reviews for now. They read the plugins of others, so two people know that
code. The plugins of the project, whose identifier starts with `baking.`, are their
own: nobody else read them.

A plugin can do anything on your computer, like any program. Reviewing lowers the
risk without removing it: malicious code can be well hidden, in a dependency for
example.

## Propose a plugin

Read [the rules](RULES.md) first. Your code must be in a public repository on
GitHub.

1. In your plugin, run `baking check` and `baking pack`, then push your work.
2. Here, add the file `plugins/<identifier of the plugin>.json`:

   ```json
   {
     "repository": "https://github.com/you/your-plugin",
     "commit": "the 40 characters given by `git rev-parse HEAD`"
   }
   ```

   If the plugin is not at the root of the repository, add
   `"folder": "path/to/plugin"`.
3. Open a pull request, with one plugin only.

The checks build the plugin and start it. Then someone reads the code. Once the
pull request is merged, the app offers the plugin within six hours.

**The page of your plugin in the app** is the `README.md` that is next to
`baking.json`, at the commit you give, with its pictures:

- PNG, JPEG, WebP or GIF files from the folder of the plugin: 2 MiB each, 12 of
  them and 6 MiB in all. The app never shows SVG files nor pictures of other sites.
- No HTML, which the app leaves out. A link opens the browser, once the user saw
  where it goes.

`baking check` tells what will not be shown. Without a README, the page only has the
`description` of `baking.json`.

**The picture in the list** is optional: add `covers/<identifier of the plugin>.webp`
here, or `.png` or `.jpg`, in 16:9, from 640 × 360 to 1920 × 1080 pixels and 300 KiB at
most. It is shown small, so prefer one detail of the plugin to a whole window. It can
change without a new version. Without it, the app shows a plain field.

**For an update**, raise the version in `baking.json` and change `commit`. Every
update is read, even a small one.

## Report a plugin

If a plugin is dangerous, open an issue. If saying so in public would help someone
abuse it, use "Report a vulnerability" in the Security tab instead.

## What is in here

| | |
| --- | --- |
| `plugins` | The reviewed commit of each plugin |
| `covers` | The picture of each plugin in the list of the app |
| `revoked.json` | The versions that the app stops, and why |
| `public-keys.txt` | The keys that sign the index |
| `RULES.md` | What a plugin must respect |
| `docs/reviewing.md` | For those who review |
| `docs/setup.md` | For those who run the catalogue |
| `scripts/try.sh` | The whole catalogue on one computer, for tests |

The branch `index` holds the signed index and the covers, and the releases hold the
packages and their README. The branch `downloads` holds how many times each plugin was downloaded,
counted once a day by GitHub, updates and our own checks included.

## Licence

GPL-3.0-or-later, see [LICENSE](LICENSE). Each plugin has its own licence.
