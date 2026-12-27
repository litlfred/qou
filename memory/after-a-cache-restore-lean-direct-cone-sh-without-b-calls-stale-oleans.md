---
$schema: folio-memory/v1
id: after-a-cache-restore-lean-direct-cone-sh-without-b-calls-stale-oleans
label: trap
summary: "after a cache restore, `lean-direct-cone.sh` WITHOUT `-B` calls stale oleans \"up-to-date\""
createdAt: 2026-10-12
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Measured: on a fresh `lake-cache/qou-v4-24-0` restore, the cone tool reported all 21 modules of
#7612 `up-to-date` (313/313), yet `lean` on `QOU/Hecke/MarkovBondLetterColimit.lean` failed with
7 type errors — the restored `SchurWeyl/MarkovTraceInstance.olean` predated `e0adbb6c347`
(`ocneanuMarkovTrace` generalised from ℝ to any field). `scripts/lean_freshness.py` trusts the
restored olean. **Verify a PR against current main with `-B`** (forced rebuild of the QOU cone;
187 modules, 643 s, 4 jobs) or at least compile each changed file directly — a green
"up-to-date" after a restore is evidence about the cache, not the source. A PR (#7750) merged on
the unforced check before this was caught; the `-B` rebuild later confirmed it. (Stream 4, #7735.)

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
