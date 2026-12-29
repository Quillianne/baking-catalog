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

Nothing works on GitHub before these steps:

1. **Two reviewers at least**, so that nobody approves their own code.
2. **BakingCore is public**, and `.github/baking-commit` holds a commit of its main
   branch. The catalogue builds the `baking` tool from it.
3. **The key.** On a computer you trust, outside any repository:

   ```sh
   baking catalog key catalog.key
   ```

   Put the public key it shows in `public-keys.txt` here, and in `OFFICIAL_KEYS` in
   `crates/host/src/catalog.rs` of BakingCore. Keep the file `catalog.key` offline,
   in two places. If it is lost, only an update of the app can replace it. If it is
   stolen, the thief can send any program to every user.
4. **This repository is public**, with these settings:
   - an environment `signing`, limited to the branch `main`, with required
     reviewers, and the content of `catalog.key` in its secret
     `BAKING_CATALOG_KEY`;
   - a rule for `main`: pull request, one approval from someone other than the
     author of the last change, review of code owners, and checks that succeed;
   - a rule for `index` that forbids deleting it and rewriting its history;
   - in Actions, approval for the workflows of all outside contributors;
   - private vulnerability reporting.
5. Run the workflow **Publish** by hand. It publishes a first, empty index in the
   branch `index`.
6. Release a version of BakingCore with the key.

## How it is protected

The workflow `build.yml` runs code written by others: that of the plugins and of
their dependencies. It has no secret and can write nothing here. The job `sign`
has the key and runs no plugin. It builds `baking` again rather than taking the
one of the other jobs, which a plugin could have replaced.

Plugins built in the same run are not protected from each other. This is why a
pull request holds only one.

## Change the key

The index can be signed by several keys. Put both in `BAKING_CATALOG_KEY` and in
`public-keys.txt`, one per line, and release a version of the app that knows the
new one. Remove the old one when few people still use an older app.

If the key was stolen, there is no time for that: replace it everywhere and ask
users to update the app by hand.

## Update the tool

Change `.github/baking-commit`, and read what changed in BakingCore as for a
plugin: this code runs next to the key.
