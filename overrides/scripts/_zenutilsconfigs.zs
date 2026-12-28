import mods.zenutils.config.ConfigUtils;

ConfigUtils.named("parasited")
.withGui(
    ConfigUtils.createMeta("Parasited")
        .setDescription("Configs for CraftTweaker scripts of Parasited")
        .setVersion("1.0.0")
        .addAuthor("Nischhelm")
)
.category("dregora")
        .booleanValue("useDregoraRecipes", false).displayName("Use Dregora Recipes").comment("Some recipes will only be removed, as they are added differently by Dregora").add()
.add()
.category("srp")
        .rangedDouble("fireCOTHRemovalChance", 0.2, 0.0, 1.0).sliding().displayName("Fire removes COTH Chance").comment("0.2=20%").add()
.add()
.category("trinkets")
        .doubleValue("raceWeaponMulti", 1.25).displayName("Race Weapon Dmg Multi").comment("Dmg multiplier applied when a trinkets race wields a weapon of their affinity").add()
        .doubleValue("raceWeaponAddMin", 3).displayName("Race Weapon Dmg Add Min").comment("Minimum amount of extra (added) dmg applied when a trinkets race wields a weapon of their affinity").add()
        .stringArrayMap("raceWeaponAffinities", {
                "Faelis": ["claws"],
                "Dragon": ["katana", "longsword", "warhammer", "sun_war_bulwark"],
                "Taurus": ["scythe", "halberd", "glaive", "battering_ram"],
                "Titan":  ["greatsword", "mace", "ball_and_chain"],
                "Dwarf":  ["hammer", "battleaxe", "morning_star"],
                "Elf":    ["saber", "lance", "staff", "blade_staff"],
                "Goblin": ["dagger", "rapier", "flail"],
                "Fairy":  ["spear", "pike", "scimitar"],
                "Unused": ["nunchaku"]
        } as string[][string]).displayName("Race Weapon Affinities").comment("Which weapon types each trinkets race has an affinity for").add()
        .rangedDouble("fairyBlockChance", 0.2, 0.0, 1.0).sliding().displayName("Fairy Block Chance").comment("Chance to fully ignore attacks. 0.2=20%").add()
.add()
.category("magicexpert")
        .rangedDouble("cooldownReduction", 0.05, 0.0, 0.1).sliding().displayName("Cooldown Reduction").comment("Spell cooldown reduction per Magic Expert level. 0.05=-5%").add()
        .rangedDouble("castTimeReduction", 0.05, 0.0, 0.1).sliding().displayName("Cast Time Reduction").comment("Spell charge-up time reduction per Magic Expert level. 0.05=-5%").add()
        .doubleValue("rangeIncrease", 0.05).displayName("Range Increase").comment("Spell range increase per Magic Expert level. 0.05=+5%").add()
        .doubleValue("blastIncrease", 0.05).displayName("Blast Radius Increase").comment("Spell blast radius increase per Magic Expert level. 0.05=+5%").add()
        .doubleValue("durationIncrease", 0.05).displayName("Duration Increase").comment("Spell and summon duration increase per Magic Expert level. 0.05=+5%").add()
        .doubleValue("potencyIncrease", 0.02).displayName("Potency Increase").comment("Spell potency increase per Magic Expert level. Stacks with the Magic Damage skill. 0.02=+2%").add()
        .doubleValue("summonHealthIncrease", 0.05).displayName("Summon Health Increase").comment("Wizardry summon max health increase per Magic Expert level. 0.05=+5%").add()
.add()
.category("mindpalaces")
        .rangedDouble("golemWallUpgradeChance", 0.2, 0.0, 1.0).sliding().displayName("Golem Wall Upgrade Chance").comment("Chance for battletower golems to drop a mind palace wall upgrade. 0.2=20%").add()
        .rangedDouble("blightGolemRoomUpgradeChance", 0.33, 0.0, 1.0).sliding().displayName("Blight Golem Room Upgrade Chance").comment("Chance for blight battletower golems to additionally drop a mind palace room upgrade. 0.33=33%").add()
.add()
.stringValues("championFiveBooks",
        "somanyenchantments:supremesharpness",
        "somanyenchantments:supremesmite",
        "somanyenchantments:supremebaneofarthropods",
        "somanyenchantments:strengthenedvitality",
        "somanyenchantments:advancedmending",
        "somanyenchantments:advancedprotection",
        "somanyenchantments:spellbreaker",
        "somanyenchantments:penetratingedge",
        "somanyenchantments:advancedluckofthesea",
        "somanyenchantments:advancedlure",
        "somanyenchantments:advancedefficiency",
        "somanyenchantments:advancedpower",
        "somanyenchantments:ancientswordmastery",
        "somanyenchantments:ancientsealedcurses",
        "somanyenchantments:mortalitas"
      ).displayName("Champion *5 Enchant List").comment("5 Star Champions will always drop one enchanted book from this list").add()
.register();
