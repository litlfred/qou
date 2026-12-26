---
# qou-mr0u
$schema: bean/1.0.0
title: Derive the electroweak threshold M_R / M_U (sin^2 theta_W running scale) instead of listing candidates
status: completed
type: task
priority: normal
tags:
    - accuracy-frontier
    - electroweak
    - zero-fit
created_at: 2026-12-11T00:30:00Z
updated_at: 2026-12-26T17:45:00Z
parent: qou-d69e
---

Opened 2026-12-11 by the producers/B4/C5 sibling on the owner card 2026-12-10 (verbatim): "Keep open; list 4 candidates, none selected (Recommended)". Linked: qou-d69e (sin^2 theta_W row), qou-ac0w, qou-w5e5.

**Gap.** Table 3.7c sin^2 theta_W row runs from sin^2 theta_W(M_U) = 3/8 to M_Z, but the log-period ln(M_U/M_Z) (and, for the two-stage form, M_R(q0)) is not derived. The corpus has four candidate periods (computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json, one-loop GQW): Sweedler 4-hop (q0^2-1)^-4 -> 0.3422; Bring genus g = 4 -> 0.2338; fibre-dressed genus [2]^2 -> 0.2322; quantum genus [4] -> 0.2299 (PDG 0.23122(4)). conj:two-stage-weinberg-chiral-threshold also leaves several (M_R, M_U) pairs open. Choosing one is selection against the target. Literature: Georgi-Quinn-Weinberg 1974; Amaldi-de Boer-Fuerstenau 1991 (minimal non-SUSY running does not meet at one scale).

**Done when.** One threshold (or a proof that none of the candidates is forced) is derived in Lean / narrative from the model, with no reference to the measured sin^2 theta_W; then the row is wired (preregistered, selected = none until derived) or the negative result is recorded. Row regenerated via scripts/generate-accuracy-scorecard.py (PR #13404 lists the four candidates).



2026-12-13 (Opus thread, PR #14065): under premises P-gen (period = q-dimension of H^{1,0}(Bring)), P-dim (q-hook dims), P-bar (bar-even), the period is [4]_q, c = 5/2; [2]^2 is the q-dim of no 4-dim S5-module (Lean fibre_ne_dim4_s5_qdims). P-gen is NOT derived, so selected = none stays. Structural survivor [4] gives 0.2288/0.2299 vs PDG 0.23122 (comparison only), farther than [2]^2. Next: derive or refute P-gen (an index/trace on H^1(Bring) equal to the GQW running length). k = 14 in M_R = M_Z(q0^2-1)^-14 was picked from a menu by closeness to sin^2 theta_W (weinberg_two_stage_chiral_threshold_probe.py), not derived.

2026-12-13 F5: the Sweedler period t_S = 2 log(1/(Q-1))/pi is excluded under the named premise U-fam: the one-loop form holds on all of (1,Q0) with alpha^-1 bounded. Proved in Lean: it forces sin^2 < 0 somewhere on the family (QOU/StandardModel/WeinbergPeriodFiniteLimit.lean, commit e4e7c60fb, PR 14065). U-fam replaces 'finite classical limit'. The choice among c in {0,1,5/2} is still open. Next: two-loop running as a 2-dim group law.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a derivation of premise P-gen (running length = q-dimension of H^{1,0} of Bring's curve), or a proof that no candidate threshold is forced.

## 2026-12-26 completed: negative result recorded (PR #20086, merged 17:41Z)
Thread "Derive the electroweak unification threshold". Lean `QOU/StandardModel/ThresholdPeriodBound.lean`; audit `docs/audits/2026-12-26-unification-period-lower-bound.md`.
- One loop, SM or left-right stages, every coupling of the top stage meeting at M_U: the period is at least 4.618 at the corpus's own alpha_EM and alpha_s. Sweedler, 4, [2]^2 and [4] all lie below it, so P-gen fails under these premises.
- alpha_EM and alpha_s alone leave M_R free (`intermediate_scale_free`); a third coupling fixes M_R and M_U (`two_stage_thresholds_unique`). They are outputs, so neither k = 14 nor a listed period can be derived as an input.
- Not settled here: the electroweak-only reading (alpha_s not meeting at M_U), an SU(4)_C stage, and the choice of left-right content and N_H (F18).
- Tension: with alpha_U (Kashaev 42.276) and the W/Z sin^2 theta_W all six contents fail; the closest (triplet, N_H = 2) by 0.27 at two loops, 0.45 with SO(10) matching constants. The heavy spectrum is not derived, so tuning it would be a fit.
