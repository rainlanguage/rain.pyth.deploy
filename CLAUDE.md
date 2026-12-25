# rain.pyth.deploy

Deploy repo for Pyth concretes. Libraries (Pyth addresses, feed ids, Rainlang
words) live in rain.pyth; `PriceOracleV2` lives in rain.vats.

- Dependencies are Soldeer packages imported by versioned path
  (`rain-vats-0.2.43/...`). `recursive_deps = false`: every package a
  dependency imports by path is listed in `foundry.toml` too.
- The Pyth interfaces come from the `@pythnetwork-pyth-sdk-solidity` package.
  Never vendor a copy.
- Every compiler setting stays in the single `[profile.default]`.
- `=` pragma on concretes, `^` on interfaces, libraries and abstracts.
- `test/src` mirrors `src`. `test/prod` holds fork tests against live Pyth.
- Tools run through `nix develop -c`.
