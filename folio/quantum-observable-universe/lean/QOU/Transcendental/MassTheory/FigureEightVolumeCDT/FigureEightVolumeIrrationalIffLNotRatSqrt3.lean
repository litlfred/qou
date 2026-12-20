import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.IrrationalVolDivSqrt3OfCDT

/-!
# `FigureEightVolumeCDT`, step 14 of 15: `figureEightVolumeIrrational_iff_L_not_rat_sqrt3`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **Exact reduction (proved):** `Vol(4₁)` is irrational iff
    `L(2, χ₋₃) ∉ ℚ · √3`. -/
theorem figureEightVolumeIrrational_iff_L_not_rat_sqrt3 :
    FigureEightVolumeIrrational ↔ ∀ r : ℚ, dirichletLChiMinus3Two ≠ (r : ℝ) * √3 := by
  have h3 : √3 * √3 = (3 : ℝ) := Real.mul_self_sqrt (by norm_num)
  have hs : (√3 : ℝ) ≠ 0 := by positivity
  unfold FigureEightVolumeIrrational
  rw [volFigureEightSeries_eq_L]
  constructor
  · intro hirr r hr
    apply hirr
    refine ⟨9 / 2 * r, ?_⟩
    rw [hr]; push_cast
    linear_combination (-(3 / 2 * (r : ℝ))) * h3
  · rintro hne ⟨s, hs'⟩
    apply hne (2 * s / 9)
    have hc : (3 * √3 / 2 : ℝ) ≠ 0 := by positivity
    apply mul_left_cancel₀ hc
    rw [← hs']; push_cast
    linear_combination (-(s : ℝ) / 3) * h3

/-- **Open target** (the `ℚ(√3)` analogue of CDT for `{1, L}`):
    `1, L(2, χ₋₃)` are linearly independent over `ℚ(√3)`, written as
    `ℚ`-linear independence of `1, √3, L, √3·L`.  Not known. -/
def LOneIndepOverQSqrt3 : Prop :=
  LinearIndependent ℚ ![(1 : ℝ), √3, dirichletLChiMinus3Two, √3 * dirichletLChiMinus3Two]

end QOU.Transcendental.Volumes
