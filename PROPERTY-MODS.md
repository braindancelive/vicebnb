## Property bridge 0.5.0 playtest

Install ViceBnB-LARP.zip via aVIary with test versions enabled. VISE required. Update the scripts and reader together.

Vice Living homes from the current world appear as informational rows. A matching Leonida Local or Homestead deed enables hosting. + VL indicates shared ownership across providers. Vice Living's rent flag suspends ViceBnB listing, earning and collection for that matched home. Reopen the portfolio to refresh. Unreadable state pauses hosting. Vice Living-only homes have no verified payer and cannot earn here.

### Optional Homestead offer sync

1. Close the game after saving. Finish pending purchases. Back up your data folder.
2. Download ViceBnBSync.exe separately from the same GitHub prerelease. Drag your LARP folder (containing bin and data) onto the program.
3. Review the proposed hidden offers. Press Enter to cancel or type APPLY. Repeat after sales, purchases or world changes. To undo, run `./ViceBnBSync.exe "path-to-LARP" --undo` while the game is closed.

The tool manages data/homestead-offers.tsv and vicebnb-generated.txt. It refuses to replace custom offers. It hides matching sales in Homestead only, without granting keys, changing deeds, importing tenants or writing balances. The offer file applies across worlds. It does not prevent purchases through the other two stores.

13 explicit Leonida Local aliases. Vice Living's homes.txt origins are compared to 26 Homestead residences within 2 m horizontally and 2 m vertically. Multiple candidates are excluded. This heuristic can miss homes or misidentify neighbours. Check the preview. Vice Living add-ons outside homes.txt are unsupported. The reader checks ViceLiving under bin/plugins, bin/mods or mods and uses worlds/active.txt when present. No in-game testing yet.

