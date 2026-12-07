# Buy only when the odds cross a level

No position until the market's implied probability crosses below 42%, then buy `YES` with the whole budget.
The gate watches one token; the buy targets the same market (they may be the same market, and usually are).

```bash
miramarket-cli markets search "fed rate" && miramarket-cli markets show <market-id>
# replace REPLACE_WATCH_MARKET_ID, REPLACE_WATCH_TOKEN_ID, REPLACE_BUY_MARKET_ID, REPLACE_TOKEN_ID
miramarket-cli validate strategy.json && miramarket-cli preview strategy.json
```

A price condition is a *signal*, not a limit order: when it fires, the buy is a market order and can fill
worse than 42¢. If you want to pay 42¢ or better, that is a `LIMIT_PRICE` condition with a `limit` block —
see [Polymarket conditional orders](https://www.miramarket.org/polymarket-conditional-orders).
