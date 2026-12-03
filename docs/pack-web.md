# Pack web: publishing the connector mod

The connector is a small, per-pack Workshop item that ties a pack's mod list
together. It is **our own code and data only** — no other author's files are
copied, modified or redistributed — which is what makes it publishable.

It does four things:

1. **Loads last.** `loadModAfter=` every Mod ID in the pack. `require=` is
   deliberately absent: a missing or mature-gated item must not stop the
   connector from loading, because that is exactly when its audit matters.
2. **Carries the manifest.** A generated Lua table of every Mod ID the pack
   declares, in the pack's order. Non-ASCII ids are written as `\ddd` byte
   escapes: PZ does not decode UTF-8 in Lua source, so a raw `小` in a literal
   reaches the engine as garbage and could never match the id
   `getActivatedMods()` returns.
3. **Audits at server start.** On `Events.OnServerStarted` (dedicated server)
   and `Events.OnGameStart` (a hosted world), it compares the active mod list to
   the manifest and logs missing and extra mods by name. It writes nothing,
   changes nothing, and makes no network calls.

   Both events are wired on purpose, and the first one wins. PZ raises
   `OnGameStart` from the client's `IngameState`, so a connector that registers
   only that event audits nothing on a dedicated server — the server raises
   `OnServerStarted` from `GameServer` instead. That mistake made the first
   published item silent on `server` for a whole day.
4. **Prompts the client.** At the main menu it names the pack mods you are
   missing, opens their Workshop page on click, and can enable the ones you
   already have but have switched off.

It adds no items, recipes, maps or UI of its own. Adding it to a world is inert
apart from the ordering and the log line.

The **Workshop item** can additionally carry our own in-repo add-ons as sibling
mod roots, listed by a pack's `bundledMods`. They are separate mods — not part
of `PZPackWeb<Pack>`, not overrides, and loaded only because the pack's `Mods=`
names them. See [Bundled in-repo mods](#bundled-in-repo-mods).

## What the client prompt can and cannot do

| It can | It cannot |
| --- | --- |
| List pack mods this game does not have at all | Subscribe or download an item |
| Open an item's Workshop page (`activateSteamOverlayToWorkshopItem`) | Enable a mod that is not downloaded |
| Enable installed mods in `mods.txt` (`setModActive` + `saveModsFile`) | Load a newly enabled **Java** mod without a restart |
| Apply the change in-session for Lua mods (`getCore():ResetLua("default", "modsChanged")`, deferred one frame) | Change the server's `Mods=` for a multiplayer join |
| Name the mod whose own `mod.info` makes this game refuse it, and why | Make that mod load |

`SteamWorkshop.SubscribeItem` and `DownloadItem` are Java-only; no Lua global
reaches them. The one automatic download path is the in-game server-join flow,
which the server's own `WorkshopItems=` already drives — so multiplayer clients
are handled by the game, and this prompt is for single-player and local testing.

Enabling is now the same two-step the Mods selector performs: `saveModsFile()`
then `ResetLua("default", "modsChanged")` when `ActiveMods.requiresResetLua`
says so (`ModSelectorModel:apply`). Java mods are the exception the prompt names
explicitly — the game builds its class loader at boot and ZombieBuddy is a
`-javaagent`, so those still need a restart. The manifest carries a `java` table
generated from the installed tree (`media/java` or `javaJarFile=`), which is how
the notice knows which case it is.

### Three reasons a pack mod is not loaded

The prompt used to have two buckets, and that was wrong for the middle one:

| Status | Meaning | Fix |
| --- | --- | --- |
| not installed | `getModInfoByID(id)` is nil: no such mod on this machine. Also the state of a mod shipped in a **Build 41 layout only** — the engine registers `<version>/mod.info` or `common/mod.info`, never a root `mod.info` | download it (or the author repackages it) |
| blocked | installed, but `Mod:isAvailable()` is false: a `versionMin=`/`versionMax=` that excludes this game, or a `require=` naming a mod that is not there | the mod author has to fix its `mod.info` |
| not enabled | installed and available, but absent from the active list | the Enable button (`setModActive` + `saveModsFile`) |

All three are *manifest → active*: pack mods this machine does not load. The
reverse is reported too, because a client profile can drift past the pack (a mod
removed from the catalogue stays enabled until someone turns it off):

| Status | Meaning | Fix |
| --- | --- | --- |
| outside the pack | active, but the pack does not declare it | disable it, or add it to the catalogue |

That is at worst a desync — a gameplay mod the server does not run applies only
on the client. The panel lists it with no Enable action (there is nothing to
enable) and the log names the set once per distinct change. It is part of the
dismissal signature, so the panel reappears when the drifted set changes.

`isAvailable()` and `getModInfoByID` are the game's own lookups — the same pair
`MainScreen.getMissingMods` uses — so the panel cannot disagree with the Mods
screen. The block reason is read from the mod's own `mod.info` (`getRequire()`),
including the case-mismatch case: a `require=Waterpipes` against an installed
`waterpipes` is reported as *"needs `Waterpipes` but only `waterpipes` is
installed"*, which is the actual upstream bug rather than a guess.

## Logging for a failed join

Both sides print one line with the same shape, so a stale connector is visible
by diffing them:

```
server: [PZPackWeb] viewpoint: pack hash b279e18b309f, 494 mod(s)
client: [PZPackWeb] pack viewpoint hash b279e18b309f, 494 mod(s), 24 with java
```

When the pack is not complete, each side then says which kind of problem it is,
so "still says not enabled after I enabled it" is answerable from the log:

```
client: [PZPackWeb] viewpoint: client 0 not installed, 2 blocked by their own mod.info, 0 not enabled, 4 outside the pack
client: [PZPackWeb] blocked ViewpointBloodFXAddon: its mod.info excludes game 42.22.2
client: [PZPackWeb] blocked WaterPipesNoCollision: needs "Waterpipes" but only "waterpipes" is installed
server: [PZPackWeb] viewpoint: 2 pack mod(s) blocked by their own mod.info: ...
```

The server line never calls a refused mod *missing*: it is in `Mods=` and on
disk, and only the engine's own `mod.info` check drops it.

The client also keeps a stall watchdog (`client/PZPackWeb/diagnostics.lua`). It
separates two kinds of tick gap, because they do not mean the same thing:

- a gap that **started in game** is a freeze — the server can time the
  connection out during it:
  `[PZPackWeb] stall 10.6s phase=ingame stalls=3 waits=0 worst=15.1s/ingame`
- a gap that started earlier is the connect/load path, where the login queue and
  the world load run with **no Lua ticks at all**:
  `[PZPackWeb] wait 197.6s menu -> ingame`

Reporting the second kind as a stall is what made the 2026-11-30 join log claim
a 197.6 s in-game freeze when the client had merely taken 100 s to load.

Leaving the server prints `[PZPackWeb] disconnect: ...`. A hard loss of the UDP
link does not raise `OnDisconnect` at all, so `diagnostics.lua` also logs every
connection state change, with the reason the game reports:

```
[PZPackWeb] connection Disconnected: connection-lost (phase=ingame stalls=0 waits=1 worst=0.0s/boot)
```

That is what makes a bare `Connection disconnect` in the server log correlatable:
the state line, its reason, the phase and the worst stall are in the client log
at the same timestamp. Note the clock: the desktop is GMT and the server is CST,
so the same event is 18:35 on the client and 12:35 in the server log.

The prompt shows once per distinct problem: the counts are stored in
`~/Zomboid/Lua/pzpackweb_<pack>.cfg` when you close it, and again in memory per
session. Install something and it reappears with the new numbers.

## Bundled in-repo mods

Some QoL glue is our own code and too small for a Workshop page of its own.
A pack opts one in with `bundledMods`:

```nix
# modpacks/viewpoint.nix
bundledMods = [ "PZButcherAll" ];
```

The rules are deliberately narrow:

- **It is a sibling mod root**, `Contents/mods/PZButcherAll/`, not a file inside
  the connector's folder. The connector mod's `mod.info` still truthfully says
  "adds no content, overrides no files".
- **Every bundled id must also be in `mods`.** The item downloads the files;
  `Mods=` is what loads them. The catalogue check rejects the mismatch.
- **No third-party code.** The source lives in `mods/<slug>/` in this
  repository. A bundled mod is never an override of another author's file.
- **It is optional.** Omit `bundledMods` and the item is exactly the connector.

The first one is `PZButcherAll`, the additive "Butcher All Nearby" action for
Zombie Butchery. Its source and design notes are in `mods/butcher-all/`.

**Publish before you deploy the pack change.** Adding an id to a pack's `mods`
is a promise that some downloaded item provides it. The dedicated install only
downloads items whose directory is missing or empty, so the old item content
persists until you remove it. If the pack change lands first, `Mods=` names a
mod nothing provides — `failOnMissingMods` (the default) refuses the boot, and
`pz-pack-doctor` reports it with the same answer. The order is: regenerate,
upload, force the server to re-download the item, then roll the pack change out.

## Generate the upload tree

```console
$ nix run .#pz-pack-web -- --pack viewpoint
pz-pack-web: wrote /home/you/Zomboid/Workshop/PZPackWeb-viewpoint
  mod id: PZPackWebViewpoint   linked mods: 481
  bundled mods: PZButcherAll
  workshop.txt: visibility=private, new item (no id)
  client prompt: 479/481 pack mods have a Workshop link
  preview.png is a generated placeholder - replace it with a real 512x512 PNG
```

The default target is `~/Zomboid/Workshop/PZPackWeb-<pack>`, which is where the
in-game uploader looks. The layout is the B42 one:

```text
PZPackWeb-viewpoint/
  workshop.txt
  preview.png
  Contents/mods/PZPackWebViewpoint/42/
    mod.info
    media/lua/shared/PZPackWeb/
      manifest.lua          the pack's Mod IDs
      workshop.lua          Mod ID -> Workshop id (for the prompt)
      state.lua             pure diff helpers, no UI
    media/lua/server/PZPackWeb/audit.lua
    media/lua/client/PZPackWeb/prompt.lua
  Contents/mods/PZButcherAll/42/       # bundledMods = [ "PZButcherAll" ]
    mod.info
    media/lua/client/PZButcherAll/ButcherAll.lua
    media/lua/shared/PZButcherAll/scan.lua
    media/lua/shared/Translate/EN/ContextMenu.json
```

`workshop.lua` is built by scanning an installed Workshop tree, because a
Workshop id and a Mod ID are different namespaces and only `mod.info` connects
them. The default root is `$PZ_WORKSHOP_DIR`, then the first Steam library that
has `steamapps/workshop/content/108600`. A pack mod with no resolvable id is
still listed by the prompt; it just has no page to open.

Useful flags:

| Flag | Meaning |
| --- | --- |
| `--out-dir PATH` | Write somewhere other than the default. |
| `--workshop-id ID` | Update an existing Workshop item; omit to create one. |
| `--visibility NAME` | `private` (default), `friendsOnly`, `unlisted`, `public`. |
| `--preview PNG` | Replace the generated placeholder (must be a PNG, ≤512×512). |
| `--workshop-root DIR` | Installed Workshop root for `workshop.lua` (default: `$PZ_WORKSHOP_DIR`, then auto-detect). |
| `--mod-id ID` | Override the generated `PZPackWeb<Pack>` id. |
| `--force` | Replace an existing staging folder. |

The command refuses to overwrite an existing folder without `--force`, because
the preview and description you edit there are the ones the uploader sends.

## Before uploading

1. **Replace `preview.png`.** The generated one is a deliberate placeholder:
   a 512×512 8-bit PNG. The uploader rejects a missing preview and anything
   larger; it does not reject an ugly one.
2. **Review `workshop.txt`.** `title`, `description=` lines and `tags` are what
   the Workshop page will show. `visibility=private` is the safe default for a
   first run; change it in the file (or pass `--visibility`) before publishing.
3. **Check the linked count.** It should equal the pack's `mods` list. If it is
   zero, the pack has no Mod IDs and the catalogue check would already have
   failed.
4. **Check the Workshop links.** `client prompt: N/M pack mods have a Workshop
   link` — any gap is a pack mod that is not in the installed tree, usually
   because it was added to the catalogue and not downloaded yet. The prompt still
   lists it; only the button is missing.

## Upload

1. Start Project Zomboid.
2. **Main Menu → Workshop → Create/Update**.
3. Select the item folder (`PZPackWeb-viewpoint`).
4. Review the page, set the visibility, and **Upload**.
5. Copy the new Workshop id from the item URL.

`workshop.txt` carries no `id` for a new item on purpose; adding one makes the
uploader update that item instead. Steam has no public write API, so this step
is manual by design.

### Re-uploading an existing item

Regenerate with the same `--out-dir`, `--workshop-id` and `--visibility` you
published with, then upload again. Steam logs the result in
`~/.steam/steam/logs/workshop_log.txt` (`Uploaded new content ( ManifestID … )`),
which is the only reliable confirmation that a re-publish took.

**A dedicated server will not fetch the new content on its own.** The install
script downloads only items whose directory is missing or empty — deliberately,
because re-downloading 440 items on every activation is slow. To pull an update
after re-publishing:

```console
$ ssh <server> 'sudo rm -rf <workshopDir>/<item-id> && \
    sudo systemctl restart project-zomboid-install.service'
```

`systemctl start` is a no-op here: the unit is a completed oneshot with
`RemainAfterExit`, so it is still "active" and only `restart` runs it again.

## Test it before publishing

In this build the client also enumerates a **staged** item: on 2026-11-14 the
connector loaded from `~/Zomboid/Workshop/PZPackWeb-viewpoint/Contents/mods`
with no copy under `~/Zomboid/mods` and no Steam subscription (`loading
PZPackWebViewpoint` / `overrides .` in `~/Zomboid/Logs`). That makes the staging
tree usable for a smoke test, and it is **not** distribution — no other machine
sees anything until the item is published and subscribed.

Copying is still the reliable route if the staged copy is not picked up:

```console
$ mkdir -p ~/Zomboid/mods
$ cp -r ~/Zomboid/Workshop/PZPackWeb-viewpoint/Contents/mods/PZPackWebViewpoint \
        ~/Zomboid/mods/
```

Then Mods → enable **PZ Pack Web - viewpoint**. The same copy works for a local
server (`localMods` symlinks into `Zomboid/mods`).

The prompt only appears when the pack is incomplete, so on a machine with every
pack mod active it stays silent by design. Disable a pack mod, or start
single-player with just the connector enabled, to see the panel. The copy is a
snapshot — re-copy it after regenerating.

Publishing is what makes it downloadable: a staged or copied folder is not, and
the prompt cannot install itself. Until a client subscribes (Workshop page, a
collection, or the server-join prompt driven by `WorkshopItems=`), it has
nothing to run.


## After publishing

Add the item to the pack so the dedicated install downloads it and clients are
prompted for it:

```nix
# modpacks/viewpoint.nix
workshopMods = [
  # …
  { id = "<new-id>"; title = "PZ Pack Web - viewpoint"; } # PZPackWebViewpoint
];

mods = [
  # …
  "PZPackWebViewpoint"
];

# If the item ships bundledMods, declare them too. The game loads only what
# `mods` names; `bundledMods` is what makes pz-pack-web copy the source in.
bundledMods = [ "PZButcherAll" ];
```

Then verify the declaration against the installed tree:

```console
$ nix run .#pz-pack-doctor -- --pack viewpoint \
    --workshop-root /path/to/steamapps/workshop/content/108600 \
    --game-version "$(cut -d' ' -f1 ~/Zomboid/version.txt)" --strict
```

The connector excludes its own id from `loadModAfter` and from the manifest, so
adding it to the pack does not make it depend on or audit itself.

### Version gates

`--game-version` is worth passing: PZ refuses a mod whose `versionMin` is above
the running build or whose `versionMax` is below it (`ChooseGameInfo$Mod`), then
removes it from `ServerMods`. The only log line is
`ZomboidFileSystem.loadModAndRequired> required mod "<id>" not found`, which
names the mod but not the reason. Without `--game-version` the doctor still
warns that a declared `versionMax` exists, because such a mod loads today and
disappears on the next game update.

### Verify before the download lands

The doctor reports the new item and `PZPackWebViewpoint` as missing until
steamcmd or a subscription fetches it — correct, but it hides whether the
declared id and the mod id actually agree. Check that separately by building a
root that contains every installed item plus the staged one:

```console
$ R=~/SteamLibrary/steamapps/workshop/content/108600
$ T=$(mktemp -d)
$ for d in "$R"/*/; do ln -s "${d%/}" "$T/$(basename "$d")"; done
$ mkdir -p "$T/<new-id>/mods"
$ cp -r ~/Zomboid/Workshop/PZPackWeb-<pack>/Contents/mods/<ModId> "$T/<new-id>/mods/"
$ nix run .#pz-pack-doctor -- --pack <pack> --workshop-root "$T"
```

Copy, not symlink, for the new item: the doctor's walk does not descend into a
symlinked mod folder. If the only errors left are the ones that predate the
change, the wiring is correct and the real run will pass once the item is
downloaded.

## Updating it

Regenerate into the same folder with the existing id, replace the preview if
needed, and re-upload. If you replaced the generated preview, pass
`--preview <that file>` as well: `--force` replaces the whole staging folder,
including `preview.png` and your hand edits to `workshop.txt`.

```console
$ nix run .#pz-pack-web -- --pack viewpoint --workshop-id <id> --force
```

Regenerate after any change to the pack's `mods` list; the manifest, the
`loadModAfter` line and any `bundledMods` tree are snapshots of that list. When
a bundled mod changes, re-upload and re-download the item on the dedicated
server — the install script deliberately does not re-fetch a present item.

## What it deliberately does not do

It does not download or subscribe. `SteamWorkshop.SubscribeItem` is not
Lua-exposed, so the prompt opens the Workshop page and Steam asks the user; the
only automatic download path is the in-game server-join flow driven by
`WorkshopItems=`.

It does not patch another mod's files *by default*. A file override at the same
`42/media/…` relative path is the mechanism — the connector's `loadModAfter`
line is what makes it win — and it is a maintenance cost, not a technical
limit: a stale override silently shadows the upstream fix it was written
against. See [the plan](plans/pack-web.md) §3.2.
