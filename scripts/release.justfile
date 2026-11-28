import 'release.precompiled.justfile'
import 'strings.justfile'

release: compile-cahirc
  @ just release-modular
  @ just release-precompiled

[working-directory: ".."]
compile-cahirc:
  cahirc.exe .

[private]
[working-directory: ".."]
release-modular:
  @ echo generating release: modular

  @ echo - purge the modular release
  @ rm -rf release/modular
  @ mkdir -p release/modular

  @ echo - copy scripts to modular release
  @ mkdir -p release/modular/mods
  @ cp -r dist/modcrow_combat_aggression release/modular/mods
  @ cp -r dist/modcrow_combat_defense release/modular/mods
  @ cp -r dist/modcrow_combat_effects release/modular/mods
  @ cp -r dist/modcrow_combat_regeneration release/modular/mods
  @ cp -r dist/modcrow_combat_stamina release/modular/mods
  @ cp -r dist/modcrow_common release/modular/mods

  just scripts/release-modular-zip

  @ echo generating release: modular <~ [DONE]

[working-directory: "../release/modular"]
release-modular-zip:
  @ echo - zipping modular release
  @ zip -r modcrow_modular mods
