import QOU.Transcendental.HyperbolicVolume.FourVertex.BlochDPosPrime
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner

/-!
# Catalan's constant is positive

`G = Cl₂(π/2) = D(i)`, and the Bloch–Wigner function `D` is positive on the upper half-plane.

Archimedean step: T3 catalan_constant_pos
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

/-- **Catalan's constant is positive.** -/
theorem catalan_constant_pos : 0 < ClausenFunctionMathlibFiller.Catalan_constant := by
  have h1 := QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp (Real.pi / 2)
  rw [show ((Real.pi / 2 : ℝ) : ℂ) * Complex.I = Real.pi / 2 * Complex.I by push_cast; ring,
    Complex.exp_pi_div_two_mul_I] at h1
  have h2 : 0 < QOU.Archimedean.FiveTermProof.blochD Complex.I :=
    blochD_pos' (by rw [Complex.I_im]; exact one_pos)
  rw [h1] at h2
  exact h2

end QOU.HyperbolicVolume
