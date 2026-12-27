---
$schema: folio-memory/v1
id: lake-build-silently-evicts-a-restored-cache
label: trap
summary: "`lake build` silently evicts a restored cache"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
A restored tree has oleans but **no `.trace` files**; Lake treats every one as
stale, rebuilds from source and deletes the restore, silently. Measured
2026-08-15 (bean `qou-r13s`): root mathlib oleans **6990 → 334**, and of 536
oleans written in ten minutes **zero** were QOU/UGB/Leitner2005. Guard:
`[ -f "$ROOT/.lake/RESTORED-NO-TRACES" ] && echo "restored — do NOT lake build"`.
(The marker is absent in some containers; its absence is NOT proof of traces.)

**And there are TWO mathlib trees, so the guard can read clean and still be
worthless** (measured 2026-09-05). `lake build` run from
`content/<paper>/lean/` builds *that* directory's own
`.lake/packages/mathlib` — a near-empty second copy, no marker — while
`scripts/lean-direct-env.sh` puts the **repo-root** `.lake/packages/mathlib`
(5.4 G, marker present) on `LEAN_PATH`. So it does not evict the restore; it
burns 40 min and +1.4 G on an 88 %-full disk rebuilding a tree nothing verifies
against, and would not have finished. Same file, `lean`-direct: **5.0 s**.
Check `du -sh` on both before believing a `lake build` is doing what you want.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
