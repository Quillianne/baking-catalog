# Rules

BakingCore puts no barrier around plugins. These rules and the people who apply
them are the only protection of users.

## The code

- It is public, in a repository on GitHub, and it is what the package is built
  from. You never send a package.
- It can be read. No code that was made hard to understand, and no compiled file
  without a reason. Give it in `compiled`, in `baking.json`, with where the file
  comes from.
- Its dependencies have a fixed version: `package-lock.json` or `Cargo.lock` is in
  the repository. Those of JavaScript come from npm.
- The plugin does not download code to run it, nor update itself. What runs is
  what was read.

## What a plugin does

- It does what its description says, and nothing hidden.
- `access`, in `baking.json`, tells what it uses on the computer and why: files
  outside its own folder, network, other programs, devices.
- It never injects code into Rocket League, never reads its memory and never opens
  its process. It gives no unfair advantage in a match.
- It sends no personal data without the user's agreement, given in the plugin.
  This includes the names and identifiers of other players.
- It does not ask for the password of an account. It uses the sign-in page of the
  service instead.
- It contains nothing illegal or hateful.

## Presentation

- The identifier starts with your name or pseudonym, such as `author.plugin`, and
  never changes. `baking.` is for the plugins of the project.
- The app shows the README, so it is written for users and says what the plugin does.
- The name and the pictures do not suggest that the plugin comes from someone
  else, Psyonix and Epic Games included.
- You choose the licence. Being public does not make your code free to reuse. By
  proposing a plugin, you allow the catalogue to build it and to distribute the
  package.

## Versions

- A version is published once. Any change needs a higher one.
- A contract can only grow within a major version. The checks compare it with the
  one already published.

## Afterwards

A version that breaks these rules can be revoked: the app then stops it on every
computer. An author who breaks them on purpose loses their place here. A plugin
that no longer works and that nobody maintains can be taken out of the list, and
those who have it keep it.
