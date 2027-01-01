import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `arg_large`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `arg_large`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma arg_large {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n : ℕ in atTop, 2 / ((n : ℝ) + 1) < δ := by
  obtain ⟨N, hN⟩ := exists_nat_gt (2 / δ)
  filter_upwards [eventually_ge_atTop N] with n hn
  have : 2 / δ < (n : ℝ) + 1 := hN.trans_le (by exact_mod_cast hn.trans (Nat.le_succ n))
  rw [div_lt_iff₀ hδ] at this
  rw [div_lt_iff₀ (by positivity)]; linarith

end QOU.FluidDynamics.H3
