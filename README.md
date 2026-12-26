# Forever AH Ledger

Live WoW Forever auction house tracker. Pulls prices from AHledger every minute, with a watchlist, buy/sell targets and alerts, 24h/7d price charts, and a sell calculator. Runs in your browser, nothing to install.

**Open the app:** https://ncsu1n83.github.io/forever-ah-ledger/

## What it does

- **Watchlist** with the cheapest listing, the typical cheapest price over the last 24 hours, change against the 7-day median, units listed and estimated sales per day for each item. Tap any column title to sort by it (tap again to flip the order); on phones, use the Sort by menu.
- **Signals:** Buy and Sell when an item crosses your own targets, Cheap or Pricey when it's 15% or more away from its 7-day median
- **Alerts:** optional browser notifications when an item crosses one of your targets (while the page is open). The tab title also shows how many items have hit a target.
- **Item view:** the typical cheapest price over the last 24, 12, 6 and 3 hours (the middle of the cheapest price in each scan, the best guide to what an item actually sells for, since AHledger has no sale prices), 24-hour or 7-day price chart (cheapest and median), when the market was last scanned, and the other faction's price
- **Sell calculator:** what you keep after the auction house cut, with a suggested list price (match the cheapest for commodities, 1c under for gear)
- **Best crafts today:** set your professions and skill levels once, and the app ranks what you can make by your profit per day (margin × the smaller of how many you say you can sell a day and the market's daily sales), profit per item or best return on materials. The market-wide figure is shown alongside for reference. Risky picks (unpriced materials, thin margins, slow sellers) are hidden by default, and the rest are tagged when the market is flooded, the price has spiked above its 7-day median, or the recipe comes from a drop or vendor. **For an exact list, load your recipes:** pick the Forever Profiteer addon's `ForeverProfiteer.lua` (from `WTF\Account\<account>\SavedVariables` after a `/reload`) and only recipes you've actually learned are ranked, with your skill levels filled in. Without it, the skill each recipe needs is AHledger's estimate, and AHledger lists every recipe as trainer-taught, so some picks need a pattern or more skill. Materials are priced at the cheaper of the cheapest listing and the vendor price (thread, dyes, bleach, salt and other trade supplies), and results at their cheapest listing.
- **Professions:** every recipe for a profession with its materials, material cost, what the result sells for after the 5% cut, margin and profit per day. Sort by skill, margin, profit or cost, search by recipe or material, and add a result or its materials to your watchlist in one tap. Tap any material to see its auction house price next to its vendor price, which kind of vendor sells it, and a link to Wowhead's list of the exact vendors and where they are.
- **Specializations:** for Leatherworking, Engineering and Blacksmithing, each branch (Elemental, Tribal and Dragonscale; Gnomish and Goblin; Armorsmith and Weaponsmith) shows what unlocks it (level, skill, your faction's trainer and the quest), and Leatherworking's and Engineering's branches list their exclusive recipes with the skill to learn each, whether it comes from the trainer or a pattern, today's profit and whether you've learned it. Pick your branch under **Mine**, or load your recipes and it's worked out from what you know. Recipes elsewhere are tagged with the branch they need, and Best crafts leaves out other branches' recipes once you've picked yours. Branch lists come from WoW Forever guides and Forever's game data, and may miss recipes Forever added.
- **Markets:** US and EU; Normal, PvP, RP and RP-PvP; Alliance and Horde
- **Horde vs Alliance:** switch the watchlist to compare both factions side by side (cheapest, units listed, and which side is cheaper). Each item also shows where it's listed, Blackwater included. AHledger doesn't track Blackwater, the neutral house, so its prices come from Umbral Market.
- **Looks like the game:** item icons, names coloured by quality, and a tooltip-style dark theme
- **Add any item** by typing its name. Suggestions come from a bundled list of about 13,850 tradeable Classic items; items new in Forever (like the Waylaid Crates) are looked up on AHledger the first time a search needs them. You can also paste an AHledger item link or item ID
- **Item tooltips:** tap any item's icon for its in-game tooltip (binding, slot, stats, effects, required level, vendor sell price) and a link to the item on Wowhead's Forever database. Tooltips use Classic data, so items Forever changed may differ.
- **Pins:** items you add or search for are pinned to the top of the watchlist, whatever the sort, until you tap **Pinned ×**. Pin or unpin any item from its item view. Pins are remembered.
- **Edit list:** new users start with 14 common materials. Tap **Edit list** to remove any item (or **Remove all**), and **Restore starter items** at the bottom brings them back.
- **Move your watchlist** between devices with Copy settings and Paste settings
- **Recently posted:** the button above the watchlist lists the items that have more listings than at the previous check, with how many were added and whether the cheapest price moved. It compares the last two hours of Blizzard's own auction data (via Umbral Market) and AHledger's last two player scans. Counts are net, so sales and expiries in the same hour are subtracted.
- **Blizzard's hourly data:** each item also shows the cheapest price, median and units listed in its Horde, Alliance and Blackwater auction houses, straight from Blizzard's hourly data, next to AHledger's player scans.
- **Reference links:** each item links to its pages on AHledger, Umbral Market, wow.gg and Wowhead.
- **Screenshot:** the Screenshot button at the top captures the whole page, top to bottom, as a picture. On iPhone, tap **Save or share**, then **Save Image** to put it in Photos (this works from the Home Screen app too, where iPhone's own Full Page option isn't offered). On a computer, Download or Copy image. Very long pages are split into several pictures.

## Install on your phone

Open the app link above, then:

- **iPhone:** Share, then Add to Home Screen. iPhone only allows alerts for apps added to the Home Screen.
- **Android:** browser menu, then Install app or Add to Home screen.

## How fresh are the prices?

Prices come from [AHledger](https://ahledger.com)'s free public API and update every minute while the app is open. AHledger builds its prices from scans that players upload, so busy markets are often minutes old and quiet ones can be hours old. Each item shows when its market was last scanned. The in-game auction house is the only truly live view.

Blackwater prices, the hourly Blizzard numbers and Recently posted come from [Umbral Market](https://umbralmarket.com/forever), which reads Blizzard's own auction data about once an hour.

Prices are never stored. Only your watchlist, targets and settings are saved, in your browser.

## Hosting

The whole app is a single `index.html` (plus its data files and a bundled `html2canvas.min.js`) with no build step or server. It's published with GitHub Pages: **Settings → Pages → Deploy from a branch → `main` / `(root)`**.

## Credits

Prices from [AHledger](https://ahledger.com). Free for personal and community use under [AHledger's terms](https://ahledger.com/developers), which require this credit.

Data by [Umbral Market](https://umbralmarket.com/forever). Free under [Umbral Market's terms](https://umbralmarket.com/forever/developers), which require this credit and links from item names to its item pages.

Item-name search and item tooltips use data derived from [wow-classic-items](https://github.com/nexus-devs/wow-classic-items) (MIT License), and screenshots use a bundled copy of [html2canvas](https://html2canvas.hertzen.com) (MIT License); see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Not affiliated with AHledger, Umbral Market or Blizzard Entertainment. World of Warcraft, item names and item icons are trademarks or property of Blizzard Entertainment; icons load from Blizzard's own image server.

## License

[MIT](LICENSE)
