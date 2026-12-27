---
$schema: folio-memory/v1
id: a-n-modules-are-missing-count-taken-from-a-two-root-lean-path-is-wrong
label: trap
summary: "a \"N modules are missing\" count taken from a two-root `LEAN_PATH` is WRONG"
createdAt: 2026-09-05
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
The overlay-shadowing trap below, in its most expensive form: a coordinator
measured `QOU.lean`'s 864 direct imports as **820 present / 44 missing** and
handed me the 44 as a build list. The true figure, testing each module against
**both** olean roots, is **19 missing / 845 present**. The other 25 were present
in `content/…/lean/.lake/build/lib/lean` and invisible because the root
`.lake/build/lib/lean` comes first on `LEAN_PATH` and also holds a `QOU/` dir,
so it resolves every `QOU.*` and the second root is never consulted. Their list
named `MathlibExt.ManifoldVolumePositive`, six `MassTheory.*`, nine
`SchurWeyl.*`; **none of those needed building** — all were on disk.

**So `lean`'s "does not exist" is a statement about ONE root, never about the
tree.** Test presence with `os.path.isfile` against every root before believing
a missing-module list — including one handed to you by another agent. It also
mis-transcribes: their list said `SchurWeyl.HeckeSemisimple{,General,Real}` and
no `HeckeSemisimple.lean` exists at all.

**The fix is the union mirror, and it is cheap:** `cp -aln` each
`build/lib/lean` (root, per-paper, ugb, and all 16 package dirs) into one
`$ROOT/.lake/union/lean`. Measured: **6234 oleans for 26 MB** of real disk.
Then `LEAN_PATH` is that one directory and nothing shadows anything.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
