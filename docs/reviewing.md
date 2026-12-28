# Review a plugin

Nobody reviews their own plugin, those of the project included. When in doubt, ask
the author or another reviewer. An honest "I don't know" is worth more than an
approval.

## Before reading

- The checks succeed. Their summary gives links to the code, and for an update, to
  what changed since the last version.
- The pull request changes a single file, in `plugins`.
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
- **`access`** says all of this, in words that users understand.

## Dependencies

- Each one is useful, known, and has the exact name that you think. A letter of
  difference is a classic trap.
- For an update, look at what changed in the lock file: new packages, new
  `hasInstallScript`, and versions published a few days ago.
- A compiled file in `compiled` comes from where the author says. Compare its
  digest with the original.

## Then

Approve, and merge once the checks are green. The publication needs the approval
of the `signing` environment, then takes about fifteen minutes.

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

2. Merge. The app stops the plugin the next time it reads the index: when it
   starts, or within six hours.
3. Remove the file of the plugin from `plugins` if its author can no longer be
   trusted.

This does not repair what the plugin already did, and does not reach copies
installed from elsewhere.
