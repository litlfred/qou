# Preregistration: light over-binding on the ground-state base, the Pauli side

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired, production unchanged. Owner card 14:18:56Z, "Do all of these, light first". Committed before any number was computed.

## What is known before the run
On the strong ground-state base (PR 12901: one density + octahedra + TF edges, site-sum Coulomb, ground-state proton placement; 4.48 % mean), the A ≤ 16 band over-binds by +26.4 % signed mean. Reading the per-nuclide table (`../strong_ground_state_placement/binding-by-placement.json`) before writing this: the over-binding sits on nuclides far from N = Z (10He +106 %, 13Li +85 %, 8C +65 %, 11O +100 %), while N ≈ Z light nuclides are within about ±10 %, and there is a step of about +20 % at A = 16, where the shell term starts (15O −10 %, 16O +20 %). The diagnostic residual projection on that base has a missing asymmetry coefficient of −12.7 MeV and a volume residual of +1.8 MeV per nucleon.

The base carries no kinetic (Pauli) energy: the strong count is a bond network. The corpus already has the Pauli side as a Conditional term, the derived Pauli ladder (`QOU/Nuclear/PauliLadderSymmetry.lean`, class `FermiSpacing`, no instance), and the one-density row (V5) reads it at the FCC core density times the Yukawa fold g(A): L(A, Z) = ε_F,fcc g(A) · c(A, Z), with c(A, Z) = E(N) + E(Z) − 2E_even(A/4) at d = 8/(3A), plus the SU(4) odd-odd N = Z step, exactly as `ladder_shift`. No parameter.

## Arms
* G: ground-state base (PR 12901), as scored.
* G + L: G minus L(A, Z) (subtracted after the shell term, as in V5).
* P + L: the `p_pref` row minus L, for comparison.

## Predictions
* P1: G + L light band (A ≤ 16) signed mean falls from +26.4 % to below +10 %.
* P2: on light nuclides far from N = Z (A ≤ 20, |N − Z| ≥ 4) the mean |error| at least halves.
* P3: the heavy band (A ≥ 151) gets more negative by 3 to 8 points (the ladder removes binding from every N > Z nuclide).
* P4: the diagnostic asymmetry coefficient moves from −12.7 MeV to within ±4 MeV of zero; the volume coefficient stays positive.
* P5: 16O (N = Z, even-even, L = 0) is unchanged, so the A = 16 step is not a Pauli effect.

## Bars
* **Light pass** if P1 and P2 both hold.
* The overall mean is reported, not barred: it is expected to rise because of P3. A light pass with a heavy loss says the strong shortfall is a symmetric volume deficit, which is the third probe on the card.
