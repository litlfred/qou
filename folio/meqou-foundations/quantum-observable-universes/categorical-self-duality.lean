import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination

namespace QOU.CategoricalSelfDuality

variable {R V : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [AddCommGroup V] [Module R V]

/-- Data for the Bogomolny argument: a symmetric positive-definite pairing `B`
(the Yang–Mills norm), a Hodge star `⋆` preserving it, and a curvature `F`
split into self-dual and anti-self-dual parts. -/
structure Bogomolny (R V : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [AddCommGroup V] [Module R V] where
  B : LinearMap.BilinForm R V
  star : V →ₗ[R] V
  symm : ∀ x y, B x y = B y x
  star_isometry : ∀ x y, B (star x) (star y) = B x y
  nonneg : ∀ x, 0 ≤ B x x
  definite : ∀ x, B x x = 0 → x = 0

namespace Bogomolny

variable (b : Bogomolny R V)

/-- Yang–Mills action `S = ⟨F, F⟩`. -/
def action (F : V) : R := b.B F F
/-- Topological term `∫ F ∧ F = ⟨F, ⋆F⟩`. -/
def topological (F : V) : R := b.B F (b.star F)

/-- Self-dual and anti-self-dual parts are orthogonal. -/
theorem cross_zero (Fp Fm : V) (hp : b.star Fp = Fp) (hm : b.star Fm = -Fm) :
    b.B Fp Fm = 0 := by
  have h := b.star_isometry Fp Fm
  rw [hp, hm, map_neg] at h
  have h2 : (2 : R) * b.B Fp Fm = 0 := by linear_combination -h
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact absurd h3 two_ne_zero
  · exact h3

/-- `S − ∫F∧F = 2⟨F⁻, F⁻⟩`. -/
theorem action_sub_topological (Fp Fm : V) (hp : b.star Fp = Fp) (hm : b.star Fm = -Fm) :
    b.action (Fp + Fm) - b.topological (Fp + Fm) = 2 * b.B Fm Fm := by
  have c := b.cross_zero Fp Fm hp hm
  have c' : b.B Fm Fp = 0 := by rw [b.symm]; exact c
  simp only [action, topological, map_add, hp, hm, LinearMap.add_apply, map_neg, c, c']
  ring

/-- **Categorical self-duality (Bogomolny bound).** The action is bounded below by
the topological term, with equality iff the curvature is an instanton (`F⁻ = 0`). -/
theorem categorical_self_duality (Fp Fm : V) (hp : b.star Fp = Fp) (hm : b.star Fm = -Fm) :
    b.topological (Fp + Fm) ≤ b.action (Fp + Fm) ∧
      (b.action (Fp + Fm) = b.topological (Fp + Fm) ↔ Fm = 0) := by
  have h := b.action_sub_topological Fp Fm hp hm
  refine ⟨by nlinarith [b.nonneg Fm], ⟨fun he => ?_, fun he => ?_⟩⟩
  · apply b.definite
    have : (2 : R) * b.B Fm Fm = 0 := by rw [← h, he, sub_self]
    rcases mul_eq_zero.mp this with h3 | h3
    · exact absurd h3 two_ne_zero
    · exact h3
  · subst he
    have : b.B 0 0 = 0 := by simp
    linarith [show (2:R) * b.B 0 0 = 0 by rw [this, mul_zero]]

end Bogomolny
end QOU.CategoricalSelfDuality
