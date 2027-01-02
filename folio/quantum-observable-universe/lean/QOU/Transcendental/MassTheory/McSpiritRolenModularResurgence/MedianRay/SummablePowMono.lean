import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.OneSubMem

/-!
# `summable_pow_mono`

A step of `MedianRay`.

Archimedean step: T2 summable_pow_mono
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

theorem summable_pow_mono {b : ℕ → ℂ} {ℓ n : ℕ} (h : ℓ ≤ n)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) :
    Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (n + 1) := by
  refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_) hb
  rcases Nat.eq_zero_or_pos m with rfl | h0
  · simp
  have : (1 : ℝ) ≤ m := by exact_mod_cast h0
  gcongr
  try exact this

end QOU.MassTheory.McSpiritRolenModularResurgence
