import QOU.Transcendental.MassTheory.CrewPartialTheta.Corollary15.IsPrimitiveRootRat

/-!
# Resurgence of partial theta series: Corollary 1.5: `singularSet_eq`

A step of `Corollary15`.

Archimedean step: T2 singularSet_eq
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum QOU.BraidKnot.QHabiro
open Complex Filter Topology
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- The singular points of the Borel transform. -/
theorem singularSet_eq (h : Good s t) : singularSet (2 * s * t) (4 * s * t) (halfChi s t) =
    {p : ℂ | ∃ l : ℕ, 0 < l ∧ ¬ s ∣ l ∧ ¬ t ∣ l ∧ p = π ^ 2 * l ^ 2 / (s * t)} := by
  have hs0 := h.one_lt
  have ht0 := h.lt
  have hs : (s : ℂ) ≠ 0 := by exact_mod_cast (show s ≠ 0 by omega)
  have ht : (t : ℂ) ≠ 0 := by exact_mod_cast (show t ≠ 0 by omega)
  have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hsin : ∀ (m : ℕ) (l : ℕ), (m : ℂ) ≠ 0 → (sin (l * π / m) = 0 ↔ m ∣ l) := fun m l hm => by
    rw [sin_eq_zero_iff]
    constructor
    · rintro ⟨k, hk⟩
      have h1 : (l : ℂ) = k * m := by field_simp at hk; linear_combination hk
      exact Int.natCast_dvd_natCast.1 ⟨k, by rw [mul_comm]; exact_mod_cast h1⟩
    · rintro ⟨k, rfl⟩
      exact ⟨k, by push_cast; field_simp⟩
  have h1 : (res₁ s t : ℂ) = s * t - s - t := by
    exact_mod_cast congrArg (Int.cast (R := ℂ)) h.res₁_cast
  have h2 : (res₂ s t : ℂ) = s * t + s - t := by
    exact_mod_cast congrArg (Int.cast (R := ℂ)) h.res₂_cast
  have hf : ∀ l : ℕ, ftilde (2 * s * t) (res₁ s t) (res₂ s t) l ≠ 0 ↔ ¬ s ∣ l ∧ ¬ t ∣ l :=
      fun l => by
    rw [ftilde, h1, h2, mul_ne_zero_iff, mul_ne_zero_iff]
    push_cast
    rw [show ((s * t + s - t - (s * t - s - t)) * l * π / (2 * s * t) : ℂ) = l * π / t by
      field_simp; ring,
      show ((2 * s * t - (s * t - s - t) - (s * t + s - t)) * l * π / (2 * s * t) : ℂ) = l * π / s
          by
        field_simp; ring]
    have : ((-1 : ℂ) ^ (l : ℤ)) ≠ 0 := by simp
    simp only [Ne, hsin t l ht, hsin s l hs]
    tauto
  ext p
  have h4 : ∀ l : ℕ, four (2 * s * t) (halfChi s t) l = 2 * ftilde (2 * s * t) (res₁ s t) (res₂ s
      t) l :=
    fun l => by
      rw [halfChi, show (-1 / 2 : ℂ) = ((-1 / 2 : ℝ) : ℂ) by push_cast; ring,
        four_ggen h.res₁_pos h.res_lt h.res₂_lt]
      push_cast; ring
  simp only [singularSet, Set.mem_setOf_eq, h4, pole]
  refine exists_congr fun l => and_congr_right fun _ => ?_
  rw [← and_assoc, ← hf]
  refine and_congr ?_ ?_
  · simp
  · push_cast
    rw [show (4 * s * t * π ^ 2 * l ^ 2 / (2 * s * t) ^ 2 : ℂ) = π ^ 2 * l ^ 2 / (s * t) by
      field_simp; ring]

end QOU.MassTheory.CrewPartialTheta
