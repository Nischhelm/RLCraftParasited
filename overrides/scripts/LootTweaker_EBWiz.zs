import loottweaker.LootTweaker;
import loottweaker.vanilla.loot.LootPool;
import loottweaker.vanilla.loot.Conditions;
import loottweaker.vanilla.loot.Functions;

val uncommonBaublesToKeep as string[] = [
    "ebwizardry:amulet_lich",
    "ebwizardry:charm_spell_discovery",
    "ebwizardry:ring_extraction"
];

val rareBaublesToKeep as string[] = [
    "ebwizardry:charm_hunger_casting",
    "ebwizardry:charm_mount_teleporting",
    "ebwizardry:ring_condensing"
];

val uncommonPool = LootTweaker.getTable("ebwizardry:subsets/uncommon_artefacts").getPool("uncommon_artefacts");
uncommonPool.clearEntries();
for name in uncommonBaublesToKeep {
    uncommonPool.addItemEntry(itemUtils.getItem(name), 1, 0, [], [Conditions.randomChance(0.1)]);
}

val rarePool = LootTweaker.getTable("ebwizardry:subsets/rare_artefacts").getPool("rare_artefacts");
rarePool.clearEntries();
for name in rareBaublesToKeep {
    rarePool.addItemEntry(itemUtils.getItem(name), 1, 0, [], [Conditions.randomChance(0.1)]);
}