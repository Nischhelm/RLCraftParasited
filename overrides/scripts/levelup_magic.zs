#modloaded levelup2 ebwizardry xat lycanitesmobs

import mods.nischitweaker.LevelUpSkills;
import dynamic.zenutils.config.Parasited;
import crafttweaker.event.PlayerTickEvent;
import native.levelup2.skills.SkillRegistry;
import native.net.minecraft.entity.Entity;
import native.net.minecraft.entity.EntityLiving;
import native.net.minecraft.entity.EntityLivingBase;
import native.net.minecraft.entity.IEntityOwnable;
import native.net.minecraft.entity.passive.AbstractHorse;
import native.net.minecraft.entity.player.EntityPlayer;
import native.electroblob.wizardry.entity.living.ISummonedCreature;
import native.electroblob.wizardry.util.IElementalDamage;
import native.electroblob.wizardry.util.MinionDamage;
import native.electroblob.wizardry.util.IndirectMinionDamage;
import native.com.lycanitesmobs.core.entity.TameableCreatureEntity;

// ---------- Magic skill page ----------
// class: xp per spell cast and per summoned creature
// magic damage: +10% per level, like melee damage
// distraction: chance for mobs targeting you to target one of your pets/summons instead
// pet protection: pets/summons take less damage, like iron skin
// mana pool: more Trinkets and Baubles max mana
// magic expert: better spell cooldown, cast time, range, blast radius, duration, potency and summon health
// pet damage: pets and summons deal more damage

LevelUpSkills.addPage("magic", "Magic", <ebwizardry:grand_crystal>);

LevelUpSkills.create("parasited:magic_bonus")
    .page("magic")
    .classSkill("+XP from spells")
    .position(0, 0)
    .name("Magic Specialization")
    .description(["Gain experience from casting spells and summoning creatures."])
    .register();

LevelUpSkills.create("parasited:magicdamage")
    .page("magic")
    .icon(<ebwizardry:magic_wand>)
    .costs([11, 17, 23, 29, 37, 41, 43, 47, 51, 53])
    .position(1, 0)
    .name("Magic Damage")
    .description(["Increases magic and spell damage.", "+10 percent magic damage per level."])
    .register();

LevelUpSkills.create("parasited:magicexpert")
    .page("magic")
    .icon(<ebwizardry:arcane_tome>)
    .costs([11, 17, 23, 29, 37, 41, 43, 47, 51, 53])
    .prerequisites(["parasited:magicdamage"])
    .position(1, 1)
    .name("Magic Expert")
    .description(["Improves your spells.", "Shorter cooldowns and cast times, more range, blast radius, duration and potency, stronger summons."])
    .register();

LevelUpSkills.create("parasited:manapool")
    .page("magic")
    .icon(<xat:mana_candy>)
    .costs([11, 17, 29, 37, 41])
    .position(2, 0)
    .name("Mana Pool")
    .description(["Increases your maximum mana.", "+10 percent maximum mana per level."])
    .register();

LevelUpSkills.create("parasited:petdamage")
    .page("magic")
    .icon(<lycanitesmobs:soulstone>)
    .costs([11, 17, 23, 29, 37, 41, 43, 47, 51, 53])
    .position(3, 0)
    .name("Pet Damage")
    .description(["Your pets and summons deal more damage.", "+10 percent damage per level."])
    .register();

LevelUpSkills.create("parasited:distraction")
    .page("magic")
    .icon(<lycanitesmobs:soulgazer>)
    .costs([5, 7, 11, 13, 17, 23, 29, 31, 37, 41])
    .prerequisites(["parasited:petdamage"])
    .position(3, 1)
    .name("Distraction")
    .description(["Mobs that target you may target one of your pets or summons instead.", "+5 percent chance per level."])
    .register();

LevelUpSkills.create("parasited:petprotection")
    .page("magic")
    .icon(<minecraft:iron_horse_armor>)
    .costs([11, 23, 37, 43, 51])
    .position(4, 0)
    .name("Pet Protection")
    .description(["Your pets and summons take less damage.", "-10 percent damage taken per level."])
    .register();

// ---------- helpers ----------

static spellTierXp as int[] = [1, 2, 4, 4]; // novice, apprentice, advanced, master
static distractionRange as double = 16.0;
static manaModifierUuid as string = "5d0c7a4e-3f7b-4c55-9a51-2b6f0e2c9d41";

// tamed animals, ebwiz summons and lycanites pets/summons owned by the player. horses don't count
function getPetOwner(entity as Entity) as EntityPlayer {
    if (!(entity instanceof IEntityOwnable) || entity instanceof AbstractHorse) return null;
    val owner = (entity as IEntityOwnable).getOwner();
    if (owner instanceof EntityPlayer) return owner as EntityPlayer;
    return null;
}

// ---------- class: xp per spell cast ----------
// Post fires once per cast, also for continuous spells
events.register(function(event as native.electroblob.wizardry.event.SpellCastEvent.Post) {
    val caster = event.getCaster();
    if (!(caster instanceof EntityPlayer) || caster.world.isRemote) return;
    val player = caster as EntityPlayer;
    if (SkillRegistry.getSkillLevel(player, "parasited:magic_bonus") <= 0) return;
    SkillRegistry.addExperience(player, spellTierXp[event.getSpell().getTier().ordinal()]);
});

// ---------- class: xp per summoned creature ----------
// wizardry summons and lycanites summoning staff minions, not soulbound pets
// the tag makes sure summons don't give xp again when their chunk gets loaded
function getSummoner(entity as Entity) as EntityPlayer {
    if (entity instanceof ISummonedCreature) {
        val caster = (entity as ISummonedCreature).getCaster();
        if (caster instanceof EntityPlayer) return caster as EntityPlayer;
    } else if (entity instanceof TameableCreatureEntity) {
        val creature = entity as TameableCreatureEntity;
        if (creature.isMinion() && !creature.isBoundPet()) return creature.getPlayerOwner();
    }
    return null;
}

events.register(function(event as native.net.minecraftforge.event.entity.EntityJoinWorldEvent) {
    val entity = event.getEntity();
    if (entity.world.isRemote) return;
    val player = getSummoner(entity);
    if (isNull(player) || SkillRegistry.getSkillLevel(player, "parasited:magic_bonus") <= 0) return;
    if (!entity.addTag("parasited_summonxp")) return;
    SkillRegistry.addExperience(player, 2);
});

// ---------- magic damage + pet damage + pet protection ----------
events.register(function(event as native.net.minecraftforge.event.entity.living.LivingHurtEvent) {
    val source = event.getSource();
    val attacker = source.getTrueSource();

    // wizardry summons attack with minion damage, its true source is the caster
    if (source instanceof MinionDamage || source instanceof IndirectMinionDamage) {
        if (attacker instanceof EntityPlayer) {
            val level = SkillRegistry.getSkillLevel(attacker as EntityPlayer, "parasited:petdamage");
            if (level > 0) event.setAmount((event.getAmount() * (1.0 + 0.1 * level)) as float);
        }
    } else if (attacker instanceof EntityPlayer) {
        // magic damage: any magic damage or spell damage dealt by the player
        if (source.isMagicDamage() || source instanceof IElementalDamage) {
            val level = SkillRegistry.getSkillLevel(attacker as EntityPlayer, "parasited:magicdamage");
            if (level > 0) event.setAmount((event.getAmount() * (1.0 + 0.1 * level)) as float);
        }
    } else {
        // pet damage: tamed animals, lycanites pets and summons and their projectiles
        val petOwner = getPetOwner(attacker);
        if (!isNull(petOwner)) {
            val level = SkillRegistry.getSkillLevel(petOwner, "parasited:petdamage");
            if (level > 0) event.setAmount((event.getAmount() * (1.0 + 0.1 * level)) as float);
        }
    }

    // pet protection: same as iron skin
    if (source.isUnblockable()) return;
    val owner = getPetOwner(event.getEntityLiving());
    if (isNull(owner)) return;
    val level = SkillRegistry.getSkillLevel(owner, "parasited:petprotection");
    if (level > 0) event.setAmount((event.getAmount() * (1.0 - 0.1 * level)) as float);
});

// ---------- distraction ----------
events.register(function(event as native.net.minecraftforge.event.entity.living.LivingSetAttackTargetEvent) {
    val target = event.getTarget();
    val mob = event.getEntityLiving();
    if (!(target instanceof EntityPlayer) || !(mob instanceof EntityLiving) || mob.world.isRemote) return;
    val player = target as EntityPlayer;
    val level = SkillRegistry.getSkillLevel(player, "parasited:distraction");
    if (level <= 0 || mob.getRNG().nextFloat() >= 0.05 * level) return;

    // a random pet in range, every pet has the same chance
    var chosen as EntityLivingBase = null;
    var found = 0;
    for entity in player.world.getEntitiesWithinAABBExcludingEntity(player, player.getEntityBoundingBox().grow(distractionRange)) {
        if (entity.getEntityId() != mob.getEntityId() && entity instanceof EntityLivingBase && entity.isEntityAlive()) {
            val owner = getPetOwner(entity);
            if (!isNull(owner) && owner.getEntityId() == player.getEntityId()) {
                found += 1;
                if (mob.getRNG().nextInt(found) == 0) chosen = entity as EntityLivingBase;
            }
        }
    }
    if (isNull(chosen)) return;
    val attacker = mob as EntityLiving;
    attacker.setAttackTarget(chosen);
});

// ---------- magic expert ----------
// Pre fires before the wand reads the modifiers for cast time, cooldown and the spell itself
events.register(function(event as native.electroblob.wizardry.event.SpellCastEvent.Pre) {
    val caster = event.getCaster();
    if (!(caster instanceof EntityPlayer)) return;
    val level = SkillRegistry.getSkillLevel(caster as EntityPlayer, "parasited:magicexpert");
    if (level <= 0) return;
    val modifiers = event.getModifiers();
    val cfg = Parasited.magicexpert;
    modifiers.set("cooldown", (modifiers.get("cooldown") * max(0.0, 1.0 - cfg.cooldownReduction * level)) as float, true);
    modifiers.set("chargeup", (modifiers.get("chargeup") * max(0.0, 1.0 - cfg.castTimeReduction * level)) as float, false);
    modifiers.set("range", (modifiers.get("range") * (1.0 + cfg.rangeIncrease * level)) as float, true);
    modifiers.set("blast", (modifiers.get("blast") * (1.0 + cfg.blastIncrease * level)) as float, true);
    modifiers.set("duration", (modifiers.get("duration") * (1.0 + cfg.durationIncrease * level)) as float, false);
    modifiers.set("potency", (modifiers.get("potency") * (1.0 + cfg.potencyIncrease * level)) as float, true);
    modifiers.set("minion_health", (modifiers.get("minion_health") * (1.0 + cfg.summonHealthIncrease * level)) as float, true);
});

// ---------- mana pool ----------
// +10% Trinkets and Baubles max mana per level, checked once per second
events.onPlayerTick(function(event as PlayerTickEvent) {
    if (event.side != "SERVER" || event.phase != "END") return;
    val player = event.player;
    if (player.world.time % 20 != 0) return;
    val maxMana = player.getAttribute("xat.entityMagic.maxMana");
    if (isNull(maxMana)) return;
    val bonus = 0.1 * LevelUpSkills.getLevel(player, "parasited:manapool");
    val current = maxMana.getModifier(manaModifierUuid);
    if (!isNull(current) && current.amount == bonus) return;
    if (!isNull(current)) maxMana.removeModifier(manaModifierUuid);
    if (bonus > 0) maxMana.applyModifier(crafttweaker.entity.AttributeModifier.createModifier("Level Up! Mana Pool", bonus, 2, manaModifierUuid));
});
