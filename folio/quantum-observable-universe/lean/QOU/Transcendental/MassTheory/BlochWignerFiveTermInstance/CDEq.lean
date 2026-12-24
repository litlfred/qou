import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtBlochD

/-!
# `BlochWignerFiveTermInstance`, step 13 of 24: `cD_eq`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 cD_eq
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-! ### The five-term sum and its derivative -/

/-- Suslin's five-term combination. -/
noncomputable def fiveSum (x y : ℂ) : ℝ :=
  blochD x - blochD y + blochD (y / x) - blochD ((1 - x⁻¹) / (1 - y⁻¹))
    + blochD ((1 - x) / (1 - y))

theorem cD_eq {f g : ℂ} (hg : 1 - f = g) {a b : ℝ} (ha : Real.log ‖f‖ = a)
    (hb : Real.log ‖g‖ = b) : cD f = -(a : ℂ) / g - (b : ℂ) / f := by
  unfold cD; rw [hg, ha, hb]

end QOU.Archimedean.FiveTermProof
