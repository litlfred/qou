---
$schema: folio-memory/v1
id: lean-build-bg-sh-s-anti-eviction-guard-cannot-fire-on-a-trace-paired-r
label: trap
summary: "`lean-build-bg.sh`'s anti-eviction guard CANNOT FIRE on a trace-paired restore"
createdAt: 2026-09-13
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
The SessionStart script has a guard that skips `lake build` when it sees a
restored cache. **It is keyed on `n_olean > 100 && n_trace == 0`** — so it
protects only the *untraced* restores the old blanket rule described. The live
seed `a792c46d01b` is **100 % trace-paired**, so `n_trace == 1` and the guard
**falls through to `lake build` every session start / compaction.**

Worse, it picks the tree wrongly for this purpose: `mathlib_lib` is the
**per-paper** `packages/mathlib/.lake/build/lib/lean` when that dir exists, and
after a `lake update` that dir holds **5** oleans (`Cache/*`, the `cache` exe) —
under the 100 threshold, so the guard cannot fire on that branch either. The
restored 3480 at the ROOT are never looked at.

So on a restored container the guard is inert in both directions. First move in
a session: read `/tmp/qou-lean-build-status.json` (it names the step without any
`pgrep` self-match) and **kill the chain by PID** — the script, `lake update`,
and the `cache get` child. `cache get` is guaranteed futile here anyway: the
Azure blob 403s every shard (measured 1655 failed / 0 downloaded of 7335).

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
