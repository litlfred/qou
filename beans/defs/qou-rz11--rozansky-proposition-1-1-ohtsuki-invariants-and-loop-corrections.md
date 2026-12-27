---
# qou-rz11
$schema: bean/1.0.0
title: 'Rozansky, Proposition 1.1: Ohtsuki invariants and the loop corrections of the trivial connection determine each other'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T04:00:00Z
updated_at: 2026-12-27T07:10:00Z
parent: qou-sfms
---

Claim `arxiv-q-alg-9504015v2#proposition:1.1`, cited in `KeystoneRTSurgeryConstruction.lean`. The source notes that the surgery formula (1.27) can serve as the definition of the loop corrections S_n(M); the proposition then says that the surgery formula at prime level K, reduced modulo K, has the coefficients of the same power series. Plan: compare the quadratic Gauss sums modulo K with the moments of the formal Gaussian integral.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when

- [x] A Lean theorem states relation (1.20) in the form of the source, with no `sorry` and no new axioms.
- [x] The cited-result audit lists the claim as proved.

2026-12-27: PR https://github.com/litlfred/qou/pull/20458 open, head d8eaed262f, owner card 04:54Z (open and merge). Audit rung proved; 16 ratchets clean; preflight, KG and deletion guard pass. The binomial polynomials use `Ring.choose` in Q[X] instead of dividing by k!. Close when merged.

2026-12-27: PR #20458 merged (4f03196b92); audit on main 9e9172ede1 lists the claim as proved (`ohtsuki_eq_loop_corrections`). Closed.
