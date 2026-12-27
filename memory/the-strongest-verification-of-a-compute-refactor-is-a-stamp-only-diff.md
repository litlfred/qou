---
$schema: folio-memory/v1
id: the-strongest-verification-of-a-compute-refactor-is-a-stamp-only-diff
label: stable
summary: "the strongest verification of a compute refactor is a stamp-only diff of the production run"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Same PR. Two verification modes were written and both passed — `--verify-rowwise`
(9/9 partitions identical to 40 digits) and `--verify-cache` (140/140 entries
bit-exact by mpmath's internal `(sign, man, exp, bc)` tuple). Both are worth
having and neither is the real evidence.

The real evidence is that re-running the **whole** producer under the new code
path produced a witness whose diff against the committed one is **two lines**,
both of them the q0 stamp: every `B_tot`, every per-bond and marginal figure,
byte-identical. A spot-check says the new path agrees on the cases you chose;
the diff says it reproduces the original production arithmetic.

**Prefer this shape of check whenever a producer is cheap enough to re-run.** It
needs no tolerance, no sample, and no judgement about which cases were
representative — and it is the same instrument as the witness-staleness triage,
pointed at your own change.

Corollary for serialization: `mp.nstr` is lossy, so a cache persisted as decimal
strings would make a resumed run *disagree* with an uninterrupted one by a few
ulp — small enough to pass a tolerance check and large enough to break exactly
this diff. Persist the internal tuple.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
