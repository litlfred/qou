# Preregistration: full-table score before wiring the two odd-odd N = Z fixes

Written before any statistic below is computed. Owner card 2026-12-07 06:45Z ("Both, scored on full table first"). Follows
PR 12725 (`docs/audits/2026-12-07-odd-odd-nz-sign.md`). Exact Fraction / Arb arithmetic for the ladder; the strong part
from `TetrahedralSimplicialEvaluator` as production builds it. AME2020 is the comparison side only.

## The two changes (fixed now, no parameter)
- **F1 charge-symmetric labelling** in `strong_contact_budget_mev` (the production strong part): the minority species,
  min(Z, N), takes the `p_pref` sites. The strong cell rule depends on the labelling only through like/unlike structure
  (edges unlike, faces with 1 or 2 of a kind, tets and hinges with 2 and 2), which is invariant under swapping the
  species, so this is the counts of the mirror. Neutron-rich and N = Z nuclides are unchanged. Coulomb is untouched.
  The shell term is recomputed from the new pre-shell binding, as production does.
- **F2 SU(4) label in the Pauli ladder** (`pauli_ladder_conditional.ladder_shift`): the asymmetry argument N − Z is
  replaced by 2P, P the first Wigner label of the ground supermultiplet. P = |N − Z|/2 except odd-odd N = Z, where
  P = 1: those rows pay an extra d/2 = 4ε_F/(3A). Applies to B and to Q_β⁻ through the same function.

## Score (before → after)
Production row B_pred (all measured AME2020 nuclides, A ≥ 2): mean |%|, median |%|, rms MeV, on all, proton-rich
(Z > N), and the bands A ≤ 16, 17–56, 57–150, > 150. Conditional ladder row (B_pred − ladder): the same, and the
13-point odd-odd N = Z four-point mean Δ. Q_β⁻ composite rows (1009 transitions): mean and median |%|, before and after.

## Predictions (stated now)
- W1: production mean |%| on all does not rise (after ≤ before).
- W2: production rms on proton-rich falls.
- W3: conditional mean |%| on all does not rise.
- W4: conditional odd-odd N = Z mean Δ moves toward AME (|Δ_after − Δ_AME| < |Δ_before − Δ_AME|).
- W5: Q_β⁻ conditional mean |%| does not rise by more than 0.5 percentage points.

## Wiring rule (fixed now)
Wire F1 iff W1 and W2 hold. Wire F2 iff W3 and W4 hold. A change that fails its rule is not wired and goes back to the
owner with the numbers. W5 is reported, not gating.
