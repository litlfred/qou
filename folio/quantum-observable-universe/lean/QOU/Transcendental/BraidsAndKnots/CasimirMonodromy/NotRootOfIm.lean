import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCMul
import HeckeTemperleyLieb.GenericParameter

/-!
# `e^{4πih}` is not a root of unity if `h` is not real

`notRoot_of_im`: the absolute value of `e^{4πih}` is `e^{−4π Im h} ≠ 1`.

Archimedean step: T3 `notRoot_of_im`
-/

set_option autoImplicit false

namespace ConvergentSeries

open KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl

/-- `q` is not a root of unity if `h` is not real. -/
theorem notRoot_of_im {h : ℂ} (h0 : h.im ≠ 0) : GenericParameter.NotRootOfUnity (qC (2 * h)) := fun n hn e => by
  have h1 := congrArg norm e
  rw [norm_pow, norm_one, qC, Complex.norm_exp] at h1
  have h2 : (2 * (2 * h) * (Real.pi * Complex.I)).re = -(4 * Real.pi * h.im) := by simp; ring
  rw [h2, ← Real.exp_nat_mul, Real.exp_eq_one_iff] at h1
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hp := Real.pi_ne_zero
  rcases mul_eq_zero.1 h1 with h3 | h3
  · exact hn' h3
  · rw [neg_eq_zero] at h3
    rcases mul_eq_zero.1 h3 with h4 | h4
    · exact hp (by linarith)
    · exact h0 h4

end ConvergentSeries
