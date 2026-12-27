---
$schema: folio-memory/v1
id: an-incomplete-olean-tree-may-be-one-a-lake-build-is-writing
label: trap
summary: "an \"incomplete\" olean tree may be one a `lake build` is WRITING"
createdAt: 2026-09-08
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`scripts/lean-build-bg.sh` is started by a **SessionStart hook** and runs `lake
build` with cwd = the paper package, so the per-paper tree is under construction
from minute one of a fresh session. Measured over ~40 min, one session: per-paper
went 2 -> 17 QOU oleans and 2352 -> 3007 mathlib oleans while root sat unchanged
at 2442 / 3469. So a count is a snapshot of a moving target, and a "missing"
`Mathlib/Tactic.olean` can be a TIMING fact rather than a fact about the restore.
The root restore is NOT evicted by this build (its cwd is the paper package).

It reached the GATE: `lean-shadow-verify.sh` picked a **2**-olean tree over the
restored **2442**-olean one and died on the first Mathlib import, reporting a
failure entirely its own. Fixed on
`claude/w1-route2-fibre-monodromy-order-2026-09-07` (pick by count, rank package
locations, warn on a running build).

**First move in a fresh session: `pgrep -f 'lake build'`.** Full detail, and why
§17's union mirror is still the stronger tool than ranking:
`verification-harness.md` §17a.

- **TRAP (2026-10-12, PR #7747): a partial extra olean root SHADOWS the full one.** Lean resolves a module by the FIRST `LEAN_PATH` root that contains its top-level directory (`Mathlib/`), not the first that contains the file. So prepending a scratch dir holding only 2 newly built Mathlib oleans made every other Mathlib import fail with "object file … does not exist". **Fix:** `cp -al` the whole `.lake/packages/mathlib/.lake/build/lib/lean/Mathlib` into the scratch root, unlink each target before writing it with `lean -o`, then build into it. Also: the root `.lake/packages/mathlib` holds oleans only, with no `.lean` sources; sources are in `folio/quantum-observable-universe/lean/.lake/packages/mathlib` (same rev, f897ebc). A module that no QOU file imported (e.g. `GroupTheory.GroupExtension.Defs`, `GroupTheory.SemidirectProduct`) is ABSENT from the cache and must be built this way.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
