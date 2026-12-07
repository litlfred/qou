import QOU.Core.WeightTwoPeriodEval
import QOU.Core.WeightTwoMotivicLayer
import QOU.Core.Fig8Li2Zeta6Motivic
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# `Fig8MotivicPeriodMap`, step 1 of 3: `per_L_f₂`

Split from `QOU.Transcendental.MassTheory.Fig8MotivicPeriodMap` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8MotivicPeriodMap.lean`.

Archimedean step: T1 per_L_f₂
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial QOU.Core.WeightTwoMotivicLayer

/-- The real period map on `ℚ[L, f₂]`. -/
noncomputable def per : MotAlg →ₐ[ℚ] ℝ := aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1)

/-- The two generators' periods: `per L = π`, `per f₂ = Vol(4₁)`. -/
theorem per_L_f₂ : per L = Real.pi ∧ per f₂ = QOU.Knot.FigureEightVolume.VOL_4_1 :=
  ⟨by simp [per, L, piWith], by simp [per, f₂, piWith]⟩

end QOU.Archimedean.Fig8Motive
