# CROW - Endurance

**This module is standalone: it is not compatible with CROW Combat Stamina (nor with the all-in-one package which bundles it), installing both would conflict.**

It redefines what health points and stamina mean: stamina becomes the
"endurance", a resource that only starts to deplete once the health points are
gone.

# Design

The health points are the easy to restore resource: they can be healed and
regenerated as in the vanilla game, even in combat.

Everything that used to consume something takes a toll on the health points
instead:

- receiving hits & damage from any source
- starting a fast attack
- starting a heavy attack (costs a bit more than a fast attack)
- dodging
- casting signs

As long as health points remain the endurance is left untouched.

When the health points are depleted (they reach 50 HP by default, see
`CROWEND_getHealthDepletedLevel`) the endurance (which is the vanilla
stamina under the hood) takes over: the same actions now consume the
endurance, the amount of endurance lost being calculated from the percentage
of health points that would otherwise be lost, a hit removing 15% of the
health points removes 15% of the endurance times the multiplier. The player
keeps fighting as long as endurance remains, once both the health points and
the endurance are gone the vanilla rules apply.

The depleted level is kept above 0 HP so none of the vanilla death checks can
ever validate by mistake.

# Health regeneration

The module adjusts the amount of health the vanilla auto vitality
regeneration effect (`W3Effect_AutoVitalityRegen`) provides: the passive
health points regeneration is active during and outside of combat, the out of
combat regeneration is twice as fast. The values are functions returning a
float value in `regeneration.wss`:

- `CROWEND_getHealthRegenerationPerSecond` - the regeneration per
  second while in combat (15 by default)
- `CROWEND_getOutOfCombatRegenerationMultiplier` - the multiplier
  applied to the regeneration while outside of combat (2 by default)
- `CROWEND_getStaminaRegenerationMultiplier` - the multiplier applied
  to the vanilla stamina regeneration (0 by default, see the endurance
  section below)

The vanilla regeneration values are replaced by the ones of the module, the
healing effects (food, potions, etc) still stack on top.

# Costs

Every cost of the module is defined as a function returning a float value in
`costs.wss`:

- `CROWEND_getHealthCostMultiplier` - the global multiplier applied to
  the health points cost of every action, common to all the other costs
- `CROWEND_getHealthDepletedLevel` - the health points level under
  which the health points are considered depleted (50 HP by default)
- `CROWEND_getEnduranceCostMultiplier` - the global multiplier applied
  to the endurance cost when the health points are depleted and the
  endurance is consumed instead
- `CROWEND_healthToEnduranceCost` - converts a health points cost into an
  endurance cost, the amount lost being derived from the percentage of
  health points that would otherwise be lost
- `CROWEND_getFastAttackCost` - the health points cost of a fast attack
- `CROWEND_getHeavyAttackCost` - the health points cost of a heavy attack
- `CROWEND_getDodgeCost` - the health points cost of a dodge or a roll
- `CROWEND_getSignCost` - the health points cost of casting a sign
- `CROWEND_getFoodEnduranceMultiplier` - the base amount of endurance
  restored by consuming food, multiplied by the quality level of the item
- `CROWEND_getFoodEnduranceCombatMultiplier` - the multiplier applied to the
  endurance gain of food while in combat

The actions outside of this list (sprinting, jumping, swimming, etc) keep
their vanilla costs, and paying them costs health points while the health
points are not depleted.

# Restoring the endurance

The endurance cannot be regenerated automatically: the vanilla stamina
regeneration is multiplied down to 0 by the module
(`CROWEND_getStaminaRegenerationMultiplier`, enforced for every stamina
regeneration effect including while guarding) and the stamina gain triggered
by the runeword 10 is blocked.

Two actions restore it: consuming food and meditating.

Consuming food (edibles and drinks) restores it by an amount scaling with
the quality level of the item, reduced while in combat. The item tooltips
display the amount of endurance the food restores with an
`Endurance +<amount>` line. The values are functions returning a float value
in `costs.wss`:

- `CROWEND_getFoodEnduranceMultiplier` - the base amount of endurance
  restored by consuming food, multiplied by the quality level of the item
  (5 by default)
- `CROWEND_getFoodEnduranceCombatMultiplier` - the multiplier applied to the
  endurance gain while in combat, it controls the reduction (or the increase
  if it were above 1) of the gain (0.5 by default)

# Meditation

Meditating restores the endurance by a base amount per hour meditated, every
hour meditated while the player is sheltered grants a bonus amount on top of
it. The player counts as sheltered while inside a house or a cave, or within
the search radius of a sign post, a merchant or a campfire.

Every hour adds a fact with a limited time to live so the granted hours
expire individually: meditating for 4 hours then for 3 more a few minutes
later still counts as 7 hours, the hours are not consumed all at once and
older hours stop counting as their facts expire. Once the sum of the facts
still alive reaches the limit the meditation stops granting endurance until
the older facts expire, and an hour with the endurance already full does not
add any fact.

When the meditation ends a hud message reports how much endurance was gained
or that the player meditated recently and no endurance benefits were
granted.

The values are functions returning a value in `meditation.wss`:

- `CROWEND_getMeditationEndurancePerHour` - the base endurance restored
  by every hour meditated (2.5 by default)
- `CROWEND_getMeditationBonusEndurancePerHour` - the bonus endurance
  restored by every hour meditated while the player is sheltered (2.5 by
  default)
- `CROWEND_getMeditationBonusSearchRadius` - the search radius around the
  player in which the sheltering spots count (10 by default)
- `CROWEND_getMeditationFactTimeToLive` - the time to live in seconds of the
  fact added by every hour meditated (900 by default, 15 minutes)
- `CROWEND_getMeditationFactsSumLimit` - the limit of the sum of the facts
  added by the hours still alive (10 by default)
