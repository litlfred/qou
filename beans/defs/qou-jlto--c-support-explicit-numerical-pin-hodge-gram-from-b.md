---
# qou-jlto
$schema: bean/1.0.0
title: 'C (SUPPORT): explicit numerical pin — Hodge Gram from Braden-Northover τ₀·C vs Markov Gram on std block at q₀ (Hoefsmit); extract/falsify scale c'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-24T16:54:55Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-3l2l
---


## 2026-07-24 — Option C Markov-side pin landed (PR #4168)
- (i) contravariant-form space nullity = 1 → scalar-commutant/Schur premise of #4160 CONFIRMED for the actual (4,1) block at q₀.
- (ii) unique invariant form symmetric + diagonal (seminormal Gram) → IsSymm premise confirmed.
- (iii) w_(4,1)(q₀) = d_q²/[5]_q! ≈ 0.128620 = Markov-side pin of c.
- OPEN remaining: Hodge-polarization normalization (Braden–Northover period matrix); c = markov_norm/hodge_norm. Also sub-piece (ii) S₅-equivariance of τ-image. No fabrication; 1/(8π) phase-4.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-24 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-16 — On-`main` Verification & `Q-3L2L-1 = 1` Cross-Link (`litlfred/qou#8141`)

- **Verified on `main`:**
  - `folio/quantum-observable-universe/lean/QOU/Archimedean/TauS5EquivarianceReduction.lean` (landed in `15f0d73c8a`, `29f9a7462a`, moved to `folio/` in `114b24ba5b`, updated in `e389b33b05`), together with `folio/quantum-observable-universe/lean/QOU/Archimedean/CanonicalTitsIso.lean` and `folio/quantum-observable-universe/lean/QOU/Archimedean/PeriodMapWeightReduction.lean` (`0` `sorry`).
  - Probes & witnesses on `main`: `computations/alpha_em/alpha_em_b2_tau_id_c_pin_probe.py` (`computations/alpha_em/alpha-em-b2-tau-id-c-pin.witness.json`), `computations/alpha_em_b2_scalar_c_probe.py` (`computations/alpha-em-b2-scalar-c.witness.json`), `computations/alpha_em_b2_tits_deformation_probe.py` (`computations/alpha-em-b2-tits-deformation.witness.json`), `computations/alpha_em_b2_period_intertwiner_probe.py` (`computations/alpha-em-b2-period-intertwiner.witness.json`), and audit `docs/audits/2026-07-25-alpha-em-b2-tau-id-consolidation.md`.
- **Companion algebraic formalization (`qou-mxnu`, `qou-vbz4`):** `folio/quantum-observable-universe/lean/QOU/AlphaEM/StdBlockHoefsmitMarkovSchur.lean` and `computations/alpha_em/std_block_hoefsmit_markov_schur_probe.py` (commit `593cd323f3c15de52fd2e46e8f2346c6fd815c68`, PR `https://github.com/litlfred/qou/pull/8141`) formalize the `SYT(4,1)` Hoefsmit diagonal Gram and the exact intertwiner transport $W^T M_S W = 10 \cdot \mathrm{diag}(1, 3/4, 2/3, 5/8)$ onto $M_S = 5 I_4 - J_4$.
- Kept at `status: in-progress` per owner governance.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Round-3 note 2026-12-15

Math: an alpha_EM / Stokes / Bring-period keystone item. Grouped on round-3 card R3-B (alpha_EM and Stokes keystone) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-B routing 2026-12-15
Re-checked on main; not answered. Routed (ranked) per /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/keystone-handoff.md.


## Triage 2026-12-22 (thread "Build Riemann-surface and Bring Lean layer"): the Bring Lean layer is now on main or in review (#14893 commutant + hyperboloid, #14927 positivity, #17097 S₅-fixed Siegel points = τP in an integral symplectic basis). This bean is not answered by that layer: what remains is an α_EM identification or a q₀ numeric pin, which needs an owner content ruling (card in that thread) before any Lean or content work. Not claimed.


## Owner ruling 2026-12-22
Owner tapped "Keep as tracked conjectures" on the card "Decide what happens to the four α_EM-linked Bring beans" (thread "Build Riemann-surface and Bring Lean layer"): l1je, m117, jlto and x581 stay open conjecture beans for the α lane, with no Lean or content work until a derivation route is ruled in.
