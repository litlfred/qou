---
# qou-m117
$schema: bean/1.0.0
title: 'B (BACKUP): bypass convention via CM theory — Bring Jacobian ~ E^4, compute E period ratio from its Weierstrass model (CM point documented independent of B-N normalization); self-certifies vs the (1,5,5,5) gate'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T12:02:29Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-3l2l
---


---
OUTCOME (2026-07-25, branch claude/alpha-em-cm-weierstrass-scale-2026-07-25, NOT closed — closing is human-only):
- CM leg REFUTED honestly (scope-(a)): j(tau0) = -121945/32 and j(5tau0) = -25/2 are non-integral rationals; CM j-invariants are algebraic integers => neither 50a factor has CM. The literal 'CM point' mechanism is closed.
- Q-model leg EXECUTED: exact Q-rational Weierstrass models from j alone (Fraction round-trip exact); AGM periods from the models == independent j-inversion to ~1e-58; tau0 recovered at 50 dps by the exact SL2(Z) word: tau0 = -1/2 + i/(4*Im tau_A_fund) = -0.5 + 0.18667646246...i (corpus 6-digit match).
- (1,5,5,5) GATE SELF-CERTIFIED: reduce(5*tau0) == tau_B_fund to 7.8e-62 (X0(5) + j-labelling confirmed); Im-ratio = 5 EXACT at 50 dps — Braden-Northover convention certified with zero period-matrix input.
- Tau-scale gate NARROWED to a discrete set (Neron per-curve normalization; residual freedom = isogeny-degree pullbacks through Jac(Bring) -> E_{5tau0}^3 x E_{tau0}).
- OBSERVATION (double-gated, OPEN, owner-level, no ID): route-C gate ratio 24.9997244717 is within 1.1e-5 of 25 = deg(5-isogeny)^2; ratio is normalization-carrying per route C itself.
- Deliverables: computations/alpha_em/alpha_em_b2_cm_weierstrass_scale_probe.py (+witness 7/7), docs/audits/2026-07-25-alpha-em-b2-cm-weierstrass-scale.md, ledger row in docs/coordination/alpha-em.md. Nothing wired; 1/(8pi) stays phase-4.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-16 — On-`main` Verification & `Q-3L2L-1 = 1` Cross-Link (`litlfred/qou#8141`)

- **Verified on `main`:** `computations/alpha_em/alpha_em_b2_cm_weierstrass_scale_probe.py`, `computations/alpha_em/alpha-em-b2-cm-weierstrass-scale.witness.json` (7/7 assertions PASS at 50 dps, provenance-hardened in `138ab4aa9a`, `f66e72840e`, `a6d6952090`), and `docs/audits/2026-07-25-alpha-em-b2-cm-weierstrass-scale.md` are all landed on `main`.
- **Cross-linked with `qou-mxnu` & `qou-vbz4` (`litlfred/qou#8141`):** `folio/quantum-observable-universe/lean/QOU/AlphaEM/StdBlockHoefsmitMarkovSchur.lean` (`non_vacuity_unaligned_not_proportional`) and `computations/alpha_em/std_block_hoefsmit_markov_schur_probe.py` (commit `593cd323f3c15de52fd2e46e8f2346c6fd815c68`) formalize why the raw isogeny-frame diagonal $(5, 5, 5, 1)$ certified here requires the $S_5$-equivariant intertwiner $W$ before comparing against the Hoefsmit diagonal $(576, 432, 384, 360)$.
- Kept at `status: in-progress` per owner governance.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-13 — isogeny-degree set tested (scope-(a))
Route-C ratio under the four entry-[j,j]=1 normalisations: 24.9997 (j=0), 25.0875, 25.1769, 25.2676; only j=0 is within 1e-4 of 25=5^2. All four sit near 8 pi=25.13 because the r_i spread is ~1%. Near-match is normalisation-specific; discrete set {5^m} stays support only. Prereg + result: docs/audits/2026-12-13-alpha-em-b2-isogeny-degree-set-prereg.md. Not closed.


## 2026-12-13 — true Neron normalisation done (scope-(a))
Minimal models E0=[1,0,1,-1,-2] (j=-25/2), E2=[1,0,1,-76,298] (j=-121945/32), 5-isogenous. Covolume ratio V2/V0 = 1/5 to 2.8e-136: Neron Hodge diagonal ratio is exactly 5 (the (1,5,5,5) gate), not 25. So 25=5^2 is not Neron-natural; route-C near-match stays an unexplained normalisation-specific observation. Probe computations/alpha_em_b2_neron_period_probe.py; audit docs/audits/2026-12-13-alpha-em-b2-neron-normalisation-prereg.md. Not closed.

## Round-3 note 2026-12-15

Math: an alpha_EM / Stokes / Bring-period keystone item. Grouped on round-3 card R3-B (alpha_EM and Stokes keystone) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-B routing 2026-12-15
Re-checked on main; not answered. Routed (ranked) per /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/keystone-handoff.md.


## Triage 2026-12-22 (thread "Build Riemann-surface and Bring Lean layer"): the Bring Lean layer is now on main or in review (#14893 commutant + hyperboloid, #14927 positivity, #17097 S₅-fixed Siegel points = τP in an integral symplectic basis). This bean is not answered by that layer: what remains is an α_EM identification or a q₀ numeric pin, which needs an owner content ruling (card in that thread) before any Lean or content work. Not claimed.


## Owner ruling 2026-12-22
Owner tapped "Keep as tracked conjectures" on the card "Decide what happens to the four α_EM-linked Bring beans" (thread "Build Riemann-surface and Bring Lean layer"): l1je, m117, jlto and x581 stay open conjecture beans for the α lane, with no Lean or content work until a derivation route is ruled in.
