# Stop loss on a Polymarket position

Buys `YES` for the whole budget, then watches that same token and exits the position if its return falls to
−8%.

```bash
miramarket-cli markets search "fed rate"        # market id
miramarket-cli markets show <market-id>         # outcome token id for YES
# replace REPLACE_MARKET_ID and REPLACE_TOKEN_ID in strategy.json
miramarket-cli validate strategy.json && miramarket-cli preview strategy.json
```

**Why −8% and not −3%.** The entry fee is part of the cost basis, so a fresh Polymarket position already sits
about 3.5% down on a 50¢ market before the price moves. A stop tighter than that fires immediately. The guide
that explains the arithmetic and what a stop cannot protect you from: <https://www.miramarket.org/polymarket-stop-loss>

`ROI_PCT` is measured net of the entry fee, valued at the best bid, so the threshold is a return on the money
you actually put in rather than a raw price.
