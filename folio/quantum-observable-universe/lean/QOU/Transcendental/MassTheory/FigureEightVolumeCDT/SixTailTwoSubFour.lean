import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.DirichletLEqSixTails

/-!
# `FigureEightVolumeCDT`, step 4 of 15: `sixTail_two_sub_four`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

theorem sixTail_two_sub_four :
    sixTail 2 - sixTail 4 = dirichletLChiMinus3Two / 4 := by
  unfold sixTail dirichletLChiMinus3Two
  rw [← (summable_sixTail 2 (by norm_num)).tsum_sub (summable_sixTail 4 (by norm_num)),
    div_eq_mul_inv, ← tsum_mul_right]
  congr 1; funext m
  have h1 : (0 : ℝ) < 3 * m + 1 := by positivity
  have h2 : (0 : ℝ) < 3 * m + 2 := by positivity
  push_cast
  field_simp
  ring

/-! ## `Cl₂(π/3) = (√3/2)(T₁ + T₂ − T₄ − T₅)` -/

end QOU.Transcendental.Volumes
