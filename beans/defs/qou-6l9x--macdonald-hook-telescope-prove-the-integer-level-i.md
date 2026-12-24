---
# qou-6l9x
$schema: bean/1.0.0
title: 'Macdonald hook telescope: prove the integer-level identity Z_n(Q^r) = ((1-Q^r)/(1-Q))^n'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:59:29Z
updated_at: 2026-12-22T10:41:04Z
parent: b9cj
---

Block prop:macdonald-hook-telescope (mass-theory). On 2026-12-11 Z_n was defined from the partitions, standard-tableau counts, contents and hook lengths (QOU.BraidsAndKnots.MacdonaldGenuine.wenzlZ), replacing the opaque Z_n := 0 that made the old Lean vacuous; Steps 1, 4 and 5 are proved (macdonald_hook_telescope_genuine). Remaining hypothesis hInt: the identity at the integer levels X = Q^r, i.e. the hook-content formula for s_mu(1, Q, ..., Q^(r-1)) and p_1^n = sum_mu f^mu s_mu (Stanley EC2 Cor. 7.12.5; Macdonald I.3 Ex. 1). Mathlib has no Schur polynomials. A direct route: prove the specialised Pieri step (1-X)/(1-Q) s_{mu,X} = sum over mu + box of s_{lambda,X} by induction on n.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Δ_λ / Plancherel and hook combinatorics (card G3, park).

## 2026-12-22 — claimed (milestone drain round 4, lane B2; thread "Prove the Wulff stiffness limit", https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measuring on current main.

## 2026-12-22 — completed (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measured on main 8149dbf. The integer-level identity this bean asks for is proved: `macdonald_hook_telescope_lattice` (folio/quantum-observable-universe/mass-theory/macdonald-hook-telescope.lean:226), and the block's lean.ref points at it (block note 2026-12-15: "$Z_n = [r]_Q^{\,n}$ at every integer Wenzl level $X = Q^r$"). Beyond it, `telescope_generalX` (lean/BraidKnotOctonion/MacdonaldTelescopeGeneralX.lean:199) proves the telescope for every X at real Q > 1. The block note still says general X is unformalised; that note fix is on the owner card in thread "Prove the Wulff stiffness limit" (cleanup card, item 3).
