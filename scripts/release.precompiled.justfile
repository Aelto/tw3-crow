
precompiled_mod := "release/precompiled/mods/modcrow_precompiled"

[working-directory: ".."]
release-precompiled:
  @ echo generating release: precompile

  @ echo - purge the precompiled release
  @ rm -rf release/precompiled
  @ mkdir -p release/precompiled

  @ echo - copy scripts to precompile release
  @ mkdir -p {{precompiled_mod}}/content/scripts/
  @ cp -r dist/modcrow_combat_aggression/content/scripts/local/ {{precompiled_mod}}/content/scripts/
  @ cp -r dist/modcrow_combat_defense/content/scripts/local/ {{precompiled_mod}}/content/scripts/
  @ cp -r dist/modcrow_combat_stamina/content/scripts/local/ {{precompiled_mod}}/content/scripts/
  @ cp -r dist/modcrow_common/content/scripts/local/ {{precompiled_mod}}/content/scripts/

  # these modules are not included in the all-in-one version due to their experimental nature
  # @ cp -r dist/modcrow_combat_regeneration/content/scripts/local/ {{precompiled_mod}}/content/scripts/
  # @ cp -r dist/modcrow_combat_effects/content/scripts/local/ {{precompiled_mod}}/content/scripts/

  # @ cp -r dist/**/content/scripts/local {{precompiled_mod}}/content/scripts/

  @ echo - copy metadata to precompile release
  @ cp info.json {{precompiled_mod}}/content

  @ echo - generating precompile blob
  @ just scripts/generate-blob-on-windows
  @ mv {{precompiled_mod}}/content/scripts/blob.rsblob {{precompiled_mod}}/content/precompiled.rsblob

  @ just scripts/release-precompiled-zip
  @ echo generating release: precompile <~ [DONE]

[working-directory: "../release/precompiled"]
release-precompiled-zip:
  @ echo - zipping precompiled release
  @ zip -r modcrow_precompiled mods

[working-directory: ".."]
[private]
generate-blob-on-windows:
  @ cmd.exe /c "just scripts/generate-blob"

gamescripts := "D:/dev/github/tw3-shared-utils/dev-scripts"
modtocompile := "D:/dev/github/tw3-crow" / precompiled_mod
[working-directory: "D:/programs/Steam/steamapps/common/The Witcher 3 REDkit/bin/x64_RedKit"]
[windows]
[private]
generate-blob:
  @ wcc_lite.exe compilescripts "{{gamescripts}}" -patch="{{modtocompile}}/content/scripts" -out "{{modtocompile}}/content"

[windows]
set shell := ["nu", "-c"]
