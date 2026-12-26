import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.RadSq

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `integral_quad_cos`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- The Fourier transform of the Gaussian of the walk. -/
theorem integral_quad_cos [DecidableEq ι] {s : ℝ} (hs : 0 < s) (e : ι → ℝ) :
    ∫ u : ι → ℝ, exp (-(s / 2 * W.quad u)) * cos (pair e u) =
      |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ *
        (√(2 * π / s) ^ Fintype.card ι * exp (-(sq (F.B e) / (2 * s)))) := by
  rw [← integral_gauss_cos hs, ← integral_comp_linearEquiv F.A]
  simp only [F.quad_eq, F.pair_eq]

end Frame

end Walk

end LatticeWalk.Decay
