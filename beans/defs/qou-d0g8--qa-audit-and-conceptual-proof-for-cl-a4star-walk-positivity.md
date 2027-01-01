---
# qou-d0g8
$schema: bean/1.0.0
title: "QA audit & conceptual reason-bearing proof replacing brute-force 113,600-walk Cl(A4*) search (PR #21757) and L=4..24 trace census (PR #21766)"
status: completed
type: task
priority: high
parent: qou-s028
tags:
  - alpha
  - qa-audit
  - conceptual-proof
  - lean
  - f-table
created_at: 2026-12-30T13:20:00Z
updated_at: 2026-12-31T15:48:00Z
---

## QA Audit Requirement (Extensive Search -> Proof with a Reason)
- **What currently relies on extensive search:**
  1. PR `#21757` verifies `tr(P_gamma) < 0` (`w_gamma > 0`) for all `12,560 / 12,560` closed non-backtracking walks of length `L <= 7` (and `101,040` walks at `L = 8`) in 16D `Cl(A4*)` via exhaustive Python integer enumeration — NOT a conceptual proof with a mathematical reason.
  2. PR `#21766` verifies `tr(T(0)^L)/V < 0` for `L = 4..23` (first flip at `L = 24`) via exact 4D Laurent polynomial expansion — NOT a structural reason.
- **Target conceptual proof (in Lean `v4.35.0` over `[CommRing R]`):**
  - Give a human-readable, reason-bearing proof explaining **WHY** every closed non-backtracking walk of length `L <= 7` in `Cl(A4*)` has strictly negative trace (e.g., via $S_5 \times \mathbb{Z}_2$ symmetry orbit reduction to a handful of canonical walk classes, or a spinor-holonomy / geodesic-turning-angle inequality proving total turning angle stays strictly below $\pi$ for $L \le 7$, so the spin-1/2 parallel transport cannot acquire a `-1` Berry/holonomy sign until $L = 8$!).
  - Track in QA audit ledger until the brute-force 113,600-walk search is upgraded to a conceptual theorem.

## 2026-12-31 — Verified Closed
PRs `#21779` (`5bb876b6d8`), `#21790` (`d3fb622317`), and `#21969` (`55ce4c71ea`, merged 2026-12-30/31) replaced the brute-force 113,600-walk `Cl(A_4^*)` scan and `L=4..24` census with conceptual reason-bearing Stage-T2 Lean v4.35.0 proofs (`A4StarTenOrbitPositivityReasonProof.lean`, Chebyshev/Kummer `L=24`, and 15-orbit `16D Cl(W_4, 4G)` in `OpenFTableBridgesClosureBridge.lean`).
