# Hedge a Polymarket YES position with a Hyperliquid short

When the Polymarket odds cross below 55%, split the budget: 70% into that YES position, 30% into a 1x BTC
short, in one decision group so the two legs open on the same trigger. The split is the hedge ratio; it is
partial by construction — a bounded $0/$1 payoff cannot be matched by a linear perp at
every price.

```bash
miramarket-cli markets search "bitcoin" && miramarket-cli markets show <market-id>   # Polymarket ids
miramarket-cli perps show BTC --side SHORT --leverage 1 --json                      # the perp id: hl:BTC
# replace REPLACE_MARKET_ID and REPLACE_TOKEN_ID, then
miramarket-cli validate strategy.json && miramarket-cli preview strategy.json
```

A perp leg is a `BUY_MARKET_OUTCOME` whose target has `venue: HYPERLIQUID`, `market_id: hl:<COIN>`,
`outcome_token: LONG|SHORT` and a `leverage` — there is no separate perp action type, and `validate` accepts
only the four server-executable action types.

Two things this file leaves out on purpose, because they depend on your view: the perp closed **before
settlement** (otherwise the hedge becomes a naked position) and an exit rule on the YES leg. Both are
conditions under the legs you add. Mechanics and the pin-risk arithmetic:
<https://www.miramarket.org/hedge-polymarket-with-hyperliquid>
