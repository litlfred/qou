---
# qou-qcov
$schema: bean/1.0.0
title: 'GAP: braid-covariant non-pairwise QED insertion with derived M-coefficient b and scale c_em'
status: in-progress
type: task
priority: high
created_at: 2026-11-20T08:45:45Z
updated_at: 2026-12-19T17:20:00Z
parent: qou-7xl8
---

**Open (scope a).** Follows PR #8552 (QOU.BraidsAndKnots.NucleonQEDCovariance, 70 theorems, sorry-free).

Proved (scope b): on W_p=(2,1), W_n=(1,2) the commutant of the crossing action is {a·1 + b·M}
(commutant_A_iff/_B_iff); the #8518 adjacent insertion Q12+Q23 is not covariant (T2) and on W_p
tr((Q12+Q23)X) = −tr(Q13 X) for every X (T3); the all-pairs Coulomb insertion projects to b = 0
(E_QPair_Mcoeff_zero), giving n−p = (q⁻¹ − q − c_em/3)·tr(w). Any covariant insertion yields
a·tr(w) + b·q^|w|·tr N on positive words (T4); a·tr(V³) + b·tr N on V³.
Projected onto its covariant part the #8518 proton term shrinks by factor −0.00718 (0.2201 →
0.0016 keV); the connected n−p by −0.00238.

Scales measured (proton q0, connected trace 4.307e-4): m_e 0.2201 keV, E0_tower 1.821, alpha_bind
1.613, alpha_em·E0_tower 0.0133 vs the mu–p gap 0.2288 keV. Single-functional consistency asks for
c_em = alpha_em·E0_tower; only m_e lands near the gap ⇒ the scored two-term is a selection.

What would close it: a braid-covariant-by-construction non-pairwise operator (candidate: strand-
labelled crossing insertion; Milnor μ̄(123)·Q1Q2Q3 for the Borromean, all pairwise lk = 0) with b
and c_em derived, not tuned. Front: branch claude/qed-crossing-covariant-mubar-2026-11-20.
NOTE: owner ruled 2026-11-20 that two-term is PRIMARY in the scorecard (PR #8549) and in the q0
pin (PR #8554) regardless; this bean tracks the derivation, which those rulings do not supply.

**2026-11-20T09:05:12Z — strand-labelled candidate closed in the negative within its class (PR #8557, scope b).**
QOU.BraidsAndKnots.CrossingCovariantQED (sorry-free): first-order crossing-local insertions with
strand-label-dependent coefficients are braid-covariant only as the charge-weighted coloured writhe
Σ Q_sQ_t·2lk_st; all pairwise lk vanish on V³ ⇒ M_p^QED = Δm_QED = 0 at every q (Hopf control 8/9).
Central insertions also vanish on V³. Fixed-position insertion not covariant (defect ∝ (q−q⁻¹)(q²+1)).
μ̄ survives only as the even term c₃·Q₁Q₂Q₃·μ̄² (n−p split (2/9)c₃) — c₃ underived (bean qou-qc3d).
Scope (a) only for non-local / second-order operators. Bean stays open.


## 2026-11-20T14:39:28Z W13 — owner asked "if derived+proved, update compute; if not, work on it"

Measured status for the q_2t pin: NOT derived. The +220 eV is the adjacent-pair insertion, = minus the dropped pair (NucleonQEDCovariance.lean T3); covariant all-pairs gives b=0 and a proton term +3.09e-6 vs -4.31e-4 (opposite sign, ~0.7%); scale m_e selected among four. So q_2t is NOT adopted as a pin. This bean is the open premise; owner asked it to be worked on.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: Commutant of the crossing action on W_p, W_n is {a·1 + b·M}; all-pairs Coulomb projects to b = 0; adjacent insertion is not covariant (NucleonQEDCovariance, PR #8552). Strand-labelled candidate negative in its class (PR #8557).
Still open: A covariant insertion with derived b ≠ 0, and the scale c_em without the Witten-κ sorry.

## 2026-12-19T14:41Z — claimed (thread "Finish mixing and electroweak PRs", https://claude.ai/code/session_0151ZZJze7GbKE84N9QASMQ6)
Plan: literature first; then test second-order covariant candidates (charge-weighted Jucys–Murphy, full-twist-dressed charge, μ̄-type) for a derived b ≠ 0 on W_p/W_n; Lean first.

## 2026-12-19T15:20Z — charge-only route closed at every body order (scope b); branch claude/qcov-charge-diagonal-scalar-2026-12-19 (205c17c7e5)
The M-coefficient of a covariant O = a·1 + b·M is its (1,2) entry. Every polynomial in Q₁,Q₂,Q₃ (pairwise, Q₁Q₂Q₃, higher) is diagonal, so it is a scalar: b = 0. Lean (ring-level, sorry-free): QOU.BraidsAndKnots.ChargeDiagonalCovariantScalar. Audit: docs/audits/2026-12-19-qcov-charge-diagonal-insertions-are-scalar.md. μ̄(123)·Q₁Q₂Q₃ alone gives b = 0.
Still open (scope a): b ≠ 0 needs a flavour-moving operator — spin-flavour magnetic term (DGG 1975) needs spin on the strands; the U_q(gl₂) Casimir has b ≠ 0 but is not an EM insertion. c_em still underived. PR awaits owner OK (math PR rule).

## 2026-12-19T16:20Z — PR #16001 (issue #15994); spin route stage 1
Owner card 15:17:57Z "Open PR, then try spin route". Spin route, exact probe computations/qcov/qcov_spin_route_symmetric_dims_probe.py:
- Deligne-product braiding A_i⊗A_i on flavour⊗spin: q-symmetric proton weight space dim 2 at q=1, 1 at generic q (only Δ⁺): no proton state in that model.
- gl₄ Hecke braiding on C⁴: dim 2 generic, but spin (gl₂⊗gl₂ ⊂ gl₄ tensor embedding) is not a U_q symmetry, so no covariant J=1/2 projector separates p from Δ⁺.
Model choice is with the owner. Bean stays open.

## 2026-12-19T16:40Z — spin route stage 2 (owner card 15:59Z "gl4, insertion picks states"), PR #16001 head 1b5e5a097d
gl₄ Hecke model; covariant part e·H·e of H = Σ QᵢQⱼ(2X_ij − 1) on the rank-2 q-symmetric isotype. q=1: eigenvalues 0, 4/3 (Δ⁺, p) and −1/3, 1 (Δ⁰, n) = classical DGG. Generic q: n − p = (7q²+4q+7)/(9(q²+1)) − 2(q²+4q+1+√D)/(9(q²+1)), D = 13q⁴−16q³+42q²−16q+13; ≈ −0.33213 at q₀ (−1/3 at q=1). Probe: computations/qcov/qcov_spin_route_gl4_magnetic_probe.py.
Open: magnetic scale (c_em); q-deformed spin exchange untested; flavour-space b not defined in this model; no Lean yet.

## 2026-12-19T17:20Z — stage 3 (coordinator 16:07Z order: q-exchange, Lean q=1, scale)
q-deformed spin exchange (q⁻¹·U_q(gl₂) Hecke on spin factors): q=1 limit = DGG; real eigenvalues at q₀; n−p (J=1/2 branch) ≈ −0.335098 vs −0.332133 classical swap. Two exchange choices, none selected by the model; choosing by data = fit. Probe computations/qcov/qcov_spin_route_gl4_qexchange_probe.py. Next: Lean for q=1 values (Matrix ratchet question to owner), then scale.

## 2026-12-19T18:05Z — Lean ring-level and scale stage
Lean: SymmetricExchangeTransfer.lean (ring level, sorry-free, sweep green) shows that on flavour-symmetric states the spin exchange equals the flavour exchange, so the q=1 magnetic values are classical (head 46c5c2c313). The owner card on whether to also admit a thin Matrix file is open.
Scale: preregistered (3f78980605), then probe qcov_magnetic_scale_comparison_probe.py (f02d31c7de). S1: c_em is NOT derived; the contact density and strand mass have no CAL route (prior art np_em_unit_magnetic 2026-12-03; Cottingham Option 1; waits on qou-1jqd). S2 comparison only: Delta E_M = +0.010076 MeV (swap) / +0.010166 MeV (q-exch) vs reading +0.010112. Nothing wired. Bean stays open: b != 0 covariant EM insertion and c_em both open.
