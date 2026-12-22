import Mathlib.Analysis.SumOverResidueClass
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements

/-!
# `FigureEightVolumeCDT`: the shared definitions

`dirichletLChiMinus3Two = L(2, χ₋₃)`, the six-residue tails `sixTail` and the summability of
`1/(a m + b)²`, split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` (strangler lane,
per-theorem audit). The overview is in that file. Names and namespaces are unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- `L(2, χ₋₃) = ∑_{n ≥ 0} (1/(3n+1)² − 1/(3n+2)²) = 0.78130…`. -/
noncomputable def dirichletLChiMinus3Two : ℝ :=
  ∑' n : ℕ, (1 / ((3 * (n : ℝ) + 1) ^ 2) - 1 / ((3 * (n : ℝ) + 2) ^ 2))

/-! ## Summability of `1/(a m + b)²` -/

/-- `1/(a m + b)²` is summable for naturals `a, b ≥ 1`. -/
lemma summable_inv_affine_sq (a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / (((a : ℝ) * m + b) ^ 2)) := by
  refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_)
    summable_inv_succ_sq
  have ha' : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hb' : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hle : (m : ℝ) + 1 ≤ a * m + b := by nlinarith
  have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  apply one_div_le_one_div_of_le (by positivity)
  exact pow_le_pow_left₀ hpos.le hle 2

/-- `T b = ∑_{m ≥ 0} 1/(6m + b)²`. -/
noncomputable def sixTail (b : ℕ) : ℝ := ∑' m : ℕ, 1 / ((6 * (m : ℝ) + b) ^ 2)

end QOU.Transcendental.Volumes
