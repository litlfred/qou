---
# qou-h1e0
$schema: bean/1.0.0
title: 'GAP: production strong part is short once the Coulomb is right (Pb208 needs ~2504 MeV, has 1769)'
status: todo
type: task
parent: qou-mfx1
priority: normal
created_at: 2026-12-04T06:50:21Z
updated_at: 2027-01-01T18:15:00Z
targets:
    - 'prop:vacuum-restriction-braided'
    - 'rem:transparency-does-not-give-restriction'
---

Opened from docs/audits/2026-12-04-binding-error-anatomy.md (owner card 2026-12-04, option B: open derivation work). Production B_pred now uses the corpus Coulomb (coulomb_energy_mev), so the residual is visible. Derive from the corpus; textbook coefficients are comparison only and must not be wired. Probe: computations/probes/binding_error_anatomy/. Related: qou-nvoq (A4 pairing = Delta_lambda chirality sign), qou-mgq3 (magic numbers).

## 2026-12-04 light-band finding (PR #11229)
Light band (A<=16) +17.3% is the asymmetry defect: |N-Z|<=1 rows are -8.2% (underbound), |N-Z|>=2 rows +28.8%. Model isobar slope ~1/3 of needed; like-nucleon edges (0.788 x pn) carry the surplus (post hoc: like=0 gives -4.6%, diagnostic only). Pairing part: odd-odd far rows +62%. Audit docs/audits/2026-12-04-light-band-overbinding.md.

## 2026-12-04 — bulk deficit is per-contact (PR #11260, issue #11259)
Above A=40 the residual is 0.567–0.573 MeV per uncapped FCC contact (2484 rows, preregistered). Volume-like with surface (m_V 3.86, m_S 6.82). Port-capped edges saturate, so production lacks edge surface energy. w/b_pair 0.2486 ≈ 1/4 flagged, not adopted. Open: derive a per-contact weight not consumed by the strand-pair cap (sl_3 web). qou-m1js spectral gap gives no size (scope a).

2026-12-04 (PR #11267, issue #11263): alpha Q over 1051 emitters, exact split with 4He taken exact: median 178 % (B_3d_beta) to 271 % (B_pred). Term-shape reading R2 only 0.05-0.14, so the alpha error is not asymmetry/Coulomb/pairing shaped; it is the four-nucleon separation slope dB/dA, i.e. this strong-deficit gap.

## 2026-12-04 13:50Z — W6 reading, Conditional row (PR #11260)
Bonds on one fundamental port of the 6-port density web (cap min(1,6/deg) on edges; cells keep the strand-pair cap): mean 30.1% → 8.1%, median 6.0%, 2218/2548 within 10%. Light +49% (|N−Z|≥2 +66%, N≈Z +12%), heavy +5.3%. Lean: QOU/Nuclear/BondFundamentalPortConjecture.lean (class BondUsesOneFundamentalPort, no instance) + StrandPairCapHalfBudget.lean (strand-pair rule ≤ 3A/2 = half the density-web budget), both sorry-free. Open: derive which port count a bond uses (do not close on the reading).

Closed post-merge: landed on origin/main in PR #13281 (5e04a8b474d).

## 2026-12-13 — REOPENED (rule 13a, bean qou-03xy)
Reopened by thread "Fix SM bookkeeping beans" under AGENTS.md rule 13a (owner, 2026-09-06: *"Don't close beans with open conjectures!!!"*). This bean's subject, the strong-part deficit (Pb208 needs ~2504 MeV, has 1769; ACCURACY.md §5.1 P1), is still open: the W6 bond-port reading is a Conditional row (`QOU/Nuclear/BondFundamentalPortConjecture.lean`, class `BondUsesOneFundamentalPort`, no instance), and the qou-brng close (PR #13472) found the bond network supplies no positive many-body term, leaving ~10.6 MeV at ⁴He to be found here. The 2026-12-09 "closed post-merge" line recorded that PR #13281 landed, not that the deficit was derived. Stays open until derived (compiled sorry-free Lean, no measured value in the proof), named as a premise (N-table row), or recorded as an honest scope-(a) negative.

## 2026-12-13 — #14125 attacks 1 and 2 (PR #14137, issue #14136), scope (a)
- Attack 1 negative: clique cluster coefficients of the cup-cap network under P1 (c3bar +0.014/+0.029, c4bar -0.159/-0.137 bond, over/under) give R-1 <= +0.016 and negative once tets count, vs observed +0.093..+0.026, wrong A-shape. The deficit is not a bond-network cluster term.
- Lean (PortRuleBondCountBound.lean): P1 graphs have 2|E| <= 3A; a K4 alpha is saturated. Bonds give <= 4.43 MeV/A, so the missing half must come from cells. 6Li <= 9 bonds (26.58 MeV, -16.9 %), alpha+d 7 bonds.
- Caution: nucleon-cell terms depend on the strand route (one P1 route gives a negative trace ratio for 4He ppnn). Next: Haar average over strand routes for K4 cells.
Still open; do not close (rule 13a).


2026-12-13 (later, PR #14137 a282bdd0d): exact route average over all 6^A strand assignments (cells conjugated by S3 permutation braids; a Reading). 4He -10.3/-12.6 %, 6Li prism -5.9/-6.1 % vs AME (lift +/-). Attack 1 on averaged cells: c3bar ~ +0.64 bond, band R-1 +0.29..+0.37 vs observed +0.09..+0.03, rising with A: still negative. Open: derive the lift/average; bulk overshoot of the triangle term.

## 2026-12-13T23:52:00Z: F1/F2 negatives from the Müger-centre thread (PR 14208, merged 2026-12-13T23:51Z, merge 9d3f4a6917)
- **F1 (scope a):** the third-order cluster term b3 is 0 when the strands are disjoint and negative otherwise. The Mayer wall stands; this route does not give b3 > 0.
- **F2 (scope a):** α is nearly transparent to α (|δ| ≤ 0.032 in every labelling) but not to a nucleon (up to 0.129); the effect scales like ln²q. Transparency does not supply the missing binding term.
- Paper: prop:vacuum-restriction-braided and rem:transparency-does-not-give-restriction. Thread: "Prove restriction via the Müger centre" (cmsg_011bkBLBMGfXd4kzKFRJBWKuG9VKoMM4GHDqjjhge95g75). Open conjecture work stays open; this bean is not closed.

## Filed 2026-12-15

Filed under milestone qou-mfx1 (Fix the mass formula) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-19: unbonded-contact Jones weight (Lead 10)
Derived and proved (sorry-free, generic algebra; `QOU/Nuclear/UnbondedContactJonesWeight.lean`): under port rule P1
an unbonded contact between two saturated bonds carries 1/[2]² of a bond (0.2473 at q0, 1/4 at q = 1); the R-matrix
on V^⊗4 gives the same ratio for crossed contacts. Scored (preregistered, `computations/probes/unbonded_contact_jones/`):
mean |err| 6.375 % vs R-b 6.252 %, heavy -4.5 %, so the bar fails, scope (a). Shape result: a_s/a_v = 0.964 vs AME 0.929
(production 0.80, R-b 1.20) with no fit. Light nuclei overbind +28.8 %. Nothing wired. Audit
docs/audits/2026-12-19-unbonded-contact-jones-weight.md. Open: the level (a_v 3.3 % short) and the light-band asymmetry.

## 2026-12-19 contact weight as a trace weight (thread "Write contact weight as a Turaev–Viro trace", branch claude/project-thread-vzhv64)
- Positive rewrite (Lean `QOU.Nuclear.ContactWeightWenzlTrace`, sorry-free, generic commutative ring): lead-10 unbonded-contact weight 1/[2]² = y₍₁,₁₎ = d₀/d_{1/2}², the z_D Wenzl singlet weight = τ(e/[2]); N44 lone-edge share s₀ = τ(σ) = z_D, bulk share s₄ = τ(e) = 1/[2], and s₀ = q²s₄. Label j = 0 is forced by e = [2]P₀, not chosen.
- Negative (scope a): the N44 split κ = T/O is not fixed by trace weights. Monotonicity window q⁻² < κ < q²; the lead-10 reading κ = 1/[2]² is excluded for all q > 1 (`contact_split_excluded`); the preregistered prediction "only κ ≡ 1 among ratios with ≤ 4 strands" FAILED: 7 of 75 inside at q₀, and τ(e)/y₍₃₎ = [2]²/[4] is inside for every q > 1 (`second_trace_ratio_in_window`).
- Energy reading (binding ∝ trace weight) not derived; nothing wired. Bean stays open.
- Audit docs/audits/2026-12-19-contact-weight-as-trace-weight.md; probe computations/probes/contact_weight_tv_trace/.
- 2026-12-19 T3 (PR 15958): N44 cell factors T, O are not ratios of coefficient-free trace weights: bar grading q^{4k} makes q·T·O = 1 impossible for q > 1 (Lean cell_factors_not_bar_graded). Open: traces with odd Laurent coefficients (τ(q·e) = s₁₁), and the energy reading.
- 2026-12-19 T4 (PR 15958): with q-power coefficients exactly one cell-factor pair survives, {[2]²/[4], [4]/(q[2]²)} (robust to 6 strands, |k| ≤ 4). Open: orientation (κ ≈ 0.932 or 1.073 at q₀), why single trace weights, energy reading.
- 2026-12-19 T5 (PR 15958): q → 1 does not orient the T4 pair ([2]²/[4] is 1 − O((q−1)²), the other 1 − O(q−1)). Still open: orientation, why single trace weights, energy reading.

- Audit docs/audits/2026-12-19-contact-weight-as-trace-weight.md; probe computations/probes/contact_weight_tv_trace/.

## 2026-12-19 gap decomposition (PR 15928 ca4b14324, computations/probes/contact_weight_gap_split/)
Preregistered, scope (a): 0.675 of the light-band +28.8 % is already in production; unbonded term smallest in the light band (0.49 MeV/A). Level deficit 0.419 MeV with a_v = bonds 3.11 + unbonded 2.30 + cells 6.99 MeV. TL gives 1/[2]² with one adjacent bond too, so no saturation term. Next: the cell route (route average / lift). Still open; do not close.

## 2026-12-19 route average derived (PR 15928 b3760cbf40, computations/probes/route_average_center/)
The strand-route average is the q = 1 case of the centre expectation E_Z of the cell algebra (exact to 4e-62); E_Z is lift-free, so the lift question is closed. E_Z cells: 4He 8.5036 bonds 25.11 MeV (-11.2 %), 6Li 10.1989 bonds 30.12 MeV (-5.9 %). P2 (between lifts) missed for 6Li by 0.003. Lean RouteAverageCentre (TL3 JW). Open: light-nucleus level, triangle overshoot in the bulk. Do not close.

## 2026-12-27 — re-measured on current production (thread "Close the binding-energy accuracy gap", bean qou-k0za)
²⁰⁸Pb from `computations/probes/heavy_overbinding_macroscopic/binding-mass-residuals.csv`: vol 3070.09, surf −559.11, sym −190.58, shell +16.33, pair +0.71, so the strong part is **2337.4 MeV**. Coulomb −674.39; B_pred 1663.06 against AME 1636.43 (**+26.6 overbound**). Against this bean's comparison figure (Coulomb ≈ 868, a textbook value for comparison only, never wired), the strong part needs about 2504, so it is short by about **167 MeV, not 735**. The gap has shrunk about 4.4×, and it now shows as the Coulomb/bulk cancellation of heavy_overbinding T8–T9 (production Coulomb about 14 % weak, a bulk underbinding of about 0.43 MeV per nucleon). The title's numbers are stale. The open object is unchanged: a derived bulk and surface pair (bulk_coefficients_derived §18, a_vol∞ 2.1 % weak, a_surf^W 4.8 % low). The routes closed in qou-k0za (2026-12-26/27) apply here too.

## 2026-12-27 T6 (thread "Write contact weight as a Turaev-Viro trace", branch claude/project-thread-vzhv64 456ccc3f1a)
Preregistered, prediction held: [2]^2/[4] is bar-invariant, [4]/(q[2]^2) is not (bar image = q^2 x itself). TV local weights are bar-invariant (literature premise), so if the tetrahedron factor is a TV weight it is [2]^2/[4]. No symmetric 6j with spins <= 3/2 matches either member. Lean section BarOrientation sorry-free. Still open: why the cell factors are TV weights at all, how [2]^2/[4] arises in a state sum, and the energy reading. Do not close.

## 2026-12-27 T7 (branch 558ff2d187, PR 20557)
[2]^2/[4] = <unknot>^2/<Hopf> (spin 1/2 S-matrix ratio) exactly; partner = q^-1 x inverse, q^-1 not a twist power. Identification only; why N44's tetrahedron carries it is open. Do not close.

2027-01-01 18:15Z: claimed by thread "Settle the Coulomb lattice conjectures" to sort conj:coulomb-radius-law-h, conj:coulomb-radius-law-l2 and conj:quartet-cell-term (these three only, not the rest of this bean) under the one-rule ruling of 2027-01-01.

## 2027-01-01 result for three blocks (branch claude/nuclear-density-radius-laws-2027-01-01, on top of PR 22529; not merged, waits for the owner's card)
- Radius laws H and L2 and the quartet cell term are choices: now def:coulomb-radius-law-h, def:coulomb-radius-law-l2, def:quartet-cell-term.
- New prop:folded-density-radius-law (Lean QOU/Nuclear/FoldedSecondMoment.lean): one centred profile folded with an A^(1/3) core forces the form of law H; only the core value and the value at A = 3 are chosen. A linear skin (L2) agrees with such a law at no more than one mass number.
- Corrected: the page called L2 the first-order form of law H. False; law H has no A^(-1/3) term.
- The four quartet rows move Conditional -> Selected; no number changed.
This bean stays open: why a complete quartet carries the cell, and the bulk strength, are not derived.

2027-01-01 18:37Z: the owner tapped "Open it, all 4 rows Selected". PR https://github.com/litlfred/qou/pull/22550 is open and ready; it goes in after PR 22529.
