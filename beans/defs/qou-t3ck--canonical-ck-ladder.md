---
# qou-t3ck
$schema: bean/1.0.0
title: Define the Q_beta c_k ladder at the canonical Markov parameter and recompute it exactly
status: completed
type: task
priority: normal
tags:
    - braid-pullback-t3
created_at: 2026-12-15T21:10:00Z
updated_at: 2026-12-19T11:45:00Z
---

Owner card 20 chose "Define canonical ladder": define the c_k expansion at z = q^3/(q^2+1) (expansion variable and base point fixed first, from the series itself, with no matching to measured values) and recompute the coefficients in exact arithmetic. The closed forms c_4..c_7 of conj:qbeta-c-k-closed-forms were matched to extracted values at the auxiliary parameter z_aux = sqrt(q)/(q+1) and may not survive.

Done when: a definition block fixes the functional, expansion variable and base point; a preregistered exact computation gives c_2..c_7 at the canonical parameter; the closed-form conjecture is restated or recorded as not holding there.

Issue #14939; owner card tap 17:27:23Z 2026-12-15 (card 20).


## 2026-12-19 — the computation already exists; only the definition block and the conjecture note remain (CKM CP sign thread)

Literature/corpus first: bean `qou-cds1` and audit `docs/audits/2026-12-04-qbeta-d-frame-ck-ladder-exact.md` (on main) already give the exact canonical-parameter ladder:
- Lean `QOU/Nuclear/DFrameCkLadderExact.lean` (`ladder_six_rungs`, `tower_rungs`, `scored_ratio_in_hbar`, the Pq/φ₁₈ zero lemmas), sorry-free, generic CommRing.
- Probe `qbeta_d_frame_ck_ladder_exact_probe.py`, exact fractions, 40 rungs, 16/16 assertions.
- Functional: the scored row Q_β = |ε_flavour(V³)|·E₀ at z = q³/(q²+1), with E₀ the U-1 class unit.
- Variable x = ℏ_q = 1 − q⁻¹. Base point x = 0, i.e. q = 1, with R(0) = 3/4. Product form R = (3/4)∏(1 + c_k x^k).
- These choices come from the series alone. No measured value enters until q₀ is substituted.
- Rungs: c₁..c₈ = −1, 3/2, 1/2, −15, −135/4, −238/3, −1211/8, −4559/16, all in ℤ[1/6].

So the "preregistered exact computation" half of Done-when is met (computed before this bean was filed; its preregistration is the cds1 probe). The **closed forms of conj:qbeta-c-k-closed-forms do not hold at the canonical parameter**: they give c₃ = −2, c₇ = −8 and c₄ = −2b⁴, c₆ = 4b², against the exact 1/2, −1211/8, −15, −238/3. (The variables differ: u = b ℏ_q² against x = ℏ_q. But no rescaling x ↦ λx maps the sequences onto each other, because c₃ changes sign while c₇ keeps it.)

Still to do (content; owner card raised in the CKM thread):
1. A definition block "Q_β product ladder at the canonical Markov parameter", fixing the functional, x = ℏ_q, base point q = 1 and the product form, with lean.ref `QOU.QBeta.DFrameCkLadder.ladder_six_rungs`.
2. An authorNote on conj:qbeta-c-k-closed-forms recording that the closed forms do not hold at the canonical parameter (with the table above). Its scope sentence already limits it to z_aux.
Then this bean can complete. Note that the ladder inherits the conditional status of the scored row (C2–C3 of QOU.QBeta.DecayConjectures).

## 2026-12-19 11:45Z: completed
Owner card answer "Add both". Done on PR #15808, head 92128730ad. It adds a new block, def:qbeta-d-frame-ck-ladder, in mass-endomorphism. Its lean.ref is QOU.QBeta.DFrameCkLadder.sixRungs, and c1..c8 were re-checked with sympy. It also adds a dated caveat on conj:qbeta-c-k-closed-forms and an owner-rulings row. One item is left for the owner: the conjecture's prose Scope sentence says there is no ladder at z_D, which is now stale.
