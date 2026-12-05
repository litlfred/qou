import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.UniversalityVolumeBlind`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.UniversalityVolumeBlind`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Transcendental.MassTheory.UniversalityVolumeBlind

/-- A power of a unit-norm number has norm `1`: twist scalars at roots of unity. -/
theorem norm_twist_eq_one (ζ : ℂ) (hζ : ‖ζ‖ = 1) (m : ℕ) : ‖ζ ^ m‖ = 1 := by
  rw [norm_pow, hζ, one_pow]

/-- **The ladder envelope does not depend on the generation.** -/
theorem universality_envelope {ι : Type*} [Fintype ι] (a r : ι → ℂ) (hr : ∀ J, ‖r J‖ = 1)
    (k : ℕ) : ‖∑ J, a J * r J ^ k‖ ≤ ∑ J, ‖a J‖ := by
  calc ‖∑ J, a J * r J ^ k‖ ≤ ∑ J, ‖a J * r J ^ k‖ := norm_sum_le _ _
    _ = ∑ J, ‖a J‖ := by
        refine Finset.sum_congr rfl fun J _ => ?_
        rw [norm_mul, norm_pow, hr J, one_pow, mul_one]

end QOU.Transcendental.MassTheory.UniversalityVolumeBlind

