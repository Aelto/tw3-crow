![header](docs/header.webp)
CROW is a modular package, it consists of multiple mods that you can install individually or combined. [SHOWCASE VIDEO](https://www.youtube.com/watch?v=tEohUqBgtx8)

- CROW Combat Stamina: decreases the passive stamina regeneration but greatly rewards successful hits by providing stamina regeneration buffs for a short duration
- CROW Combat Defense: puts the counters (perfect parries) at the center of the combat system and transforms dodges into a positioning tool to create a truly melee & fast paced combat experience.
- CROW Aggression: ties the aggression level of your enemies with their stamina, adjust their behaviour to be less predictable
- Optional modules, not included in the all-in-one package:
  - CROW Combat Regeneration: adds challenge by limiting how easily you can heal back from your mistakes.
  - CROW Endurance: turns stamina into the "endurance", a resource that only starts to deplete once the health points are gone. Not compatible with CROW Combat Stamina.

# Combat Stamina
Unlike stamina systems where you are punished for doing actions by losing stamina, this mod goes the opposite way by drastically decreasing the stamina you'd get by playing passively (passive regeneration) and by giving you an incentive to play aggressively.

In terms of time investment (due to the attack animations) vs stamina regeneration gained, heavy attacks are far superior to fast attacks. This creates an incentive to go for a more aggressive but riskier fighting style whenever possible to maximize the stamina gain, indirectly causing you to play the best you can without applying any limits to what you can do.

# Combat Defense
As the player you are now able to parry everything, no exception even magical attacks. You are also able to parry whenever you want, be it in the middle of an attack or even of a previous parry, allowing you to chain parries as long as your timing is right. The parrying check does not depend on Geralt's guard animation anymore, pressing the key at the right time is all it takes.

The parry timing detection code was improved by removing the spam detection entirely as it returned more false positives than what it prevented, it was also improved to better detect long winded attacks so the timing window better reflects when the attack hits rather than when it started.

Parrying an attack extends the duration of all CROW stamina regeneration buffs (that you gained by attacking) by 1s but does not give any buff directly. Allowing you to gain even more stamina by countering the enemy attacks, but if you only rely on parries then you may lack the stamina regeneration you need for the crowd-control provided by signs.

Dodges were made faster, so fast they are now much more useful as a positioning tool and less useful as a dodging tool. Their duration being reduced halves the amount of i-frames you get from them, but you are also free to continue attacking much sooner.

# Combat Aggression
The aggression level of your opponents is now tied to their stamina level. As they perform actions and consume their stamina their aggressiveness will lower, offering you more opportunities to engage. However as their health decreases they receive boosts of stamina, allowing them to reciprocate proportionally to the hits they've performed.

Additionally the rules for their ability to counter attack were tweaked to make them less predictible. Where it used to be after every 3 consecutive hits, it is now tied to the stamina level of the enemy with a slight random variation on top of it. An exhausted creature is less inclined to defend itself aggressively through a counter-attack and will instead opt for dodges in those situations, however as you hit the enemy and as its stamina level increases the chances of being countered increases.

The combination of the other modules where an aggressive playstyle is recommended and where you're given the tools to face such situations thanks to permissive counters and non punishing dodges, the fights will often turn into a dance between you and the enemy until one decides to dodge out or dies...

# Combat Regeneration
This module adds a sense of preparation, not by forcing you to chug consumables in order to overcome the opponents strength, but by greatly limiting how much health regeneration you get from these items.

However a lowered health regeneration with nothing else in return would make all encounters extremely deadly, which is not the point of the module. Instead it's here to encourage you to approach the game in a more deliberate manner, where you think about the ongoing fight but also the impact it will have to the future ones if you take too many hits now.

For this reason on top of the health regeneration decrease, Geralt receives only half the damage it would normally take so when you take a hit half the punishment comes as health loss and the other half comes later on as you'll try to heal it back.

Additionally food items last much longer than their intended duration and can also stack, you can for example eat two Bread which will result in two health regeneration effects that both last 20 minutes each. This gives you control over the amount of health and the speed at which it comes back for the scenarios where you may have to quickly heal back to full life without having to stare at the screen for twenty minutes, but doing so too often will come at a price as your food stock will quickly vanish.

# Endurance
This module is standalone and is not compatible with CROW Combat Stamina (nor with the all-in-one package which bundles it), installing both would conflict.

It redefines what health points and stamina mean: the health points are the easy to restore resource, they can be healed and regenerated as in the vanilla game, even in combat. The module also adds a passive health regeneration active during and outside of combat, the out of combat regeneration being twice as fast. Everything that used to consume something takes a toll on the health points instead: receiving hits & damage from any source, starting a fast or a heavy attack (heavy attacks cost a bit more), dodging and casting signs. As long as health points remain the endurance is left untouched.

When the health points are depleted (they reach 50 HP by default) the endurance (which is the vanilla stamina under the hood) takes over: the same actions now consume the endurance, the amount of endurance lost being calculated from the percentage of health points that would otherwise be lost, a hit removing 15% of the health points removes 15% of the endurance times the multiplier. The player keeps fighting as long as endurance remains, once both the health points and the endurance are gone the vanilla rules apply. The depleted level is kept above 0 HP so none of the vanilla death checks can ever validate by mistake.

There is no way to restore the endurance automatically: the vanilla stamina regeneration is disabled by the module. Consuming food restores it instead, the amount scaling with the quality level of the consumed item and being reduced while in combat, the item tooltips display the amount of endurance the food restores. Meditating also restores it by a fixed amount per hour meditated, the hours granted expiring individually with a limited time to live and their sum being capped.

# Installing
 - Go to the [latest release](./tw3-crow/latest) and download the archive
 - Drop the content of the archive into your The Witcher 3 directory in order
 - Launch the game

# Uninstalling
 - Remove the CROW modules you have installed from your `mods` folder as usual

