import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.Defs

/-!
# The linking integrals on the 3-sphere: `quad_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `quad_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

lemma quad_ne {c : ℝ} (hc : c < 1) {ρ : ℝ} (hρ : ρ ∈ Icc (0 : ℝ) 1) : quad c ρ ≠ 0 := by
  have h1 : 0 ≤ ρ * (1 - ρ) := mul_nonneg hρ.1 (sub_nonneg.2 hρ.2)
  have h2 : 0 ≤ ρ * (1 - ρ) * (1 - c) := mul_nonneg h1 (by linarith)
  have h3 : quad c ρ = (2 * ρ - 1) ^ 2 + 2 * (ρ * (1 - ρ) * (1 - c)) := by unfold quad; ring
  intro h
  have h4 : (2 * ρ - 1) ^ 2 = 0 := by nlinarith [sq_nonneg (2 * ρ - 1)]
  have h5 : ρ = 1 / 2 := by have := pow_eq_zero_iff two_ne_zero |>.1 h4; linarith
  rw [h3, h5] at h; norm_num at h; linarith

end QOU.FluidDynamics.S3
