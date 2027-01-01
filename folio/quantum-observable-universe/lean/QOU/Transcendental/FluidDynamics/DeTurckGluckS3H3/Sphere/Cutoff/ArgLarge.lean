import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `arg_large`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `arg_large`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma arg_large {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n : ℕ in atTop, ∀ z, δ ≤ 1 - re z → 1 < arg n z := by
  obtain ⟨N, hN⟩ := exists_nat_gt (2 / δ)
  filter_upwards [eventually_ge_atTop N] with n hn z hz
  have h1 : 2 < (n + 1 : ℝ) * δ := by
    have : (2 / δ) < n + 1 := hN.trans_le (by exact_mod_cast hn.trans (Nat.le_succ n))
    rwa [div_lt_iff₀ hδ] at this
  have h2 : (n + 1 : ℝ) * δ ≤ (n + 1 : ℝ) * (1 - re z) := mul_le_mul_of_nonneg_left hz (by positivity)
  unfold arg; linarith

end QOU.FluidDynamics.S3
