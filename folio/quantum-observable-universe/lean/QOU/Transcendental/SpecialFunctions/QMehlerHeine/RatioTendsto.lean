import QOU.SpecialFunctions.QMehlerHeineTerm
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The ratio of the terms tends to `1`

For fixed `k` it is a product of `2k` factors, each of which tends to `1`.

Archimedean step: T3 ratio_tendsto
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

variable {R : Type*} [NormedCommRing R]

/-- For fixed `k`, `ratio q c n k → 1` as `n → ∞`. -/
theorem ratio_tendsto {q : R} (hq1 : ‖q‖ < 1) (c : R) (k : ℕ) :
    Tendsto (fun n => ratio q c n k) atTop (𝓝 1) := by
  have hp : Tendsto (fun k => q ^ k) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq1
  have h : Tendsto (fun n => ∏ j ∈ range k, ((1 - q ^ (n - j)) * (1 - q ^ (n + 1 + j) * c)))
      atTop (𝓝 (∏ _j ∈ range k, ((1 - 0) * (1 - 0 * c)))) := by
    refine tendsto_finset_prod _ fun j _ => ?_
    refine (tendsto_const_nhds.sub (hp.comp (tendsto_sub_atTop_nat j))).mul
      (tendsto_const_nhds.sub ((hp.comp ?_).mul_const c))
    exact (tendsto_add_atTop_nat (1 + j)).congr fun n => by omega
  simp only [sub_zero, zero_mul, mul_one, prod_const_one] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop k] with n hn
  rw [ratio, if_pos hn]

end QOU.SpecialFunctions.QMehlerHeine
