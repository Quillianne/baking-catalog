# Review a plugin

When in doubt, ask the author. An honest "I don't know" is worth more than an
approval, and nothing obliges you to accept a plugin.

**With one reviewer**, the plugins of the project have no second reader, and the
README and the app say so. Read them again from the pull request all the same, with
the list below, and not on the day you wrote them. This exception is for `baking.`
plugins only.

**As soon as there are two**, nobody reviews their own plugin, those of the project
included. [Run the catalogue](setup.md#when-someone-joins) tells what to change.

## Before reading

- The checks succeed. Their summary gives links to the code, and for an update, to
  what changed since the last version.
- The pull request changes a single file in `plugins`, and at most the picture of the same
  plugin in `covers`.
- The author of the pull request can write to the repository of the plugin. If
  not, ask them to prove that they are its author.
- If the summary says that the repository changed, find out why before anything
  else. It is how an abandoned plugin gets stolen.

Read the commit that the summary links to, not the main branch.

## What to look for

- **What starts**: `logic` in `baking.json`, then the scripts of `package.json`
  and `build.rs`. Those run on our machines, and on the author's.
- **What goes out**: network requests, and what is sent with them.
- **What runs**: `child_process`, `eval`, `new Function`, `import()` of an address,
  a program that is downloaded.
- **What is read and written** outside the folder given by `BAKING_DATA`.
- **What is hidden**: long lines, encoded text, characters that do not show,
  tests or pictures that the code opens.
- **The game**: nothing opens its process nor its memory.
- **Functions marked `"scene": true`**: the address of a scene can be seen on a
  stream, so these must be harmless in the hands of a stranger.
- **The cover**, which everyone sees in the list: it shows the plugin, and nothing that
  suggests another author.
- **The README** and its pictures, which the app shows: they are true, and their links
  go where they say.
- **`access`** says all of this, in words that users understand.

## Dependencies

- Each one is useful, known, and has the exact name that you think. A letter of
  difference is a classic trap.
- For an update, look at what changed in the lock file: new packages, new
  `hasInstallScript`, and versions published a few days ago.
- A compiled file in `compiled` comes from where the author says. Compare its
  digest with the original.

## Then

Merge once the checks are green: this is what accepts the plugin. GitHub does not let
you approve your own pull request, and does not ask for it here.

The workflow **Publish** then builds the plugin again and waits. Open it, check that
it is for what you just merged, and approve the `signing` environment. Never approve
a publication that you did not expect.

## Stop a version

Do not wait to understand everything: a version that was stopped by mistake can be
published again under another number.

1. Add it to `revoked.json`. Users read `reason`, so say what they risk and what to
   do. Without `versions`, all of them are stopped, future ones included.

   ```json
   [
     {
       "plugin": "author.plugin",
       "versions": ["1.2.0", "1.2.1"],
       "reason": "It sent your Discord session to a stranger. Change your password."
     }
   ]
   ```

2. Merge, and approve the publication. The app stops the plugin the next time it reads the index: when it
   starts, or within six hours.
3. Remove the file of the plugin from `plugins` if its author can no longer be
   trusted.

This does not repair what the plugin already did, and does not reach copies
installed from elsewhere.
