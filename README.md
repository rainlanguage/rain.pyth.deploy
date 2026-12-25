# rain.pyth.deploy

Deployment half of rain.pyth: the Pyth concretes and their deploy pins.

## PythOracle

`src/concrete/PythOracle.sol` is a `PriceOracleV2` (rain.vats) over one Pyth
price feed. It reports the feed's price minus its confidence interval, in 18
decimal fixed point, and reverts when that is not positive or when the feed is
older than the configured staleness window.

The price is a lower bound. That is the safe direction for a vault that mints
shares against it, and the wrong direction for the quote leg of a two-price
oracle, where a low quote produces a high price.

## Development

```
nix develop -c forge soldeer install
nix develop -c forge test
```

The prod test forks Arbitrum and needs `ARBITRUM_RPC_URL`.
