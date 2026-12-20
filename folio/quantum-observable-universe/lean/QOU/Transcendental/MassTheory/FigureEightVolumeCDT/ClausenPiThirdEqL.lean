import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.ClausenPiThirdEqSixTails

/-!
# `FigureEightVolumeCDT`, step 7 of 15: `clausenPiThird_eq_L`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **Proved (no hypothesis):** `Cl₂(π/3) = (3√3/4) · L(2, χ₋₃)`. -/
theorem clausenPiThird_eq_L :
    clausenPiThird = 3 * √3 / 4 * dirichletLChiMinus3Two := by
  rw [clausenPiThird_eq_sixTails]
  have hL := dirichletL_eq_sixTails
  have h24 := sixTail_two_sub_four
  -- T₁ + T₂ − T₄ − T₅ = (L + (T₂ − T₄)) + (T₂ − T₄) = L + L/2 = 3L/2
  have hsum : sixTail 1 + sixTail 2 - sixTail 4 - sixTail 5 =
      3 / 2 * dirichletLChiMinus3Two := by linarith
  rw [hsum]; ring

end QOU.Transcendental.Volumes
