![ViceRE — Real Estate Bridge](docs/cover.png)

# ViceRE • Real Estate Bridge

A standalone Windows VISE plugin for **Homestead**, **Leonida Local** and **Vice Living**. ViceRE combines the homes these mods report into a single list for other mods to read. It runs without ViceBnB. No phone app or keybind is required.

## Try the development build

1. Open [Windows builds](https://github.com/braindancelive/ViceRE/actions/workflows/build.yml) while signed into GitHub. Choose a successful run and download **ViceRE-LARP** under Artifacts.
2. With the game closed, extract the ZIP into the LARP `bin` folder. Check for `bin/plugins/ViceRE.asi`. VISE and at least one source mod with saved data are needed for meaningful results.
3. Launch the game and check `data/vicere-properties.json` beside the bin folder. It is a generated snapshot. The last copy remains after the game exits. Remove the ASI to uninstall.

This is an early developer build. No in-game validation yet. Existing apps need an adapter to consume the shared list. ViceBnB 0.7.0 still uses its own reader.

## What gets matched

| Source | Current coverage |
| --- | --- |
| Homestead | 26 mapped homes. Owned rows need a matching purchase sequence and paying inventory in the ledger. Unknown keys stay separate. |
| Leonida Local | 13 explicit residence aliases, sites 13–25, checked against saved receipts. |
| Vice Living | Owned homes in the active world, excluding test homes. A unique match within 2 m horizontally and 2 m vertically shares the Homestead key. Unmatched homes retain separate IDs. |

Proximity can misidentify neighbours. Check the names before acting. Business properties, custom Vice Living packs and vacant plots are outside this first version.

## For mod authors

Subscribe to **vicere.properties.v1** through VISE. Every three seconds the plugin emits the latest JSON object. The file is updated when the data changes. Disk reads happen on a worker thread. Treat the event as informational and discard stale snapshots.

```json
{
  "schema": 1,
  "sources": {"ll":"ok","hs":"ok","vl":"ok"},
  "properties": [
    {"id":"4c4e5260","name":"10th Ave Apartment","ownedBy":["ll","hs"],"viceLivingRented":null}
  ]
}
```

Source states are `ok`, `absent` or `invalid`. An empty ownership list means no verified claim. It does not imply availability. Multiple claims name providers, not multiple payouts. A null rent flag means unknown. If an event contains `error: too_large`, use the current file instead. Never grant keys, charge a player or transfer a deed from this snapshot alone.

## Optional Homestead offer filtering

Download **ViceREOffers** separately. Save and close the game, back up your data and drag the LARP root folder onto ViceREOffers.exe. Review the proposed changes. Press Enter to cancel or type APPLY to hide matching Leonida Local and Vice Living purchases in Homestead. Repeat after sales, purchases or world changes. This filter applies across worlds. Run `ViceREOffers.exe "path-to-LARP" --undo` to remove its unchanged generated file. Custom offers and files managed by ViceBnBSync are left alone. Use one offer manager at a time.

## Roadmap

The goal is full support for Homestead, Leonida Local and Vice Living. We plan to let each app reflect purchases, sales and rentals from the others through a single property list, with conflict checks and explicit mappings. The current plugin writes only its own snapshot. The optional utility changes Homestead offers only. Two-way deed and tenancy updates are planned.

Derived from the [ViceBnB](https://github.com/braindancelive/vicebnb) readers. Build steps and the pinned VISE SDK are in [the workflow](.github/workflows/build.yml).
