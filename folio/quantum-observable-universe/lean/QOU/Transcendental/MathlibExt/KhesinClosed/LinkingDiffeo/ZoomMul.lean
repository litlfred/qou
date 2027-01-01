import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.ZoomIntegrand

/-!
# Gauss's linking integral under a diffeomorphism: `zoom_mul`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 zoom_mul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}
variable (hW : Convex ℝ W) (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) (hp : p ∈ W)
include hW hWo hφ hp

lemma zoom_mul {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1) {x : E3} (hx : x ∈ W) :
    τ • zoom φ p τ x = φ (p + τ • (x - p)) - φ p := by
  have h1 : ∀ u ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun u : ℝ => φ (p + (u * τ) • (x - p)))
      (τ • fderiv ℝ φ (p + (u * τ) • (x - p)) (x - p)) u := fun u hu => by
    rw [uIcc_of_le zero_le_one] at hu
    have h2 : HasDerivAt (fun u : ℝ => p + (u * τ) • (x - p)) (τ • (x - p)) u := by
      simpa using (((hasDerivAt_id u).mul_const τ).smul_const (x - p)).const_add p
    have h3 := ((hφ.contDiffAt (hWo.mem_nhds (ray_mem hW hp hx (mul_mem_unit hu hτ)))
      ).differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt u h2
    simpa [Function.comp_def] using h3
  have h4 : ContinuousOn (fun u : ℝ => τ • fderiv ℝ φ (p + (u * τ) • (x - p)) (x - p))
      (uIcc 0 1) := by
    rw [uIcc_of_le zero_le_one]
    exact continuousOn_const.fun_smul ((zoom_integrand hW hWo hφ hp).comp
      (f := fun u : ℝ => ((τ, x), u)) (by fun_prop) fun u hu => ⟨⟨hτ, hx⟩, hu⟩)
  have h5 := intervalIntegral.integral_eq_sub_of_hasDerivAt h1 h4.intervalIntegrable
  rw [intervalIntegral.integral_smul] at h5
  simpa [zoom] using h5

end

end MathlibExt.KhesinClosed
