#modloaded battletowers mindpalaces scalinghealth

import crafttweaker.event.EntityLivingDeathDropsEvent;
import dynamic.zenutils.config.Parasited;
import native.net.silentchaos512.scalinghealth.event.BlightHandler;

events.onEntityLivingDeathDrops(function(event as EntityLivingDeathDropsEvent) {
    if(event.entity.world.remote) return;
    if(isNull(event.entity.definition)) return;
    if(event.entity.definition.id != "battletowers:golem") return;

    val rng = event.entity.world.random;

    if(rng.nextFloat() < Parasited.mindpalaces.golemWallUpgradeChance)
        event.addItem(<mindpalaces:wall_upgrade>);

    if(BlightHandler.isBlight(event.entityLivingBase) && rng.nextFloat() < Parasited.mindpalaces.blightGolemRoomUpgradeChance)
        event.addItem(<mindpalaces:room_upgrade>);
});
