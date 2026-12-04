# Forever AH Ledger

Live WoW Forever auction house tracker. Pulls prices from AHledger every minute, with a watchlist, buy/sell targets and alerts, 24h/7d price charts, and a sell calculator. Runs in your browser, nothing to install.

**Open the app:** https://ncsu1n83.github.io/forever-ah-ledger/

## What it does

- **Watchlist** with the cheapest listing, median, change against the 7-day median, units listed and estimated sales per day for each item. Tap any column title to sort by it (tap again to flip the order); on phones, use the Sort by menu.
- **Signals:** Buy and Sell when an item crosses your own targets, Cheap or Pricey when it's 15% or more away from its 7-day median
- **Alerts:** optional browser notifications when an item crosses one of your targets (while the page is open). The tab title also shows how many items have hit a target.
- **Item view:** 24-hour or 7-day price chart (cheapest and median), when the market was last scanned, and the other faction's price
- **Sell calculator:** what you keep after the auction house cut, with a suggested list price (match the cheapest for commodities, 1c under for gear)
- **Best crafts today:** set your professions and skill levels once, and the app ranks what you can make for the most profit per day, best margin or best return on materials. Risky picks (unpriced materials, thin margins, slow sellers) are hidden by default, and the rest are tagged when the market is flooded, the price has spiked above its 7-day median, or the recipe comes from a drop or vendor.
- **Professions:** every recipe for a profession with its materials, material cost, what the result sells for after the 5% cut, margin and profit per day. Sort by skill, margin, profit or cost, search by recipe or material, and add a result or its materials to your watchlist in one tap.
- **Markets:** US and EU; Normal, PvP, RP and RP-PvP; Alliance and Horde
- **Horde vs Alliance:** switch the watchlist to compare both factions side by side (cheapest, units listed, and which side is cheaper). Each item also shows where it's listed. Blackwater, the neutral house, isn't tracked by AHledger, so the app links to the item's wow.gg page instead.
- **Looks like the game:** item icons, names coloured by quality, and a tooltip-style dark theme
- **Add any item** by name, AHledger item link or item ID
- **Move your watchlist** between devices with Copy settings and Paste settings

## Install on your phone

Open the app link above, then:

- **iPhone:** Share, then Add to Home Screen. iPhone only allows alerts for apps added to the Home Screen.
- **Android:** browser menu, then Install app or Add to Home screen.

## Import your professions from the game

The optional **Forever Ledger Sync** add-on saves each character's professions and skill levels so the app can fill in *My professions* for you.

1. Download [ForeverLedgerSync.zip](ForeverLedgerSync.zip) (or copy the [`addon/ForeverLedgerSync`](addon/ForeverLedgerSync) folder).
2. Unzip it so you have `World of Warcraft\_forever_\Interface\AddOns\ForeverLedgerSync\ForeverLedgerSync.toc`.
3. Log in on your character and type `/reload` (or log out). Type `/fls` in game any time to see what it saved.
4. In the app, open **Best crafts today → My professions** and choose **Pick my WoW folder** (Chrome or Edge on a computer), or **Choose the saved file** and pick `World of Warcraft\_forever_\WTF\Account\<your account>\SavedVariables\ForeverLedgerSync.lua`.

The add-on only saves to your own computer, and the app only reads that one file in your browser. Nothing is uploaded. Herbalism, Skinning and Fishing are saved but skipped on import, since they have no recipes.

## How fresh are the prices?

Prices come from [AHledger](https://ahledger.com)'s free public API and update every minute while the app is open. AHledger builds its prices from scans that players upload, so busy markets are often minutes old and quiet ones can be hours old. Each item shows when its market was last scanned. The in-game auction house is the only truly live view.

Prices are never stored. Only your watchlist, targets and settings are saved, in your browser.

## Hosting

The whole app is a single `index.html` with no build step or server. It's published with GitHub Pages: **Settings → Pages → Deploy from a branch → `main` / `(root)`**.

## Credits

Prices from [AHledger](https://ahledger.com). Free for personal and community use under [AHledger's terms](https://ahledger.com/developers), which require this credit.

Not affiliated with AHledger or Blizzard Entertainment. World of Warcraft, item names and item icons are trademarks or property of Blizzard Entertainment; icons load from Blizzard's own image server.

## License

[MIT](LICENSE)
