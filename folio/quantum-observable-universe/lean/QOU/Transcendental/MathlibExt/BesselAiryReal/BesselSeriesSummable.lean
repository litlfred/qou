import QOU.Transcendental.MathlibExt.BesselAiryReal.OneLeGammaOfTwoLe
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 2 of 9: `besselSeries_summable`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 besselSeries_summable
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

/-- **The Bessel series converges for every real order and argument.** Eventually
`m + ν + 1 ≥ 2`, so `Γ(m+ν+1) ≥ 1` and the term is dominated by `|x|^m/m!`. -/
theorem besselSeries_summable (ν x : ℝ) : Summable (besselSeriesTerm ν x) := by
  refine Summable.of_norm_bounded_eventually (Real.summable_pow_div_factorial |x|) ?_
  obtain ⟨N, hN⟩ := exists_nat_ge (1 - ν)
  refine Nat.cofinite_eq_atTop ▸ Filter.eventually_atTop.mpr ⟨N, fun m hm => ?_⟩
  have hmN : (N : ℝ) ≤ m := by exact_mod_cast hm
  have hG : 1 ≤ Gamma (m + ν + 1) := one_le_Gamma_of_two_le (by linarith)
  have hfac : (0 : ℝ) < (m ! : ℝ) := by exact_mod_cast Nat.factorial_pos m
  rw [besselSeriesTerm, Real.norm_eq_abs, abs_div, abs_mul, abs_pow,
    abs_of_pos hfac, abs_of_pos (by linarith : (0 : ℝ) < Gamma (m + ν + 1))]
  apply div_le_div_of_nonneg_left (pow_nonneg (abs_nonneg x) m) hfac
  nlinarith

/-! ## Airy -/

/-- Real specialisation of `airyACoeff`. -/
noncomputable def airyA : ℕ → ℝ
  | 0 => 1
  | k + 1 => airyA k / ((3 * k + 2) * (3 * k + 3))

/-- Real specialisation of `airyBCoeff`. -/
noncomputable def airyB : ℕ → ℝ
  | 0 => 1
  | k + 1 => airyB k / ((3 * k + 3) * (3 * k + 4))

/-- `Ai(0) = 3^{−2/3} / Γ(2/3)` (DLMF 9.2.3). -/
noncomputable def airyAiZero : ℝ := (3 : ℝ) ^ (-(2 / 3 : ℝ)) / Gamma (2 / 3)

/-- `Ai'(0) = −3^{−1/3} / Γ(1/3)` (DLMF 9.2.4). -/
noncomputable def airyAiPrimeZero : ℝ := -((3 : ℝ) ^ (-(1 / 3 : ℝ)) / Gamma (1 / 3))
end MathlibExt.BesselAiry
