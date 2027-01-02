import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# A Hecke crossing does not act on pairs of points of the projective line

A tensor in `R² ⊗ R²` is a `2 × 2` array `M i j`. A pair of points of the projective line gives a
pure tensor `a i * b j`. The Hecke crossing sends `e₀ ⊗ e₁` to `h • e₀ ⊗ e₁ + e₁ ⊗ e₀`, with
`h = q - q⁻¹`.

`crossing_pure_iff`: that image is pure if and only if `h = 0`.
So for `q² ≠ 1` the crossing is not induced by a map of `ℙ¹ × ℙ¹`; at `q² = 1` it is the flip.
-/

set_option autoImplicit false

namespace CrossingNotPointwise

variable {R : Type*} [CommRing R]

/-- A pure tensor. -/
def IsPure (M : Fin 2 → Fin 2 → R) : Prop := ∃ a b : Fin 2 → R, ∀ i j, M i j = a i * b j

theorem IsPure.det_eq_zero {M : Fin 2 → Fin 2 → R} (h : IsPure M) :
    M 0 0 * M 1 1 - M 0 1 * M 1 0 = 0 := by
  obtain ⟨a, b, h⟩ := h
  simp only [h]; ring

/-- The image of `e₀ ⊗ e₁` under the crossing. -/
def crossingImage (h : R) : Fin 2 → Fin 2 → R := ![![0, h], ![1, 0]]

theorem crossing_pure_iff (h : R) : IsPure (crossingImage h) ↔ h = 0 := by
  constructor
  · intro hp
    have := hp.det_eq_zero
    simpa [crossingImage] using this
  · rintro rfl
    refine ⟨![0, 1], ![1, 0], ?_⟩
    intro i j
    fin_cases i <;> fin_cases j <;> simp [crossingImage]

end CrossingNotPointwise
