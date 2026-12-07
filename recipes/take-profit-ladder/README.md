# Take-profit ladder: half at 65¢, the rest at 80¢

Enter at 100%, sell half when the price reaches 65¢, hold the other half, then sell that at 80¢.

The shape matters more than the numbers:

- the 65¢ tier is a **`SPLIT_100`** group — one `MOVE_TO_WALLET` for half and one `HOLD` for the rest;
- the 80¢ condition is chained off the **`HOLD`**, never off the sell, because a `BUY` or an exit forwards $0
  to whatever it points at;
- the final sell is 100% because it is the only thing left.

```bash
miramarket-cli markets search "fed rate" && miramarket-cli markets show <market-id>
# replace REPLACE_MARKET_ID and REPLACE_TOKEN_ID
miramarket-cli validate strategy.json && miramarket-cli preview strategy.json
```

Rebuilding this as two sibling conditions at the root delivers only the first tier — sibling conditions are
winner-takes-all, not "try in order". The whole rule set is in the
[strategy authoring guide](https://docs.miramarket.org/agent-strategy-guide.md).
