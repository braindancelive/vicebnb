![ViceBnB — Rent, Stay, Host](docs/screenshots/cover.png)

# ViceBnB

ViceBnB is here. Make passive income from your owned properties or find a great home to spend some time in. Supports multiple real estate mods.

**Requires VISE** · [Download ViceBnB](https://github.com/braindancelive/vicebnb/releases/latest)

| Optional integration | What it adds |
| --- | --- |
| Leonida Local | Host homes you own and collect rental income. |
| Homestead | Host eligible purchases and optionally sync overlapping offers. |
| Vice Living | See owned homes and pause hosting on matched rentals. Hosting still requires a Leonida Local or Homestead deed. |
| VI Interiors (API 4+) | Book stays in up to 32 base homes. |
| 147 More Homes | Expand VI Interiors to 179 homes. |

<p align="center">
  <a href="docs/screenshots/phone.webp"><img src="docs/screenshots/phone.webp" alt="ViceBnB selected on the in-game phone" width="19%"></a>
  <a href="docs/screenshots/explore.webp"><img src="docs/screenshots/explore.webp" alt="Explore menu with Rent, My stays and Host" width="25%"></a>
  <a href="docs/screenshots/area.webp"><img src="docs/screenshots/area.webp" alt="Area filter showing 179 homes and nearby rentals" width="27%"></a>
  <a href="docs/screenshots/host.webp"><img src="docs/screenshots/host.webp" alt="Host listings for 10th Ave and Grayson Trailer" width="20%"></a>
</p>

## 0.8 preview • One shared bridge

Install **ViceBnB-LARP.zip** alone. The bundle includes the exact [ViceRE](https://github.com/braindancelive/ViceRE) plugin used by standalone installations. If aVIary already manages ViceRE separately, close the game and remove that standalone package first. Leave your property mods and save data in place.

- **ViceRE.asi** reads Leonida Local, Homestead and Vice Living. It publishes the merged property list and verified receipts from a single scan.
- **ViceBnBReader.asi** now handles VI Interiors guest stays only. Keep both plugins.
- Open **Explore → Properties** and refresh. Look for **ViceRE online**. Filter by provider, overlaps or Vice Living rentals. Unavailable data pauses hosting. No automatic deed transfers or wallet changes.
- Choose **Browse catalogue** for mapped homes, including unowned listings. Use **All three** to see homes mapped across all apps or **Nearby pairs** to investigate possible matches. Set a waypoint from the details screen. Prices are catalogue values. No claim does not guarantee a home is for sale.
- If you return to 0.7.0, use its original reader and scripts together. The stable version has its own legacy property reader.

For maintainers, replace the root `vicere.lock` with the one from a ViceRE release. This triggers a new preview build. CI verifies the ASI against the pinned SHA-256 before and after packaging.

## 0.7.0 • Stable

Install **ViceBnB-LARP.zip** through aVIary with VISE. Update the scripts and reader together. Existing bookings keep their property IDs and rates.

- **Rent** covers all 179 residences in the [VI Interiors catalogue](https://github.com/CrumbleCode/vi-interiors-win/blob/v0.7.1-win.13/windows/catalogue/interiors.csv). Requires VI Interiors API 4+. The base mod provides 32 homes and 147 More Homes adds the rest. Only installed matches appear. Locked or occupied homes cannot be booked.
- **Area** lists counts by compass region or within 2 km. Regions use a map grid cut at X −4000 and −1600, Y −2500 and 2500. Sort by straight-line distance, name or price in either price direction. Toggle available homes only. Refresh after travelling.
- **My stays** provides directions and checkout. Each character can book one stay for two real hours including offline time. Payment uses the shared wallet. No early refunds. Privacy applies on the next visit. No changes to locks, sleep, saves or storage.
- **Host** lets both protagonists manage eligible Leonida Local and Homestead properties with one income record per home. Vice Living rental flags suspend hosting for matching homes. See [property bridge](PROPERTY-MODS.md) for the optional ViceBnBSync.exe utility.

The seven original rates are unchanged. Other rates use estimated value divided by 3,000, rounded to the nearest $5 with a $40 minimum. Catalogue data by CrumbleCode and PhialsBasement (GPL-3.0-or-later). Automated tests cover the full list. The area picker has also displayed all 179 homes in game.

## Planned features

We’re working toward full support for Leonida Local, Homestead, Vice Living and VI Interiors, including 147 More Homes. The plan is for the ViceBnB bridge to keep one consistent property list across all supported mods. Buy, sell or rent a home in one app and the others will reflect the change, so the same home won’t appear for sale twice or take conflicting bookings.

We also plan to add floor area and amenities to listings so you can compare homes before booking. Today, the bridge reads property records and checks for overlapping rentals. Full two-way sync is still in development.

## Earlier releases

## Property bridge 0.5.0 playtest

Install ViceBnB-LARP.zip via aVIary with test versions enabled. VISE required. Update the scripts and reader together.

Vice Living homes from the current world appear as informational rows. A matching Leonida Local or Homestead deed enables hosting. + VL indicates shared ownership across providers. Vice Living's rent flag suspends ViceBnB listing, earning and collection for that matched home. Reopen the portfolio to refresh. Unreadable state pauses hosting. Vice Living-only homes have no verified payer and cannot earn here.

### Optional Homestead offer sync

1. Close the game after saving. Finish pending purchases. Back up your data folder.
2. Download ViceBnBSync.exe separately from the same GitHub prerelease. Drag your LARP folder (containing bin and data) onto the program.
3. Review the proposed hidden offers. Press Enter to cancel or type APPLY. Repeat after sales, purchases or world changes. To undo, run `./ViceBnBSync.exe "path-to-LARP" --undo` while the game is closed.

The tool manages data/homestead-offers.tsv and vicebnb-generated.txt. It refuses to replace custom offers. It hides matching sales in Homestead only, without granting keys, changing deeds, importing tenants or writing balances. The offer file applies across worlds. It does not prevent purchases through the other two stores.

13 explicit Leonida Local aliases. Vice Living's homes.txt origins are compared to 26 Homestead residences within 2 m horizontally and 2 m vertically. Multiple candidates are excluded. This heuristic can miss homes or misidentify neighbours. Check the preview. Vice Living add-ons outside homes.txt are unsupported. The reader checks ViceLiving under bin/plugins, bin/mods or mods and uses worlds/active.txt when present. No in-game testing yet.

## Homestead 0.4.0 playtest

Enable test versions for https://github.com/braindancelive/vicebnb in aVIary. Install the release ZIP including the newly built reader. VISE and at least one of Homestead 0.5.8 or Leonida Local RC6 are required. The stable version below still requires Leonida Local.

The Windows reader checks homestead-owned.tsv and homestead-ledger.tsv in the data folder beside bin. It reads both files without editing them. A current deed needs a matching purchase sequence and paying inventory. Only the paying character can host. Leonida Local takes priority at shared addresses. Unknown records, inconsistent receipts and files over 4 MiB can suspend Homestead listings. The save folder and payer cannot distinguish separate story slots sharing those files.

Try Grayson Trailer with the buyer, switch characters, then reload. Verify listing visibility and a single payment. In-game verification pending.

**Controls playtest 0.3.1** — In aVIary add https://github.com/braindancelive/vicebnb and enable test versions. Up and Down move the highlight. Left click or Enter selects the highlighted row. Right click or Backspace goes back and cancels pending confirmation. Gamepad D-pad and A/B remain available. In-game verification pending.

## Stable v0.3.0 Handset

GTA VI in-game phone app for hosting residences purchased through **Leonida Local**. **Leonida Local v1.0.0-rc.6 (RC6) is required**, along with a compatible VISE build providing `phone_app`, `vise_helpers`, and Luau events. Windows x64. Dependencies are not bundled.

[Download ViceBnB v0.3.0 runtime ZIP](https://github.com/braindancelive/vicebnb/releases/download/v0.3.0/ViceBnB-v0.3.0-runtime.zip)

## Install

Install VISE and original, unmodified Leonida Local RC6 first. Close the game and back up your save plus `scripts/.data`. Extract the ViceBnB runtime package into the game `bin` folder (`plugins/ViceBnBReader.asi`, `scripts/vicebnb.luau`, the two PNGs, and two `scripts/lib` files). Restart and open ViceBnB in the phone grid.

Do **not** install over ViceBnB 0.1: restore the original `tc_estates.luau` and remove old `tc_vicebnb.luau`. Upgrade from 0.2 by replacing only ViceBnB files. Preserve `scripts/.data`. Old 0.1 rental data is not imported.

## Functionality

Use Up/Down, Enter and Backspace. Choose an eligible purchased home, list it at 0.3%, 0.5%, or 0.8% of its purchase price per night, minus 15% costs. First stay starts after 30/60/90 eligible seconds, lasting 1–3 nights at 180 eligible seconds each. Guests are **simulated, not physical NPCs**. No offline catch-up. Collect earnings manually into shared wallet and save.

## Compatibility and safety

The ASI reads Leonida Local RC6 v2 `scripts/.data/tc_estates.json` read-only and sends valid deeds (sites 13–25) through VISE events. ViceBnB maintains its own `scripts/.data/vicebnb.json`. Pending/uncertain payouts require manual review; do not retry. Pause and collect before selling. Close phone before character switch. No Leonida Local source file modifications or VISE SDK files are distributed. This is a **working release** with no independently verified broad compatibility.

## Distribution

Runtime package contains six installed files. Source package contains Luau, images and `developer/` sources; native ASI is in the runtime package. For Aviary, declare **Leonida Local RC6** as a **required dependency** and compatible VISE as another requirement. This README is human-readable dependency information, not an Aviary-specific manifest.

## Build

See `developer/BUILD.txt` in the source package; requires VISE SDK header `vise.h`, and the supplied instructions use Zig 0.13.0.
