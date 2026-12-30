# Run the catalogue

## Try it on one computer

With the `baking` tool installed, and plugins whose work is committed:

```sh
scripts/try.sh /tmp/shop ../baking-plugin-overlay-editor ../baking-plugin-elements
```

This builds them as the catalogue would, with a key made for the test. It gives
the path of the index and the public key, which are what `CatalogSource` needs in
BakingCore.

## Open it

Nothing works on GitHub before these steps. Their order matters: the settings must
protect the key before it is there.

1. **Protect your account** with two-factor authentication, and a passkey if you can.
   With one person, whoever takes this account can publish anything, and nobody else
   can stop it.
2. **BakingCore is public**, and `.github/baking-commit` holds a commit of its main
   branch. The catalogue downloads the `baking` tool that was built from it, and
   refuses it if its digest is not in `.github/baking.sha256`.
3. **This repository is public**, with these settings:
   - in *Environments*, `signing`: yourself as required reviewer, *Prevent
     self-review* off since you are alone, administrators not allowed to bypass the
     rules, and only the branch `main`;
   - in *Rules*, a ruleset for `main`, active and without anyone in its bypass list:
     no deletion, no force push, a pull request with **0** required approvals, and the
     status check `Checked`. Leave the reviews of code owners and of the last push
     off: you could not merge your own work;
   - a second ruleset for `index`: no deletion and no force push, nothing else, since
     the workflow writes there;
   - in *Actions*, *General*, approval for the workflows of all external contributors;
   - in *Collaborators*, nobody else. This is what makes you the only one who can
     accept a plugin;
   - in *Advanced Security*, private vulnerability reporting.
4. **The key.** On a computer you trust, outside any repository:

   ```sh
   baking catalog key ~/bakingcore-catalog.key
   ```

   It shows the public key. The file has the secret one, without a password: whoever
   reads it can send any program to every user. Keep it offline in two places, and
   nowhere else. If it is lost, only an update of the app can replace it.
5. **Give the secret key to GitHub**: the content of the file, in the secret
   `BAKING_CATALOG_KEY` of the environment `signing`. Not in the secrets of the
   repository, which every workflow can read.
6. **Put the public key** in `public-keys.txt` here, and in `OFFICIAL_KEYS` in
   `crates/host/src/catalog.rs` of BakingCore. Merging it here starts the workflow
   **Publish**: approve it, and it publishes a first, empty index in the branch
   `index`.
7. Release a version of BakingCore with the key.

## When someone joins

A second reviewer brings back the rule that nobody accepts their own code:

1. In the ruleset of `main`, ask for 1 approval, from someone other than the author
   of the last change, and for the review of code owners. Add the new person to
   `.github/CODEOWNERS` too, or your own changes there stay blocked.
2. In `signing`, add them as a reviewer, and turn *Prevent self-review* on.
3. Remove what is said of a single reviewer in `README.md` and `docs/reviewing.md`,
   and in the texts of the app once its own plugins were read.

## How it is protected

The workflow `build.yml` runs code written by others: that of the plugins and of
their dependencies. It has no secret and can write nothing here. The job `sign`
has the key and runs no plugin. It builds `baking` again rather than taking the
one of the other jobs, which a plugin could have replaced.

Everything that `main` receives goes through a pull request whose checks succeed, for
the owner too. With one person, nothing else stands between their account and the
key than the approval of `signing`, which the same account gives.

Plugins built in the same run are not protected from each other. This is why a
pull request holds only one.

The app shows the README of plugins, which strangers write. `baking` takes it from the
reviewed commit before the build, only as Markdown and pictures of known kinds. The
index is signed with its digest, and the app checks both again.

The numbers of downloads are not signed. The workflow `downloads.yml` writes them in
a branch of their own, without the key, and the app only shows them. GitHub stops it
when nothing changed here for 60 days: start it again in *Actions*.

## Change the key

The index can be signed by several keys. Put both in `BAKING_CATALOG_KEY` and in
`public-keys.txt`, one per line, and release a version of the app that knows the
new one. Remove the old one when few people still use an older app.

If the key was stolen, there is no time for that: replace it everywhere and ask
users to update the app by hand.

## Update the tool

1. Read what changed in BakingCore since the commit in `.github/baking-commit`, as for
   a plugin: this code runs next to the key.
2. In the *Actions* of BakingCore, run *Tool* on `main`. It publishes the tool as
   `tool-<commit>`.
3. In one pull request, write this commit in `.github/baking-commit`, and in
   `.github/baking.sha256` the digests that the page of the run shows.
