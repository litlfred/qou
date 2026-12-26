import QOU.Transcendental.MassTheory.LatticeLocalCLT.ReturnKernel
import QOU.Transcendental.MassTheory.LatticeLocalCLT.BesselIntegral

/-!
# `LatticeLocalCLT`, step 9 of 11: the Fourier integral is the corpus's flat walk kernel

The overview is in `LatticeLocalCLT.lean`.

`latticeReturn t = e^{−2t} · (2π)⁻¹ ∫ e^{2t cos k} dk = e^{−2t} I₀(2t) = flatKernel t 0`, the
diagonal of the exact walk kernel of `QWalkHeatKernel` at `q = 1`. That file proves the kernel
has generating function `exp(t(z + z⁻¹ − 2))` and total mass 1, so the limit of steps 1–5 is
about the actual return probability of the nearest-neighbour walk, not only about an
integral taken as a definition. (`q` enters only as the value `1`; nothing here depends on it.)

Archimedean step: T3 latticeReturn_eq_flatKernel
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real
open QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- **Identification.** `latticeReturn t = e^{−2t} I₀(2t)`, the flat walk's return probability. -/
theorem latticeReturn_eq_flatKernel (t : ℝ) : latticeReturn t = flatKernel t 0 := by
  have hpi := pi_pos
  unfold latticeReturn flatKernel qWalkKernel
  have h2 : qTwo (1 : ℝ) = 2 := by
    unfold qTwo; norm_num
  have hexp : ∀ k : ℝ, exp (-(2 * t * (1 - cos k))) = exp (-(2 * t)) * exp (2 * t * cos k) := by
    intro k; rw [← exp_add]; ring_nf
  simp only [hexp, intervalIntegral.integral_const_mul, integral_exp_two_mul_cos]
  simp
  rw [h2]
  field_simp

end LatticeLocalCLT
end QOU.Archimedean
