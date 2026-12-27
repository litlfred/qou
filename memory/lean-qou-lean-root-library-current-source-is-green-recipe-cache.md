---
$schema: folio-memory/v1
id: lean-qou-lean-root-library-current-source-is-green-recipe-cache
label: stable
summary: "`lean QOU.lean` (root library, current source) is GREEN — recipe + cache"
createdAt: 2026-09-05
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
**exit 0, 10.9 s warm, zero output**, against the union mirror. Two addon
branches are needed together and both are plain-`tar`, untraced, lean-direct:

| branch | holds |
|---|---|
| `lake-cache/ugb-v4-24-0` | 29 UGB oleans — without them every `import QOU` dies at `unknown module prefix 'UGB'` |
| `lake-cache/qou-v4-24-0-root-import-closure` | 53 QOU oleans: 19 genuinely missing (4 `Hecke.*`, 2 `Mathlib.*`, 13 `QBeta.*`) + 34 rebuilt for staleness (the SchurWeyl/Specht/MathlibExt cone + `Mathlib.HeckeAlgebra`) |

Restore = build the union mirror, then `tar xzf "$T" -C "$MIR" --unlink-first`.
**`--unlink-first` is load-bearing**: mirror entries are hardlinks shared with
the real trees, and extracting through one rewrites the shared inode and
corrupts the source tree. Same rule for `lean -o`: `rm -f` the mirror olean
first. Full recipe in each branch's `README.md`.

**It certifies the import GRAPH, not the library.** The other ~2500 QOU oleans
are still the seed snapshot; full certification is the dirty-closure rebuild.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
