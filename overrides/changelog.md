--- Jan 02 2027 ---

Hotfix bc ppl complain on my monthly server

Mods
    Updated FermiumMixins, faster world generation and chunk saving, faster game start and less memory usage
    Updated NischiTweaker, fixed anvils crashing with Thallium on clients due to ZenUtils
    Updated SRPMixins and MindPalaces, fixed dimension names other mods had problems with
    Updated Defenders, Mimic Tooth Necklace, I&F Myrmex Fix, EnchantmentControl

Config
    Distant Horizons no longer shows its generation progress above the hotbar, was a debug thing i left in

Configpacks
    Thallium: now uses Complementary Reimagined as default shader instead of Complementary Unbound
    Thallium: now uses Phosphor again instead of Alfheim, fixes not being able to join servers without Thallium

--- Dec 30 2026 ---

Mods
    Added Debris Bundles by De6r1s
        1.21 bundles, hold up to one stack of mixed items. crafted from string, leather and 3 steel ingots, can be dyed
        scroll over a bundle to pick which item to take out
        crates, tool belts and small vessels can't be put into bundles
    Added ICE RLCraft Optimizer by 5Mr-Liu, improves fps and server performance
    Added Distant Horizons by James Seibel, shows terrain far beyond your render distance
        disabled by default as it costs performance, enable it with the new button at the top left of the options menu
    Added ViralTracker (already in Dregora), shows hits over 32 damage in chat with attacker, viral and rage level
        server owners: those hits are also saved to config/ViralTracker_damage_taken.txt
    Added I&F Myrmex Fix, replaces the myrmex changes that were built into our Ice and Fire version
        myrmex find their way through, out of and back into their hive, and no longer get stuck on corners and in entrances
        workers bring items and babies to the right rooms, soldiers and sentinels escort and hide more often
        queens no longer stop laying eggs after many myrmex of the hive died, royals fly away from the hive to mate
        fixed lag from workers looking for plants in far away chunks
    Updated EagleMixins
        fixed random loot chests giving nothing in worlds without quest loot (e.g. from the Sacrificial Amulet quest)
        fixed not being able to hit FUR parasites latched onto you when your size is changed (e.g. Dragon Ring)
        fixed a rare crash during structure generation
        fixed log spam and missing outline color for glowing dropped items
    Updated SRPMixins
        less lag from infested areas, parasite mob caps and parasite spawning (some ideas from ICE Optimizer)
        parasite mob caps are no longer overshot when many spawn at once
        fixed the End Simmermen conversion cap counting enderman heads from other dimensions
    Updated NischiTweaker
        added option to fully disable Distant Horizons, as if it wasn't installed
            while it's disabled, a grayed out Distant Horizons button in the options menu lets you enable it again
        intimidate spell now works on lycanites mobs, except bosses
        grapple spell no longer pulls players and ender dragons
        mobs pulled by the grapple spell now attack the caster
    Updated worldgen_mixins, Lost Cities and Recurrent Complex villages no longer use up more and more memory in long sessions

Config
    Lycanites equipment parts can now drop with a socket, and sockets can be added to parts and equipment
    Night Shade now drops an undead soulstone again (i told ya cdstk!)
    Gold mattock, saw and knife now get the gold set bonus
    Melons can now be cut into 9 slices with a saw
    More shaders to choose from, downloaded on first start: Complementary Unbound by EminGT, BSL by Capt Tatsu, Sildur's Basic Shaders, E-LITE
        Complementary Reimagined by EminGT is optional

Dregora
    Updated Underneath to 2.0.2, fixes for structures and their loot
        parasite spawners in the Underneath's city are less aggressive since 2.0.2
    ViralTracker now only shows hits over 32 damage instead of 15
    Deepslate is now added by EagleMixins, existing deepslate gets converted
    Strongholds are now in different places, in existing worlds eyes of ender lead to the new ones
    Parasites now also drop loot in flower forests
    fixed crash when living armor evolves to sentient
    Atlas now shows the Abyssal Rift and ravines in abyss biomes with their own tiles
    Bountiful Baubles shields and amphithere armor no longer show scrambled hidden tooltips
    fixed server crash when a teleporter generates with no player online

Configpacks
    Thallium: added Zume, zoom with C
    Thallium: no longer warns about missing OptiFine, Fancy Block Particles and Chunk Animator on startup
    Thallium: now uses Complementary Unbound as default shader, the Complementary RLCraft Edit gets removed because of issues
    Dregora Unparasited: fixed Lost Cities having two starting phases
    All Mobs are Blight Infernal Champions: now correctly 80% infernals and 20% champions, finally

Tools
    Parasited updater now finds releases with special characters in the name, like #

--- Dec 29 2026 #2 ---

Same as #1 just updated nischitweaker and togglesneak to latest:

Mods
    Added Mimic Tooth Necklace by nanonaitor
        mimics can drop teeth, each tooth on the necklace gives +0.4% mimic chance, up to +4% at 10 teeth
    Updated Better End with a bunch of fixes from various forks
        crystal and painted mountains now have actual mountains, with aurora crystals on the crystal ones
        megalakes now have lakes, sulphur springs, dragon graveyards and smaragdant caves got their missing decorations
        better end wooden doors can now be crafted
        end fish, cubozoas and silk moths now drop items
        fixed infusion rituals for enchanted books giving books without an enchantment
        fixed respawning the ender dragon stacking new pillars on top of the old ones
    Updated NischiTweaker
        nether portals now remember which portal they lead to, no more ending up at a different one on the way back
        re-enabled Lost Cities blood moons
        fixed turtles and crabs endlessly spawning on beaches
        fixed toggled sprint not working with Aqua Acrobatics
        fixed Inspirations glass trapdoors dropping items that don't stack
        joining a server with the wrong pack (Parasited, Dregora) now tells you so
    Updated SRPMixins
        mining a root core now keeps calling parasites to it until you stop for a while
        blocked lures now tell which phase they need
        fixed lag spikes from One Mind when other mods stop parasites from targeting
    Updated LycanitesTweaks (thanks cdstk!)
        bosses now punish hitting them from the air or through walls, and power up while nobody is fighting them
        boss immunity frames now count per attacker, so groups and pets can all deal damage
        boss arenas now generate on a grid, sneak while using the soulkey to place them where you stand
        apollyon claw and wraith skull can now shoot doomfireballs at the target of your soulbound pets
        nerfed Hellfire Cannon and Devil Gatling Gun when using free ammo (e.g. infinity)
        fixed bow enchantments not working on charges
    Updated Electroblob's Wizardry
        shrine artefacts and random spell books now lean towards ones you don't have yet
        wizards now circle their target, have casting animations and dig themselves out when walled in
        wild ice wraiths now only spawn in the dark and drop xp and sometimes an icy crystal
        fixed slowed or poisoned mobs freezing in place
        fixed summons losing their owner when saved while the caster is offline
    Updated MindPalaces
        added Dream Journals (paper + feather + ink sac), hold one while traveling to visit the mind palace of whoever crafted it. 
            the old mindpalaces dream with system is op only now (configurable).
        fixed Comforts and blood moons sometimes stopping you from leaving by sleeping
        allows extending MP with wall and room upgrades
            MPs now start with reduced y height (3 instead of 5)
            battletower golems have a 20% chance to drop a wall upgrade, blight golems also have a 33% chance to drop a room upgrade (configurable in parasited.cfg)
    Updated Toggle Sneak & Sprint
        no longer keeps you sneaking inside GUIs by default so its less cheaty
        disabled by default, can be enabled in its config
    Updated worldgen_mixins, faster underground biome generation
    Updated Defenders, Nanonaitors Arsenal, FermiumBooter, FermiumASM, CraftTweaker, Spark Unforged, PotionControl, Distinct Damage Descriptions, Everything Nunchaku

Config
    More RLCombat attack, mining and sprinting animations, swing sounds and sweep particles by default, 
        disable them if you dont like them >:(
    Most Lycanites mobs that could only be summoned or only be tamed can now do both, except fusions (im scared)
    Rune: Magical Blessing now only applies a selected list of negative effects
    Doubled the mimic chance from luck (+0.2% per luck)
    Fixed witches throwing nonexistent potions
    Removed tipped arrow mobs getting nonexistent potions
    Removed unused coffee and grounded potions
    Fixed incompat of corpsecomplex with wearable backpacks rlcraft edition
    Fixed eating FoodExpansion bowls deleting the whole stack
    Disabled mixins for mods or versions we don't have, fewer errors in the log on startup

Resourcepacks
    Updated RL Animated and RLCraft 3D Mushrooms -> 3D Mushrooms needs change in options.txt if you have your own (hopefully the last time)

Scripts
    Locks smelt into 3 nuggets (or diamond coins) again, to make steel less accessible ig

Dregora
    added cf instance logo for dregora too now
    removed all fixed trades from port city whiteshirts, except mending. this had been done for normal parasited previously, just parity
    fixed haste description missing in JEI
    JEI no longer shows special status effects that don't exist

Configpacks
    Thallium: updated Thallium Relauncher (1.3.1), ThalliumFixes (1.1) and Voxtavium (1.3)

--- Dec 13 2026 ---

New performance update by Landon. Uses new java and some newer mods
And oh yea we have a pack logo now :)

Mods
    Added Aqua Acrobatics
        1.13+ swimming, but still intentionally slow af. might need tweaking
    Switched Quark to Quark RotN for unknown gainz
    Added worldgen_mixins by silentstranger, pretty poggers
        faster generation for better caves, mineshafts, doomlike+roguelike dungeons, clusters and recurrent complex structures
        fixes chunks sometimes never rendering at high render distances
        recurrent complex mazes will have a different layout
    Updated NischiTweaker
        enchantments work on thrown spartan weapons now
        fixed some ebwiz stuff with support from off1cal, thanks!
            ebwiz wand tooltips show which wand upgrades were applied
            fixed some sticky infernal mobs crashing with some spells
            fixed life drain and ring of leeching healing when hitting target dummies
        fixed bucketed book wyrms instantly digesting levels when placed down repeatedly
        only monsters despawn by horizontal distance now, pixie farms work again
        fixed a server crash with arrows/thrown stuff in bubble columns in unloaded chunks
        guardians and drowned arent pushed around by bubble columns anymore
        optifine-esque mob spawning performance improvements (only without optifine=on servers or on thallium)
    Updated RLMixins and FermiumMixins for small performance gains
    Updated Socketed (1.1.1), Socketed Standard Expansion, RLSocketed and Distinct Socket Descriptions to 1.1.0
    Updated Defenders and Nanonaitors Arsenal
        morning star got an extra smash skill ig
    Updated SoManyEnchantments, MindPalaces, FermiumBooter, PotionControl, EnchantmentControl, Wearable Backpacks, Everything Nunchaku, CarbonConfig, BHMenu, ArrowAccuracy

Config
    Wither Ash no longer drops from withers and wither skeletons, instead craft it from wither shards
    Woodcutting only has 10 levels now
    Dragon's Eye now also finds the dragon den ores (charred ruby, frozen sapphire, crackled amethyst)
    Sword enchantments from SME, Better Survival, Charm and DDD can now go on throwing weapons
    Mine spell no longer mines the rooty dirt under dynamic trees
    Disabled the Trinkets and Baubles bleed effect, couldnt be gotten anyway
    Fixed Lost Cities starting evolution points starting like 25% too high
    Inkwell can now get Rune: Revival, Combo, Assassinate, Bash and Disarm
    LycaTweaks Hellfire Cannon and Devil Gatling Gun now always get bauble qualities instead of sometimes bow qualities
    Fixed Ghast Tear gem and Draconic combination regeneration/health boost running out between refreshes

Resourcepacks
    Updated Animated Items for RLCraft and RLCraft 3D Mushrooms -> needs change in options.txt 

Scripts
    Added Compacted Bones block, crafted from 9 bones (thanks Iqury for the textures!)
    Paper can be crafted from 3 sugar cane in any shape
    Locks now smelt into 2 ingots (or 2 diamonds) instead of 3 nuggets
    
Configpacks
    New Performance configpack: Thallium.zip (WIP, for ppl who want to test, no guarantees that its gonna work)
        Performance update by Landon, runs the game on a newer Java version
        Voxtavium replaces OptiFine, VintageFix replaces FoamFix, Alfheim replaces Phosphor, 
        adds Gnetum, CITForNBT and ThalliumFixes
        removes EntityCulling and ParticleCulling
        for now it's missing Fancy Block Particles and Chunk Animator
            -- not compatible with OptiFine --
        Includes experimental manual server scripts for this setup, no guarantees
    Unparasited: fixed the Lost Cities portal phase lock not getting removed (thanks Hunri II for report!)

--- Nov 30 2026 --- #2 servercrashfix

for #2 you can also just update srpmixins, nischitweaker, antiquecities to their .1 version
and downgrade zenutils to 1.27.5

This is a pretty big update, a lot of new mechanics and content, like 
    Bookwyrm in a Bucket
    Anti-Lures
    Infested Bed portal in the End Flipped Castle struct
    an entire Source dimension
    so many more socket gems & combinations
    the removal of the skyhighPara spawner allowing sky bases (but nerfing spawnbased farms)
    more gear from nanonaitor (defenders & arsenal)
    dans bridges
    mana unification & mana levelup skill page

Mods
    Added Bubble Columns Backport
    Added updated Socketed, Socketed Standard Expansion, RLSocketed and Distinct Socket Descriptions from curseforge
    Added Nanonaitors Arsenal and Defenders
    Added Dan's Bridges
    Added ServerResourceLoader
        fixes end city chests sometimes generating broken
    Updated NischiTweaker
        added anti-lures
        added infested beds (in end flipped castles)
        added bookwyrm in a bucket
        unified lyca, ebwiz and trinkets mana to just use trinkets mana
        made despawning work by horizontal distance only. fixes skybases being safe from evolution progression
        made BS arrow recovery return the arrow type that was used
        fixed boat break on fall
        fixed sprinting in boats
        fixed creeper confetti, now not desynced and only when targeting players
        fixed ender staff not taking durability dmg
        fixed enchantertools jei info pages not showing anymore
        fixed brewing stand shiftclick
        allowed inkwells to hold more than one enchant, even upgraded potentials
        allowed to update betterquesting quests automatically
        bountifulbaubles +atkdmg modifiers are now +dmg modifiers (all player damage)
        added way to modify/add levelup skills/pages/classes
    Updated SRPMixins
        added Source Dimension
        registered adaptation reset recipe in JEI
        fixed tyrant and other variants getting double stat increase
        show point change directly in overlast HUD (might remove if everyone hates it)
        no more running around nexus lol
        fixed colony hp bonus not getting fully healed
    Updated Gibbed
        flesh texture on cut body parts
    Updated PotionControl
        fire resistance fully protects from burning, good for living/sentient armor
    Updated EnchantmentControl
        dont need arrow in inv anymore with infinity even on normal bows
        sum duplicate lvls (only for dregora notkotlin money)
        fixed some ReEnchanting edge cases
    Updated EverythingNunchaku (allows to keep attacking after hitting a block)
    Updated LycanitesTweaks
        fixed trueshot/klutz interaction with lyca projectiles
        enabled weapon enchantment interaction with lyca projectiles+attacks (for your pets with weapons i guess...)
        repulsion disables champions vortex (thats for you tawsi ig)
        fixed lyca fluid interactions with vanilla fluids
    Updated JEI, ZenUtils, MB2FB, AtlasLib, OceanicExpanse, FermiumBooter, AAAM, VCFix, BetterSnowVillages, ScalingHealthIssues, SillyArmorRender, ArrowAccuracy, DDD
    Use official Wearable Backpacks from curseforge again
    Removed voicechat, server owners can add it themselves
    Removed LoginHPFix, superseded by RLMixins+FermiumMixins

Config
    Added lots of new gem effects and gem combinations for socketed and balanced the existing ones a bit.
    Battletower loot can now have sockets too
    Each socketed item can only have one of each gem from now on
    Buffed iron_skin (potioncore, +3 armor per lvl), nerfed ironskin (rustic, +2 armor, +3 toughness, -10% speed per lvl)
    Buffed instant health pot (now +3 hearts instead of +2)
    Nerfed dragonbone lockpicks (91% instead of 97% survival chance)
    Added dragonbone locks (9 pins), reduced pincount of diamond (8 pins), thanks hussarar!
    Reduced MP teleport in-bed-wait-time, so it's easier to get there in multiplayer
    Removed skyhighPara spawner, no more skybase punishment
    Nerfed Iron Golem DDD stats to smth more reasonable
    Fixed BetterQuest #351 and #189 not working (thanks hussarar!)
    Fixed some startup log complaints (thanks flankRat!)
    Reduced Min/Max days per phase by about 0.67x, as i realised it doesnt count actual days but 20 minutes playtime.
        now max 12 days for phase 0, min 4 days for phases 1,2,3
    Disabled SillyArmorRender cosmical rendering cause it stopped mobs from going through end fountain
    Fixed up BetterQuesting quest ids, now auto update without command (→ nischitweaker) and keep progression
    Fixed some disabled spellbooks not being hidden in JEI

Structures
    Removed hardcoded careers+trades from various villagers, only kept the profession (dont worry, i kept the mending and silk touch guys)

Scripts
    Generalised lyca block crafting recipes (thanks cdstk!)
    Fixed some barely relevant smelting recipes
    Fixed some barely relevant brewing recipes
    Added even more bauble knife snipping recipes (quivers)
    Added tooltip for ender crown telegraphing its immunity to instability
    Fixed blood tears dropping in overworld even though they shouldnt...
    Added recipe to disintegrate multiple baubles to spectral silt at once
    Added recipe to disintegrate heart crystal shards to 4 heart dust if ppl wanna craft vampire arrows
    Made ebwiz shrine bauble loot 5x less rare (now 10% per bauble per loot table)
    Added magic class + skills in LevelUp menu

Shaders
    (Hopefully?) Fixed Nvidia RTX 50 series crash with RLCraft complementary shaders (by disabling PROJECTED_CAUSTICS)

Resourcepacks
    Added jappaZVillFix by hussarar

Dregora-specifics
    Disabled all OTG markers by default
    Updated pinatamobs (infernals and champions cant be pinata now)
    Updated UnHideFlags (it had stopped working woopsie)
    Updated NuclearCraft (whatever)
    Downgraded ContentCreator to the latest version that doesnt complain on servers

Configpacks
    No additional changes

Tools
    Fixed some edge cases in parasited updater (thanks freshGlitch!)

--- Oct 29 2026 ---

This is mainly a hotfix for shipping new worlds with NORMAL difficulty instead of hard...
And because i need the new lostcities profile for next monthly server in 3 days.

This also now includes an instance updater python script. 
Follow readme in /parasited_updater or just doubleclick the .bat (or run the .sh on Linux).
Running it will automatically update your instance to latest release. 
You can specify what you're playing (modpack, configpack, custom changes).
Works for servers and clients.

Mods
    Added BucketDesyncFix by DanielHacker, supposed to fix ghost buckets
    Added ArrowAccuracy by fonny (hes back!), renders arrows accurately in entities
    Updated FermiumMixins, ships a small performance boost for anything blockstate related (so widespread), by fonny!
    Updated NischiTweaker, ships various exploit fixes against nasty hackers (should be unnoticeable for normal gameplay)
    Updated AAAM, fixes some configs not doing anything (ALL enchantments, iceandfire, ruins, otg and mapgenstructs automarkers)
    Inconsequential: updated crafttweaker and voicechat

Config
    Fixed having world difficulty for new worlds set to NORMAL bruh wth -.-

Scripts
    removed arcane workbench crafting recipe. Didn't even know it was craftable, shouldn't be
    disabled all lycanite treat bags in MP. you guys are evil cheaters for doing that! and you should feel very ashamed.

Structures
    Fixed my n-th attempt at fixing the Shivaxi Monument Dragon Eye loot pool, surely now its correct

Configpacks
    Actually added the NoFlyZone lostcities profile, kinda forgot to ship it last time

--- Oct 26 2026 ---

This is a small one, mainly bc ppl complained about not being able to hit the lycanite bosses
But it also got some nice stuff like the QT reforging material JEI Plugin, 
or the lycatweaks+scalinghealthissues update. 

Mods
    Updated Scaling Health Issues (cdstks writeup [here](https://github.com/Nischhelm/RLCraftParasited/pull/32))
    Updated LycanitesTweaks (cdstks writeup [here](https://github.com/Nischhelm/RLCraftParasited/pull/33))
    Updated RLCombat to fix some boss reach issues (thanks cdstk and fonny!)
    Updated NischiTweaker
        Fixed Global GameRule moment forever
        Allows to modify all locks+lockpicks, adds dragonbone lock (currently unused), 
        changes steel+dragonbone lock/pick textures (thanks hussarar for the locks stuff)
        protects level.dat better from corruption and rerolling through quark (smh)
        finally adds my 1.5 years old qualitytools reforging table jei plugin so we see which gear needs what reforge material
    Updated FermiumBooter, JEI, voicechat, bhmenu

Config
    Fix some end fountain portal issues (losing potions health etc, thanks XXMA16!)
    Fix losing health on login (thanks XXMA16!)
    Made Snow Villages actually rarer (thanks cdstk!)

Resourcepacks
    Updated RLAnimated

Dregora
    Added Hussarars new BetterQuests to dregora as well

Configpacks
    Fixed still having skyhighpara spawns in unparasited...
    Added NoFlyZone lostcities preset for next monthly server

--- Oct 22 2026 ---

Hotfix mainly

Mods
    Added Morpheus, not just in multiplayer, so setting respawn works in daytime
    Updated EagleMixins, fixes world load crash reports due to radiation resistance
    Updated FermiumBooter, fixes server startup crashes due to clientside mods
    Updated Diegetic GUI, still default disabled
    Updated Nether-API i assume inconsequential
    Updated PotionControl, inconsequential
    Updated BetterSnowVillages, inconsequential as far as i can see
    Updated SRPMixins
        less armor shredding from sentries etc (now only if attack succeeds)
        makes biome fog smoother (thanks landon!)
        fixes adaptation reset recipe in dregora

--- Oct 21 2026 ---

#2: Just updated FermiumBooter bc it lead to crashes on servers. 
No need to reinstall if you have Oct21 already, just click the Update button on fermiumbooter in curseforge app 

Biggest change is probably all the new quests by Hussarar and Iqurys Broken Armor rendering
Ppl will also like the 2x reduced swerve of nausea/blindness/inebriated
Also added the new configpack 'Starter Races.zip', made from the remnants of ShyCraft

Mods
    Updated EnchantmentControl
        fixed some lycanites equipment enchantments
        fixed upgraded potentials allowing to re-enchant
    Updated NischiTweaker, now on curseforge
        only 15% chance to get comprehension
        fixed comprehension scaling on higher potion lvls
        fixed L menu stealth damage checking weirdly for not being seen
        added all the mixins from zenutils mixins
        increased frost walker radius by x1.75
    Updated UnHideFlags
        fixes cobalt shield and some other item tooltips rendering weird
    Updated Ice and Fire
        fixes myrmex hive gen wrecking servers in skyblock-esque worlds
    Updated Wearable Backpacks, now prioritises carryon over placing the backpack
    Switched InControl to fonnys InControl Continuation
    Added Iqurys Silly Armor Render, shows armor being destroyed visually and some other silly easter eggs
    Added cdstks Big XP Orb for high lvl bosses
    Added cdstks Scaling Health Issues, im not sure yet what it does, we will see :3
    Updated PotionControl, slightly more performant
    Updated Amphimod, from what ive seen it adds better amphi animations and streamlined behavior
    Updated EagleMixin, fixes crossbow skellies (thanks fresh-Glitch!)
    Updated Nether-API, unsure if its gonna break anything
    Updated FermiumMixins with various fixes by fresh-Glitch, thanks!
        fixes large packets kicking players
        fixes rightclick pickup not working if theres no block behind the item
        fixes dshuds rendering light levels through blocks (F7+F3+A abuse)
        fixes first aid health sometimes being desynced (on logins etc)
    Updated FermiumBooter
        faster startup time
        huge backbone change that won't affect any current mods but all future mods
    Whatever: Updated JEI, Gibbed, FermiumBooter, RLFoliage, AAAM, RLCombat, XPFromHarvest
    Switched to RLMixins from curseforge, there was no reason to use indev

Config
    Allowed Diamonds Everywhere on Lyca pickaxe tools
    buffed trueshot/klutz. now +50% projectile dmg per lvl (-45% for klutz)
    Hussarar added A LOT of new betterquests
    pondering orb now gives 1 xp every 5 staring seconds (was 20)
    nerfed lyca equipment meta, changes by cdstk that were already present in shycraft (warg, xaphan, vespid, raidra)
    made snow villages 2x more rare, prob could be even more rare
    made evasion not bad by removing its random hop mechanic, taken from shycraft
    copied over some shycraft T&B cfgs
        increased dmg of taurus stampede, dragon breaths and elf power shot
        allow elf to use any bow for charged shots
        dwarf immune to inebriated
        more barehanded items for faelis
        reduced xp for dwarf mining

Scripts
    reduced player nausea/blindness/inebriated movement by 2x
    fixed bloodmoon phase lock accidentally only checking the first player that logged in in multiplayer
    moved all zenutils mixins to nischitweaker
    fixed new smelting recipes to accept any durability for items
    changed dragonbone lockpick recipe to require 1 witherbone and 3 dragonbones

Structures
    fixed some structures generating overstacked inkwells and reduced the general chance a bit

ResourcePacks
    Added Diegetic GUIs for RLCraft by ShionBryan (disabled by default)

Dregora
    fixed lycas having almost infinite lvls if wearing secret gear with Vitality enchant (not Str Vit)

Configpacks
    deprecated ShyCraft as a separate modpack 
        is now a configpack called "Starter Races.zip" allowing to start with a hopefully somewhat balanced starting race
    Fixed preems & ancients not spawning in unparasited
        !!! existing worlds need to delete saves/myworld/data/srparasites_global_data_someUUID.dat !!!
    fixed dregora unparasited not spawning parasites in underneath/LC...

--- Oct 3 2026 ---

Another maintenance update, mainly this quick bc of crashy Dregora biomes

Mods
    Updated Luckified, now shows rolled lvls
    Updated AAAM, now marks enchants on the clientside again
    Updated NischiTweaker, now allows to add Distant Horizons

Config
    Added Reskillable Magic 16 requirement to pondering orb
    Added villager chat line by ihaspopcorn "My father was a humble librarian, until one day he was buried underground by an adventurer. It was for safekeeping they said..."
    Removed all hardcoded qualities on reccomplex loottables (ever found that worthless stone axe?)
    Fixed Shivaxi Monument neutral dragon eye not working (hopefully)
    Added inkwells to various loot pools and to villager trades
    Hid various unused items in jei (thanks hussarar!)

Scripts
    Removed a lot of BetterEnd items (thanks hussarar!)
    fixed i&f cocka+amphi not working on betterquesting tame quests (thanks fresh-Glitch!)

Dregora
    Updated DregoraRL to fix more crashy areas

Configpacks
    Added NoFlyZone, pushed by hussarar
    HCC now also disallows stone+wooden scythes (ty hussarar)
    Disabled LC phase lock in unparasited. apparently lots of things wrong with unparasited LC... is a todo

Added version tag to released zips so its easier to see what is what. lets hope it works

--- Sept 30 2026 ---

Small maintenance update but also a nice little addition in enchantertools

Mod
    Added Enchanter Tools by SirSquidly
        - adds pondering orb. stare into it (not too long!) to get xp, right click it to reroll enchants
        - adds comprehension effect given by xp bottles, increases xp gain, unwineable
        - adds currently unused enchanted inkwells, basically enchanted books with infinite uses
    Updated AAAM, JEI Want That and Better Snow Villages which all interacted with my stupid AAAM update
        - which made librarian markers not work anymore
        - and some jeiwt things
        - etc idk just update
    Updated NischiTweaker, nothing relevant for this pack

Configs
    made anvils act the same in creative as in survival
    made tremor spawning respect the mob cap (you can prob still farm them if you drain the mob cap)

Dregora
    Updated OTG
        will now hopefully log what files are broken so we can fix them
    Fixed vitality enchant appearing everywhere again...

Configpacks
    omega now correctly resets phase on death
    unparasited now has normal rlcraft mainmenu +loading screens
    unparasited now doesnt have skyHighPara spawner (adapted yelloweyes+overseers at high altitude at night)
    allmobsblightetc now has 40% infernals 10% champions and 50% "only" blights (i think). want to have 80% infernal and 20% champ but need to spend more time on it 

--- Sept 27 2026 ---

Mod
    Update SME to release version 1.0.9
        fixes CoP x Disarmament deleting items if inventory full
        fixes Mortalitas making weapon animate weirdly
        fixes players being deconstructable (old SME didnt have that either)
    Updated PotionControl
        now depends on betterconfig and removes more unused potiontypes
    Updated EnchantmentControl
        now depends on betterconfig, no ingame change
    Updated EagleMixins
        fixes cure being wineable+kept
        makes some fog render better idk, thanks to Landon
    Re-Re-Added BetterConfig again again
    Added Better Snow Villages by cdstk with suggested configs
    Updated Mind Palaces
        stay forever in MP if traveling to Waystone in MP
        fixes being on fire when getting kicked from MP
    Updated voicechat and jei shrug
    Remove ConfigAnytime clone jar
    Added NischiTweaker
        gives Champions a maximum added dmg cap per tier (+50 to +750)
        replaces ConfigAnytime requirement in ZenUtils and Baubley Elytra with the copy that ZenUtils has internally
    Updated AAAM
        now depends on betterconfig, easier use of ingame config
    Updated FermiumBooter, allows dependent mods to not require a coremod

Configs
    Infernalmobs now finally also can drop scythes
    Re-enabled a performance option in foamfix that having off might have contributed to quite some lag 
    Removed carbonconfig hotkeys (dependency viewer on numpad 1 and some other)
    Fixed some images not being readable on linux (betterquesting and some antiqueatlas tiles), thanks Fresh-glitch!

Scripts
    Fix me breaking potion recipes in JEI, finally show correctly again
    Allow to craft Greater XP Tome with any Tome, keeping XP (thanks Fresh-glitch)
        also added more mixins to allow xp tome to be able to store even more xp if ppl change cfg
    Made Curse Break ancient tomes actually work with offhand rightclick
    Allow to smelt shears, iron bars, iron doors and iron trapdoors
    Made undershirt and broken heart more lenient (thanks cdstk!): 
        removed max 1k total dmg threshold 
        and min 2 hearts per part requirement,
        also guaranteed at least 2 broken heart procs even when getting hit insanely hard

Resourcepacks
    Updated RLEnchantedBooks, now finally got textures for ALL of the enchants pog! thanks to Artsy for making them and to KameiB for hooking them up!

Structures
    copied over the modified nether city + new end city structures from dregora to base. this should fix end city golem, its blight spectres, apollyon boss etc     

Dregora
    Updated DregoraRL
        fixes various crashy biomes
        according to eagle this should make it less wasteland-ey
        various crashfixes and idk man lots of stuff eagle and meldexun did
    Update UnHideFlags, now showing hidden tooltips in a more immersive way
    Update EagleMixins, fixes teleporters when entering with teleportsickness (only works for fresh discovered teleporters)
    Nerfed Mob Arson some more
        no more "burning mob shoots flaming arrow"
        lower chance to ignite on collision with burning mob to 10% (from 30%)
    Updated OTG
        Fix OreGen crash
        Hopefully fix generating broken structures
    Made some boss-like mobs not be able to pinata
    Re-enabled Vitality for those two silly special items
    Removed parasite phaselock in underneath (so preeminents can spawn)
    Increased parasite stats to dregora original stats (2x armor, 1.5x hp and dmg) in the para-allowed biomes of default dregora

Configpacks
    Added "All Mobs are Blight Infernal Champions" pack, cant recommend
    Fixed normal HCC spawnradius being 0 (thanks Fresh-glitch)
    Omega will now also reset phase + phaselock on death (thanks Urkelbro!)
    Fixed Dregora Unparasited parasite spawning conditions (and related configs) to hopefully work just like Dregora
    Fixed Dregora Doomlike dungeon spawning conditions not being set correctly
    Fixed Dregora missing parasite block breaking blacklists (dimstack, special concrete etc)
    Set Dregora parasite mob caps back to 70 + 30 x playercount (iqury had it on 0 + 120 x playercount)
    Fixed dregora configpacks losing some dregora specific changes (infernalmobs/scalinghealth)

Servers
    Added server_install.py and server_start.sh for ppl wanting to set up a server from scratch, 
    And updated server_readme.md accordingly

--- Sept 9 2026 ---

Fixed Greater XP Tome, all old instances were bugged and now they will be even more bugged
I suggest to just empty them and throw them away, make new ones.
Sorry for that.

Mod changes
    Updated Wearable Backpacks, now no more carryon desync
    Updated lycatweaks - hotfix for a memleak and some other small issues
    Updated VCFix - Fixed common dregora worldgen crash "TileWhatever cannot be cast to TileWhateverelse"
    Updated voicechat
    Re-removed betterconfig, its crashing on servers, waiting for update soon

Config changes
    Enabled thirst saturation meter
    Fixed rain in the nether and in deserts (breh)

Resourcepacks
    Updated RL Enchanted Books by kamei & artsy, now includes trampling, sly strike and brute force

Scripts
    Saws are now repairable, golden saws, hasty pickaxe and obby harvester now get golden osmosis
    Fixed sometimes throwing out an extra crate when placing+autorefilling them (especially with multiplayer lag)
    Fixed MP Temperature, this time for real
    Fixed rare crash in setbonus
    Disabled Backpack redying changing bauble modifier
    Fixed greater xp tome by reducing its capacity, was a short overflow (no max dura above 32767 allowed)

Dregora specifics
    Added UnHideFlags
    Disabled MobArson fire block spread mechanic
    Readd Barrier Block as MP wall

--- Sept 4 2026 #3 ---

Hotfix again?!

Reverted RLTweaker back to March version, was removing all mobs you hit from softcrash

--- Sept 4 2026 #2 ---

Hotfix

Updated EnchantmentControl to fix it crashing the game even more than before in dregora
Temporarily set MP blocks back to bedrock from barrier in dregora
Fixed Greater XP Tome display name

--- Sept 4 2026 ---

Mod changes
    Added Salutation (+library Carbon Config) for command autocompletion
    Updated SME, fixes smelter not working with sand
    Updated DLDungeons (no relevant change)
    Updated Trinkets&Baubles (server side crash fix)
    Removed controllable (no one uses it, shiv wont use it in 2.10, its annoying for server setup)
    Readded betterconfig
    Updated LycaTweaks, thanks cd!
        changed dungeon boss order/balance
        fixed crop+ore spawner working on srp blocks that arent crops/ores
    Updated EnchantmentControl
        fixes a small thing for loottables in dregora
    Updated FermiumMixins
        fixes (remote/integrated) server crash when respawning without a bed
        fixes netherapi changing how respawning works when in other dimensions
    Updated RLTweaker
        adds a memory leak fix and might fix investigative AI to work better
    Updated Mind Palaces, no more mining the walls
    Updated json paintings, prob irrelevant for us
    Updated rlsocketed 
        now sockets on bs weapons, spartan crossbows, defiled ranged weaps and tridents
        i fixed this in april, i just failed to fix it correctly...

Config
    fixed temperature in MP dimension (thanks crafty!)
    fixed wrath pendant sometimes dropping twice from amal (thanks cd!)
    hid lvl 7-10 lure blocks from jei
    hid socketing tool from jei
    no more banshees in magical biomes (parity with dregora, idk if we even have magical biomes)
    disabled tropical slimes entirely, were heavily overspawning in dregora jungles for some reason

Scripts
    Fixed CT complaint (mod_lavacow:holy_grenade) at world load in non-dregora
    Added hoppergobrrew.zs, an adaptation of my second oldest mod that never got released
        brewing barrels now have directional hopper support
            up: new juice
            side: old wine
            back/front: glass bottles to catch freshly made new wine
            down: all 3 output slots
    smelt empty buckets to 1 iron ingot
    added greater xp tome, holds 120 lvls
    fixed ender staff cooldown handling
    fixed ebwiz wizards dropping robes/wand with looting

Resourcepacks
    added grippis RLDarkMode, default not enabled
    updated shionbryans rlanimated and rlmushroom

Localization + Tooltips
    Added Localization to BetterQuesting quests - thanks to KameiB!
    Made carcass tooltip slightly clearer

Dregora-specifics
    Made ravine around teleporter render as lava
    No skyhighPara spawns in abyssal rift --> too annoying
    Fixed brutal coin drops from lyca bosses being looting dependent (thanks cd!)
    Reduced loot table radiation (bunkers) to eagle values

--- Aug 21 2026 ---

Mod changes
    Updated LycaTweaks
        lyca mob piercing shouldn't fuck you as much anymore, was bugged
    Updated Socketed
        fixed an issue that made various gems not work
    Updated Trinkets
    Updated jei
    Updated fermiumbooter
    removed betterconfig temporarily (until next version)

Resource Packs
    Added ShionBryan BetterRocks and updated their RLMushrooms

Config changes
    Nerfed strength to +2 per lvl
    Buffed Health Boost to +15% (op1) HP per lvl (instead of +2 hearts per lvl)
    Re-enabled Bless & Curse as they are used by bookwyrm meat
    Allowed taurus ring to be reforged
    Added default voicechat server cfg so thats automated
    Temporarily disabled srpmixins voicechat plugin (parasites hear you) until i got that stupid bug figured out

Scripts
    Add saddle to leather knife recipe

Dregora Parasited parity with normal Dregora
    Re-enabled eaglemixins potions (contaminated etc)
    Unregister FUR enchants AGAIN
    Fixed dragon eye not finding dregora ores
    Made structs with TNT not blow up on chunk gen
    Fixed NPE spam in chat when close to abyssal rift (feel like i fixed that 4 times by now, surely this time right)
    Made parasites ignore bookwyrms again
    Disabled srpmixins armor+bow evolution, eaglemixins has its own
    Re-fixed para biome sometimes just turning to gravel
    switched adaptation reset recipe from script one to srpmixins one

Config Packs
    Made Unparasited LC biome gen normal again (no para biome!)

--- Aug 14 2026 ---

This is mostly a hotfix update, but theres some nice things in here as well, such as
    Trinkets and Baubles update
    High Lvl Lyca end Bosses drop Socket items (thanks ShyCraft team!)
    Dregora Lyca End Bosses also drop Brutal Coins

Mod changes
    Updated Trinkets to release version
    Updated LycaTweaks (no more falling lyca riders in dregora)
    Updated voicechat & jei

Resource Packs
    Added Animated Textures for RLCraft and RLCraft 3D Mushrooms by ShionBryan
    Added ThiccPixieDust by Iqury (disabled by default, also makes the two Stones of Inertia bigger)
    Sorted resourcepacks so Jappa beats ShionBryan (because i like it like that, feel free to change)

Config changes
    more raw meat has parasites+hunger chance now
    fixed bettermineshaft log complaints (presumably), by eagle
    added lightning dragon and SRP stuff to bounties, by eagle

Localisation
    localised set bonus, by kamei, was already in dregora
    localised additional socketed gems
    corrected subject hist/bio/geo descriptions

Scripts
    removed bonus rolls for wolf armor, now not luck dependent anymore (finally)
    high lvl lyca bosses (raho 2000, asmo 1000, amal 500) now drop 3-9 random sockets, double if variant, script adapted by shycraft

Dregora specifics
    re-disabled FUR enchants
    fixed observers blowing up brutal tower outside
    lyca bosses drop 2 brutal coins (4 if variant)
    updated pinatamobs, viraltracker, contentcreator to newest versions

ShyCraft specifics
    fixed race affinity override not applying
    fixed loadingscreen change not applying

Config Packs
    now all packs are in the same release (Parasited, Dregora, ShyCraft)
    config packs are now inside the modpack zips and can just be directly extracted at the spot they are at
    fixed dregora versions of the config packs
        corrected scalingdiff difficulty scaling by distance (1 diff per 2k blocks)
        corrected parasite spawning in overworld

--- Aug 07 2026 ---

Mod changes
    updated trinkets jar
    updated testdummy to 2.0.7 (indev jar until its on cf) fixing a dupe
    updated reccomplex to fix some 2014 style potential exploits
    updated betterconfig
    updated lycatweaks, pets now lvl by taking/dealing dmg and various other stuff
    updated srpmixins, enchctrl, jeiwt, worn horseshoes

Config changes
    reduced betterend biomes even more (now 2:1 vanilla end to betterend)
    made dummy immune to coth
    doubled traverse findbiome timeout (30s)
    fixed more potential container dupes
    using eagles (/meldexuns) structure cleanup settings for rltweaker, not sure if that's gonna be fine
    added default morpheus cfg with 33% sleep percentage for server owners
    added a possibly minimal inspirations fix idk
    enabled chunkloading fix by rltweaker, idk why it wasn't enabled yet
    removed default chain skirt recipe (6 bronze ingots...)
    made it rain less often

Scripts
    moved shulker rightclick dropoff zenutils mixin to clientside only to fix server complaint
    added magikarp +10 luck tooltip
    coffee can now be brewed in cauldron (dyed water now only if cauldron not boiling), this is for SupremeArtofWar
    fixed Y menu "more wheat" perk giving wheat on not fully grown wheat blocks
    clocks and compasses can also be smelted now, giving 2 ingots each
    readded default milk cauldron brewing recipes (gold apple -> cure, ferm spider eye -> dispel)
    fixed rtg x cherry grove compat mixin
    fixed rare issue with new obby skull recipe (thanks blake/pvpete for report), not sure if that fully works yet
    reduced thirst loss when attacking (only on actual hits now) thanks cdstk for the mixin

Config Packs
    re-enabled RTG as default worldtype for HCC as its now working with cherry grove
    added Dregora Parasited in a different git branch


--- July 25 2026 ---

Mod changes
    updated srpmixins
        changed adaptation dmg reduction and fire damage multiplier when wearing liv/sent armor while burning. 
            now 2x dmg (was 4x) and 50% reduced adaptation effect (was 100% reduced) when burning
        fixed lang key issue with sentient maul and all lances, should now display correctly
        fixed remote server soft-crash logspam from srpextra 0.6.x damageAni field missing
        bosses with COTH will now still drop loot
    updated enchantmentcontrol
        enchantments that dont make the enchants on the left item better won't cost anything anymore (ex prot 4 + prot 4 or sharp 3 + sharp 1)
    updated mindpalaces
        share mind palaces with /mindpalaces dream with xyz or dream alone to leave.
    updated trinkets to newest indev version
    updated jei want that
    updated lycanitestweaks
    updated Artsy's AnimEmis DefiledLands + SRParasites
    minor updates:
        updated zenutils to 1.27.5 (cant continue to update past 1.27.5 bc 1.28+ uses new mixinbooter 11+ features. but thats fine)
        updated jei
        updated baubley elytra
        updated atlas lib
        updated ddd
        updated ebwizardry
        updated voicechat
    added save my ankh shield by cdstk

Config changes
    SRP: this all is trying to make point progression "at will" easier when ppl want to go to LC
        removed point reduction when killing "real" parasites
            now only on assim (-1) and feral (-5)
            thanks to lynch for suggestion
        reduced infestation penalty minimum phase to 3 (was 4). kill beckons around you or else
        dispatcher nidus failing to spawn (bc near other nexus) gives stacking pivot effect (max lvl 10) on surrounding paras, increasing points
        readded nexus point penalty multiplier (x3), also happens when nidus fail to spawn dispatchers
        increased merge penalty when moving flesh (from assims) merges to primitive paras (500, was 10)
    socketable items
        increase myrmex+dragon gear loot chance
            especially with luck
            TODO: still missing quality (=weight per luck) entry on dragonbone+dragonsteel, also dragonbone in simple dragon nest chests
    re-added milk :3
    lycatweaks
        auto updated lycatweaks cfg
        ill regret this - lycatweaks bloodmoon spawners
            these are changes that happen automatically from having loadDefault (except when loadDefault disables the spawners except for one)
            idk what these do but presumably make bloodmoons worse :shrug:

Scripts
    add OE logspam fix via zenutils (was srpmixins)
    fixed quark shulker dropoff not working in some scenarios
    created various configs for crafttweaker scripts in parasited.cfg

Config Packs
    migrated to "config pack creator", a set of python scripts that create and publish all config packs through yaml diff files through a github publish workflow
    will update shycraft 1.2.3 to newest parasited soon

Structures
    reviewed many new structures for parasited, thanks for the send-ins! 
        their generation conditions and loot arent set yet, so wont be included in this update
        feel free to send more thematic structs using dread, parasite, oceanic, betterend, cherry or other block palettes 
        (dont mix mods too much though)

Docs
    Created readme_if_it_lags.txt
    changed direct connect server to nischhelm.com

--- June 13 2026 ---

Mod Updates
    updated wornhorseshoes, adds horse stat display in Neat hp bar. also slightly increases horse spawn speed stat (+2 b/s on avg) and varied undead horse spawn speed
    update potioncontrol, mainly fixes amalgalich issue (packet spam=lag)
    update indev fermiummixins, fix quality tools reforging station overlay issue and add threshold for autosave logging
    update betterend to indev version, added fix for chest rendering being broken (trapped x normal)
    update enchantmentcontrol, removes air requirement from around ench table, fixes some oceanic expanse loot
    update wearable backpacks rlcraft to fix the issue that was previously fixed with a zenutilsmixin
    update phantoms, same code but from cf now
Config changes
    fix netherapi betternether generation. still not exactly as it was before but should be way closer
    added block blacklist for Mine spell (also black hole and phase step), currently only chests+spawners
    added various bauble destroy recipes suggested by drtehnix (knife for toolbelt+backpack, dont snip away your items, furnace for emerald ring/amulet, miners ring, potion rings, crown)
    added even more knife+furnace recipes, for NTP tools, for horseshoes, hippogryph armor, some baubles and quilted wool->string)
    fixed getting water/splash tipped arrows from empty cauldrons (and from empty/water/mundane/thick/awkward filled cauldrons)
Addons
    no changes to last version, use [those](https://github.com/Nischhelm/RLCraftParasited/releases/tag/Jun6-2026)

--- June 6 2026 ---

Config changes
    add reskillable req for blood anvil (building 24)
    reduced blood anvil repair cost from 100 to 80 (did you know theres been a crafting recipe)
    nerf infernals, now +20% health per modifier, was +100%
    moved around GUI elements to make the gui look better (ebwiz spell, xat mana bar, potion display, default disabled togglesneak, hcc difficulty meter)
    started to tweak spells, started with heal spells (WIP, changes might not make it). also added default properties for all spells
    zenutilsmixin: allowed pixies to spawn 20 blocks higher (max 110) so they can spawn in some parts of cherry groves
    ebwiz summons are coth immune, wizards turn to witch/evoker
    removed various fully unused configs mostly inherited from rlcraft
    zenutilsmixin: fix rare ungenned loottable backpack crash
    removed all ebwiz pots and some others from R:MB
    fixed issue with missing mainmenu background
Mod Updates
    updated enchantmentcontrol: fix upg pot issue and underline first enchant of multi enchant itemstacks (not ench books, is that needed?), fix issue with anvil use cost scaling
    update fermiummixins, remove log spam
    update socketed, hopefully fixes multiplayer random kicks due to CME
    update srpmixins, fix serverside logspam from srpextra 0.6.2
    update iceandfire, dragons drink coffee, bottled dragonbreath
    updated lycanitestweaks. so many changes i havent read them all. read here: https://github.com/Nischhelm/RLCraftParasited/pull/4 and cf file changelogs for 1.0.16 and 1.0.16.1
    updated xat to 0.33.3 indev to fix some issues and hopefully not get more
    updated dramatictrees, zenutils, voicechat and netherapi hoping for the best
Mod Changes
    reverted fluidlogged change: replaced fluidlogged, alfheim, red-core back with phosphor & phosphor crash fix
    added oauth to fix smp relogs failing saying the session is invalid
    removed advanced hookshots (pudge hook etc) and its lib forgeendertech
Addons
    added shycraft override folder to create shycraft from current parasited. will see if i can keep it up to date. 
        right now similar to 1.2.2, depending what base you use 
        (correct would prob be a mix of may24-2026 release + cherrypicked commits: 5b7f32b, 7709aa9, d68e2ff, c3b40e6)
    updated server installer readme
    updated hcc installer zip
    updated omega server installer zip    

--- May 24 2026 ---

Featured
    changed repair cost scaling using enchantmentcontrol
        now 0 1 4 9 16 25 36 as opposed 
        to  0 1 3 7 15 31 63 
        so it is first slightly more, then from 25 onwards dramatically less
    enabled grapplemod ender staff (magic 16, 3s cooldown. dont kill yourself)

Mods
    removed anvilpatch (now done by enchantmentcontrol)
    removed xp cost (done by jei wt instead)
    replaced phosphor (+crash fix) with alfheim (+red core)
    added fluidlogged (lets hope it doesnt break)
    updated zenutils, ebwizardry, jeiwt, voicechat, crafttweaker, phantoms, enchantmentcontrol
    updated potioncontrol: mobs show their potion effects now

Branding
    added custom loading screen and various main menu backgrounds by iqury from 2024
    added custom game icon (nischhSkull for now)
    added direct connect link to parasited.modded.fun

Configs
    PotionCore
        fixed simplediff parasites being a buff, now a debuff
        fixed srp rage being a debuff, now a buff
    EBWiz
        added reskillable requirements for ebwiz wands (6, 12, 18, 24)
        disabled flamecatcher spell (had forgotten that one)
        disabled some vanilla mob summon spells (zombies/skellie variants, spider, iron golem)
        started to work on balancing skills (doesnt get loaded yet)
    SRP/SRPMixins
        allowed feralized mobs to despawn after 20 minutes (same as assimilated already)
        fixed cooldown and min/max days per phase depending on server time instead of play time
        nerfed foster effect (by colony carriers) by a lot
        gave feral endermen in the end the same treatment as simmermen before them
        made parasites 3x weaker against lightning spells, and unable to adapt to fire spells
        disabled adaptation of sentient armor to spell dmg types
    Quark
        disabled invalid slot rendering
        fix crates being in shulker box preview woops
    Various
        reenabled colored end skies from betterend
        disabled rlfoliage shortgrass feature (annoying)
        disabled even more never used hotkeys
        added 20% attack evade chance on fairies

hcc
    reenabled myrmex + myrmex stinger weapons (werent supposed to be disabled)

updated hcc + omega zips, added unparasited zip

--- May 01 2026 ---

Added JEI Want That - highlights location of various jei-bookmarked (left side) and config defined entities, blocks etc. in the world. feels almost cheaty
Add Replay Mod Lock Fix by Iqury - for those using Replay Mod with RLCraft not being able to use lockpicks
race weapon affinity +25% dmg now at least +3 dmg.
Moved Master Key drop from Shivaxi to Shivaxi Dragon
EBWiz
    Made EBWiz baubles more rare (from shrines, the ones that summon wizards)
    removed "Progression: x/0" tooltip from wands
Crafting
    Nerfed dragonbone lockpick recipe because they are so close to unbreakable. Now 4 bones = 4 PICKS
    Added crafting recipe for Blood Anvil (uses 2 sentient cores and 31 dragonsteel of one type... sorry it just fits to well)
    Added reforging material (emerald) and Set Bonus to emerald armor (you wont get it)
    fixed obby skull recipe exploit
Socketed
    Fixed various items not being socketable at all (BS items, SW crossbows, defiledlands items, trident)
    InfernalMobs can now drop socketed items (higher chance on stronger ones)
    Increase Mob Loot socket chance from 0.2 to 0.4
    Removed some debug Socketed gems (Scarlite, Magma Block, Emerald Block)
    Loot in Doomlikes, Roguelikes and Recurrent Complex Structures will now have a chance to generate with sockets
Biomes
    Made Cherry biome appear in atlas as the biomes'o'plenty cherry biome tile from Golrith (2015)
    Made normal end biome more common (from 5% vanilla end biome to ~40%) to make betterend less jarring and hopefully increase end structure count
SRParasites
    copy over sneak+invis swap from rlcraft 2.10. this makes parasites way more aware even with sneaking+invis. feedback requested. might need to be smth in the middle.
    increased champion+infernalmob base chances in LC for parasites when phase >= 9 by 50%
    removed sleep phase point penalty. sleep as much as you want (thanks for suggestion by iqury)
    reduced max adaptation of most parasites. now only stage 4 dispatcher/beckon can 100% adapt to dmgs (thanks for suggestion by iqury)
    reduced node spread max range to max 400 (effects 800) (thanks for suggestion by iqury)
    enabled killcount plus mechanic, slowly evolving parasites from phase 3 onwards
    removed nidus point multiplier for nidus failing to create a dispatcher due to dispatcher crowding
    made parasites unable to adapt to fire type dmgs
    increased fire-induced adaptation inability window to a fully second (from half second) on parasites

The HCC pack changed due to options.txt adding some keybinds, that can be skipped
The Omega HCC Serverpack changed due to srpmixins.cfg changing

--- April 25 2026 ---

+25% dmg for certain BS+Spartan items for certain races
distinguished locks lockpicking fail sound difference between normal and "close to correct", should be more audible now
added dragonbone lockpick (normal lock 3% break chance, crafted by 4 dragonbones)
modified LC loot a bit, dragonsteel gear now in dwarf chests
updated default keybinds to be less overlappy

--- April 22 2026 ---

Hotfix for some Long + Strong potions not being brewable (woops)
Also removed some  more useless potions

--- April 20 2026 ---

Added HCC and Omega Server configs to installer zip. See each ones readme for installation guide
Added Description of mod in readme.md, nicely presented on https://github.com/Nischhelm/RLCraftParasited
Added server install guidelines in server_readme.md
Updated some SRP values
    - Changed unlock msgs
    - reduced some min phases for point penalties (ada despawn, infestation+biome spread)
    - reduced needler dmg on players (could oneshot you before)
Modify Ebwizardry
    - Removed almost two thirds of the spells
    - Remove Scrolls entirely (except Dispensers)
    - stack Arcane Tomes to 16
    - made some ebwiz potions not modifiable with wine (transience, font_of_mana, empowering_presence)
    - removed transportation stones, a system used by a single spell that i removed
    - removed discovery eyeglass bauble, idk why i thought it was a good idea to keep it, i disabled the discovery mode
Fixes
    - Update EnchantmentControl to fix Incompatibilities of Smite etc
    - Fixed dragonbone items being in myrmex loot pools

--- April 17 2026 ---

Added PotionControl
    for now mostly to unregister some potions and potion types 
    also fixes amplifiers in gui
Fixed Phantoms spawning every night
Disable gibbed for Assimilated Horses (invisible bombs)
Added Pixies to Cherry Groves
Added Master Spells loot entries to all LC transformation ring chests
Allowed Offhand Nunchaku (thought i did already weird)
Increased musket loading speed (credits to ShyPlox, have fun getting a musket)
Added (potentially socketed) myrmex gear to myrmex hive loot tables
Added (potentially socketed) dragonbone gear to LC dragon ring loot table
updated various mods for no big impact (aaam, ev.nunchaku, voicechat)
cleaned up brewing.zs, to be moved to potioncontrol potiontype jsons


--- April 8 2026 ---

Added Electroblobs Wizardry
with the following modifications:
    disabled discovery mode for spells (will directly see which one on book/scroll)
    disabled wand progression, now only through arcana tomes (TODO: remove tooltip "Progression: 0/0")
    multiplied player spell dmg globally by 2
    enabled ebwiz DDD compat idk what its gonna do
    disallow multiple of the same spell on a wand
    reduce wand spell slot count to 3 (from 5)
    removed pocket workbench/furnace (mainly bc losing items)
    removed flesh buffs
    removed 3 protection enchantments
    removed all baubles except for 6
    removed all 10 million types of wizard armor and their upgrades
    removed all 4 bombs
    removed blank scrolls
    removed antique atlas (marking ebwiz structs) compat
    blacklisted lyca end bosses from being mind controlled. TODO: this list prob needs more entries
    made all ebwiz structs about 1.5x more rare
    made ebwiz loot more rare by removing it from most vanilla loot pools. TODO: master spells in LC chests, rn only wizard traders, maybe remove from there
    modified wizard trades to only be spells + wands, nothing else
    modified wizard trade token to be any of ruby/sapphire/amethyst/diamond/emerald
    TODO: remove all scrolls? bit of an item bloat for questionable benefit
    TODO: well... the spells...

--- April 6 2026 ---

Updated Trinkets & Baubles
    added taurus race (ring in dragon ring chests)
    split dragon race in fire/ice/lightning dragon races with respective rings+gems
Fixed two issues i couldnt fully get behind but didnt happen anymore after turning them off:
    - trueshot compat of lycatweaks spamming my log to 200mb
    - rltweaker chunk cache path finding fix stopped my server from doing anything when loading some reccomplex structs
Nerfed EnchantmentControl Re-enchanting to only be allowed on not yet anviled items

--- April 5 2026 ---

copypasted socketed stuff from RLCraft 2.10 v2
enabled re-enchanting system (once for pre-enchanted loot, 15% to allow to enchant again)
replaced SME with indev version (compat with enchantmentcontrol, also cap purging blade multi)
enabled unbreakable extended roguelike novelties + spawn johnny
nerf luckified (lucky loot / max roll loot, enchant focus per luck), to be in parity with RLCraft 2.10
disable wandering cyclops
fixed minor editableedibles + ddd config issues
disabled spawn light check for parasites in end
fixed enchantmentcontrol disabling SWORD enchants woops

--- April 4 2026 ---

added enchantmentcontrol
    disabled various enchants entirely
        water aspect
        rune:resurrection
        all bs shield
        all switchbow
        bs smelting disarm  fling penetration
    removed various enchants from librarians
        defiled guns
        trident
        locks
        bs combo bash assassinate
        spartan throwing
    some simplifications to applicability 
        all battle axes same (includes srp axes)
        crossbow
        shield
    some simplifications to incompatible chart
        only one of depthstrider swiftswimming frostwalk or magmawalk
        infinity compat with advmending but not mending
    add blood anvil (not yet accessible in survival)
    add JEI info cards to enchantments
    preview enchantment clue in etable

added creeperconfetti, 2% chance
add phantoms trollface emoji

removed dynamic raw ores, 2.10 ditched it

update togglesneak so no one complains anymore
update mindpalaces, fixes origPos sometimes not being saved and allows to modify x y z size of MP independently
update wornhorseshoes, zombie+skeleton horses with armor, zombie rider spawning chance
update srpmixins, add simple voice chat sound detection system (enable mic!) and fix inf dispatchers
update aaam, end void doesn't crop out with tile edges anymore, automark roguelikes

fix cherryon chest boat dupe by disabling those the feature entirely
disable eaglemixins auto dismount on lightning dmg or more than 6 dmg
fix anim emis inf blue not being enabled by default

--- Mar 15 2026 ---

added cherryon (armor trims, cherry grove, archeology)
added everything nunchaku by cdstk (auto attacking for all weapons, left+rightclick)
added gibbed by fonny (get gibbed)
added i hate ghostblocks by cdstk (no more ghostblocks)
added eaglemixins for slow air refill after diving and for zombies+skellies having random equipment

added various changes by 2.10 alpha v1.0 and v1.1, now up to date with that version except for blood particles + socketed
added potion descriptions. many descriptions are missing for now, but thats already ready for next release
allow shared mind palace
enabled quark search bar
fixed myrmex and updated i&f (various changes and a big blue dragon)
changed how ddd discs are acquired (creeper kills skellie)
disable some oceanic expanse enchants (mobstomp, nors rebound and is_wet whatever that was called ingame)
no bloodmoon before phase 3
fixed incompat with essentials (worn horseshoes)
horseshoes can now be enchanted on table, and gold shoes from leatherworkers will always come with enchants
fixed logout on mount deleting the mount (thanks meldexun)

--- Feb 13 2026 ---

updated AAAM, I&F, LycaTweaks, TestDummy, RLFoliage
added XP Cost by Iqury
now essential mod works with worn horseshoes
updated aaam enchantment list and aarc markers
Also updated NoiseThreader, ZenUtils, VoiceChat, ShieldBreak
better end now from curseforge so zip is way less heavy
no more mounted state in mind palace

--- Jan 15 2026 ---

enabled backpack self interaction for real
fixed ddd (mostly miners ring)
updated lycatweaks bloodmoon configs by cdstk, should make it easier

--- Jan 8 2026 ---

update lycatweaks version + configs by cdstk

--- Jan 6 2026 ---

reenabled betterfoliage + FBP was off by default on accident
update srpmixins
update ddd
removed fluidlogged, rip crashes
fixed nisch.zs missing semicolon

--- Jan 3 2026 ---

enabled trueshot on blights (ranged blights hurt now!)
increased para mob cap in end (100% at phase 3, 150% at phase 4+)
decreased parasite xp in all dimensions except LC (overworld = 30%, nether/end = 70%, LC = 100%)
disabled battletowers and lyca events in Mind Palace dimension
you can now empty purified bottles into cauldrons to get empty bottles
added fluidlogged mod. you can now waterlog various blocks with various fluids! pls report issues!
readded various item tooltips
and added my own item tooltips for lures+lure components
colonies now get unlocked in phase 9 (was phase 11 woops)
update broken heart & undershirt tracker (so the LC para spawners are back to normal, might change that at some point)
allowed crux to throw tnt and other hardness 0 blocks
assim players can now spawn naturally
carcasses will only reduce phase by max 1 per carcass
you can now only use lure that belongs to phase. so rupter lure in phase 1+, assim in phase 2+, etc until biome lure (essential segment) in phase 6+
kelp and coral reef blocks will now only give items when players mine them (to reduce chunk gen lag from auto breaking kelp+coral)
increased block resistance of various quark blocks (idk what shiv wanted to do there, i just fixed his ct script, didnt work before)
entering LC for first time will now give 2 minute cooldown instead of the original 20 until phase 8 starts
living armor now evolves when TAKEing dmg instead of DEALing dmg
all living gear now only evolves when interacting with parasites
added xpcost mod by iqury. hold ctrl to see enchants on ground
disabled ddd shield calcs bc they arent setup
changed bedrock texture
enabled backpack self interaction (for now!)
enabled amphi beak+armor+inventory on the peoples request (may change)
modified startup screen :)

--- Dec 6 2025 ---

--- Oct 2 2025 ---

--- Sep 7 2025 ---

--- Jul 27 2025 --- 