import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.ExistsLocalBound

/-!
# `QGammaClassicalLimitComplex`, step 4 of 8: `gamma_differentiableOn`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 gamma_differentiableOn
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

/-- `Γ` is holomorphic on `0 < re s`. -/
theorem gamma_differentiableOn : DifferentiableOn ℂ Complex.Gamma {s | 0 < s.re} := fun s hs =>
  (Complex.differentiableAt_Gamma s fun m h => by
    have h1 : 0 < s.re := hs
    rw [h] at h1; simp at h1; linarith [Nat.cast_nonneg (α := ℝ) m]).differentiableWithinAt

end MathlibExt.QGammaClassicalLimit
