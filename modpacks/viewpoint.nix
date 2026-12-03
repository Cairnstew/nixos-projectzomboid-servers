# modpacks/viewpoint.nix
#
# "Project Viewpoint Vanilla+" — updated from Steam Workshop collection by OwenOasis
# (collection id 3812346398)
#
{
  description = "Project Viewpoint Vanilla+ (updated from collection 3812346398 + progression/mechanics additions).";

  # Our own in-repo add-ons, shipped as sibling mod roots inside the published
  # connector item (3839932016). Each id must also be in `mods`, or the item
  # downloads it and the game never loads it. `PZButcherAll` is the additive
  # "Butcher All Nearby" hook for Zombie Butchery; see mods/butcher-all/.
  # `PZAreaTasksFilter`, `PZAreaTasksBatchMove` and
  # `PZAreaTasksContainerRouting` are the additive adapters for the two Area
  # Tasks items below; see mods/area-tasks-filter/,
  # mods/area-tasks-batch-move/ and mods/area-tasks-container-routing/.
  # `PZAreaTasksMenuGuard` keeps one broken task from emptying that menu; see
  # mods/area-tasks-menu-guard/. `PZBandageGuard` stops vanilla bandaging from
  # throwing on the server and replaces Replace Dirty Bandages (removed below);
  # see mods/bandage-guard/. `PZFRTrunkAccess` keeps Filibuster's truck-bed
  # container listable: it coerces that test's nil fall-through and keeps a
  # failing BaseVehicle.canAccessContainer from aborting the inventory loop and
  # Area Tasks jobs; see mods/fr-trunk-access/.
  bundledMods = [ "PZButcherAll" "PZAreaTasksFilter" "PZAreaTasksBatchMove" "PZAreaTasksContainerRouting" "PZAreaTasksMenuGuard" "PZBandageGuard" "PZFRTrunkAccess" "PZViewpointLevel15" ];

  workshopMods = [
    { id = "3619862853"; title = "ZombieBuddy"; }
    { id = "3809306528"; title = "Project Viewpoint"; }
    { id = "3810302175"; title = "6282 3D models for Viewpoint [sour_kisel]"; }
    { id = "3811472160"; title = "3d Blood VFX for Viewpoint (experimental)"; }
    { id = "3813801053"; title = "Blood FX for Viewpoint - Fixes"; }
    { id = "3803984183"; title = "Project A-Life [ALIFE NPCS]"; }
    { id = "3661336777"; title = "Horse Mod [B42.20+/MP]"; }
    { id = "3461415167"; title = "[B42.20+/MP] Bicycle!"; }
    { id = "3456675747"; title = "[B42.20+ MP] Skateboard!"; }
    { id = "3404737883"; title = "Autotsar Motor Club B42"; }
    { id = "3783444342"; title = "[B42]Aviation Core (Beta)"; }
    { id = "3409723807"; title = "[B42] UH-1B Helicopter (Beta)"; }
    # Helicopter Fix - Project Viewpoint (3812896812) is deliberately absent:
    # Steam returns FileNotFound for the item (removed/hidden from the Workshop),
    # so a client can never subscribe. Its title is blank in the connect dialog
    # and PZ retries the failed subscription forever. The mod it shipped,
    # ViewpointHeli, is not required by the UH-1B or anything else in this pack
    # (UH-1B requires only AviationCore); re-add the item if the author republishes.
    { id = "3761077099"; title = "[B42] Vanilla Firearms Expansion [CLASSIC]"; }
    # VFE add-ons: content for the base mod above. Do not swap the base for
    # "Complete Vanilla Firearms Expansion" (3820580321) — it ships a different
    # Mod ID (ExtendedVanillaWeapons) and the Gunsmith/VAC/Improvised Silencers
    # VFE patches all require VFExpansion1 specifically.
    { id = "3761284354"; title = "[B42] Vanilla Firearms Expansion - STALKER pack [CLASSIC]"; } # VFExpansion2
    { id = "3762355926"; title = "[B42] Vanilla Firearms Expansion - Post '93 [CLASSIC]"; } # VFExpansion3
    # The B41 "Improvised Silencers by Maxwell218" (2799742455) is deliberately
    # absent: the Build 42.20 compatibility item below ships the SAME Mod ID
    # (`ImprovisedSilencers`), and installing both makes PZ load one at random.
    # The VFE patch moved to its own B42 item (3798841312) for the same reason.
    { id = "3813760573"; title = "HorseMod + Viewpoint Controls Patch"; }
    { id = "3815999052"; title = "OldPoint - Rotating Overhead Camera [B42 / Viewpoint]"; }
    # Arsenal is the successor to Recoil & ADS: it absorbs the old
    # ProjectViewpointADS mod and explicitly says to disable the older separate
    # Viewpoint weapon-handling/optics/ADS add-ons. Do not enable both.
    { id = "3816584372"; title = "Viewpoint Arsenal - ADS & Optics"; }
    { id = "3812864848"; title = "Viewpoint True Ballistics"; }
    { id = "3813194971"; title = "Viewpoint - Advanced Throwables"; }
    { id = "3813908957"; title = "Project Viewpoint: True Weathers & Lighting"; }
    { id = "3813489363"; title = "SMB steps"; }
    { id = "3824459820"; title = "Build Your Own Kayak [B42]"; }
    { id = "3783094058"; title = "Vanilla Outfits Expanded"; }
    { id = "3401134276"; title = "Vanilla Gear Expanded"; }
    { id = "3270190005"; title = "Detailed Footwear"; }
    { id = "3171167894"; title = "that DAMN Library"; }
    { id = "3531611692"; title = "Lethal Stealth"; }
    { id = "3457132019"; title = "Specific Loot (KI5)"; }
    { id = "3663625294"; title = "Reorder The Hotbar (B42+ Fixed)"; }
    { id = "2699828474"; title = "Rebalanced Prop Moving"; }
    { id = "2956146279"; title = "Rain Cleans Blood [B42.20 + MP]"; }
    { id = "3783989538"; title = "Project Parkour"; }
    { id = "3520758551"; title = "More Car Features + Spawn Zones Expansion"; }
    { id = "3777587577"; title = "LG Tape XP Indicator"; }
    { id = "3779164273"; title = "Improvised Silencers - Build 42.20 Compatibility"; } # ImprovisedSilencers
    { id = "3798841312"; title = "Improvised Silencers - VFE Expansions Patch"; } # ImprovisedSilencersVFEPatch
    { id = "3426448380"; title = "Immersive Suicide [B42/B41]"; }
    { id = "3607686447"; title = "Immersive Blackouts [B42MP]"; }
    { id = "2447729538"; title = "Fluffy Hair [B41/B42]"; }
    { id = "3682936016"; title = "Equipment UI – STABLE +"; }
    { id = "3671176591"; title = "dustinguished bolt cutters"; }
    { id = "2313387159"; title = "Better Sorting"; }
    { id = "3775549570"; title = "Alice's Weapon Sling"; }
    { id = "3624971238"; title = "Yet Another PZ LIbrary"; }
    { id = "3642084851"; title = "[B41/42] Minimal Sidebar (Auto Hide)"; }
    { id = "3402491515"; title = "Tsar's Common Library B42"; }
    { id = "3387957272"; title = "[B42.20] Detailed Descriptions for Occupations and Traits"; }
    { id = "3749026793"; title = "[B42.20] Carry Visible Items In Hands [WIP]"; }

    # ── Inventory & loot management ────────────────────────────────────────
    # Proximity Inventory merges every container in reach into one loot tab, so
    # a room or a corpse pile is one list instead of fifteen cupboards. It is
    # the mod ImmersiveLootingB42 explicitly detects (the "proxInv" container
    # type) and treats as a single revealable container, so it does not bypass
    # the search-and-reveal gating that pack already enforces.
    { id = "2847184718"; title = "Proximity Inventory B42.20+"; } # ProximityInventory
    # Per-container item-category assignment plus bulk "transfer to assigned
    # containers"; explicitly documented as compatible with Better Sorting.
    { id = "2650547917"; title = "Manage Containers"; } # manageContainers
    # Bulk packing: one box or carton holds 6-270 of an already-stackable item
    # and cuts the load by a sixth (12 kg -> 10 kg), so a base's consumables and
    # materials are a few crates instead of a wall of shelves. Items and
    # `craftRecipe`s only — no UI, no rendering hook, nothing Viewpoint replaces
    # — MP-tagged, and the author states it is safe to add mid-save, which is
    # what an existing world needs. Its boxes do not spawn in vanilla loot, so
    # loot balance is unchanged.
    { id = "3626823538"; title = "Hoarder's Delight - Box & Carton Bulk Packing [42.22 Stable]"; } # OCsPacking
    # Fill bars on container buttons and magazine load indicators. Client-side
    # UI only: it changes no capacity, contents or saved data.
    { id = "3789660055"; title = "Container Capacity Indicator [B42]"; } # ContainerCapacityIndicator
    # Condition bars on inventory items plus an optional hotbar firearm ammo
    # readout. Client-side UI only and safe to add/remove mid-save. Chosen over
    # Clean HotBar (3461263912), which replaces the hotbar wholesale, is still
    # WIP and would supersede Reorder The Hotbar below.
    { id = "3641048285"; title = "Item Condition Overlay (BUILD 42 STABLE)"; } # ItemCondition_KingEJ
    # Pin exact item instances to the top of any inventory/container pane,
    # ignoring sort filters; pins survive transfers between containers.
    { id = "3773092190"; title = "Inventory Item Pinning"; } # InventoryItemPins
    # Co-op loot pinging. This item ships core + two wheel styles and only one
    # wheel may be enabled, so the Default Wheel is used here and
    # PingItemsFriendsLoLWheel is deliberately left out.
    { id = "3776262249"; title = "Ping Items! Friends! 42.20 MP Official"; } # PingItemsFriends + DefaultWheel
    # Viewpoint-native first-person loot/store/eat/read/reload/sort menus with
    # controller support. Requires ZombieBuddy + Viewpoint (both above) and
    # declares incompatible= ProjectViewpointQOL and
    # ProjectViewpointControllerSupport, neither of which this pack contains.
    { id = "3819316734"; title = "Viewpoint Hands: Loot & Inventory [B42]"; } # DGVViewpointQoL

    # ── Interface / HUD / tooltips ─────────────────────────────────────────
    # Readouts only; none of these changes gameplay values. Minimal Display
    # Bars is the standalone B42.21 build (Mod ID MinimalDisplayBarsB4220), not
    # the original item, which must never be enabled alongside it. More Item
    # Information is the 42.13+ variant; its 42.0 mod.info declares itself
    # incompatible with 42.13.0 and above. SMB AutoHIDEhud is deliberately not
    # added: Minimal Sidebar already auto-hides the inventory sidebar.
    { id = "3775659041"; title = "Minimal Display Bars - Build 42.21 (Standalone)"; } # MinimalDisplayBarsB4220
    { id = "3494474677"; title = "[B42] More Item Information"; } # MoreItemInformation
    # Equipped-weapon inspect (hold reload / ; / right-click) and the extra
    # damaged-object sprites. The latter uses Starlit Library, already loaded
    # for Repairable Windows.
    { id = "2948824747"; title = "Inspect Weapon"; } # RiskyInspectWeapon
    { id = "3413150945"; title = "More Damaged Objects [42MP]"; } # MoreDamagedObjects

    # ── Traits & professions ───────────────────────────────────────────────
    # Expansion here is additive and points-priced, not point-inflating: no
    # free-point mods and no dynamic trait system that defaults to on. Deliberate
    # omissions:
    #   * ETW, the maintained continuation of More Traits, turns dynamic
    #     gain/loss ON by default, and this module cannot pin per-mod sandbox
    #     keys — so it would silently change the trait economy everywhere.
    #   * More Traits itself is documented by Hephas as unbalanced alongside its
    #     own weight perk and Bleeder (doubled descriptions).
    #   * SOTO is still unsupported in Build 42 multiplayer (its MP fork also
    #     conflicts with other trait mods), so neither variant is used.
    # This Is Me: 66 Build 42.20 traits with per-trait sandbox toggles, pairing
    # strong positives with matching negatives. The MP add-on carries the
    # co-op-only traits (Friendly, Mentor, Hero).
    { id = "3806020504"; title = "This Is Me - More Character Traits"; } # thisIsMe-Traits + thisIsMe-TraitsMP
    # Kentucky: 12 vanilla-fitting professions, each with +1 XPBoost and a
    # locked trait; the 9 shared traits cost 2-4 points rather than granting
    # points, so this adds variety without adding starting power.
    { id = "3792437164"; title = "Kentucky Occupations and Traits"; } # KentuckyOccupationsAndTraits
    # Hephas: balanced occupations plus skill-coverage traits, costs kept close
    # to vanilla and meta builds made more expensive (strong professions cost
    # 8-12 points). Use the WithVanillaProfessions variant so this ADDS
    # occupations instead of replacing every vanilla one. HephasGunsmith is
    # deliberately not enabled: the pack already runs Gunsmith (weapongunsmith)
    # with its own weapon-parts system, and this item ships a second parts set.
    { id = "3256482412"; title = "Hephas Occupations and Traits"; } # HephasOccupationsAndTraits_WithVanillaProfessions
    # Level cap 10 -> 15 with its own "mastery" XP for levels 11-15, a server
    # half that sets the level (`Server.lua` uses `setXPToLevel` plus a
    # level-9 reservoir, so a dedicated server stays authoritative), and an API
    # (`BeyondTen.RegisterTrainablePerk`, `RegisterBonusProvider`,
    # `RegisterActionPerk`) for other mods. B42 root is `42/` (versionMin 42.19);
    # the root `media/` tree is the B41 build and does not load on 42.22.
    # Interaction with this pack's own perk mods, none of them a crash:
    #   * Efficiency - its own XP path returns at level 10
    #     (`EfficiencyXP.lua:96`), so it stays at 10.
    #   * Toughness - linear multipliers in `ToughnessSkillMain.lua:28-30` go
    #     negative past 10, where the divide/multiply cancels out: the panic,
    #     pain and discomfort bonuses simply stop.
    #   * Gunsmith - `GSmithAction:getDuration` is `400 - 25 * level`, so a
    #     level-15 repair is 25 ms. Fast, not broken.
    # Do not also enable Knox Network Progression (3821300859, already absent):
    # it caps skills at 5/7/9/10 and the two cannot both be true. Its Viewpoint
    # Skills tab needs our bundled `PZViewpointLevel15` to draw 15 slots; see
    # mods/viewpoint-level15/.
    { id = "3765241705"; title = "Beyond Ten - Level 15 Skills [B41/B42]"; } # BeyondTen
    # Scavenger Skill (3407792640, `ScavengingSkill`) is deliberately absent:
    #   * Its default `Level0BonusLoot`/`Level1BonusLoot` are 100/110 percent, and
    #     `ScavengerSkillMain.lua` turns that into `n = floor(count * 1.0)` for
    #     2-4 item stacks and `floor(count * 2)` for 5+, i.e. a successful roll
    #     doubles or triples the stack *on top of* the 5-30% per-level find
    #     chance. That is loot inflation on a different scale to the pack's
    #     loot-table mods, and it cannot be tuned off without also losing the
    #     skill.
    #   * It is client-authoritative: `container:AddItem`, `container:addItemOnServer`
    #     and `getXp():AddXP` all run from a client inventory callback
    #     (`Events.OnRefreshInventoryWindowContainers`) with no `isClient()`
    #     guard. Two players opening the same container can both roll before the
    #     container's ModData flag syncs.
    #   * It is a B42.0 build (last updated 2025-01-17) using the B41 trait path
    #     (`TraitFactory.addTrait`, `BaseGameCharacterDetails`,
    #     `require('NPCs/MainCreationMethods')`, and a `SyncXp` global that no mod
    #     here defines), while this pack's trait mods use B42's
    #     `CharacterTrait.register`.
    #   * Its sandbox table stops at `Level10FindChance`/`Level10BonusLoot` and
    #     the code indexes those keys by perk level, so Beyond Ten above would
    #     raise Scavenging past 10 and turn every container refresh into a
    #     `Level11FindChance` nil arithmetic error.
    # Re-add it only with those fixed upstream (server-side rolls, sane bonus
    # defaults, a Level15 row).

    { id = "3816442251"; title = "Viewpoint: Living Props"; }
    { id = "3815630947"; title = "Viewpoint Rolling Hills"; }
    { id = "3817555882"; title = "Rolling Hills Physics Addon (Project Viewpoint)"; }
    # JB's Bugs In Lights (3717902500) is deliberately absent: it draws nothing
    # under Viewpoint. Every bug is rendered from one hook,
    #   Events.RenderOpaqueObjectsInWorld.Add(BugManager.renderAll)
    # ("the only event that Render3DItem works with"), and that event is fired
    # by vanilla `FBORenderCell`, which Viewpoint never runs: it patches
    # `IsoCell.render` (Viewpoint.jar: `viewpoint/Patch_IsoCell`) and the jar
    # never references `FBORenderCell`. Viewpoint only triggers
    # `OnDoTileBuilding2` and calls the build cursor's `RenderOpaqueObjectsInWorld`
    # Lua method through `LuaCaller` — which is why ViewpointPlacementFix has to
    # replay that pass by hand and draw its ghost from `OnPostRender`. The mod
    # would load without an error and render nothing, so re-add it only if
    # Viewpoint ever exposes a world-draw event (or the vanilla renderer is used).
    # Atmospherics (Project Viewpoint) (3843942344) is deliberately absent, and
    # for a different reason: it is genuinely Viewpoint-native (require
    # ZombieBuddy + Viewpoint, `versionMin`/`versionMax` 42.22, Java on
    # Viewpoint's own API) and it does ship "Fireflies and lamp insects"
    # ("small insects hover near selected outdoor lights"). But that is one
    # toggle inside a whole atmosphere stack: ~230 classes covering snow cover
    # and deformation, roof snow, icicles, blown snow, mud ruts, black ice,
    # window shards, falling trees, ground mist, tyre dust/spray/skid smoke and
    # soft-body vehicles, plus a server half (window-condition relay, weather
    # policy) and `ImmersiveWeathers.{MudSlips,MudResistance,SnowResistance,
    # Gameplay,BlackIce,SweatDampness}` sandbox options. Its effects are
    # per-client Viewpoint settings (Delete -> Advanced -> Northwake
    # Interactive), so the pack cannot pin "insects only", and its tyre dust,
    # spray and engine smoke duplicate Real Vehicle VFX above. Reconsider only
    # as a deliberate swap that retires RVV + RVV+Viewpoint; the item also
    # carries no Multiplayer tag.
    # Surface Fix (3814398576) is deliberately absent. Its Java mod was built
    # against 42.21, and 42.22 changed `IsoGridSquare.getObjects()` from
    # `PZArrayList` to `List<IsoObject>`; on 42.22 it aborts the client while the
    # world is meshed:
    #   NoSuchMethodError: 'zombie.util.list.PZArrayList zombie.iso.IsoGridSquare.getObjects()'
    #     at vpinteriors.Pz.objects -> vpinteriors.Grime.capture
    # The upstream collection (3812346398) dropped it too. Restore it only when
    # the author publishes a 42.22 build.
    #
    # Door Fix (3812151347) is deliberately absent for a different reason: its
    # Java add-on rewrites Viewpoint's shader sources on read and matches exact
    # lines from Viewpoint before 0.1.7. 0.1.7 replaced `samplerBuffer` reads
    # with an SSBO (`vLight = texelFetch(uDraws, record + LIGHT);` became
    # `vLight = uDraws[record + LIGHT];`) and packs the gbuffer normal through
    # `gNormalPack`, so the add-on throws while the renderer compiles:
    #   IllegalStateException: the renderer could not start: programs that did
    #   not link: model, model shadow, …; the last error: … [ViewpointDoorLighting]
    #   Incompatible model shader; missing: vLight = texelFetch(uDraws, record + LIGHT);
    # That aborts the client at the main menu, before a world loads. The item's
    # newest published build (2026-10-11) predates Viewpoint 0.1.7 (2026-11-16),
    # so there is nothing to pin instead. Restore it only when it ships a
    # Viewpoint 0.1.7-aware build. Doors keep Viewpoint's own lighting; only the
    # add-on's extra correction is lost.
    # Viewpoint-native construction companions. Interface supplies the
    # first-person craft/build/place flow (K), 3D build preview and furniture
    # moving; it deliberately overlaps Neat Building's build window and
    # Furniture Push & Pull, but declares no incompatibility with either.
    # Proper Roofs closes half-roofs so they read correctly in first person and
    # its tiles are ordinary buildable/dismantlable tiles. Workstations Overhaul
    # is cosmetic. All require Viewpoint and load after it below.
    #
    # Physics & Collision (3817135911) is absent for the same 42.21 API reason:
    # on 42.22 it fails the same `getObjects()` call and switches itself off, so
    # it only adds an error to the log. Restore it with Surface Fix once both
    # have a 42.22 build.
    { id = "3812616893"; title = "Viewpoint - Interface"; } # ViewpointUI
    { id = "3818941548"; title = "Viewpoint - Proper Roofs"; }
    { id = "3828755546"; title = "Viewpoint's Workstations Overhaul"; }
    # Viewpoint replaces IsoCell.render, and the vanilla placement/build cursor
    # is driven from inside that render, so the Rotate Building key reaches a
    # cursor that is never advanced. This replays the game's own DoBuilding with
    # Viewpoint's 3D hit (rotate included, plus Shift+Rotate for the reverse
    # facing) and draws the ghost in the 3D scene; validity, materials, the timed
    # action and the final object stay vanilla. Client Lua + Java under
    # ZombieBuddy, and it runs from the Java companion on a server that does not
    # list it. Load after Viewpoint and every model pack, and *before*
    # DGVViewpointQoL: both replace ISInventoryPaneContextMenu.onPlaceItemOnGround
    # and DGV re-captures the top wrapper on every OnGameStart, so this order is
    # what keeps the two from calling each other (see the `mods` list). Published
    # 2026-10-26, before Viewpoint 0.1.7, and it drives the same cursors
    # ViewpointUI's own Build/Cursor modes drive.
    { id = "3816521966"; title = "Viewpoint Placement Fix"; } # ViewpointPlacementFix
    { id = "3806955469"; title = "True Cargo - Project Full HD"; }
    { id = "3781616141"; title = "[B42.20+] Vehicle Aim Roof Fix"; }
    { id = "3785695033"; title = "[B42.20+] Vehicle Enter/Exit Fix"; }
    { id = "3783874874"; title = "[B42.20+] Vehicle Weapon Clipping Fix"; }
    { id = "3740300378"; title = "KI5 Mini-fixes"; }
    { id = "3501302358"; title = "Vehicle Seat UI (KI5)"; }
    { id = "3436499337"; title = "Vehicle Military Zones"; }
    { id = "2625625421"; title = "Containers!"; }
    { id = "3330403100"; title = "Trailers!"; }
    { id = "3670064951"; title = "Campers!"; }
    { id = "2932547723"; title = "'93 Lincoln Town Car + Limo"; }
    { id = "3088951320"; title = "'93 Ford Taurus"; }
    { id = "3001592312"; title = "'93 Ford Mustang"; }
    { id = "3073430075"; title = "'93 Ford F-Series"; }
    { id = "2969343830"; title = "'93 Ford CF8000 Elgin Street Sweeper"; }
    { id = "3152529790"; title = "'93 Chevrolet Suburban / Silverado"; }
    { id = "2846036306"; title = "'92 NISSAN Skyline GT-R (R32)"; }
    { id = "3287727378"; title = "'92 Jeep YJ Wrangler"; }
    { id = "2962175696"; title = "'92 Ford Crown Victoria"; }
    { id = "2642541073"; title = "'92 AM General M998 + M101A3 Cargo trailer"; }
    { id = "2409333430"; title = "'91 RANGE ROVER Classic"; }
    { id = "3504401781"; title = "'91 Nissan 240SX"; }
    { id = "3770890864"; title = "'91 Lexus LS400"; }
    { id = "3008795514"; title = "'91 Geo Metro"; }
    { id = "3539691958"; title = "'91 Ford Ranger"; }
    { id = "3366300557"; title = "'91 Ford LTD Crown Victoria / Country Squire"; }
    { id = "2942793445"; title = "'90 Pierce Arrow Pumper and Ladder Trucks"; }
    { id = "2952802178"; title = "'90 Ford F350 Ambulance"; }
    { id = "3110913021"; title = "'90 BMW 3 Series (E30)"; }
    { id = "3292659291"; title = "'89 Volvo 200 Series"; }
    { id = "3570973322"; title = "'89 LAND ROVER Defender"; }
    { id = "2932549988"; title = "'89 Isuzu Trooper"; }
    { id = "2886833398"; title = "'89 Ford Bronco"; }
    { id = "3034636011"; title = "'89 Dodge Caravan"; }
    { id = "3435796523"; title = "'88 Toyota Hilux"; }
    { id = "2886832936"; title = "'88 Chevrolet S10"; }
    { id = "3052360250"; title = "'87 Toyota MR2"; }
    { id = "3779315249"; title = "'87 Toyota Corolla AE92"; }
    { id = "3110911330"; title = "'87 Ford B700/F700 Trucks"; }
    { id = "3196180339"; title = "'87 Chevrolet Suburban"; }
    { id = "3226885926"; title = "'87 Buick Regal"; }
    { id = "2566953935"; title = "'86 Oshkosh P19A + Military Trailers"; }
    { id = "2870394916"; title = "'86 Ford Econoline E-150 + Pop Culture vans"; }
    { id = "3428008364"; title = "'86 Chevrolet CUCVs + M101A2 Trailer"; }
    { id = "3413706334"; title = "'85 Pontiac Parisienne"; }
    { id = "3418253716"; title = "'85 Oldsmobile Delta 88"; }
    { id = "3614034284"; title = "'85 Chevrolet Step-Van"; }
    { id = "3413704851"; title = "'85 Chevrolet Caprice / Impala"; }
    { id = "3418252689"; title = "'85 Buick LeSabre"; }
    { id = "3601417745"; title = "'84 Oldsmobile 98 Regency"; }
    { id = "2805630347"; title = "'84 Mercedes Benz W460"; }
    { id = "3409287192"; title = "'84 Jeep XJ Cherokee"; }
    { id = "3684254299"; title = "'84 Chevrolet Corvette"; }
    { id = "3592777775"; title = "'84 Cadillac DeVille"; }
    { id = "3596903773"; title = "'84 Buick Electra"; }
    { id = "3379334330"; title = "'82 Porsche 911"; }
    { id = "3320947974"; title = "'82 Pontiac Firebird"; }
    { id = "2618213077"; title = "'82 Oshkosh M911 + Military Semi-Trailers"; }
    { id = "2886832257"; title = "'82 Jeep J10"; }
    { id = "3253385114"; title = "'81 DeLorean DMC-12"; }
    { id = "3703948448"; title = "'79 Chevrolet Camaro"; }
    { id = "3726526329"; title = "'78 Lamborghini Countach"; }
    { id = "2799152995"; title = "'78 AM General M35 Series Trucks"; }
    { id = "3346905070"; title = "'77 Pontiac Firebird"; }
    { id = "3730833846"; title = "'76 Chrysler New Yorker"; }
    { id = "3161951724"; title = "'76 Chevrolet K Series"; }
    { id = "3213391371"; title = "'75 Pontiac Grand Prix"; }
    { id = "3743371090"; title = "'73 NISSAN Skyline GT-R"; }
    { id = "3490370700"; title = "'73 Ford Falcon"; }
    { id = "3642935062"; title = "'70 Plymouth Road Runner"; }
    { id = "2913633066"; title = "'70 Plymouth Barracuda"; }
    { id = "3670063857"; title = "'70 Ford Escort"; }
    { id = "2873290424"; title = "'70 Dodge Challenger"; }
    { id = "3766571591"; title = "'70 Chevrolet Chevelle / El Camino"; }
    { id = "2937786633"; title = "'69 Mini Mk2"; }
    { id = "3756938756"; title = "'69 Ford Mustang"; }
    { id = "3631989559"; title = "'69 Dodge Charger"; }
    { id = "2991201484"; title = "'69 Chevrolet Camaro"; }
    { id = "3258343790"; title = "'68 Pontiac Firebird"; }
    { id = "3026723485"; title = "'67 Shelby GT500 + Eleanor"; }
    { id = "2478247379"; title = "'67 Cadillac Gage Commando"; }
    { id = "3447272250"; title = "'66 Pontiac LeMans / GTO"; }
    { id = "3566868353"; title = "'65 Pontiac Banshee"; }
    { id = "3041122351"; title = "'63 Volkswagen Type 2 Van"; }
    { id = "3005903549"; title = "'63 Volkswagen 1300 Beetle"; }
    { id = "3787530735"; title = "'62 Daimler Ferret"; }
    { id = "2772575623"; title = "'59 Cadillac Miller-Meteor + ECTO-1"; }
    { id = "2900580391"; title = "'49 Dodge Power Wagon Crew Cab"; }
    # Knox Network Progression (3821300859) is deliberately absent: it caps 21
    # occupation skills at 5/7/9/10 from the character's starting bonus and
    # lifts the cap only with one-use manuals or a mentor's training. Restore
    # this entry and `KnoxNetworkProgression` in `mods` to bring the profession
    # caps back.
    # Shared UI framework required by the two Minidoracat mods below; the mod
    # page says to add both `Mods=MinidoracatUIFor42` and
    # `WorkshopItems=3789836701` on a server.
    { id = "3789836701"; title = "[B42] UI Library by Minidoracat"; }
    { id = "3813972279"; title = "[B42] Vehicle Manager by Minidoracat"; }
    { id = "3820158257"; title = "[B41/B42] Minimal Car Dashboard (Auto-Hide)"; }
    { id = "3814684002"; title = "[B42] Knox Pass by Minidoracat"; }

    # ── Additional vehicle content / Viewpoint vehicle bridges ──────────────
    # Filibuster adds 53 cars + 6 trailers. Its MP door/window animation sync
    # lives in the separate VASinked mod; the same Workshop item also ships an
    # optional title-screen mod, which a server does not need. More Car
    # Variants needs YAPZLib + SpecLoot and must load after the KI5 cars; the
    # Golf Cart needs damnlib. Vanilla Vehicles Replacer (KI5) is deliberately
    # absent: More Car Features says to drop vehicle replacers and use its own
    # spawn-zone settings instead.
    { id = "3683878228"; title = "[B42.19] Filibuster Rhymes' Certified Used Cars"; } # B42FRUsedCarsAnimAlpha
    { id = "3685499657"; title = "[B42.15] Vehicle Animations Sinked (Synced)"; } # Filibuster MP sync
    { id = "3812718124"; title = "[V2] More Car Variants (KI5)"; } # YAPZLib + SpecLoot
    { id = "3330401526"; title = "'85 Club Car Golf Cart"; } # damnlib
    # RVVFX is the effect framework; RVV+Viewpoint is its Viewpoint bridge.
    { id = "3788393574"; title = "Real Vehicle VFX"; }
    { id = "3814635273"; title = "RVV+Viewpoint (WIP)"; }
    # Visible Vehicle Coupling (MP) plus its Viewpoint rendering addon.
    { id = "3807182783"; title = "Visible Vehicle Coupling"; }
    { id = "3824354252"; title = "Visible Vehicle Coupling - Viewpoint Addon"; }
    # Viewpoint-specific vehicle fixes/addons (all require Viewpoint+ZombieBuddy).
    { id = "3817413313"; title = "Project Viewpoint - Immersive Driving"; }
    { id = "3815019204"; title = "Project Viewpoint - KI5 Vehicle Parts Fix"; }
    { id = "3828075703"; title = "Viewpoint - Vehicle Interior Fix (KI5 & Vanilla)"; }
    # Decay pairs with Immersive Cars: Parts Picked already in the pack.
    { id = "3495105059"; title = "Immersive Cars: Decay"; }
    # Vehicle QoL/fixes.
    { id = "3350173580"; title = "Essential Car Notifications"; }
    { id = "3805307651"; title = "Let Me Drive! - Anti-Stutter Car Controls"; }
    { id = "3007922923"; title = "Proper Vehicle Injuries for MP [B41 & B42]"; }
    { id = "3690308807"; title = "Vehicle Ground Guard [B42 SP + MP]"; }

    # ── Large / heavy vehicles ──────────────────────────────────────────────
    # W900 ships two mods: the truck (rSemiTruck) and an Oshkosh M911
    # compatibility patch (rSemiTruckhM911); enable both. W900 and LIAZ need
    # tsarslib. Trucksmith is the required framework for the RKC HEMTTs.
    { id = "3409472393"; title = "W900 Semi-Truck [B42]"; } # rSemiTruck + Oshkosh patch
    { id = "3611100835"; title = "LIAZ 300"; }
    { id = "3773998539"; title = "RVs, Heavy Duty & Trailers [B42.20–42.21]"; }
    { id = "3433311021"; title = "Road Builder"; } # Volvo FE6 dump truck + gravel roads
    { id = "3812497744"; title = "[RKC]TRUCKSMITH Vehicle"; } # framework; no vehicles itself
    { id = "3814563423"; title = "[RKC]HEMTT M977 Cargo Truck"; }
    { id = "3819092132"; title = "[RKC]HEMTT M984 Wrecker (Tow Truck)"; }
    { id = "3816356507"; title = "[RKC]HEMTT M978 Tanker Truck"; }

    # ── Clothing care / wetness ────────────────────────────────────────────
    # Wesch's adds "Wring Out All Wet Clothing" and re-equips in singleplayer.
    # The MP fix replaces that action by load order so on a server it wrings
    # every wet garment in place and never unequips - unequipping zeroes the
    # server-authoritative wetness and drops the rest of the queue, which is
    # the "one item comes off and nothing else happens" report. The MP fix
    # must load after the original; Advanced Fabrics still loads last among
    # clothing mods.
    { id = "3408740647"; title = "Wesch's Better Wringing 42.20"; } # w_betterwringing
    { id = "3785172581"; title = "[MP FIX] Wesch's Better Wringing"; } # w_betterwringing_mpfix

    # ── Automation (chores, salvage, training) ─────────────────────────────
    # Auto All is one client-side mod (Mod ID AutoAll) that only queues
    # vanilla actions: no extra XP, no recipes, no item redefinitions. It
    # replaces two entries that did the same job alone:
    #   DWTB Auto Reader (3779355903) - Auto Read is the same vanilla
    #     ISReadABook sweep (level-appropriate skill books, magazines that
    #     still teach something, fetched from containers, each book returned)
    #     and Auto VHS is added on top.
    #   Dismantle All Electronics (3776658529) - Auto Dismantle queues the
    #     same four vanilla recipes (DismantleElectronics,
    #     DismantleMiscElectronics, DismantleElectronicsDevice,
    #     DismantlePowerBar).
    # Three overlaps are handled in `defaultSandbox`/`sandboxNamespaces`
    # below rather than by dropping the mod:
    #   * Auto Rip is forced OFF - it only uses RipClothing/
    #     RipDenimClothing/RipSheets, so RipAllClothing's accessory rip
    #     (underwear, gloves, socks, shoes, hats, burlap) and its per-rip XP
    #     would be lost. Rip All keeps the niche.
    #   * Auto Farming is forced OFF - Area Tasks already owns batch
    #     sow/water/harvest, the reason Batch Farming was never added.
    #   * Wesch's wrings in place without unequipping (the MP fix); Auto
    #     All's wring is unequip-based and is a menu entry inside the Clean
    #     module, so it cannot be disabled on its own. Clean still earns its
    #     place for the wash, which nothing else in the pack does.
    # Modules are also client-togglable in Mod Options. Its entries are vanilla
    # inventory/world context menus, so the Viewpoint first-person caveat
    # applies: in first person either enable Viewpoint Interface -> "Use the
    # game's inventory windows" or use the isometric view (same as the rest of
    # this pack's inventory mods).
    { id = "3777237134"; title = "[B42.20] Auto All - Cook, Medicine, Read, Clean, Rip, Tailoring, Mechanics, Exercise, Reload, Open & Dismantle"; } # AutoAll

    # ── Eating convenience ─────────────────────────────────────────────────
    # Eat Stack Button adds one "Eat Stack" line to a food stack's context
    # menu and queues the vanilla eat action once per item. It ships a client
    # and a server half: the client sends `EatStack.FinishEat`, and the server
    # re-checks each item (still in that player's inventory, `Food`, not
    # `isCantEat`, moodle FOOD_EATEN below 3) before calling `player:Eat`, so
    # consumption stays server-authoritative at the vanilla pace. One context
    # line only; no sandbox options, no require=/loadModAfter=.
    # Deliberately not stacked with Eat All Stack (3692272647): that adds the
    # same line plus "Drink All (Stack)", and two handlers would each queue the
    # same stack. This build is kept because it carries the Workshop
    # `Multiplayer` tag and has the server half Eat All Stack lacks.
    { id = "3657973935"; title = "[42] Eat Stack Button"; } # UnclearEatStackButton

    # ── Sewing / tailoring progression ──────────────────────────────────────
    # All Build 42 and multiplayer-safe (Workshop `Multiplayer` tag, or verified
    # from the download: items/recipes/shared Lua only). Dependencies first:
    #   TooltipLib                      -> My Tailor Is Rich
    #   ChuckleberryFinnAlertSystem     -> errorMagnifier -> Interactive Tailoring
    #   InteractiveTailoring            -> Interactive Tailoring MP Fix
    # Advanced Fabrics must load last among clothing mods.
    { id = "3694097672"; title = "Tooltiplib - Tooltip Framework for Modders"; }
    # STUB: Interactive Tailoring/errorMagnifier require a since-removed mod by
    # this ID; this blank item fills the dependency (450 subscribers, no content).
    { id = "3496670149"; title = "Mod Update and Alert System [STUB]"; }
    { id = "2896041179"; title = "errorMagnifier"; }
    { id = "3522680786"; title = "Interactive Tailoring"; }
    { id = "3816028300"; title = "Interactive Tailoring MP Fix"; }
    { id = "3803921146"; title = "Wildwrought: Tailoring Practice"; }
    { id = "3822541989"; title = "Practice - Tailoring - Gunny Sack"; }
    { id = "3684942821"; title = "[WYD] VHS Skill Tapes: Tailoring"; }
    { id = "3792833867"; title = "Tailoring XP for Salvaging"; }
    { id = "2879667197"; title = "PZ More Tailoring"; }
    { id = "3675200093"; title = "PZ More Tailoring 2"; }
    { id = "3794487959"; title = "StitchnSalvage"; }
    { id = "3786896656"; title = "Combine Leather / Sew Leather"; }
    { id = "3803789558"; title = "Knit Bandage"; }
    { id = "3789037653"; title = "Tailor's Cut - Cut Clothing Holes Anywhere"; }
    { id = "3416525606"; title = "Recut"; }
    { id = "2142622992"; title = "Repair Any Clothes"; }
    # Rip All Clothing Plus XP replaces Tear All Clothes MP (3798812018,
    # removed): it queues the vanilla Rip Clothing / Rip Denim Clothing
    # recipes, so consumption and output stay server-authoritative, and its
    # Rip All / per-material submenu also cover the vanilla accessories those
    # recipes skip (underwear, gloves, bandanas, scarves, hockey shorts, burlap
    # gear, several shoe/hat models). Two caveats: it has no mapping for
    # modded clothing (Tear All did, via ClothingRecipesDefinitions), and its
    # flat 2.5 Tailoring XP per rip stacks with TailoringXP, which already
    # awards XP for the same recipes. No require=/incompatible=.
    { id = "3793908682"; title = "Rip All Clothing Plus Custom Tailoring XP"; } # RipAllClothing
    { id = "3810122988"; title = "My Tailor Is Rich - Clothing & Shoe Sizes"; }
    { id = "3822249892"; title = "Master Sewing Kit"; }
    { id = "3696197915"; title = "Suture Needles are for Sewing"; }
    { id = "3794060081"; title = "Real Zomboid Batch Tailoring"; }
    { id = "3810346562"; title = "Clothing Damage Alerts (Torn Threads)"; }
    { id = "3787179508"; title = "Advanced Fabrics - Layered Protection"; } # load last

    # ── Mechanics / vehicle repair progression ──────────────────────────────
    # Better Auto Mechanics replaces the old Auto Mechanics (3387539308),
    # removed because it has no MP support. VRO must load after vehicle mods; its
    # whole-vehicle salvage lives in a second mod in the same Workshop item.
    # Vanilla Vehicle Parts ships one addon per vehicle pack: only the DAMN
    # Library and Autotsar Motorclub addons apply here (both packs are below).
    # Apocalypse Car Engineer adds B42-native vehicle frame and vanilla-part
    # crafting, covering body/mechanical parts that Craft Engine Parts does not.
    { id = "3635856965"; title = "Better Auto Mechanics [B42.20.4+ MP+SP]"; }
    { id = "2744114761"; title = "Craft Engine Parts"; }
    { id = "3795571681"; title = "Vanilla Vehicle Parts"; }
    { id = "3631390083"; title = "Apocalypse Car Engineer Workshop - Build Cars on your own [42.20]"; }
    { id = "2757712197"; title = "Vehicle Repair Overhaul"; }
    { id = "3744391882"; title = "Consistent Vehicle Repairs"; }
    { id = "3543612325"; title = "Restore Engine Quality [B42]"; }
    # Functional Car Lift removes the Jack requirement near a lift and can turn
    # the vanilla tiles into movable ones. `FunctionalCarLift.ConvertVanilla` is
    # pinned in `defaultSandbox` below: it converts each vanilla
    # `location_business_machinery_01_*` lift tile into the mod's movable
    # `car_lift_01_*` tile from `Events.LoadGridsquare`, so a car shop in an
    # already-explored chunk is converted the next time that chunk loads. No
    # world wipe and no new loot: the mod only rewrites tiles on load.
    { id = "3464551542"; title = "Functional Car Lift"; } # FunctionalCarLift
    { id = "3793163745"; title = "Area Tasks - Select an area for vanilla tasks [B42]"; }
    { id = "3801094884"; title = "Area Tasks: Auto Mechanics"; }
    { id = "3677886085"; title = "Mechanics Eye"; }
    { id = "3827271522"; title = "GarageWorks [B42]"; }
    { id = "3800858172"; title = "Vehicle Armor Crafting [B42]"; }
    { id = "3729609290"; title = "Engine Upgrade Kit & Extra Fluid Tank[SP/MP][42.21+]"; }
    { id = "2945424264"; title = "Immersive Cars: Parts Picked"; }

    # ── Salvage / recycling ────────────────────────────────────────────────
    # Build 42 + multiplayer. Teardown and Recycling of Waste are a paired
    # loop: Teardown breaks junk down to scrap, Recycling of Waste smelts it
    # back up. Both are static recipes (no client-side item creation, no item
    # redefinitions). Improvised Glass recycles shards into panes/windows.
    { id = "3792605253"; title = "Teardown - Junk Into Materials"; }
    { id = "3470205514"; title = "[B42]Recycling of waste"; }
    { id = "3787169788"; title = "Improvised Glass & Windows (B42 Stable)"; }
    # Teardown stops at small junk, so wallets and the clothing B42 dropped
    # from RipClothing (socks, underwear, shoes, hats, hide gear, burlap
    # satchels) had no salvage path at all. This adds exactly those static
    # recipes: leather/denim/burlap/cloth strips back out of them. No Lua, no
    # item redefinitions, so it is MP-safe next to Teardown/WasteConversion.
    { id = "3276044985"; title = "Reduce Reuse Recycle"; } # ReduceReuseRecycle

    # Structural salvage / cleanup. Dismantle All Buildables is deliberately
    # omitted: it adds the same Dismantle option to workstations/structures
    # that Kentucky Workstation Salvage already covers.
    { id = "3783972702"; title = "Kentucky Workstation Salvage"; }
    { id = "3793407081"; title = "Remove Debris (Tree Stumps & Boulders) / Delete Trash Tiles"; }
    { id = "3779330500"; title = "VRO Salvage Condition Lock"; }

    # ── Metalworking / powered workstations ────────────────────────────────
    # Nothing else in this pack owns the station niche: Machinery adds three
    # table saws, a drill press, bench grinder, lathe, hydraulic press, bandsaw
    # and bulk propane storage, each with serviceable parts, power/fuel and its
    # own window. MP-tagged, with both client and server Lua; it defines its own
    # `entity` scripts and overwrites no vanilla file. Constructed through the
    # vanilla Building Menu via a CraftRecipe component, so Knox Buildworks is
    # not needed (it is deliberately excluded above and Machinery's own
    # `media/KnoxBuildworks/` definitions stay inert without it). Neat Building
    # only replaces the window and still exposes the original Build menu, but
    # confirm the new entities are listed in its catalogue. These stations ship
    # no Viewpoint 3D models — Workstations Overhaul is decorative and does not
    # cover them, so expect flat sprites in first person.
    { id = "3780027195"; title = "[B42] Machinery"; } # Machinery
    # Add-on, not a dependency of the base mod: `loadModAfter=Machinery` only,
    # with no `require=`, so it is enabled solely alongside Machinery above.
    # It fully replaces ISTableSawMachineWindow methods (buildOperationRequirements,
    # refreshControlsInner) against the current Machinery build, so treat every
    # Machinery update as a possible recipe-UI break. It also moves forging onto
    # the lathe/press without charcoal or blacksmith tools.
    { id = "3807360837"; title = "More Machinery Recipes"; } # Rebbart_MachineryMoreRecipes

    # ── Construction / carpentry ───────────────────────────────────────────
    # Neat Building replaces the vanilla Build UI and adds railings/extra
    # buildables; NeatUI Framework (Beekeeping section) must load before it.
    # More Builds is a native-B42 content pack of vanilla-style buildables and
    # is safe to add/remove mid-save. Starlit Library and TchernoLib are
    # dependency-only libraries for Repairable Windows and Fix Inside Player
    # Building. Barricades Rebuilt requires the Community Tile Pack (Map tile
    # packs section), so the whole block loads after it. Deliberately not
    # stacked: Knox Buildworks (second build framework, needs ElyonLib),
    # Hammertime (author says it conflicts with other construction mods),
    # Better Building Plus (blueprint WIP on RC's Structures Framework) and
    # Build Anything (bypasses recipe/skill gates). Neat Crafting is the sister
    # mod to Neat Building (same NeatUI framework) and replaces the vanilla
    # Crafting window; its XP addon requires it. The [K] wall pair repairs and
    # reports health on what you built, distinct from the door/window repair
    # mods below.
    { id = "3536052310"; title = "Neat Building [B42]"; } # Neat_Building only, not modular variants
    { id = "3502080466"; title = "Neat Crafting [B42]"; } # Neat_Crafting
    { id = "3540503606"; title = "Neat Crafting & Neat Building – XP & Mod Display"; } # both addons
    { id = "515555911"; title = "More Builds"; }
    { id = "3378285185"; title = "Starlit Library"; }
    { id = "3378304610"; title = "[42MP] Repairable Windows"; }
    { id = "3389605231"; title = "TchernoLib"; }
    { id = "3202305691"; title = "Fix Inside Player Building"; }
    { id = "3810876724"; title = "Remove & Install Doors [B42.21] - Single & Double Doors"; }
    { id = "3798211972"; title = "Can Repair Doors"; }
    { id = "3006882690"; title = "[B41&B42] Repair Wall"; } # KAMER_RepairWall
    { id = "3002666175"; title = "[B41&B42] Show Wall Health"; } # KAMER_WallHealth
    { id = "3781002132"; title = "Craftable Tall Wooden Fences"; }
    { id = "3796645371"; title = "Functional Storm Shutters"; }
    { id = "3795855624"; title = "Barricades Rebuilt 2.3b"; }
    { id = "3781319724"; title = "[B42.21+ MP] - Furniture Push & Pull"; }
    { id = "3780276812"; title = "Large Craftable Containers"; }
    { id = "3721980333"; title = "Basement Builder"; }
    { id = "3724301960"; title = "Building Queue"; }

    # ── Lockpicking / entry / locks ────────────────────────────────────────
    # Locksmith is the single all-in-one lock mod: padlocks and combination
    # locks on gates/garages/storage furniture, window latches, lockpicking
    # (screwdriver + paperclip, Nimble roll), crowbar forcing, bolt cutting,
    # lock repair, key cutting and re-pinning, and car door/ignition keying.
    # It is server-authoritative, MP-tagged, overwrites no vanilla files, and
    # defines no profession/trait/skill — which is exactly why it is chosen
    # over the popular alternatives, all of which redefine `base:burglar`
    # and/or add a Lockpicking skill/perk and would fight This Is Me,
    # Kentucky Occupations and Hephas:
    #   Neat Lockpicking (3783535220)        -> character_profession_definition base:burglar + Lockpicking skill
    #   The Best Lockpicking (3440867775)    -> Lockpicking skill + Lockpicker perk (also WIP)
    #   Better Lockpicking Continued (3768298886) -> traits + burglar prof, no MP tag
    #   Awesome Lockpicking (3758561559)     -> professions.txt + traits.txt
    #   Simple Lockpicking (2991923398)      -> client-only Lua, last updated Dec 2025 (pre-42.20)
    # Crowbar & Screwdriver Entry (3770164353) is clean too, but it duplicates
    # this mod's crowbar/pick/bolt-cut paths and is deliberately not stacked.
    { id = "3797292945"; title = "Locksmith - Padlocks, Lockpicking, & Re-pinning [B42]"; } # Locksmith

    # ── Fire behaviour / realism ───────────────────────────────────────────
    # Fire Spread Control is a server-side governor: it refuses a configurable
    # share of spread-created fires and caps a blaze's radius and simultaneous
    # burning squares, so one molotov cannot roll across the map. It never
    # suppresses the initial ignition, campfires, ovens or burning corpses.
    # Sensible Fire Spread marks streets, gravel, dirt/sand, sidewalks/stone and
    # some playground rubber unflamable, so fire cannot cross a road into the
    # next block. Both are Build 42, declare no require=/incompatible=, and are
    # MP-verified (Fire Spread Control's logic is host-side; clients only need
    # it installed for the connection mod check). Deliberately NOT stacking
    # Realistic Fire Mechanics (3794202741) on top: it reimplements the same
    # material-firebreak rules and intercepts the same OnNewFire spread path,
    # and it is still a 0.7.0 test build. Better Corpse Burning's
    # corpse-to-corpse spread is independent of both.
    { id = "3775892334"; title = "Fire Spread Control"; } # FireSpreadControl
    { id = "3780363089"; title = "Sensible Fire Spread"; } # SensibleFireSpread

    # ── Corpse handling / usage ────────────────────────────────────────────
    # Build 42 + multiplayer. Zombie Butchery is a server-authoritative
    # butchering path; Better Corpse Burning does its fire work server-side;
    # Corpse Dumper removes bodies via bins. The two fixes cover MP corpse
    # loot (requires ZombieBuddy) and the Viewpoint 3D corpse-menu NPE.
    { id = "3787607014"; title = "Zombie Butchery [B42]"; }
    { id = "3790089095"; title = "Better Corpse Burning"; }
    { id = "3684602722"; title = "Corpse Dumper"; }
    { id = "3812132807"; title = "[B42] MP Vanilla Zombie Corpse Fix"; }
    # The stable root only: the item also ships `StarvingZombiesWIP`, and the
    # two declare each other incompatible. MP-tagged, with the smell pass on an
    # O(1) rotating index per the mod's own comment, and MP guards on every path.
    # Its defaults delete half a corpse's items as it is eaten
    # (`ItemDestroyChance = 50`) and let zombies smell players from 50 tiles; the
    # first competes with the butchery economy above and the second with DEZ, so
    # both are the levers to pin if the pack's balance should be kept.
    { id = "3396867685"; title = "Starving Zombies [B42]"; } # StarvingZombies only, not StarvingZombiesWIP
    { id = "3818966539"; title = "Viewpoint 42.21 Corpse Menu Fix"; }

    # Additional, non-overlapping corpse mechanics: chipper/compost, vehicle
    # towing, medical autopsy, dragging XP, floor gather/delete hotkey,
    # door opening while dragging, player-corpse persistence, server-side
    # zombie-corpse cap, sickness recovery and indoor stink propagation.
    { id = "3795893288"; title = "Mulch - Corpse Disposal & Compost"; }
    { id = "3782664078"; title = "Corpse Towing"; }
    { id = "3791146188"; title = "Corpse Autopsy"; }
    { id = "3404074048"; title = "[B42] Exercise With Corpses"; }
    { id = "3414546041"; title = "[B42/41] Gather Floor Items & Corpse"; }
    { id = "3784955576"; title = "Open Doors While Dragging Corpses"; }
    { id = "3658915668"; title = "Persistent Player Corpses"; }
    { id = "3823949980"; title = "Zombie Corpse Limiter [B42 MP]"; }
    { id = "3687841589"; title = "Adjustable Corpse Sickness"; }
    { id = "3825280124"; title = "True Corpse Stink"; }

    # ── Medical / first aid ────────────────────────────────────────────────
    # The pack previously had no treatment QOL at all (only Knit Bandage and
    # the infection rebalance). These are all Build 42 + multiplayer and
    # declare no require/incompatible. Deliberately omitted: First Aid
    # Overhaul (3746021655) — its two variants are mutually incompatible and
    # it re-tunes the same wound/medicine layer as Proper Infected Wounds, so
    # it needs a deliberate balance decision rather than a default add.
    { id = "3818514049"; title = "Show Healing Progress"; } # PZShowHealingProgress
    { id = "3774553126"; title = "Extended Burn Treatment [B42 - SP/MP]"; } # ExtendedBurnTreatment
    { id = "3632795534"; title = "zRe Bandaged Status Info [b42.13+]"; } # zReBandagedStatusInfo
    # Replace Dirty Bandages (3782220648) is deliberately absent. Its replace
    # action added the old bandage back inside perform(), which only runs on the
    # client, so the item existed locally but not on the server; using that copy
    # later made the server throw inside vanilla ISApplyBandage:complete
    # ("attempted index: getBandagePower of non-table: null", 2026-11-21). The
    # bundled PZBandageGuard ships the same menu entry with the old bandage
    # returned server-side. See mods/bandage-guard/README.md.

    # ── Farming / agriculture ──────────────────────────────────────────────
    # Build 42 + multiplayer, verified from each mod.info. One rebalance mod
    # (Vanilla Agriculture Fix) rather than stacking Fair Farming / Faster
    # Growth Stages. Area Tasks already handles batch sow/water/harvest, so
    # Batch Farming is deliberately omitted. Natural + Primitive Irrigation
    # are a designed pair; crop-adding mods load before the UI mods that read
    # the crop registry.
    { id = "3751370563"; title = "Vanilla Agriculture Fix"; }
    { id = "3781608503"; title = "Forever Harvestable Crops"; }
    { id = "3636824030"; title = "Force Crop Remover [B42.13.1 Fix]"; }
    { id = "3733988329"; title = "Dirt Floor Farming Fix [B42]"; }
    { id = "3782193333"; title = "Transplant Crop[42.21]"; }
    # Forestry loop: collect seeds from chopped trees, plant saplings, and grow
    # them through visible stages. No dependencies; patches ChopTree only.
    { id = "3792162621"; title = "Normal Tree Planting B42"; }
    { id = "3779625821"; title = "Fruit Farming (B42)"; }
    { id = "3787740198"; title = "BADLANDS Mycology"; }
    { id = "3763835105"; title = "Natural Irrigation"; }
    { id = "3771245646"; title = "Primitive Irrigation"; }
    { id = "3807333290"; title = "BADLANDS Greenhouse"; }
    { id = "3826228411"; title = "Fuel From Farming"; }
    { id = "3790724106"; title = "[GUI] Immersive Seed Packets [B42.20.4] [SP/MP]"; }
    { id = "3786149487"; title = "M Farming Helper B42"; }
    { id = "3470852353"; title = "[B42/41] Improved Farming Info Window"; }

    # ── Foraging / wild food ───────────────────────────────────────────────
    # All Build 42 + multiplayer. The tooltip is client-only UI; Wild Fruits
    # adds five forage definitions; Ethnobotany is a static recipe mod (scripts
    # only) that gives vanilla herbs and wild plants more uses. BADLANDS
    # Mycology already owns the mushroom niche, so no second mycology mod.
    { id = "3507997225"; title = "Foraging Tooltip Extended [B42]"; }
    # Same author as the tooltip above, MP-tagged and tested on 42.20.2 MP.
    # Vanilla dropped forage-icon discard in 42.13; this restores the 42.12
    # implementation on a mouse binding. Client-only UI, and the discard itself
    # is written back through zone data so it syncs instead of ghosting an icon.
    { id = "3593442524"; title = "Quick Forage Icon Discard [B42]"; } # Ivmakk_QuickForageIconDiscard
    { id = "2618566294"; title = "Wild Fruits"; }
    { id = "3753259986"; title = "Ethnobotany Vanilla [B42]"; }

    # ── Bushcraft / primitive survival ─────────────────────────────────────
    # Zero-to-hero wilderness stack. Wilderness Progression adds the missing
    # early recipes plus world-gen flint and surface-iron deposits; its
    # Expanded companion adds crude doors, lighting and transport; Digging Pit
    # turns endurance into dirt, stone and worms. The Wildwrought mods cover
    # individual primitive skills. Wildwrought: Leatherworking is deliberately
    # omitted: TFC Combine Leather in the tailoring section already combines
    # small -> medium -> large leather. Break Big Rocks is also omitted because
    # Wilderness Progression and Wildwrought: Prospecting already own boulder
    # and deposit mining. Camping QoL is from the same author as the Better
    # Fishing entry below and only adds context-menu place/pack for tents and
    # sleeping bags, so it sits with the wilderness gear rather than as a
    # separate system.
    { id = "3688039727"; title = "Wilderness Progression"; }
    { id = "3795706900"; title = "Wilderness Progression Expanded"; }
    { id = "3799487545"; title = "Digging Pit"; }
    { id = "3803599059"; title = "Wildwrought: Prospecting"; }
    { id = "3802459802"; title = "Wildwrought: Knapping Practice"; }
    { id = "3803016263"; title = "Wildwrought: Masonry Practice"; }
    { id = "3803612981"; title = "Wildwrought: Primitive Research"; }
    { id = "3803471145"; title = "Wildwrought: Flint Firestarter"; }
    { id = "3802041812"; title = "Wildwrought: Twig Bed"; }
    { id = "3801977205"; title = "Wildwrought: Work Log"; }
    { id = "3804094839"; title = "Wildwrought: Loose Clay"; }
    { id = "3803438416"; title = "Wildwrought: Washed Sand"; }
    { id = "3738162759"; title = "TwisTonFire - Camping QoL"; } # twistcamping
    # Root Cellar is back (with the other three Artel-swap retirees) until the
    # world is migrated: its `Base.PZCellar`/`PZPrimitiveCellar` scripts and
    # `pzcellar_01` tile definitions are recorded in the existing world's script
    # registry, so a client cannot load that world once the providing mod is
    # gone. See the Artel note below.
    { id = "3799755212"; title = "Root Cellar [B42]"; }

    # ── Livestock / animal husbandry ───────────────────────────────────────
    # Build 42 + multiplayer. Feed That Animal ships an SP mod and an
    # incompatible MP replacement: only FeedThatAnimalMP is enabled. Animal
    # Barns likewise ships a safe-uninstall companion that is incompatible
    # with the main mod: only AnimalBarns is enabled. Animal Fix loads before
    # the animal-content mods it stabilises.
    { id = "3786854702"; title = "Animal Fix - Livestock Stability [B42]"; }
    { id = "3487450124"; title = "Feed That Animal!"; }
    { id = "3582024827"; title = "Better Animal Care"; }
    { id = "3568280195"; title = "Milk Them All [B42]"; }
    { id = "3807514980"; title = "[B42] Animal Barns"; }
    { id = "3787460693"; title = "Better Ranch Spawns"; }
    { id = "3808507911"; title = "Smart Animal Waste [B42+]"; }
    { id = "3640001799"; title = "Animal Collectors"; }
    { id = "3798147284"; title = "Herd Control - Quiet Animals & Better Trailers"; }

    # ── Wildlife / hunting / trapping ──────────────────────────────────────
    # Animal Sync Fix is the server+client repair for animals vanishing from
    # hutches and traps in B42 MP. Hunting Tracks Fix is server-side only and
    # re-tunes B42's track odds in memory (no vanilla file overrides).
    # Trapping split: Vanilla Trapping Fix handles recipes/XP; Better Trapping
    # is EURY's UI/placement helper (same author as Better Animal Care). They
    # touch different layers and declare no incompatibility with each other.
    { id = "3678382823"; title = "Animal Sync Fix (B42)"; }
    { id = "3790356977"; title = "Hunting Tracks [Fix]"; }
    { id = "3742961627"; title = "Vanilla Trapping Fix"; }
    { id = "3649582861"; title = "Better Trapping"; }

    # ── Beekeeping ─────────────────────────────────────────────────────────
    # Beekeeping belongs to Artel Manufactory's `Artel.BeekeepingEnabled`
    # branch (hives, queens, smoker, honey, wax, bee disease), added with the
    # content overhaul below. ShelterHold: Beehive (3596827035) is RE-ADDED
    # alongside it for as long as the existing world is in use: its
    # `Hold_Beehive` tile definitions and hive scripts are baked into that
    # world's script registry, and a client aborts with
    # "Missing dictionary script on client" when the mod is absent. Two hive
    # systems do mean two craft-menu sets; drop this entry once the world is
    # replaced.
    # NeatUI Framework stays: Neat Building, Neat Crafting and Project Cook
    # hard-require it.
    { id = "3508537032"; title = "NeatUI Framework [B42]"; }
    { id = "3596827035"; title = "ShelterHold: Beehive"; }

    # ── Fishing ────────────────────────────────────────────────────────────
    # Better Fishing leaves vanilla balance untouched unless its sandbox
    # settings are changed; it adds the fishing status UI and reload-bait.
    # FishingActionMPFix is the server-authoritative MP repair and requires
    # ZombieBuddy (already first in this pack).
    # Fishing Overhaul BR adds 100+ modelled species and taxidermy and is
    # explicitly compatible with Vanilla Fishing Fix, which rebuilds
    # casting/bait/equipment balance; Better Fishing stays UI-only, so all
    # three coexist. Spear Fishing restores the primitive wooden-spear catch.
    # The Wildwrought pair renders fish guts into oil and lets undersized
    # catches be released.
    { id = "3570485296"; title = "TwisTonFire - Better Fishing"; }
    { id = "3776009088"; title = "[B42] MP Vanilla Fishing Complete Fix"; }
    { id = "3780987954"; title = "Vanilla Fishing Fix"; }
    { id = "3784235810"; title = "Fishing Overhaul BR [B42]"; }
    { id = "3735882606"; title = "Spear Fishing [B42]"; }
    { id = "3793432995"; title = "Fish Guts Bait"; }
    { id = "3806118126"; title = "Wildwrought: Fish Oil"; }
    { id = "3800719316"; title = "Wildwrought: Release Fish"; }

    # ── Cooking ────────────────────────────────────────────────────────────
    # Project Cook is the dedicated cooking interface and base/evolved-recipe
    # overhaul; it requires NeatUI Framework (the framework entry above) and is
    # loaded after it. OG Cooking Expanded and Realistic Recipes are additive
    # recipe packs for the vanilla gaps Project Cook leaves alone.
    # Preservation is Artel Manufactory's now (canning with seamers and a
    # pasteuriser, drying racks, an electric dryer, a sublimator, and the cellar
    # below), so these three preservation mods stand down only when the world
    # does. They are RE-ADDED for the current save: their jar/cellar scripts are
    # in the world's script registry and a client cannot load the world without
    # the providing mod (it fails with
    # "Missing dictionary script on client: Base.PZPrimitiveCellar").
    #   Immersive Preservation (3560836822) - 8 `IPJarring*` items and jarring
    #     recipes for evolved dishes; Artel's canning covers the same loop with
    #     its own art and a machine tier.
    #   Wildwrought: Preserved Food (3813109633) - raw-produce jars plus
    #     drying/salting; Artel's drying rack and dryer own that.
    #   Root Cellar [B42] (3799755212) - off-grid finished-food storage; Artel
    #     ships a cellar station (PMK_81) and cold bags. Listed in the bushcraft
    #     section above.
    # None of the three is referenced by another pack mod (no `require=`, no
    # `IPJarring*` recipe outside its own mod), so nothing else loses an input.
    # How Long To Cook declares incompatible with timeToCook and Inventory
    # Tetris, neither of which is in this pack. Stove shutoff joins the
    # fire-behaviour stack above.
    { id = "3490188370"; title = "Project Cook [B42]"; } # Project_Cook + Pixel Icon Pack
    { id = "3727395976"; title = "[B42] OG Cooking Expanded"; }
    { id = "3795521454"; title = "Realistic Recipes"; }
    { id = "3560836822"; title = "[B42] Immersive Preservation: Canning and Jarring (of evolved recipes)"; }
    { id = "3813109633"; title = "Wildwrought: Preserved Food"; }
    { id = "3804253117"; title = "Wildwrought: Cast Iron Cookware"; }
    { id = "3809670050"; title = "Cook Directly on Stoves & Campfires"; }
    { id = "3803402281"; title = "How Long To Cook (Cook Thaw & Burn Timers)"; }
    { id = "3526968739"; title = "[B42/41] Automatic Stove Shutoff"; }

    # ── Content overhaul: Artel Manufactory ────────────────────────────────
    # One large content mod replacing the pack's previous owners of five
    # niches, because it re-implements them itself: brewery, canning (sealers +
    # pasteuriser), rations/MRE, sports nutrition, beekeeping, dairy, drying and
    # freeze-drying, camping gear, home automation, chemistry, steam generation,
    # trading post and "quantum" storage. 798 items, all in its own `Artel`
    # module (one `Base` moveable, no redefinitions) and 803 recipes with no
    # name collision against the rest of this pack.
    # Verified before adding: no `require=`/`incompatible=`/`loadModAfter=`, no
    # vanilla file overrides (every script/Lua file is `PMK_*`), vanilla classes
    # are wrapped rather than replaced (`ISMoveableSpriteProps`, `ISReadABook`,
    # `ISLightActions`, `ISBuildIsoEntity`), item creation is server-authoritative
    # through its own `PMK` command channel, sandbox options are all `Artel.*`
    # (35 of them, one per content group), and its Viewpoint integration is a
    # real model pack (`Viewpoint.ModelPacks.register`, the same call Viewpoint
    # Workstations 3D / PSR / Proper Roofs use) that is inert without Viewpoint.
    # No Java, so the 42.22 `IsoGridSquare.getObjects()` regression does not
    # apply; it is a 42.21 build, Lua only.
    # Its `Artel.*PackEnabled` switches gate WORLD SPAWN, not content: a disabled
    # group stops its loot, books and (for steam) the station menu, but the items
    # and recipes still exist. That is why the five overlaps were resolved by
    # removing the other owner rather than by toggling Artel off. The one
    # exception kept apart is power generation: the pack's LG/EPR/BADLANDS/PSR
    # stack stays the only grid owner, so `Artel.SteamPackEnabled` is pinned off
    # in `defaultSandbox` below.
    { id = "3794133594"; title = "Artel Manufactory [SP/MP + Viewpoint support]"; } # ArtelManufactory

    # ── Reading / sleep / time control ─────────────────────────────────────
    # Read While Walking is the single-purpose B42.15 update and is preferred
    # over Reading Reworked (3780124271), which is broader and still 0.3.x.
    # True Sleep is the lighter of the two MP sleep mods: it keeps vanilla
    # group sleep as the default and only adds an opt-in solo nap, so it needs
    # no sandbox table like Sleep with Friends (2686624983).
    { id = "3786647452"; title = "Read While Walking - Updated (B41 + B42)"; } # SimpleReadWhileWalkingUpdated
    { id = "3781533687"; title = "True Sleep - Better Multiplayer Sleep"; } # TrueSleep
    # The maintained B42 rewrite of Fast Forward (MP): pause plus three speeds,
    # agreed by every player or forced by an admin, cancelled by movement or a
    # nearby zombie. Ships server + client Lua and only sets GameTime's
    # multiplier (no global pause/speed overrides), so Viewpoint's sky/render
    # loop keeps working. Its speed panel sits under the clock at the top
    # right, where the vanilla minimap is: turn off "Show the minimap" in
    # Viewpoint Interface if they overlap. Do NOT also add the original
    # FastForward (2968318536, unmaintained); this mod disables itself if that
    # one is active.
    { id = "3738738086"; title = "MP Fast Forward"; } # MPFastForward

    # ── Skill books / progression across death ─────────────────────────────
    # Skill Journal writes a survivor's reading state into a crafted journal and
    # lets the next character read it back. It is here for its sandbox split,
    # pinned in `defaultSandbox` below: `RecoveryPercentage = 0` refuses the
    # skill-XP payout, while `RecoverSkillBookProgress` hands back the skill
    # books and the XP multiplier they were worth, so a death costs the levels
    # and not five re-reads of the same book ladder. The mod re-derives the
    # boost from the restored page count the same way ISReadABook does
    # (`SkillJournal.skillBookMultiplier`, matching maxMultiplier1..5), and when
    # the engine has already dropped a multiplier the reader levelled out of, the
    # recorded page count still carries it.
    # Chosen over every other journal, because each of them bundles book state
    # with XP and cannot be pinned to the reading half alone:
    #   Skill Recovery Journal (2503622437) - recovery % and a one-time-use
    #     toggle, but no option for books without skills; needs errorMagnifier
    #     (already loaded for Interactive Tailoring) and declares Burd's
    #     Survival Journals, Jeeve's Journals and its own Roy patch incompatible.
    #   Liquid's Survival Journals (3741565717) - records "read progress and XP
    #     multipliers", but pays skill XP in the same read; author states B42.20
    #     only, unverified on 42.22.
    #   LG Skill Journal (3779162647) - book bonus restored inside the same
    #     notebook that pays XP totals, so the two cannot be separated.
    #   Burd's Survival Journals (3639628777) - Full Recovery is the default and
    #     balance is opt-in via diminishing returns; 23 MB of extra systems.
    # One owner for reading: do not also enable any of the four above.
    { id = "3776641628"; title = "Skill Journal"; } # SkillJournal

    # ── New skills ─────────────────────────────────────────────────────────
    # Both perks use the standard B42 path (`media/perks.txt` plus
    # `media/registries.lua`), the same files Project Parkour and Horse Mod
    # already load here, and neither declares require= or loadModAfter=.
    # Efficiency ships three mod roots: `efficiencySkillMod2` is the B42 build,
    # while the original and the Legacy root define the same Efficiency perk and
    # traits, so enabling more than one duplicates them. Its page lists B42
    # multiplayer as untested; the XP path is client command -> server with a
    # server-side cap, and the action-speed hook is client-side. It also adds a
    # profession and two traits, namespaced `effskill:*` so they cannot collide
    # with This Is Me / Kentucky / Hephas.
    { id = "3374408921"; title = "Efficiency Skill Mod 2"; } # efficiencySkillMod2 only, not the legacy/original roots
    # Toughness is the gradual alternative to Become Desensitized: panic, pain
    # and discomfort fall as the perk levels from zombie kills. MP-tagged, and
    # XP is guarded by `isLocalPlayer`, so a dedicated server never double
    # grants. It rewrites those three stats from a cached baseline on every
    # player update, so no second mod may touch panic/pain/discomfort.
    { id = "3545533939"; title = "[B41/B42] Toughness Skill"; } # ToughnessSkill

    # ── Plumbing / water supply ────────────────────────────────────────────
    # Carthon's Water Pipes is the maintained network here, with its Viewpoint
    # add-on in the same Workshop item. Slayer's original Water Pipes
    # (3546314080) and LG Extended Plumbing are alternative plumbing systems,
    # deliberately not mixed in. NoCollision must load after the core; Take A
    # Bath And Shower ships its required DepthMap fix first. Both Take A Bath
    # And Shower and Immersive Water Shutoff are explicitly tested against
    # Water Pipes by the core mod author.
    { id = "3739595559"; title = "[B42] Water Pipes & Plumbing [VIEWPOINT COMPATIBLE]"; } # waterpipes + waterpipesviewpoint
    # Upstream quirk: NoCollision's mod.info declares `require=Waterpipes`
    # (capital P) while the library's id is `waterpipes`. PZ ids are
    # case-sensitive on Linux, so `pz-pack-doctor` reports this. Kept because
    # the mod has no replacement; verify it actually loads if plumbing matters.
    { id = "3781520357"; title = "WaterPipes No Collision"; } # WaterPipesNoCollision
    { id = "3592172476"; title = "[B42:SP/MP] Take A Bath And Shower"; } # ships DepthMap fix
    { id = "3599665197"; title = "Immersive Water Shutoff [B42MP]"; }
    { id = "3793515249"; title = "Metal Trough Plumbing"; }

    # ── Power / electricity ────────────────────────────────────────────────
    # One coherent stack: LG wires whole buildings and shares generator load;
    # Plysken Solar Revolution and BADLANDS Power are explicitly compatible
    # with it, and BADLANDS is also tested alongside Plysken. Exhaustive Power
    # Rework restores the native grid and is the mod Immersive Blackouts lists
    # as compatible; its ZombieBuddy add-on uses the ZombieBuddy already first
    # in this pack. Deliberately excluded: Generator Powered Buildings (LG says
    # run one or the other), the EPR Community/B42/Slapstick forks (hard
    # incompatible), and all Immersive Solar Arrays variants (PSR marks them
    # incompatible).
    { id = "3779562002"; title = "LG Extended Electricity"; } # ships LGExtendedElectricity + LGRealisticPowerUsage
    { id = "3725311427"; title = "Plysken Solar Revolution"; }
    { id = "3804093735"; title = "BADLANDS Power"; }
    { id = "3786970737"; title = "Exhaustive Power Rework [EPR Fork]"; } # ships ZombieBuddy add-on
    { id = "3793465866"; title = "Plysken Battery Charger"; }

    # Optional QoL/vehicle additions to the same power stack. Genset is a
    # vanilla-style generator on a trailer; Better Generator Info extends the
    # vanilla generator window (drop it first if an LG/BADLANDS custom menu
    # ever conflicts); Generator Hose overlaps LG's built-in fuel lines;
    # Battery Drain Multiplier is a sandbox balance knob.
    { id = "3803022693"; title = "Genset - Towable Generator"; }
    { id = "3576056135"; title = "Better Generator Info"; }
    { id = "3718216106"; title = "[42.20.4]Battery Drain Multiplier"; }
    { id = "3790123686"; title = "Generator Hose"; }

    # ── Gunsmithing / ammunition crafting ──────────────────────────────────
    # Gunsmith replaces the firearm repair system with weapon parts, assembly
    # and a Gunsmith skill; the same Workshop item ships a VFE add-on.
    # Vanilla Ammo Crafting also ships a VFE patch. Both add-ons require
    # VFExpansion1, which is already loaded early in this pack.
    { id = "3105394500"; title = "Gunsmith [B42 + MP]"; }
    { id = "2917021415"; title = "Vanilla Ammo Crafting"; }

    # ── Weapon progression / training ──────────────────────────────────────
    # Additive progression layers, not new gun/ammo/repair systems: Signature
    # Weapons grows a weapon through kills (with server-side sync Lua);
    # Practice Reloading trains Reloading through vanilla timed actions;
    # Training Target Shooting trains Aiming on mannequins. Deliberately not
    # adding Load It! (second ammo press), Hags/Monkey's/Universal Gun Repair
    # (second gun-repair system), Simple Silencers (second suppressor system)
    # or Madax/MFS/Gunworks (second firearm overhaul).
    { id = "3740745510"; title = "Signature Weapons"; }
    { id = "3784654830"; title = "[B42.x SP/MP] Practice Reloading"; }
    { id = "3767881622"; title = "Training Target Shooting"; }

    # Attachments UI only replaces the attachment menus; it adds no attachment
    # items, so it complements VFE's optics/bipods/slings instead of competing.
    { id = "3816324722"; title = "Attachments UI [B42]"; }

    # ── Difficulty / threat escalation ──────────────────────────────────────
    # Pressure that scales with days survived, map clearing, base activity and
    # upkeep, rather than a fixed day-one difficulty multiplier.
    { id = "3676814360"; title = "DEZ - Dynamic Evolution Z"; }
    { id = "3786750418"; title = "The Horde Is Coming"; }
    { id = "3612823857"; title = "[B42] Maintenance Driven Repair Count"; }
    { id = "3687219173"; title = "Ranged Weapon Maintenance"; }
    { id = "3778403732"; title = "Immersive Looting B42: Search & Reveal"; }
    { id = "3410729454"; title = "Proper Infected Wounds [B42.20+MP]"; }

    # ── Map QOL / multiplayer cartography ──────────────────────────────────
    # These target the WORLD map, not the corner minimap: this world runs the
    # Apocalypse preset, which ships AllowMiniMap=false while AllowWorldMap
    # stays true, so a minimap mod would be inert unless the sandbox Map table
    # is overridden. Nothing here is a map or tile pack.
    { id = "2710167561"; title = "Map Legend UI [B42/41]"; } # MapLegendUI
    { id = "3248403661"; title = "Map Coordinates Location Cursor Tooltip [B41/B42]"; } # mapcursorcord
    { id = "3790912405"; title = "Auto Center Map"; } # MapCenter
    # 53 extra symbols plus a size slider stacked on top of the vanilla picker.
    # Preferred over Map Symbol Size Slider, whose own page documents breakage
    # in very large packs ("all symbols disappeared"); this pack is 400+ mods.
    { id = "3815686260"; title = "Map Symbols+ [42.21]"; } # MapSymbolsPlus
    # Server-authoritative teammate blips with names, distance and faction
    # filters. Independent rewrite; must not be combined with the original
    # Players On Map (not in this pack) and installs on server and clients.
    { id = "3792135936"; title = "Players On Map Redux [B42]"; } # PlayersOnMapRedux
    # Auto-shares placed symbols and freehand drawings through PZ's native
    # sharing system; sandbox modes Everyone/Faction/Safehouse/Off, pen and
    # eraser gates, drawing caps. Adds no parallel sharing backend.
    { id = "3676995511"; title = "Share Map Notes [B42][MP]"; } # PZShareMapNotes
    # Shows Project A-Life NPCs and squads by stance on the world map. Needs
    # ProjectALifeNPCs (already in this pack) 1.4+ and game 42.21+.
    { id = "3809068618"; title = "A-Life NPCs on Map [B42]"; } # ALifeNpcMap

    # ── Map tile packs (dependencies of the maps below) ─────────────────────
    { id = "3628736763"; title = "Community Tile Pack"; }
    { id = "2879745353"; title = "Melos Tiles for Miles Tilepack"; }
    { id = "2837923608"; title = "PertsPartyTiles"; }
    { id = "2852704777"; title = "Simon MDs Tiles [B41/B42]"; }
    { id = "3520263838"; title = "Extranoise's Newburbs Tiles (Official Continuation)"; }
    { id = "3694705423"; title = "Oujinjin's Tile Pack B42 Overhaul"; }
    { id = "3666137359"; title = "Rocco's Tiles"; }
    { id = "3736154771"; title = "LiuDing_Tiles"; }
    # The original item (2844685624) was removed from the Workshop. This is the
    # B42-only repack under the same Mod ID: its `common/media` tree is
    # byte-identical to the original's, so the tile definitions and texturepack
    # Chinatown is built against are unchanged; only the legacy B41 `media/`
    # tree is gone. A fresh install cannot fetch the removed item, and a new
    # player cannot subscribe to it, which is why the id has to move.
    { id = "3827402516"; title = "TryHonesty's Tiles B42 (Redux)"; }
    { id = "3346506593"; title = "Erika's tiles"; }

    # ── Viewpoint map rendering / furniture fixes ──────────────────────────
    { id = "3813929757"; title = "Project Viewpoint: KK's General Mod Map Fix"; }
    { id = "3816419379"; title = "Project Viewpoint Map Mod Furniture - Sprite Edition"; }

    # ── Maps ───────────────────────────────────────────────────────────────
    { id = "3821291943"; title = "Jasperville [B42]"; }
    { id = "3821293600"; title = "Leavenburg [B42]"; }
    { id = "3821294884"; title = "Leavenburg Riverside Bridge [B42]"; }
    { id = "3659676359"; title = "AnruisiTown (Military Bastion)"; }
    { id = "3522517059"; title = "Safeharbor Garrison"; }
    { id = "3703704021"; title = "Chinatown B42 version"; }
    { id = "3703704638"; title = "Chinatown Expansion B42 version"; }
    { id = "3747339147"; title = "New Ellroy and Shadyside B42"; }
    { id = "3576150391"; title = "Cathaya Valley 2.0 B42 version"; }
    { id = "3449473111"; title = "[42+] [MP] Frogtown by TwinCrows"; }
    { id = "3666566299"; title = "[B42 SP/MP] BLACKSTONE - Yellowstone Survival Map"; }
    { id = "3666180085"; title = "[B42 SP/MP] Dawn Town"; }
    { id = "3496507146"; title = "[B42&MP] Fort Preston"; }
    { id = "2840889213"; title = "[B42] Chestown"; }
    { id = "3815335110"; title = "[B42] The Walking Dead - Prison"; }
    { id = "3482962418"; title = "Asakusa lake town"; }
    { id = "3580819781"; title = "Atlanta"; }
    { id = "3736155379"; title = "Begonia Town"; }
    { id = "3820667986"; title = "Blackwood (乌木镇) [B42]"; }
    { id = "3591833551"; title = "Brandenburg Beach Houses - B42.13+"; }
    { id = "3612413803"; title = "Bunker 12 [B42]"; }
    { id = "3762184916"; title = "Bunker 42"; }
    { id = "3428165477"; title = "Bunker: Last Minute Prepper (B42)"; }
    { id = "3480990544"; title = "Constown (B42)"; }
    { id = "3390753141"; title = "Daisy County B42 version"; }
    { id = "3802881424"; title = "Deer Valley Fishing Lodge 2"; }
    { id = "3476333350"; title = "EchoCreek MilitaryBase"; }
    { id = "3821285494"; title = "Ekron Castle [B42]"; }
    { id = "3673620977"; title = "Forgotten Farm Bunker (B42)"; }
    { id = "3490580478"; title = "Fort Benning B42"; }
    { id = "3747595202"; title = "Greenport, KY (B42)"; }
    { id = "3728357493"; title = "Haven Fall [B42]"; }
    { id = "3738484989"; title = "Hershel's Farm from TWDG"; }
    { id = "3545473388"; title = "Iris Eyot [B42]"; }
    { id = "3045726312"; title = "LV International Airport [B41/B42]"; }
    { id = "3644794945"; title = "Maplewood [B42]"; }
    { id = "2815966702"; title = "Rabbit Hash, KY [B42+ Update]"; }
    { id = "3388468313"; title = "RaccoonCityB42"; }
    { id = "3484263516"; title = "Raven Creek B42"; }
    { id = "3707695684"; title = "Rosewood Prison Upgrade (B42)"; }
    { id = "3756111134"; title = "Rosewood VHS & Gun Stores [B42.19]"; }
    { id = "3704429976"; title = "Towhead-Island-FOB (B42+)"; }
    { id = "3636964628"; title = "Uncle Red's Bunker B42"; }
    { id = "3673222028"; title = "West Point Military Tugboat B42"; }
    { id = "3691773420"; title = "WILDSTEEL - FORT SPIFFO"; }
    { id = "3479667649"; title = "Willowbrook Bastion!"; }
    { id = "3823399562"; title = "小音庄园 XiaoYinEstate"; }
    { id = "3495993590"; title = "榛果庄园 Hazelnut Manor"; }
    { id = "3839932016"; title = "PZ Pack Web - viewpoint"; } # PZPackWebViewpoint
  ];

  mods = [
    "ZombieBuddy"
    "Viewpoint"
    # Libraries used by the vehicle/parts mods below; `amclub` and `SpecLoot`
    # declare require=/loadModAfter= on them, so they must come first.
    "YAPZLib"
    "tsarslib"
    "PZVoxelStudioViewpoint"
    "ViewpointBloodFX"
    "ViewpointBloodFXAddon"
    "ProjectALifeNPCs"
    "Horse"
    "BicycleMod"
    "SkateboardMod"
    "amclub"
    "AviationCore"
    "UH-1BHelicopter"
    # ViewpointHeli is gone with Workshop 3812896812 (removed from the Workshop);
    # see the workshopMods note above. Nothing requires it.
    "VFExpansion1"
    "VFExpansion2"          # STALKER add-on (requires VFExpansion1)
    "VFExpansion3"          # Post '93 add-on (requires VFExpansion1)
    "ImprovisedSilencers"
    "ImprovisedSilencersVFEPatch"
    "HorsePatch3d"
    "OldPoint"
    "ViewpointTrueBallistics"
    "ViewpointArsenal"      # replaces ProjectViewpointADS; load after VTB + VFE
    "ViewpointAdvancedThrowables"
    "ViewpointTrueWeathers"
    "ViewpointTrueWeathersGameplay"
    "SMB_steps"
    "BuildYourOwnKayak"
    "VanillaOutfitsExpanded"
    "VanillaGearExpanded"
    "DetailedFootwear"
    "damnlib"
    "damnlibGlass"
    "RET_LethalStealth"
    "SpecLoot"
    "REORDER_THE_HOTBAR"
    "RebalancedPropMoving"
    "RainCleansBlood"
    "Parkour"
    "WayMoreCars"
    "LGTapeXP"
    "stanks_suicide"
    "ImmersiveBlackouts"
    "FH"
    # Item 3682936016 ships two mutually incompatible variants. This pack has
    # no TETRIS (the `tofcm` framework), so the standalone B42 build is the one
    # to enable; EQUIPMENT_UI is the override that exists to satisfy TETRIS's
    # dependency and declares `incompatible=EQUIPMENT_UI_B42`.
    "EQUIPMENT_UI_B42"
    "dustinguished_bolt_cutters"
    "BetterSortCC"
    "alicesWeaponSling"
    "alicesWeaponSlingRadialMenu"
    "MinimalSidebar"
    "DetailedDescriptionsForOccupationsAndTraits"

    # ── Inventory & loot management ────────────────────────────────────────
    # Client-side inventory UI; all of it loads before ImmersiveLootingB42
    # (last, in the difficulty section) which has explicit support for
    # ProximityInventory's "proxInv" container type. DGVViewpointQoL is in the
    # Viewpoint 3D group further down, not here: its placement takeover must
    # load *after* ViewpointPlacementFix (see the comment there).
    "ProximityInventory"
    "manageContainers"
    # Bulk packing (Hoarder's Delight). No require=/loadModAfter=; it only adds
    # items and craftRecipes and re-registers the vanilla `PlaceInBox`,
    # `UnpackBox6` and `UnpackBox12` recipes on OnInitWorld to accept its boxes
    # alongside the vanilla ones, so it sits with the other container tooling.
    "OCsPacking"
    "ContainerCapacityIndicator"
    "ItemCondition_KingEJ"
    "InventoryItemPins"
    "PingItemsFriends"              # core; the wheel below requires it
    "PingItemsFriendsDefaultWheel"  # only one wheel may be enabled

    # ── Interface / HUD / tooltips ─────────────────────────────────────────
    # Read-only UI. MinimalDisplayBarsB4220 is the standalone B42.21 build and
    # must not be paired with the original Minimal Display Bars. More Item
    # Information is the 42.13+ variant. Inspect Weapon adds an equipped-weapon
    # panel; More Damaged Objects only adds sprites and credits Starlit Library
    # (loaded later, and it declares no require). All four are client-side.
    "MinimalDisplayBarsB4220"
    "MoreItemInformation"
    "RiskyInspectWeapon"
    "MoreDamagedObjects"

    # ── Traits & professions ───────────────────────────────────────────────
    # Build 42 registers modded traits in one pass: a broken trait mod drops
    # every trait mod after it, on whichever side broke. Keep this group
    # together and in this order. This Is Me first (main, then its MP add-on),
    # Kentucky next, Hephas last because it also rewrites profession
    # definitions. None of the three depends on another.
    "thisIsMe-Traits"
    "thisIsMe-TraitsMP"        # require=thisIsMe-Traits
    "KentuckyOccupationsAndTraits"
    "HephasOccupationsAndTraits_WithVanillaProfessions"

    "CVI"
    "ViewpointLivingProps"
    "ViewpointRollingHills"
    "RollingHillsPhysics"
    # ViewpointSurface and ViewpointPhysicsProps are deliberately omitted: both
    # Java mods were built against 42.21 and call
    # `IsoGridSquare.getObjects()` as it returned `PZArrayList` then. 42.22
    # returns `List<IsoObject>`, so Surface Fix crashes the client during
    # meshing and Physics & Collision switches itself off. Add them back only
    # with a 42.22 build.
    # ViewpointDoor (Door Fix) is omitted as well: its shader patches match
    # Viewpoint before 0.1.7, whose model shader has since moved to an SSBO
    # (see the Workshop list above). It fails renderer start, not meshing.
    "ViewpointProperRoofs"
    "ViewpointUI"
    "ViewpointWorkstations3D"
    # Placement Fix replays the vanilla build cursor (rotation included) and
    # must come after Viewpoint and the model packs above; it is the fix for the
    # build cursor never being driven while Viewpoint draws the world.
    "ViewpointPlacementFix"
    # DGVViewpointQoL also takes ISInventoryPaneContextMenu.onPlaceItemOnGround
    # over, and re-installs its wrapper on every OnGameStart. That pass captures
    # whatever is on top at the time (`P.before`) unless it is already its own
    # wrapper, so it has to be the *last* of the two: loaded before Placement
    # Fix the chain stays Placement Fix -> DGV -> vanilla, while loaded after it
    # DGV's older wrapper reads the re-pointed `P.before`, which is Placement
    # Fix, which calls the older wrapper back. Every Place click then recursed
    # ~1000 deep and overflowed the Lua stack (ViewpointPlacementFix.lua:1038
    # alternating through DGVQ_Place.lua:828, reported by DGVQ's `pcall` as
    # "placing: Stack overflow"). DGVViewpointQoL requires ZombieBuddy +
    # Viewpoint only, both at the top of this list.
    "DGVViewpointQoL"
    "PFHDTrueCargo"
    "CarRoofFix"
    "CarEnterExitFix"
    "CarWeaponFix"
    "KI5minifixes"
    "VSUIKI5"
    "VMZNEW"
    "isoContainers"
    "KI5trailers"
    "KI5campers"
    "93townCar"
    "93fordTaurus"
    "93mustangSSP"
    "93fordF350"
    "93fordElgin"
    "93chevySuburban"
    "93chevySuburbanExpanded"
    "92nissanGTR"
    "92jeepYJ"
    "92jeepYJJP18"
    "92fordCVPI"
    "92amgeneralM998"
    "91range"
    "91nissan240sx"
    "91lexusLS400"
    "91geoMetro"
    "91fordRanger"
    "91fordLTD"
    "90pierceArrow"
    "90fordF350ambulance"
    "90bmwE30"
    "89volvo200"
    "89defender"
    "89trooper"
    "89fordBronco"
    "89dodgeCaravan"
    "88toyotaHilux"
    "88chevyS10"
    "87toyotaMR2"
    "87toyotaCorolla"
    "87fordB700"
    "87chevySuburban"
    "87buickRegal"
    "86oshkoshP19A"
    "86fordE150"
    "86fordE150dnd"
    "86fordE150mm"
    "86fordE150pd"
    "86fordE150expanded"
    "86chevyCUCV"
    "85pontiacParisienne"
    "85oldsmobileDelta88"
    "85chevyStepVan"
    "85chevyStepVanexpanded"
    "85chevyCaprice"
    "85buickLeSabre"
    "84oldsmobile98"
    "84merc"
    "84jeepXJ"
    "84corvette"
    "84cadillacDeVille"
    "84buickElectra"
    "82porsche911"
    "82firebird"
    "82firebirdKITT"
    "82oshkoshM911"
    "82jeepJ10"
    "82jeepJ10t"
    "81deloreanDMC12"
    "81deloreanDMC12BTTF"
    "79camaro"
    "78lamboCountach"
    "78amgeneralM35A2"
    "78amgeneralM35A2extra"
    "78amgeneralM49A2C"
    "78amgeneralM50A3"
    "78amgeneralM62"
    "77firebird"
    "76chryslerNewYorker"
    "76chevyKseries"
    "76chevyKseriesExpanded"
    "75grandPrix"
    "73nissanGTR"
    "73fordFalcon"
    "73fordFalconPS"
    "70roadRunner"
    "70barracuda"
    "70fordEscort"
    "70dodge"
    "70chevelle"
    "69mini"
    "69mini_ItalianJob"
    "69mini_MrBean"
    "69mini_PitbullSpecial"
    "69fordMustang"
    "69fordMustangExtra"
    "69charger"
    "69camaro"
    "68firebird"
    "67gt500"
    "67commando"
    "66pontiacLeMans"
    "65banshee"
    "63Type2Van"
    "63beetle"
    "62daimlerFerret"
    "59meteor"
    "ECTO1"
    "49powerWagon"
    # KnoxNetworkProgression is deliberately omitted with its Workshop entry
    # above: the pack does not ship profession skill caps.
    "MinidoracatUIFor42" # required by the two Minidoracat mods below
    "MinidoracatVehicleManagerFor42"
    "AutoHideCarDash"
    "MinidoracatKnoxPassFor42"

    # ── Additional vehicle content ─────────────────────────────────────────
    # Filibuster before VASinked (its MP animation sync). More Car Variants
    # needs YAPZLib + SpecLoot and must load after the KI5 cars above; the
    # Golf Cart needs damnlib. Vanilla Vehicles Replacer (KI5) is deliberately
    # absent: More Car Features says to drop vehicle replacers and use its own
    # spawn-zone settings instead.
    "B42FRUsedCarsAnimAlpha"
    # Filibuster's FR_VisualTruckBedFiller can return nil, and Build 42's
    # Lua/Java bridge intermittently throws inside BaseVehicle.canAccessContainer
    # (ReturnValues.put). Either one hides an open-bed trailer/truck container
    # and stops Area Tasks jobs, so the seam is guarded. Loads after Filibuster;
    # see mods/fr-trunk-access/.
    "PZFRTrunkAccess"
    "VASinked"
    "MCVKI5NEW"
    "85clubMan"

    # ── Large / heavy vehicles ─────────────────────────────────────────────
    # W900 ships its own Oshkosh M911 compatibility patch: enable both mods
    # from that item. W900 and LIAZ require tsarslib (above). Trucksmith is
    # the framework the RKC HEMTTs require; enable it before them. RVs, Heavy
    # Duty & Trailers has no dependencies and includes Viewpoint support.
    # Deliberately excluded: the WIP Ford Transcontinental, the BETA Double
    # Decker Bus, Project RV Interior (mid-save/load-order warnings), and the
    # Wingsmith aircraft (separate flight framework from Aviation Core).
    "rSemiTruck"
    "rSemiTruckhM911"        # W900 <-> Oshkosh M911 patch
    "LIAZ 300"
    "RVs_HeavyDuty_Trailers"
    "DumpTruckGravelMod"
    "Trucksmith"
    "HEMTTM977Cargo"
    "HEMTTM984Wrecker"
    "HEMTTM978Tanker"

    # ── Vehicle visuals / Viewpoint bridges ────────────────────────────────
    # RVVFX -> RVV+Viewpoint; VVC -> its Viewpoint addon. ImmersiveDriving and
    # the two Viewpoint vehicle fixes require Viewpoint + ZombieBuddy (first).
    "RVVFX"
    "RVV+Viewpoint"
    "VisibleVehicleCouplingB42"
    "VVCViewpoint"
    "ImmersiveDriving"
    "ProjectViewpointKI5VehiclePartsFix"
    "ViewpointVehicleInteriorFix"

    # ── Clothing care / wetness ────────────────────────────────────────────
    # w_betterwringing_mpfix shares the original's file path and replaces its
    # action by load order, so it must come after w_betterwringing.
    "w_betterwringing"
    "w_betterwringing_mpfix"

    # ── Automation (chores, salvage, training) ─────────────────────────────
    # One mod id; no require=/loadModAfter=, so position is free. Rip and
    # farming are forced off here via SandboxVars.AutoAll (see defaultSandbox).
    "AutoAll"

    # ── Eating convenience ─────────────────────────────────────────────────
    # Client + server halves of one mod; no require=/loadModAfter=.
    "UnclearEatStackButton"

    # ── Sewing / tailoring progression ──────────────────────────────────────
    # Load order: dependencies before dependents; AdvancedFabricsMP last.
    "TooltipLib"
    "ChuckleberryFinnAlertSystem" # STUB item; fills a removed dependency
    "errorMagnifier"
    "InteractiveTailoring"
    "InteractiveTailoringMPFix"
    "WWS_TailoringPractice"
    "PracticeTailoringGunny"
    "SkillTapesTailor42"
    "TailoringXP"
    "PZMoreTailoring"
    "PZMoreTailoring2"
    "StitchnSalvage"
    "TFC_CombineLeatherMod"
    "KnitBandage"
    "TailorsCut"
    "RecutB42"
    "RepairAnyClothes"
    # Rip All Clothing Plus XP queues vanilla Rip Clothing / Rip Denim recipes
    # for its batches; no require=/loadModAfter=, so position is free. It does
    # not cover modded clothing (Tear All Clothes MP, which it replaced, did).
    "RipAllClothing"
    "batman_MyTailorIsRich"
    "MasterSewingKit"
    "SutureNeedles4Sewing"
    "RealZomboidBatchTailoring"
    "TornThreads"
    "AdvancedFabricsMP"

    # ── Mechanics / vehicle repair progression ──────────────────────────────
    # One Craft Engine Parts tier only; one VRO core + its salvage addon;
    # Vanilla Vehicle Parts core before its per-pack addons. APO_Engineer is
    # B42-native vehicle/parts crafting; mdrc_b42 must load after VRO.
    "better-auto-mechanics"
    "CraftEnginePartsModerate"
    "VanillaVehicleParts"
    "VVPCarModels"
    "VVPMotoModels"
    "DamnlibVanillaPartsPatch"
    "VVPHideRecipes"
    "APO_Engineer"          # vehicle frames + vanilla vehicle-part recipes
    "VehicleRepairOverhaul"
    "VehicleSalvageOverhaulB42"
    "ConsistentVehicleRepairs"
    "mdrc_b42"              # requires VehicleRepairOverhaul (loaded above)
    # VROSalvageConditionLock declares loadModBefore=Ivmakk_RestoreEngineQuality.
    "VROSalvageConditionLock"
    "Ivmakk_RestoreEngineQuality"
    "FunctionalCarLift"
    "AreaTasks"
    "AreaTasksAutoMechanics"
    # Our filter adapter loads after both: it wraps the registered ground
    # collectTargets and ItemSources.eligible, and fails closed if that surface
    # changes. See mods/area-tasks-filter/README.md.
    "PZAreaTasksFilter"
    # Batches the area-container -> single-container route so it fills carried
    # inventory before walking to the destination; see mods/area-tasks-batch-move/.
    "PZAreaTasksBatchMove"
    # Routes item destinations by Manage Containers presets (both the simple
    # category list and the advanced per-item Include/Exclude lists): only items
    # a selected destination (single container, container area or vehicle area)
    # is configured to accept are picked up, and each item goes only into a
    # container that accepts it. Wraps VehicleStorage.reserve,
    # GroundItemDestinations.canFit and the routes' collectTargets; inert
    # without Manage Containers. See
    # mods/area-tasks-container-routing/README.md. Loads after Area Tasks and
    # after manageContainers, which is where it sits relative to both.
    "PZAreaTasksContainerRouting"
    # Keeps the Area Tasks submenu whole when one task's dynamic choices throw:
    # a failing task becomes a disabled option instead of aborting the fill,
    # which used to remove every later category (Items / Move Items).
    # See mods/area-tasks-menu-guard/README.md. Inert without Area Tasks.
    "PZAreaTasksMenuGuard"
    "MechanicsEye"
    "GarageWorks"
    "VehicleArmorCrafting"
    "vac_engine_upgrade_kit"
    "ImmersiveCarsPicking"

    # Vehicle condition / QoL layers. Decay pairs with Parts Picked above;
    # the notifications and anti-stutter controls are client-side QoL. Vehicle
    # Ground Guard must load after every mod that adds vehicles or changes
    # vehicle mechanics, and before any vehicle-physics mod (none here).
    "ImmersiveCarsDecay"
    "EssentialCarNotifications"
    "LetMeDrive"
    "ProperVehicleInjuriesMP"
    "VehicleGroundGuard"

    # ── Gunsmithing / ammunition ───────────────────────────────────────────
    # Gunsmith core before its VFE add-on; Vanilla Ammo Crafting before its
    # VFE patch. Both add-ons require VFExpansion1, loaded earlier.
    "weapongunsmith"
    "weapongunsmith_VFE"
    "vac"
    # NOT "vac_vfe_patch": item 2917021415 ships it in a Build 41 layout only
    # (mod.info at the mod root, no 42/ and no common/), and Build 42 registers a
    # mod only from `<version>/mod.info` or `common/mod.info`. The game never
    # lists or loads it, so listing it meant a permanent "missing mod" prompt on
    # every client plus a Workshop subscription for nothing. Re-add it if the
    # author repackages; pz-pack-doctor now rejects a declared root-only mod.
    "RangedMaintenance"

    # ── Weapon progression / training ──────────────────────────────────────
    # Load after every gun/ammo mod so their items exist when these hook in.
    # AttachmentsUI is a menu replacement; SignatureWeapons owns its own
    # server/sync state; PracticeReloading reuses vanilla reload actions.
    "AttachmentsUI"
    "SignatureWeapons"
    "PracticeReloading"
    "TrainingTargetShooting"

    # ── Salvage / recycling ────────────────────────────────────────────────
    # Teardown produces the scrap; WasteConversion smelts it upward.
    "Teardown"
    "WasteConversion"
    "ImprovisedGlassB42"
    "ReduceReuseRecycle"
    "KentuckyWorkstationSalvage"
    "TFC_RemoveDebrisMod"

    # ── Metalworking / powered workstations ────────────────────────────────
    # Machinery owns the stations; More Machinery Recipes patches its saw
    # window functions, so `loadModAfter=Machinery` is load order, not a
    # dependency, and the add-on must follow the base mod.
    "Machinery"
    "Rebbart_MachineryMoreRecipes"

    # ── Lockpicking / entry / locks ────────────────────────────────────────
    # Standalone (no require=/loadModAfter=); its own server unit handles all
    # state, so it has no dependency on any other mod in the pack.
    "Locksmith"

    # ── Fire behaviour / realism ───────────────────────────────────────────
    # Standalone; no load-order requirement between the two. See the
    # workshopMods block above for why Realistic Fire Mechanics is not stacked.
    "FireSpreadControl"
    "SensibleFireSpread"

    # ── Corpse handling / usage ────────────────────────────────────────────
    # B42MPZombieCorpseFix requires ZombieBuddy (already first);
    # the Viewpoint corpse-menu fix requires Viewpoint (already loaded).
    "ZombieButchery"
    "PZButcherAll" # in-repo add-on: Butcher All Nearby; requires ZombieButchery
    "BetterCorpseBurning"
    "CorpseDumper"
    "B42MPZombieCorpseFix"
    # Stable root only; the WIP sibling in the same item is mutually
    # incompatible. No require=/loadModAfter=, so its position here is the
    # corpse group. Its own audience is the corpse list, capped at three
    # zombies per body.
    "StarvingZombies"
    "Viewpoint 42.21 Corpse Menu Fix"
    "Mulch"
    "CorpseTowing"
    "CorpseAutopsy"
    "ExerciseWithCorpses"
    "GatherFloorItems"
    "BossMan_WGQoL"
    "PersistentPlayerCorpses"
    "ZombieCorpseLimiter"
    "twistrecovery"
    "TrueCorpseStink"

    # ── Medical / first aid ────────────────────────────────────────────────
    # All client-side or context-menu actions; none declares a dependency.
    # Show Healing Progress reads the wound state, so it is placed after the
    # infection rebalance in Difficulty. PZBandageGuard is our bundled fix for
    # vanilla's nil-item bandage crash and for replacing a dirty bandage; it is
    # shared Lua as well, because the crash is in complete() on the server.
    "PZShowHealingProgress"
    "ExtendedBurnTreatment"
    "zReBandagedStatusInfo"
    # Replaces the removed Replace Dirty Bandages; bundles inside the connector.
    "PZBandageGuard"

    # ── Farming / agriculture ──────────────────────────────────────────────
    # Rebalance first, then fixes, crop packs, irrigation, and finally the
    # UI mods that read every registered crop.
    "VanillaAgricultureFix"
    "ForeverHarvestableCrops"
    "DirtFloorFarmingFix"
    "ForceCropRemover"
    "vac_transplant_crop"
    "NormalTreePlantingB42" # forestry: tree seeds + sapling stages
    "FruitFarming"
    "ikag_mycology"
    "NaturalIrrigation"
    "PrimitiveIrrigation"
    "BadlandsGreenhouse"
    "FuelFromFarming"
    "ImmersiveSeedPackets"
    "MFarmingHelperB42"
    "ImprovedFarmingInfoWindow"

    # ── Foraging / wild food ───────────────────────────────────────────────
    # UI first, then the forage definitions, then the recipe-only mod.
    "Ivmakk_ForagingTooltipExtended"
    "Ivmakk_QuickForageIconDiscard"
    "MattSimpleAddonsFriuts"
    "EthnobotanyVanillaB42"

    # ── Bushcraft / primitive survival ─────────────────────────────────────
    # Bootstrap progression first, then its expansion, then the digging
    # activity and the Wildwrought skill mods. Prospecting/Knapping/Masonry
    # come before the mods that consume their outputs. Wildwrought:
    # Leatherworking is omitted (TFC Combine Leather already does small ->
    # medium -> large). Root Cellar is re-added pending a world migration (its
    # scripts are in the save's registry); Wilderness Progression Expanded's
    # ice cellar stays as the bushcraft-flavoured counterpart.
    "WireToNails42"          # Wilderness Progression
    "CrudeDoorsAndShutters"  # Wilderness Progression Expanded
    "zodi_digging_pit"
    "WWS_Prospecting"
    "WWS_KnappingPractice"
    "WWS_MasonryPractice"
    "WWS_PrimitiveResearch"
    "WWS_FlintFirestarter"
    "WWS_TwigBed"
    "WWS_WorkLog"
    "WWS_LooseClay"
    "WWS_WashedSand"
    "twistcamping"           # TwisTonFire Camping QoL
    "Cellar"                 # Root Cellar (re-added, world registry)

    # ── Livestock / animal husbandry ───────────────────────────────────────
    # Stability fix first; FeedThatAnimalMP replaces the incompatible SP mod;
    # AnimalBarns is the main mod (not its safe-uninstall companion).
    "ArcadiaAnimalFix_B42"
    "FeedThatAnimalMP"
    "EURY_ANIMALCARE"
    "Ivmakk_MilkThemAll"
    "AnimalBarns"
    "BetterRanchSpawns"
    "SmartAnimalWaste"
    "AnimalCollectors"
    "TrixHerdControl"

    # ── Wildlife / hunting / trapping ──────────────────────────────────────
    # AnimalSyncFix is server+client; HuntingTracksFix is server-only tuning;
    # VanillaTrappingFix patches recipes/XP; EURY_TRAPPING patches the trap UI
    # and placement helpers.
    "AnimalSyncFix"
    "HuntingTracksFix"
    "VanillaTrappingFix"
    "EURY_TRAPPING"

    # ── UI framework (NeatUI) ──────────────────────────────────────────────
    # Not beekeeping-specific: Neat Building, Neat Crafting and Project Cook
    # all hard-require it, so it loads before all three. ShelterHold: Beehive
    # loads here too and is re-added until the world is migrated (Artel's
    # beekeeping branch runs alongside it; see the content-overhaul group).
    "NeatUI_Framework"
    "ShelterHold_Beehive"

    # ── Fishing ────────────────────────────────────────────────────────────
    # Better Fishing's sandbox defaults are vanilla; FishingActionMPFix needs
    # ZombieBuddy (loaded first) and owns the MP fishing action/netcode.
    # VanillaFishingFix and PeixesBRExpansion then rebuild balance and add the
    # modelled species; the spear and guts mods are the primitive loop.
    "twistonfirebetterfishing"
    "FishingActionMPFix"
    "VanillaFishingFix"
    "PeixesBRExpansion"
    "WoodenSpearFishingB42"
    "FishGutsBait"
    "WWS_FishOil"
    "WWS_ReturnFish"

    # ── Cooking ────────────────────────────────────────────────────────────
    # NeatUI_Framework is loaded in the UI-framework group above; Project Cook
    # and its pixel icon pack require it, so they follow it here. The canning /
    # drying / cellar mods follow in their original order and are re-added
    # until the world is migrated (same reasoning in the Workshop list above).
    "Project_Cook"
    "Project_Cook_Pixel_Icon_Pack"
    "OGCookingExpanded"
    "RealisticRecipes"
    "ImmersivePreservationCanningJarring"
    "WWS_PreservedFood"
    "WWS_IronCookware"
    "DirectStoveCampfire"
    "CookThawBurnTimers"
    "AutomaticStoveShutoff"

    # ── Reading / sleep / time control ────────────────────────────────────
    # Client-side reading helpers; MPFastForward also has server Lua and must
    # load on both sides. No require= between them, so this is just the pack's
    # reading/time group.
    "SimpleReadWhileWalkingUpdated"
    "TrueSleep"
    "MPFastForward"
    # Skill Journal ships client Lua (write/read actions, journal window) and
    # server Lua (the recorded entry and the restore), so it must load on both
    # sides. No require=/loadModAfter=, so its position here is just the pack's
    # reading group. Its options are pinned in `defaultSandbox`.
    "SkillJournal"

    # ── Plumbing / water supply ────────────────────────────────────────────
    # waterpipes -> its Viewpoint add-on -> the NoCollision add-on. Take A Bath
    # And Shower needs the DepthMap fix loaded first. Metal Trough Plumbing
    # leaves fixtures alone when another plumbing mod already supplies them.
    "waterpipes"
    "waterpipesviewpoint"
    "WaterPipesNoCollision" # upstream requires `Waterpipes` (wrong case); see workshopMods
    "ATakeABathAndShowerDepthMap"
    "TakeABathAndShowerNew"
    "ImmersiveWaterShutoff"
    "MetalTroughPlumbing"

    # ── Power / electricity ────────────────────────────────────────────────
    # LG core first, then its optional realistic-wattage module; BADLANDS sits
    # on top of LG's wiring; EPR restores the grid and its ZB add-on requires
    # ZombieBuddy (loaded first). PBC handles small device batteries, separate
    # from PSR's car/deep-cycle banks.
    "LGExtendedElectricity"
    "LGRealisticPowerUsage"
    "PSR"
    "BadlandsPower"
    "ExhaustivePowerRework"
    "ExhaustivePowerReworkZB"
    "PBC"

    # Optional power QoL/vehicle additions.
    "Genset"
    "BetterGeneratorInfo"
    "Battery Drain Multiplier"
    "GeneratorHose"

    # ── New skills ─────────────────────────────────────────────────────────
    # Custom perks (`Efficiency`, `Toughness`) from media/perks.txt plus a B42
    # registries.lua, the mechanism Project Parkour and Horse Mod already use.
    # Efficiency replaces ISBaseTimedAction:adjustMaxTime and wraps
    # ISTimedActionQueue.add/addAfter for every timed action, so it loads after
    # the mods whose actions it wraps and captures their final hooks; Toughness
    # only reads the local player's stats, so its position is free and it
    # follows Efficiency to keep the group together.
    "efficiencySkillMod2" # only root in item 3374408921 that targets 42.13+
    "ToughnessSkill"

    # ── Skill cap / mastery (levels 11-15) ─────────────────────────────────
    # Beyond Ten patches `ISSkillProgressBar` and the perk catalog client-side
    # and drives the level from its server half, so it must be in `Mods=` (it
    # is) and loads after the perk definitions it enumerates. Its trainable set
    # is derived at runtime ("no child perks, xp10 > 0"), which is why it sits
    # after the custom-perk mods above.
    "BeyondTen"
    # Our bundled adapter: Viewpoint's Skills tab hard-codes ten pip slots, so
    # levels 11-15 would overrun the row. This wraps
    # `ViewpointInvTabSkills.layout` and re-spaces the grid for 15; inert
    # without BeyondTen/Viewpoint. It loads after both, and `loadModAfter` is a
    # hint only, so this position in the list is what actually orders it. See
    # mods/viewpoint-level15/.
    "PZViewpointLevel15"

    # ── Content overhaul: Artel Manufactory ────────────────────────────────
    # Loaded late on purpose: it wraps `ISMoveableSpriteProps` canPlace/
    # canPickUp/pickUp/canScrap, `ISMoveableCursor.create` and
    # `ISLightActions` battery methods, so it should wrap the final state those
    # classes have after RebalancedPropMoving, FurniturePushPull and the light
    # mods above. It also wraps `ISReadABook:complete/perform/isValid`, which
    # composes with Read While Walking either way.
    # No `require=`/`loadModAfter=`, so this position is the only ordering that
    # applies. Its sandbox namespace is `Artel`; only `Artel.SteamPackEnabled`
    # is pinned (see `defaultSandbox`). See the Workshop entry for what it
    # replaced.
    "ArtelManufactory"

    # ── Difficulty / threat escalation ─────────────────────────────────────
    # Loaded last so their Lua hooks see the full mod set. DEZ and The Horde Is
    # Coming scale with days survived; mdrc_b42 and RangedMaintenance are in
    # their respective upkeep sections above.
    "DynamicEvolutionZ"
    "TheHordeIsComing"
    "ImmersiveLootingB42"
    "Proper_Infected_Wounds_b42"

    # ── Map QOL / multiplayer cartography ──────────────────────────────────
    # World-map tooling only: the Apocalypse preset has AllowMiniMap=false, so
    # there is no corner minimap to feed. ALifeNpcMap requires ProjectALifeNPCs
    # (loaded above); PlayersOnMapRedux and PZShareMapNotes are network-facing
    # and must therefore stay in the server's Mods= as well as the clients'.
    "MapLegendUI"
    "mapcursorcord"
    "MapCenter"
    "MapSymbolsPlus"
    "PlayersOnMapRedux"
    "PZShareMapNotes"
    "ALifeNpcMap"

    # ── Map tile packs (loaded before the maps that require them) ───────────
    "UnofficialMappersCommunityTilePack"
    "melos_tiles_for_miles_pack"
    "PertsPartyTiles"
    "simonMDsTiles"
    "ThermoNewburbs"
    "OujinjinTiles"
    "Roccos_Tiles"
    "LiuDing_Tiles"
    "TryhonestyTiles"
    "Erikas_Tiles"

    # ── Construction / carpentry ───────────────────────────────────────────
    # Placed after NeatUI_Framework (UI framework group) and the Community Tile Pack
    # (Map tile packs) because Neat_Building and BarricadesRebuilt require
    # them. Neat_Building is the full variant; its UIOnly/SESCompat/Railings
    # siblings declare it incompatible, so only this one is enabled. Neat
    # Crafting is the sister UI and replaces the Crafting window; its XP addon
    # must follow it (loadModAfter), while Neat_Building_AddonXP has no
    # require. The two libraries load before their dependents.
    "StarlitLibrary"
    "RepairableWindows"
    "TchernoLib"
    "FixInsidePlayerBuilding"
    "Neat_Building"
    "Neat_Crafting"
    "Neat_Building_AddonXP"
    "Neat_Crafting_AddonXP"  # require + loadModAfter Neat_Crafting
    "MoreBuilds"
    "BarricadesRebuilt"
    "RemoveAndInstallDoors"
    "AuDmodCanRepairDoorsB42"
    "KAMER_RepairWall"
    "KAMER_WallHealth"
    "CraftableTallWoodenFences"
    "FunctionalStormShutters"
    "FurniturePushPull"
    "LargeCraftableContainers"
    "BasementBuilder"
    "BuildingQueue"

    # ── Viewpoint map rendering / furniture fixes ──────────────────────────
    "PV-modmapbakefix"
    "aparosa_vpmo_RaccoonCityB42"

    # ── Maps ───────────────────────────────────────────────────────────────
    "JaspervilleB42"
    "LeavenburgB42"
    "LeavenburgBridgeB42"
    "AnruisiTown"
    "modid"
    "Chinatown B42 version"
    "Chinatown Expansion B42 version"
    "NewEllroyShadysideB42"
    "Cathaya Valley 2.0 B42 version"
    "Cathaya Valley 2.0 B42 version highway"
    "Frogtown"
    "BlackstoneMapMod"
    "dawn_town"
    "muldraughmilitarybaseas24"
    "Chestown"
    "TheWalkingDeadPrison"
    "Asakusa lake town"
    "Atlanta"
    "Begonia_Town"
    "Blackwood"
    "BrandenburgBeachHouse"
    "Bunker12"
    "Bunker42"
    "LastMinutePrepperReloadedB42"
    "Constown42"
    "Daisy County B42 version"
    "Deer Valley Fishing Lodge"
    "EchoCreek MilitaryBase"
    "EkronCastleB42"
    "ForgottenFarmBunker"
    "FortBenningB42"
    "GreenportB42"
    "HavenFall"
    "Hershel's Farm"
    "IrisEyot"
    "SimonMDLVInternationalAirport"
    "Maplewood"
    "RabbitHashKY"
    "RaccoonCityB42"
    "RavenCreekB42"
    "Rosewood Prison"
    "RosewoodVhsAndGunStoresB42"
    "Towhead-Island-FOB"
    "UncleRedsBunkerRedux"
    "WMTBoat"
    "WILDSTEEL"
    "Willowbrook Bastion! 2"
    "小音庄园XiaoYinEstate"
    "HazelnutManor"
    # Last: it declares loadModAfter= every other Mod ID, so a Mods= position
    # after it would contradict that and the doctor would warn.
    "PZPackWebViewpoint"
  ];

  defaultSettings = {
    PVP = true;
    PauseEmpty = true;
    SaveWorldEveryMinutes = 10;
    DoLuaChecksum = false;
    # 1 = ban, 2 = kick, 3 = log, 4 = disabled (UI_ServerOption_AntiCheat_optionN).
    # PZ's default is 2, and it kicked the only player twice in one minute on
    # 2026-11-15 for "PlayerUpdate update failed" at 151-175 ms ping (T-Mobile
    # CGNAT + ZeroTier). That check is a false positive on a link this slow, and
    # a kick costs a ~6 minute world load, so log the violation instead.
    AntiCheatPlayer = 3;
    # Same treatment for the movement check, which PZ leaves at 2 (kick) against
    # a hard-coded 20-unit speed threshold. On 2026-11-29 it kicked a player for
    # `PlayerPacketReliable: speed=38.15 > limit=20` at 75 ms ping within seconds
    # of entering a vehicle: the check compares one packet's position delta, so a
    # vehicle transition, a save pause (`Pausing clients because saving is taking
    # longer than 600ms`) or a lagged packet burst samples as multiples of the
    # limit. The kick is indistinguishable from a genuine speed hack in the log,
    # and it costs the ~6 minute world load, so keep the violation visible and
    # let it log. `AntiCheatHit`/`Permission`/`SafeHouse`/`XP`/`Checksum` stay at
    # their default kick so real abuse still has teeth.
    AntiCheatSpeed = 3;
    # The public server-browser blurb (`PublicDescription=`, a real B42 key).
    # Kept on one line: PZ renders `<LINE>` as a break, and a listing reads
    # worse wrapped. ASCII only, so the .ini stays unambiguous.
    PublicDescription = "Project Viewpoint Vanilla+ - first-person Viewpoint renderer, ~390 mods (maps, vehicles, tailoring, farming, wildlife). PvP on, normal zombies.";
    # Pinned rather than derived. Several B42 map mods ship more than one map
    # folder (Chestown/Greenport keep their B41-era map alongside the B42 one),
    # so auto-detection would load both and overlap terrain. This list names only
    # the intended folders, in the authors' load order for the contiguous groups
    # (Jasperville -> bridge -> Leavenburg, Anruisi -> Safeharbor, Chinatown ->
    # expansion, Cathaya -> highway). Keep it in sync with `workshopMods`/`mods`.
    map = "Jasperville;LeavenburgBridge;Leavenburg;AnruisiTown;SafeharborGarrison;Chinatown B42 version;Chinatown Expansion B42 version;New Ellroy;Shadyside;Cathaya Valley2.0;Cathaya Valley2.0 highway;Asakusa lake town;Atlanta;Begonia_Town;Blackstone;Blackwood;BrandenburgBeachHouses;Bunker 12;Bunker 42;Chestown, KY;Constown, KY;Daisy County;DawnTown;Jester;EchoCreek MilitaryBase回音河 军事基地;EkronCastle;ForgottenFarmBunker;Fort Benning B42;Frogtown;Greenport, KY;HavenFall;Hazelnut Manor;Hershel's Farm;IrisEyot;LastMinutePrepperReloaded;lvinternationalairport;Maplewood;muldraughmilitarybaseas24;RabbitHashKY;RaccoonCity;Raven Creek B42;Rosewood Prison;RosewoodVhsAndGunStores;TheWalkingDeadPrison;Towhead-Island-FOB;Uncle Red's Bunker Redux B42;WestPoint-MilitaryTugBoat;WILDSTEEL;Willowbrook Bastion! 2026;小音庄园XiaoYinEstate;Muldraugh, KY";
  };

  # Auto All declares its module switches as tri-state integers in
  # media/sandbox-options.txt (`option AutoAll.EnableRip`), so the table must be
  # named here or renderSandbox rejects the dotted key as an unknown namespace.
  # Area Tasks declares its seven options the same way (`AreaTasks.*`); the two
  # pinned below are its hard ceilings, so doubling them is the largest area and
  # destination distance the mod itself allows (25 -> 50 tiles, 50 -> 100).
  # Skill Journal declares `SkillJournal.*` (one integer percentage, twelve
  # booleans) and is the only one of these three whose values are booleans.
  # Functional Car Lift declares `FunctionalCarLift.*` (one integer range, three
  # booleans); see the pin below.
  # Artel Manufactory declares `Artel.*` (35 options, one toggle per content
  # group plus loot/speed knobs); only its steam generator is pinned.
  sandboxNamespaces = [
    "AutoAll"
    "AreaTasks"
    "SkillJournal"
    "FunctionalCarLift"
    "Artel"
    "ALife"
  ];

  # -1 = leave the player's Mod Options choice, 0 = force off for everyone,
  # 1 = force on. One owner per niche: Rip All Clothing owns ripping (it covers
  # the accessories and the per-rip XP Auto Rip does not) and Area Tasks owns
  # the farming batch loop. The Clean module cannot be split, so Auto All's
  # unequip-based wring entry stays visible next to Wesch's in-place MP fix.
  defaultSandbox = {
    "AutoAll.EnableRip" = 0;
    "AutoAll.EnableFarming" = 0;
    # 2x the mod's defaults (25 and 50), which are also its hard maximums.
    # Server-wide in multiplayer: every player's selection limit is this value.
    "AreaTasks.MaximumAreaDimension" = 50;
    "AreaTasks.MaximumDestinationDistance" = 100;

    # Skill Journal as a reading ledger and nothing else. `RecoveryPercentage = 0`
    # stops the skill-XP payout (`restore()` skips restoreSkills entirely, so no
    # level is handed back and every one is earned again), while
    # `RecoverSkillBookProgress` restores read books, page counts and the XP
    # multiplier they were worth. Recipes travel with it: they are learned
    # knowledge rather than XP, and the pack's crafting content is deep enough
    # that re-finding a magazine gate is a chore, not a challenge. The remaining
    # progression-bearing switches are forced off so the item stays small; flip
    # any to `true` to let it carry that state too:
    #   RecoverKills - zombie kill count
    #   RecoverExerciseRegularity - the Fitness/Strength routine rhythm
    #   RecoverFishRecords - the right-click-water species log
    # Left at their own defaults: `RecoverWeight` (off) and `RecoverPreferences`
    # (favourites/unwanted marks) carry no progression, and
    # `MatchReaderLearningRate` / `CompoundingLoss` only matter to a non-zero XP
    # payout.
    "SkillJournal.RecoveryPercentage" = 0;
    "SkillJournal.RecoverSkillBookProgress" = true;
    "SkillJournal.RecoverKills" = false;
    "SkillJournal.RecoverRecipes" = true;
    "SkillJournal.RecoverExerciseRegularity" = false;
    "SkillJournal.RecoverFishRecords" = false;

    # Artel Manufactory: power generation stays the pack's LG/EPR/BADLANDS/PSR
    # stack's job. Its four-stage steam generator is a second off-grid source
    # built from scratch (wood + charcoal + water -> four build stages, welding
    # repairs), which would become the easy answer to every power problem in
    # every base. Off means the station menu does not appear and its manual
    # stops spawning; stations already placed stay in the world, and the
    # bioreactor is a separate switch under `Artel.ChemPackEnabled` (left at its
    # default, because the chemistry bench itself is unique content here).
    # Every other Artel group is left at its default: it owns beekeeping,
    # canning, drying and cold storage. The four mods that owned those niches
    # before it (Root Cellar, ShelterHold: Beehive, Immersive Preservation,
    # Wildwrought: Preserved Food) are re-added for now because the existing
    # world's script registry still requires their scripts; retire them again
    # when that world is replaced.
    "Artel.SteamPackEnabled" = false;

    # Functional Car Lift: convert the vanilla car-shop lift tiles into the
    # mod's movable `car_lift_01_*` pieces as each square loads, so the lifts
    # already in this world become pick-up-able (Mechanics 3 plus a wrench, via
    # the mod's `Mechanic` tool definition, four heavy parts) instead of decorative. The conversion
    # runs from `Events.LoadGridsquare`, i.e. per chunk load, so it reaches
    # car shops in chunks that are already saved and explored: nothing needs a
    # wipe and no map file is rewritten. `RevertVanilla` is pinned off so the
    # two passes can never fight over the same square; `Range` (1 tile around
    # the driver door) and `RequirePower` (true) stay at the mod's own defaults.
    "FunctionalCarLift.ConvertVanilla" = true;
    "FunctionalCarLift.RevertVanilla" = false;

    # Project A-Life: cap the builder's work per round. Construction is gated on
    # player proximity (`buildSite` waits while the nearest player is beyond
    # Outposts_BuildRadius), so an empty server holds every pending site and a
    # connect releases that backlog at once: on 2026-11-30 00:26:21 CST,5 s
    # after the player reached `fully connected`, one round cost 302 ms -
    # `[ALIFE-PERF] tick=305ms slowest=outposts:302ms`, 55 hitches attributed
    # to outposts in the next 60 s, and the quality tier cascading
    # Ultra -> High -> Medium -> Low -> Minimal inside 30 s. The server has to
    # keep servicing RakNet while the joining client is still loading its 100 s
    # world entry, and this is the work that was eating those ticks.
    #
    # 100 is the mod's default and measured ~3.0 ms per unit here; 30 is the
    # same total work in slices ~3x smaller, so construction simply needs more
    # rounds. Nothing about the world changes - no fewer outposts, no smaller
    # sites. `ALife.Perf_Mode` (Lighter/Performance) is the mod's own switch for
    # a slower PC and would go further by capping outpost sites at 6/4 and
    # lengthening the roll interval, but it also cuts content, so it is left off
    # until a smaller build slice proves not to be enough.
    "ALife.Outposts_BuildBudget" = 30;
  };
}
