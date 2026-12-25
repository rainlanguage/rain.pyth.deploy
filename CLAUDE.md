# CLAUDE.md

## What this repo is

rain.pyth.deploy is the deploy half of `rain.pyth`: the Pyth concretes. Pyth's
addresses, the feed ids and the Rainlang words are NOT here. They live in
`rain.pyth` and arrive as the `rain-pyth` Soldeer dependency. `PriceOracleV2`
lives in `rain.vats`.

## Conventions an agent would get wrong

- Pragma: concretes and tests pin `=0.8.25`; interfaces float.
- The Pyth interfaces come from the `@pythnetwork-pyth-sdk-solidity` package.
  Never vendor a copy.
- `recursive_deps = false`: a package that a dependency imports by path is
  listed in `foundry.toml` too.
