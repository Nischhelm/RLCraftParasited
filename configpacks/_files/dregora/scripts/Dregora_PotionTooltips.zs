import crafttweaker.potions.IPotion;

// Only adds the JEI entry if the effect is registered
function addEffect(effect as IPotion, mod as string, name as string) as void {
    if(isNull(effect)) return;
    val key = "rldregora.effect." + mod + "." + name;
    val title = key + ".name";
    val lore = key + ".lore";
    val id = "§8id: " + mod + ":" + name;
    mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: title,LocLore:[lore," ",id]}}));
}



//mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§e XXXXXXXX",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: XXXXXXXXXXXX"]}}));

//=================================
// Vanilla Effects
//=================================

addEffect(<potion:minecraft:levitation>, "minecraft", "levitation");
addEffect(<potion:minecraft:health_boost>, "minecraft", "health_boost");
addEffect(<potion:minecraft:jump_boost>, "minecraft", "jump_boost");
addEffect(<potion:minecraft:hunger>, "minecraft", "hunger");
addEffect(<potion:minecraft:poison>, "minecraft", "poison");
addEffect(<potion:minecraft:night_vision>, "minecraft", "night_vision");
addEffect(<potion:minecraft:instant_health>, "minecraft", "instant_health");
addEffect(<potion:minecraft:strength>, "minecraft", "strength");
addEffect(<potion:minecraft:speed>, "minecraft", "speed");
addEffect(<potion:minecraft:luck>, "minecraft", "luck");
addEffect(<potion:minecraft:instant_damage>, "minecraft", "instant_damage");
addEffect(<potion:minecraft:resistance>, "minecraft", "resistance");
addEffect(<potion:minecraft:nausea>, "minecraft", "nausea");
addEffect(<potion:minecraft:glowing>, "minecraft", "glowing");
addEffect(<potion:minecraft:weakness>, "minecraft", "weakness");
addEffect(<potion:minecraft:mining_fatigue>, "minecraft", "mining_fatigue");
addEffect(<potion:minecraft:invisibility>, "minecraft", "invisibility");
addEffect(<potion:minecraft:wither>, "minecraft", "wither");
addEffect(<potion:minecraft:absorption>, "minecraft", "absorption");
addEffect(<potion:minecraft:haste>, "minecraft", "haste");
addEffect(<potion:minecraft:water_breathing>, "minecraft", "water_breathing");
addEffect(<potion:minecraft:slowness>, "minecraft", "slowness");
addEffect(<potion:minecraft:saturation>, "minecraft", "saturation");
addEffect(<potion:minecraft:regeneration>, "minecraft", "regeneration");
addEffect(<potion:minecraft:blindness>, "minecraft", "blindness");
addEffect(<potion:minecraft:unluck>, "minecraft", "unluck");
addEffect(<potion:minecraft:fire_resistance>, "minecraft", "fire_resistance");

//=================================
// Charm Effects
//=================================

addEffect(<potion:charm:ender_sight>, "charm", "ender_sight");
addEffect(<potion:charm:coffee>, "charm", "coffee");

//=================================
// Potioncore Effects
//=================================

addEffect(<potion:potioncore:magic_inhibition>, "potioncore", "magic_inhibition");
addEffect(<potion:potioncore:bless>, "potioncore", "bless");
addEffect(<potion:potioncore:teleport>, "potioncore", "teleport");
addEffect(<potion:potioncore:iron_skin>, "potioncore", "iron_skin");
addEffect(<potion:potioncore:recoil>, "potioncore", "recoil");
addEffect(<potion:potioncore:drown>, "potioncore", "drown");
addEffect(<potion:potioncore:broken_magic_shield>, "potioncore", "broken_magic_shield");
addEffect(<potion:potioncore:flight>, "potioncore", "flight");
addEffect(<potion:potioncore:love>, "potioncore", "love");
addEffect(<potion:potioncore:perplexity>, "potioncore", "perplexity");
addEffect(<potion:potioncore:klutz>, "potioncore", "klutz");
addEffect(<potion:potioncore:chance>, "potioncore", "chance");
addEffect(<potion:potioncore:antidote>, "potioncore", "antidote");
addEffect(<potion:potioncore:magic_shield>, "potioncore", "magic_shield");
addEffect(<potion:potioncore:teleport_spawn>, "potioncore", "teleport_spawn");
addEffect(<potion:potioncore:revival>, "potioncore", "revival");
addEffect(<potion:potioncore:broken_armor>, "potioncore", "broken_armor");
addEffect(<potion:potioncore:magic_focus>, "potioncore", "magic_focus");
addEffect(<potion:potioncore:burst>, "potioncore", "burst");
addEffect(<potion:potioncore:teleport_surface>, "potioncore", "teleport_surface");
addEffect(<potion:potioncore:extension>, "potioncore", "extension");
addEffect(<potion:potioncore:repair>, "potioncore", "repair");
addEffect(<potion:potioncore:lightning>, "potioncore", "lightning");
addEffect(<potion:potioncore:spin>, "potioncore", "spin");
addEffect(<potion:potioncore:vulnerable>, "potioncore", "vulnerable");
addEffect(<potion:potioncore:curse>, "potioncore", "curse");
addEffect(<potion:potioncore:archery>, "potioncore", "archery");
addEffect(<potion:potioncore:fire>, "potioncore", "fire");
addEffect(<potion:potioncore:explode>, "potioncore", "explode");
addEffect(<potion:potioncore:step_up>, "potioncore", "step_up");
addEffect(<potion:potioncore:cure>, "potioncore", "cure");
addEffect(<potion:potioncore:potion_sickness>, "potioncore", "potion_sickness");
addEffect(<potion:potioncore:climb>, "potioncore", "climb");
addEffect(<potion:potioncore:solid_core>, "potioncore", "solid_core");
addEffect(<potion:potioncore:slow_fall>, "potioncore", "slow_fall");
addEffect(<potion:potioncore:reach>, "potioncore", "reach");
addEffect(<potion:potioncore:diamond_skin>, "potioncore", "diamond_skin");
addEffect(<potion:potioncore:launch>, "potioncore", "launch");
addEffect(<potion:potioncore:rust>, "potioncore", "rust");
addEffect(<potion:potioncore:invert>, "potioncore", "invert");
addEffect(<potion:potioncore:purity>, "potioncore", "purity");
addEffect(<potion:potioncore:disorganization>, "potioncore", "disorganization");
addEffect(<potion:potioncore:weight>, "potioncore", "weight");
addEffect(<potion:potioncore:dispel>, "potioncore", "dispel");

//=================================
// Rustic Effects
//=================================

// Not present in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§e XXXXXXXX",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: rustic:full"]}}));

addEffect(<potion:rustic:blazing_trail>, "rustic", "blazing_trail");
addEffect(<potion:rustic:shame>, "rustic", "shame");
addEffect(<potion:rustic:tipsy>, "rustic", "tipsy");
addEffect(<potion:rustic:feather>, "rustic", "feather");
addEffect(<potion:rustic:wither_ward>, "rustic", "wither_ward");
addEffect(<potion:rustic:magic_resistance>, "rustic", "magic_resistance");
addEffect(<potion:rustic:ironskin>, "rustic", "ironskin");

//=================================
// Quark Effects
//=================================

// Not present in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§c XXXXXXXX",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: quark:blue"]}}));
// Not present in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§c XXXXXXXX",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: quark:black"]}}));
// Not present in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§c XXXXXXXX",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: quark:white"]}}));

addEffect(<potion:quark:resilience>, "quark", "resilience"); //Missing icon

//=================================
// Simpledifficulty Effects
//=================================

addEffect(<potion:simpledifficulty:parasites>, "simpledifficulty", "parasites");
addEffect(<potion:simpledifficulty:cold_resist>, "simpledifficulty", "cold_resist");
addEffect(<potion:simpledifficulty:hypothermia>, "simpledifficulty", "hypothermia");
addEffect(<potion:simpledifficulty:heat_resist>, "simpledifficulty", "heat_resist");
addEffect(<potion:simpledifficulty:hyperthermia>, "simpledifficulty", "hyperthermia");
addEffect(<potion:simpledifficulty:thirsty>, "simpledifficulty", "thirsty");

//=================================
// Scalinghealth Effects
//=================================

addEffect(<potion:scalinghealth:bandaged>, "scalinghealth", "bandaged"); //Missing icon

//=================================
// SRParasites Effects
//=================================

addEffect(<potion:srparasites:needler>, "srparasites", "needler");
addEffect(<potion:srparasites:antimall>, "srparasites", "antimall");
addEffect(<potion:srparasites:senses>, "srparasites", "senses");
addEffect(<potion:srparasites:debar>, "srparasites", "debar");
addEffect(<potion:srparasites:pivot>, "srparasites", "pivot"); //Missing Icon
addEffect(<potion:srparasites:repel>, "srparasites", "repel");
addEffect(<potion:srparasites:bleed>, "srparasites", "bleed");
addEffect(<potion:srparasites:foster>, "srparasites", "foster");
addEffect(<potion:srparasites:link>, "srparasites", "link");
addEffect(<potion:srparasites:coth>, "srparasites", "coth");
addEffect(<potion:srparasites:viral>, "srparasites", "viral");
addEffect(<potion:srparasites:rage>, "srparasites", "rage");
addEffect(<potion:srparasites:prey>, "srparasites", "prey");
addEffect(<potion:srparasites:corrosive>, "srparasites", "corrosive");
addEffect(<potion:srparasites:fear>, "srparasites", "fear");

//=================================
// Fish Undead Effects
//=================================

addEffect(<potion:mod_lavacow:infested>, "mod_lavacow", "infested");
addEffect(<potion:mod_lavacow:fragile>, "mod_lavacow", "fragile");
addEffect(<potion:mod_lavacow:thorned>, "mod_lavacow", "thorned");
addEffect(<potion:mod_lavacow:corroded>, "mod_lavacow", "corroded");
addEffect(<potion:mod_lavacow:soiled>, "mod_lavacow", "soiled");

//=================================
// LycanitesMobs Effects
//=================================

addEffect(<potion:lycanitesmobs:paralysis>, "lycanitesmobs", "paralysis");
addEffect(<potion:lycanitesmobs:insomnia>, "lycanitesmobs", "insomnia");
addEffect(<potion:lycanitesmobs:rage>, "lycanitesmobs", "rage"); //Missing Icon
addEffect(<potion:lycanitesmobs:rejuvenation>, "lycanitesmobs", "rejuvenation");
addEffect(<potion:lycanitesmobs:cleansed>, "lycanitesmobs", "cleansed");
addEffect(<potion:lycanitesmobs:repulsion>, "lycanitesmobs", "repulsion");
addEffect(<potion:lycanitesmobs:freezeaura>, "lycanitesmobs", "freezeaura"); //Missing Icon
addEffect(<potion:lycanitesmobs:fear>, "lycanitesmobs", "fear");
addEffect(<potion:lycanitesmobs:staticaura>, "lycanitesmobs", "staticaura"); //Missing Icon
addEffect(<potion:lycanitesmobs:swiftswimming>, "lycanitesmobs", "swiftswimming");
addEffect(<potion:lycanitesmobs:smited>, "lycanitesmobs", "smited");
addEffect(<potion:lycanitesmobs:bleed>, "lycanitesmobs", "bleed");
addEffect(<potion:lycanitesmobs:leech>, "lycanitesmobs", "leech");
addEffect(<potion:lycanitesmobs:fallresist>, "lycanitesmobs", "fallresist");
addEffect(<potion:lycanitesmobs:penetration>, "lycanitesmobs", "penetration");
addEffect(<potion:lycanitesmobs:smouldering>, "lycanitesmobs", "smouldering");
addEffect(<potion:lycanitesmobs:immunization>, "lycanitesmobs", "immunization");
addEffect(<potion:lycanitesmobs:instability>, "lycanitesmobs", "instability");
addEffect(<potion:lycanitesmobs:recklessness>, "lycanitesmobs", "recklessness"); //Missing Icon
addEffect(<potion:lycanitesmobs:aphagia>, "lycanitesmobs", "aphagia");
addEffect(<potion:lycanitesmobs:envenom>, "lycanitesmobs", "envenom"); //Missing Icon
addEffect(<potion:lycanitesmobs:lifeleak>, "lycanitesmobs", "lifeleak");
addEffect(<potion:lycanitesmobs:decay>, "lycanitesmobs", "decay");
addEffect(<potion:lycanitesmobs:plague>, "lycanitesmobs", "plague");
addEffect(<potion:lycanitesmobs:weight>, "lycanitesmobs", "weight");
addEffect(<potion:lycanitesmobs:heataura>, "lycanitesmobs", "heataura"); //Missing Icon

//=================================
// Defiledlands Effects
//=================================

addEffect(<potion:defiledlands:bleeding>, "defiledlands", "bleeding");
addEffect(<potion:defiledlands:grounded>, "defiledlands", "grounded");
addEffect(<potion:defiledlands:vulnerability>, "defiledlands", "vulnerability");

//=================================
// Xat Trinkets and Baubles Effects
//=================================

if(!isNull(<potion:xat:goblin>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.goblin.name",LocLore:[
"rldregora.effect.xat.goblin.lore.0",
"rldregora.effect.xat.goblin.lore.1",
"rldregora.effect.xat.goblin.lore.2",
"rldregora.effect.xat.goblin.lore.3",
"rldregora.effect.xat.goblin.lore.4",
"rldregora.effect.xat.goblin.lore.5",
"rldregora.effect.xat.goblin.lore.6",
"rldregora.effect.xat.goblin.lore.7",
"rldregora.effect.xat.goblin.lore.8",
"rldregora.effect.xat.goblin.lore.9",
"rldregora.effect.xat.goblin.lore.10",
"rldregora.effect.xat.goblin.lore.11",
" ","§8id: xat:goblin"]}}));

if(!isNull(<potion:xat:elf>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.elf.name",LocLore:[
"rldregora.effect.xat.elf.lore.0",
"rldregora.effect.xat.elf.lore.1",
"rldregora.effect.xat.elf.lore.2",
"rldregora.effect.xat.elf.lore.3",
"rldregora.effect.xat.elf.lore.4",
" ","§8id: xat:elf"]}}));

if(!isNull(<potion:xat:faelis>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.faelis.name",LocLore:[
"rldregora.effect.xat.faelis.lore.0",
"rldregora.effect.xat.faelis.lore.1",
"rldregora.effect.xat.faelis.lore.2",
"rldregora.effect.xat.faelis.lore.3",
"rldregora.effect.xat.faelis.lore.4",
"rldregora.effect.xat.faelis.lore.5",
"rldregora.effect.xat.faelis.lore.6",
"rldregora.effect.xat.faelis.lore.7",
"rldregora.effect.xat.faelis.lore.8",
" ","§8id: xat:faelis"]}}));

if(!isNull(<potion:xat:dragon>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.dragon.name",LocLore:[
"rldregora.effect.xat.dragon.lore.0",
"rldregora.effect.xat.dragon.lore.1",
"rldregora.effect.xat.dragon.lore.2",
"rldregora.effect.xat.dragon.lore.3",
"rldregora.effect.xat.dragon.lore.4",
"rldregora.effect.xat.dragon.lore.5",
"rldregora.effect.xat.dragon.lore.6",
"rldregora.effect.xat.dragon.lore.7",
"rldregora.effect.xat.dragon.lore.8",
"rldregora.effect.xat.dragon.lore.9",
"rldregora.effect.xat.dragon.lore.10",
" ","§8id: xat:dragon"]}}));

if(!isNull(<potion:xat:dwarf>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.dwarf.name",LocLore:[
"rldregora.effect.xat.dwarf.lore.0",
"rldregora.effect.xat.dwarf.lore.1",
"rldregora.effect.xat.dwarf.lore.2",
"rldregora.effect.xat.dwarf.lore.3",
"rldregora.effect.xat.dwarf.lore.4",
"rldregora.effect.xat.dwarf.lore.5",
"rldregora.effect.xat.dwarf.lore.6",
"rldregora.effect.xat.dwarf.lore.7",
"rldregora.effect.xat.dwarf.lore.8",
"rldregora.effect.xat.dwarf.lore.9",
" ","§8id: xat:dwarf"]}}));

if(!isNull(<potion:xat:fairy>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.fairy.name",LocLore:[
"rldregora.effect.xat.fairy.lore.0",
"rldregora.effect.xat.fairy.lore.1",
"rldregora.effect.xat.fairy.lore.2",
"rldregora.effect.xat.fairy.lore.3",
"rldregora.effect.xat.fairy.lore.4",
"rldregora.effect.xat.fairy.lore.5",
"rldregora.effect.xat.fairy.lore.6",
"rldregora.effect.xat.fairy.lore.7",
"rldregora.effect.xat.fairy.lore.8",
"rldregora.effect.xat.fairy.lore.9",
"rldregora.effect.xat.fairy.lore.10",
"rldregora.effect.xat.fairy.lore.11",
"rldregora.effect.xat.fairy.lore.12",
"rldregora.effect.xat.fairy.lore.13",
"rldregora.effect.xat.fairy.lore.14",
" ","§8id: xat:fairy"]}}));

if(!isNull(<potion:xat:titan>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.xat.titan.name",LocLore:[
"rldregora.effect.xat.titan.lore.0",
"rldregora.effect.xat.titan.lore.1",
"rldregora.effect.xat.titan.lore.2",
"rldregora.effect.xat.titan.lore.3",
"rldregora.effect.xat.titan.lore.4",
"rldregora.effect.xat.titan.lore.5",
"rldregora.effect.xat.titan.lore.6",
"rldregora.effect.xat.titan.lore.7",
"rldregora.effect.xat.titan.lore.8",
"rldregora.effect.xat.titan.lore.9",
"rldregora.effect.xat.titan.lore.10",
"rldregora.effect.xat.titan.lore.11",
" ","§8id: xat:titan"]}}));

addEffect(<potion:xat:human>, "xat", "human");
addEffect(<potion:xat:ice_resistance>, "xat", "ice_resistance");
addEffect(<potion:xat:lightning_resistance>, "xat", "lightning_resistance");

// Not in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§a Glowing",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: xat:glowing"]}})); //Missing Icon
// Not in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§a Sparkling",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: xat:sparkling"]}})); //Missing Icon
// Not in-game: mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{Name: "§rStatus Effect§a Glittering",Lore:["§f ☕§b XXXXXXXXXXXX"," ","§8id: xat:glittering"]}})); //Missing Icon


//=================================
// Elenaidodge Effects
//=================================

addEffect(<potion:elenaidodge:forceful>, "elenaidodge", "forceful");
addEffect(<potion:elenaidodge:climber>, "elenaidodge", "climber");
addEffect(<potion:elenaidodge:skystride>, "elenaidodge", "skystride");
addEffect(<potion:elenaidodge:sluggish>, "elenaidodge", "sluggish");
addEffect(<potion:elenaidodge:nimble>, "elenaidodge", "nimble");
addEffect(<potion:elenaidodge:can_dodge>, "elenaidodge", "can_dodge");
addEffect(<potion:elenaidodge:feeble>, "elenaidodge", "feeble");

//=================================
// BetterSurvival Effects
//=================================

addEffect(<potion:mujmajnkraftsbettersurvival:antiwarp>, "mujmajnkraftsbettersurvival", "antiwarp");
addEffect(<potion:mujmajnkraftsbettersurvival:milk>, "mujmajnkraftsbettersurvival", "milk"); //Missing Icon
addEffect(<potion:mujmajnkraftsbettersurvival:cure>, "mujmajnkraftsbettersurvival", "cure"); //Missing Icon
addEffect(<potion:mujmajnkraftsbettersurvival:stun>, "mujmajnkraftsbettersurvival", "stun");
addEffect(<potion:mujmajnkraftsbettersurvival:warp>, "mujmajnkraftsbettersurvival", "warp");
addEffect(<potion:mujmajnkraftsbettersurvival:dispel>, "mujmajnkraftsbettersurvival", "dispel"); //Missing Icon

//=================================
// RLMixins Effects
//=================================

addEffect(<potion:rlmixins:lesser_fire_resistance>, "rlmixins", "lesser_fire_resistance");
addEffect(<potion:rlmixins:delayed_launch>, "rlmixins", "delayed_launch"); //Could use better title
addEffect(<potion:rlmixins:encumbered>, "rlmixins", "encumbered");
addEffect(<potion:rlmixins:cow>, "rlmixins", "cow");
addEffect(<potion:rlmixins:curse_break>, "rlmixins", "curse_break");

//=================================
// Champions Effects
//=================================

addEffect(<potion:champions:injured>, "champions", "injured");
addEffect(<potion:champions:plague>, "champions", "plague");
addEffect(<potion:champions:jailed>, "champions", "jailed");

//=================================
// Switchbow Effects
//=================================

addEffect(<potion:switchbow:love>, "switchbow", "love");
addEffect(<potion:switchbow:freeze>, "switchbow", "freeze");

//=================================
// Iceandfire Effects
//=================================

addEffect(<potion:iceandfire:acid>, "iceandfire", "acid");

//=================================
// Biomesoplenty Effects
//=================================

addEffect(<potion:biomesoplenty:curse>, "biomesoplenty", "curse");

//=================================
// Firstaid Effects
//=================================

addEffect(<potion:firstaid:morphine>, "firstaid", "morphine");

//=================================
// Bountifullbaubles Effects
//=================================

addEffect(<potion:bountifulbaubles:sinful>, "bountifulbaubles", "sinful");

//=================================
// Eaglemixins Effects
//=================================

if(!isNull(<potion:eaglemixins:radiation_sickness>)) mods.jei.JEI.addItem(<contenttweaker:status_effect>.withTag({display:{LocName: "rldregora.effect.eaglemixins.contamination.name",LocLore:["rldregora.effect.eaglemixins.contamination.lore_01","rldregora.effect.eaglemixins.contamination.lore_02","rldregora.effect.eaglemixins.contamination.lore_03","rldregora.effect.eaglemixins.contamination.lore_04"," ","§8id: eaglemixins:radiation_sickness"]}}));
addEffect(<potion:eaglemixins:teleportation_sickness>, "eaglemixins", "teleportation_sickness");



