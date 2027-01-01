---
# qou-p5b1
$schema: bean/1.0.0
title: 'Settle conj:bar-even-vertex-conjugate-mass: Premise B: the mass squared of a Yukawa vertex is its coupling times the coupling of its conjugate block, and is bar-even'
status: completed
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:17Z
updated_at: 2026-12-22T11:24:17Z
parent: qou-0uga
targets:
    - 'conj:bar-even-vertex-conjugate-mass'
---

Tracking bean for the conjecture block conj:bar-even-vertex-conjugate-mass in the appendix-standard-model chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

**2026-12-25 audit (PR #19239, docs/audits/2026-12-25-premise-b-hermiticity-audit.md):** #19208 does not settle this conjecture. Its `dirac_cstar_hermitian` field unfolds through `chiralAdj` (bar-transpose) to gC = bar g, which is B's conclusion; "C*-Hermiticity" is undefined in QOU and N32 does not imply bar-even mass. The bar-adjoint is not positive for q > 1 ((M†M)_RR = -(q - q^-1)^2); the real-q adjoint is the rigid dual, giving g rather than bar g (re-derived symbolically over Q(q)). The probe's ">100 sigma vs PDG m_c" arm exclusion is a selection by the miss. Status stays todo: B remains a named hypothesis.

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh), coordinator ask 18:00Z. Branch `claude/sm-annex-conjectures-2027-01-01`.

**2027-01-01 20:15Z.** Owner tap 19:55:52Z ("Yes, all twelve"). Done in PR #22606, open and ready. Close this bean when it merges.

**2027-01-01 21:56Z.** PR #22606 merged. Closed.
