import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence.CosDiffEqChi5
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence

/-!
# `Cl3Zeta5PslqIndependence`, step 6 of 7: `summable_cube_bound`

Split from `QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_cube_bound
-/

namespace QOU.BraidKnot.Cl3Zeta5PslqIndependence

open Real

lemma summable_cube_bound (f : ℕ → ℝ) (hf : ∀ n, |f n| ≤ 1) :
    Summable (fun n : ℕ => f n / ((n : ℝ) + 1) ^ 3) := by
  have hs : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 3) := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 3))
    simpa [Nat.cast_add, Nat.cast_one] using this
  refine Summable.of_norm_bounded hs fun n => ?_
  rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < ((n : ℝ) + 1) ^ 3)]
  exact div_le_div_of_nonneg_right (hf n) (by positivity)

end QOU.BraidKnot.Cl3Zeta5PslqIndependence
