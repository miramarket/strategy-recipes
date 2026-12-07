# Miramarket strategy recipes

Small, working strategy files for the [Miramarket CLI](https://www.npmjs.com/package/@miramarket/cli), the
kind you would otherwise write by hand: a stop loss, a buy that waits for a price, a take-profit ladder.

Each recipe is one `strategy.json` that `miramarket-cli validate` accepts, plus a short README saying what
it does, what it costs and what it cannot do.

## Use one

```bash
npm install -g @miramarket/cli@latest
miramarket-cli login                       # browser approval; you choose the budget

miramarket-cli markets search "fed rate"   # find a market, copy its market id
miramarket-cli markets show <market-id>    # copy the outcome token id

# put both ids in the recipe, then
miramarket-cli validate recipes/stop-loss-polymarket/strategy.json
miramarket-cli preview  recipes/stop-loss-polymarket/strategy.json
miramarket-cli post     recipes/stop-loss-polymarket/strategy.json
```

`validate` proves the file is structurally sound. It cannot know that a market id exists or that a market is
still open — `preview` and `markets show` are what tell you that.

## The recipes

| Recipe | What it does | Reads |
|---|---|---|
| [`stop-loss-polymarket`](recipes/stop-loss-polymarket) | Buys YES, exits the whole position if the return on it falls to −8% | [How to set a stop loss on Polymarket](https://www.miramarket.org/polymarket-stop-loss) |
| [`conditional-buy-on-odds`](recipes/conditional-buy-on-odds) | Buys only when a market's implied probability crosses below 42% | [Polymarket conditional orders](https://www.miramarket.org/polymarket-conditional-orders) |
| [`take-profit-ladder`](recipes/take-profit-ladder) | Sells half at 65¢, holds the rest, sells it at 80¢ | [Polymarket conditional orders](https://www.miramarket.org/polymarket-conditional-orders) |
| [`cross-venue-hedge`](recipes/cross-venue-hedge) | When the odds cross below 55%, open a 70/30 split: the YES position plus a 1x BTC short | [Hedge a Polymarket position with Hyperliquid perps](https://www.miramarket.org/hedge-polymarket-with-hyperliquid) |

Two rules decide most of the shape, and both are in the
[strategy authoring guide](https://docs.miramarket.org/agent-strategy-guide.md):

- **Capital only moves through `HOLD`, never through a `BUY`.** A ladder therefore needs a `SPLIT_100` group
  with an exit and a `HOLD`, and the next condition chained off the `HOLD`.
- **A condition must watch the same token as the trade it acts on** (venue, market, outcome, token). Validating
  catches the pair, not the intent.

## Check every recipe at once

```bash
./scripts/validate-all.sh
```

## Before you run one

Live runs use real funds. Execution and fills are not guaranteed, leverage can magnify losses, and a market
can resolve before your rule fires. Run `preview`, then a simulation, then read every leg before posting.
Nothing here is financial advice.

Pricing: no subscription; see [miramarket.org/pricing](https://www.miramarket.org/pricing).
