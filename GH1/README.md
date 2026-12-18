# Palworld 1.1 GH1 experimental Linux loader

Private-copy testing only. Target: native Linux x86-64 Palworld 1.1.0.106683
(Steam 27199143 reported by testers), glibc 2.36 or newer. Unraid unverified.
Based on Qiiks v1.0.4-palworld-linux, commit 5a69ad9f6f45050c273729a1526fc651af1dca30.
No game files or mods included. Upstream issue and independent results:
https://github.com/BlackBookOfficial/ue4ss-linux-palworld/issues/20

## Test and rollback

1. Stop a disposable server clone and back up the whole loader directory,
   startup environment and save. Keep the clone isolated from public players.
2. Extract the release into a fresh directory. Run `sha256sum -c SHA256SUMS`
   there. Use loader/ as the new UE4SS directory with an empty Mods directory.
   Do not merge old caches, UE4SS_Addresses.ini or UE4SS_Signatures overrides.
   This build used neither an address file nor a replacement FName signature.
3. In the existing working Linux launch wrapper point LD_PRELOAD to the
   absolute container path of loader/libUE4SS.so and UE4SS_MODS_PATHS to
   loader/Mods. Preserve unrelated launch settings. Use ordinary container
   privileges. If self process_vm_readv is blocked, report it and stop.
4. Check stderr for [Haven] GUObjectArray and the verified index count.
   Confirm UE4SS.log reaches Event loop start. Stop cleanly, enable one
   known-good Lua mod and restart. Check its hook registration and behavior.
   Server readiness alone does not prove Lua started.
5. Report container image, game build, glibc version, verified count, first
   error, event loop and mod results in issue 20. Redact paths, IDs, IPs
   and secrets. If startup fails, stop the clone and restore the original
   loader directory and launch settings. Restore the clone save if needed.

## Comparison with CarbonDiox

CarbonDiox used linux-native 2397c7b, retained explicit INI addresses and
changed engine string deallocation. GH1 instead searches writable data of
the main executable and requires exactly one candidate with at least 95
matching object indices among slots 1 through 99. Our private log showed
0xc308238 and 99/99, matching their address. GH1 assumes 24-byte entries
and 65536 objects per chunk. Revalidate after game updates.
We did not port the INI priority or allocator changes. Report any FName
or glibc abort separately. The Linux initializer also rejects an unsupported
Windows scan fallback. This is not a general fix for every UE build.

## Source and build

On the tagged fork run `bash GH1/build.sh` from the repository root.
Alternatively apply source/loader.patch to the exact clean Qiiks commit
above, copy source/build.sh and source/compat.S into GH1/ and run the same
command. Do not reapply the patch to the tagged fork. Use GCC 15.2,
GNU binutils, CMake, Ninja and upstream prerequisites. Network access is
needed for dependencies. Compatibility wrappers select older libc symbols
for the lab build. Rebuilds may differ by toolchain and dependency versions.

The lab binary reached Lua startup, registered hooks and ran server mods.
For distribution nine embedded diagnostic source paths were anonymized
with equal-length strings. Executable segments were byte-compared against
the tested binary. The packaged build awaits independent runtime testing.
