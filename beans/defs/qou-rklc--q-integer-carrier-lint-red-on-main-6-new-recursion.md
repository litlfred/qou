---
# qou-rklc
$schema: bean/1.0.0
title: 'q-integer carrier lint red on main: 6 new recursion carriers'
status: completed
type: task
created_at: 2026-12-22T17:20:27Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-trd0
---

Gate re-measure 2026-12-22 on main 44cb18e907: `python3 scripts/q-integer-carrier-lint.py --check` exits 1, 77 recursion carriers and 6 NEW: MathlibExt/DeckInvolution.lean qnum; QOU/PreTranscription/T2ChebyshevKineticErrorOrder.lean chebS, errQ, errR; QOU/PreTranscription/T2N12BarParitySpin.lean evenU; QOU/PreTranscription/T2RankRecurrence.lean rank. The lint asks for the canonical definition (Polynomial.Chebyshev.S / chebU; AetherExt K delta) or a bridge lemma in QOU/StandardModel/VacuumRingCarrierBridges*.lean plus a baseline row in the same PR. Done when: --check is green. Lean change; owner card first.

Claimed 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)".

Done on branch claude/q-integer-canonical-carriers: rank, evenU, chebS, qnum are now the canonical `chebU`/`chebS`/`qInt`, errQ and errR are finite sums of `chebU`; every theorem statement is unchanged and compiles. The lint is green (71 carriers, new 0) with the baseline untouched. Goes on the next grouped owner card.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17611 (thread "Work the backlog, lane 1 of 3 (evening)").
