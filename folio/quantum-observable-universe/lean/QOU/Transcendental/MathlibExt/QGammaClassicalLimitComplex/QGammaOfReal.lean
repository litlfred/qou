import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.NormQGammaLe

/-!
# `QGammaClassicalLimitComplex`, step 2 of 8: `qGamma_ofReal`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 qGamma_ofReal
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

variable {q : ℝ}

/-- The complex `Γ_q` restricts to the real one. -/
theorem qGamma_ofReal (h0 : 0 < q) (h1 : q < 1) (x : ℝ) :
    qGamma q (x : ℂ) = (qGammaReal q x : ℂ) := by
  have hcast : ∀ y : ℝ, pochInf (q : ℂ) (y : ℂ) = ((pochInf q y : ℝ) : ℂ) := fun y => by
    rw [pochInf_eq_tsum_eulerTerm (norm_q_lt h0 h1), pochInf_eq_tsum_eulerTerm (norm_lt h0 h1),
      Complex.ofReal_tsum]
    refine tsum_congr fun k => ?_
    simp [eulerTerm, qPoch]
  rw [qGamma, qGammaReal, ← Complex.ofReal_cpow h0.le, hcast, hcast, Complex.ofReal_mul,
    Complex.ofReal_div, Complex.ofReal_cpow (by linarith)]
  simp

end MathlibExt.QGammaClassicalLimit
