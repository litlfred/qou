# Preregistration: why β follows the S_A average and binding the arranged state

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired, production unchanged · committed before any number of this probe is computed. Issue #12862; builds on PR #12867 (route C), PR #12898 (isospin split, projection, surface flips) and PR #12901 (ground-state placement).

## Question
On PR #12901's base, the per-conversion β⁻ step fits when the strong part is the S_A (placement) average (median |ΔQ|/Q 24.5 %), while absolute binding fits with the arranged ground-state placement (4.48 % mean; S_A 25.45 %). Why, and can one structure give both?

## Data (fixed before any number)
* Strong parts per nuclide: `computations/probes/strong_ground_state_placement/strong-by-placement.json` (keys `A,Z`; `S_A_average`, `ground_state`, `row_p_pref`), identical to `beta_conversion_charge_symmetric/strong-by-placement.pr12901.json`.
* Transitions, need, ladder, Coulomb: `beta_conversion_charge_symmetric/per_transition.json` (1,009 transitions).
* Notation: S_gs, S_avg; D = S_gs − S_avg; isobaric step δX(A,Z) = X(A,Z+1) − X(A,Z) (the strong step of the β⁻ transition (Z,N) → (Z+1,N−1)); Z0(A) = ⌊A/2⌋; I = (N − Z)/A of the parent.

What is already known (so these checks are not blind): Addendum 2 of `docs/audits/2026-12-07-beta-conversion-charge-symmetric.md` gives mean step 13.11 (S_A) vs 16.18 MeV (ground state) on the same ladder, so mean δD ≈ 3.07 MeV; PR #12898 Part 3 (projection, Q1 fail) and Part 4 (sudden single flips, K1–K4) are already scored.

## Reading (a): isospin projection / "difference constant along isobars"
* **A1 (identity, Lean):** two functions on an isobar have equal isobaric steps on an interval iff their difference is constant there. So β cannot distinguish S_gs from S_avg iff D is constant along each isobar.
* **A2 (number):** mean |δD| over the 1,009 transitions. Reading (a) in its "constant difference" form **passes iff mean |δD| < 0.5 MeV**. Expected: **fail** (≈ 3 MeV from Addendum 2).
* A3: projection onto T = |T_z| is PR #12898 Part 3 (Q1 fail: 75.0 %); not rerun, cited.

## Reading (b): sudden approximation
* **B1 (identity, Lean):** if the daughter's arranged strong count is the maximum over daughter labellings, every single flip of any parent labelling, and every average of such flips, gives a step ≤ the ground-state step. So a sudden step can only lie below the ground-state step.
* **B2 (number, already known):** PR #12898 Part 4 K3 (average over all neutron sites of the parent ground state) gave 5.00 MeV mean, 211.6 % median. Reading (b) passes iff a sudden arm reaches median < 30 %. Expected: **fail** (cited, not rerun). Structural note to be argued in the audit: Q is a ground-state mass difference; the sudden approximation governs the daughter-state population, not Q.

## Reading (c): ordering vs mean field (isoscalar from the arranged state, isovector from the average)
Literature basis: the arranged state is a classically ordered isospin "alloy" (L1_0 / L1_2 on FCC), whose energy vs concentration is piecewise linear (convex hull of ordered phases), i.e. a cost linear in |N − Z| with an A-independent coefficient; the S_A average is the Bragg–Williams random (mean-field) value, quadratic in N − Z with a 1/A coefficient — the form of the empirical symmetry energy and of the Wigner SU(4) Casimir.

* **C1 (cusp, number):** for even A ≥ 40 with both (A, A/2 − 1) and (A, A/2) in the data, compare |δS_gs| and |δS_avg| at Z = A/2 − 1 (the conversion into N = Z). Prediction: |δS_gs| ≥ 3 |δS_avg| in ≥ 80 % of those isobars. Pass/fail as stated.
* **C2 (shape in I, number):** transitions with A ≥ 57, binned by parent I in [0, 0.08), [0.08, 0.16), [0.16, 0.24), [0.24, ∞). For X ∈ {gs, avg, strong-need = need − ladder}, R_X = (mean δX in the highest populated bin) / (mean δX in the lowest populated bin). Prediction: |ln R_avg − ln R_need| < |ln R_gs − ln R_need| (the need grows with I like the average, not flat like the arranged state). Not evaluable if any of the three lowest-bin means is ≤ 0; reported as such.
* **C3 (hybrid, number):** S_H(A,Z) = S_gs(A,Z0) + S_avg(A,Z) − S_avg(A,Z0). By construction (Lean, L2) its isobaric step equals S_avg's, so its β score equals arm G1 exactly (24.5 % median). Absolute binding: same row as PR #12901 with only the strong part replaced (B = pre + shell.delta_b(Z, N, pre), pre = b_strong − s0 + S_H + oct − E_C(site sum)). Prediction: mean |error| < 4.48 % (ground state) and heavy (A ≥ 151) signed mean closer to 0 than −3.0 %; light band (A ≤ 16) stays over-bound (> +20 %). **Pass iff mean < 4.48 % and heavy improves.** This is a Reading (isoscalar from the correlated state, isovector from the mean field), not a derivation; nothing is fitted (no parameter).
* **C4 (Wigner cusp of the quantum lift on the mean-field graph, exact):** on the complete graph K_A the isospin-invariant edge lift Σ(1 − P_ij) has, at T = |T_z|, the value ZN + min(Z, N) (Lean, L3), versus ZN for every classical labelling. Rescaled to the averaged edge weight, the cusp per conversion at N = Z is c_A = (b − b_like) Σ shares / C(A,2). Prediction: c_A < 0.3 MeV for every A ≥ 40, i.e. the quantum (Casimir) Wigner cusp is an order of magnitude below the arranged state's cusp and cannot replace it.

## Lean (new file `QOU/Nuclear/BetaAverageVsArranged.lean`, standard axioms, no sorry)
* L1 isobaric steps equal ⇔ difference constant (additive group, ℤ-indexed).
* L2 hybrid: step of S_H = step of S_avg; S_H(Z0) = S_gs(Z0).
* L3 complete-graph Casimir: (Z+N)(Z+N+2) − (N−Z)(N−Z+2) = 4(ZN + Z) over a commutative ring.
* L4 variational (sudden) bound: average of values each ≤ M is ≤ M.

No measured value enters Lean. Comparison numbers use AME only through the existing need / Q_AME fields. No polyfit/lstsq/linspace.

## Amendment 1 (after A2, C1, C2, C4 were computed; before any C3 number)
C3 as written needs S_gs(A, ⌊A/2⌋), which PR #12901's table holds only where that nuclide has an AME mass: 175 isobars (A ≥ 78) have none, so the heavy band would drop out and the run stopped on an empty band. The definition of S_H is unchanged; the missing S_gs(A, ⌊A/2⌋) is computed with PR #12901's own search (`ground_state(A, Z0, pref_placement(A, Z0))`, re-scored with `strong_mp`), a model count with no measured input. Predictions and the pass bar of C3 are unchanged. Also reported: a check that the search reproduces the table where it exists (10 isobars).
