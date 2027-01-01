import QOU.Core.ExtendedBlochRing
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.Ideal.Quotient.Basic

/-!
# What a formal exponential supplies to the extended Bloch group

Logarithm data is a homomorphism `ex : E → Rˣ`. A formal exponential, or a grouplike element of a
coalgebra, gives such a homomorphism, and functoriality. It does not give a flattening:

* `isEmpty_flat_of_near_one`: if every value `ex e` and every sign lies in `1 + I` for a proper ideal
  `I`, there is no flattening. A flattening needs logarithms of `z` and of `1 − z`, and their sum is `1`,
  not `2`, modulo `I`.
* `not_isGroupLikeElem_sub`: in a coalgebra over a nontrivial ring, `z` and `1 − z` are not both
  grouplike.
* `plain`, `toPlain`: **the logarithm that does work over every ring is the tautological one**,
  `E = Rˣ`. Each choice of logarithms without signs maps to it, by the homomorphism `ex` itself.

-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, §3.
-/

set_option autoImplicit false

namespace QOU.Core.ExtendedBlochRing

variable {R E : Type*} [CommRing R] [AddCommGroup E]

/-- **Logarithms near `1` give no flattening.** -/
theorem isEmpty_flat_of_near_one (D : LogData R E) (I : Ideal R) (hI : I ≠ ⊤)
    (hs : ∀ s ∈ D.sgn, ((s : Rˣ) : R) - 1 ∈ I) (he : ∀ e, (((D.ex e).toMul : Rˣ) : R) - 1 ∈ I) :
    IsEmpty (Flat D) := by
  have key : ∀ {e : E} {z : R}, D.IsLog e z → z - 1 ∈ I := by
    rintro e z ⟨s, h, rfl⟩
    have := I.add_mem (I.mul_mem_right (((D.ex e).toMul : Rˣ) : R) (hs s h)) (he e)
    rw [Units.val_mul]
    convert this using 1
    ring
  refine ⟨fun t => hI ((Ideal.eq_top_iff_one I).2 ?_)⟩
  have := I.neg_mem (I.add_mem (key t.he) (key t.hf))
  convert this using 1
  ring

/-- **`z` and `1 − z` are not both grouplike.** -/
theorem not_isGroupLikeElem_sub {k A : Type*} [CommRing k] [Nontrivial k] [Ring A] [Algebra k A]
    [Coalgebra k A] (h1 : Coalgebra.counit (R := k) (1 : A) = 1) {z : A} (hz : IsGroupLikeElem k z) :
    ¬ IsGroupLikeElem k (1 - z) := fun h => by
  have h' := h.counit_eq_one
  rw [map_sub, h1, hz.counit_eq_one, sub_self] at h'
  exact zero_ne_one h'

/-- **The tautological logarithms**: the logarithm of a unit is the unit, written additively. -/
def plain (R : Type*) [CommRing R] : LogData R (Additive Rˣ) where
  ex := AddMonoidHom.id _
  sgn := ⊥

/-- Logarithm data without signs maps to the tautological data. -/
def toPlain (D : LogData R E) (h : D.sgn = ⊥) : Hom D (plain R) where
  ring := RingHom.id R
  log := D.ex
  ex_log e := ⟨1, one_mem _, one_mul _⟩
  sgn_le s hs := by
    rw [h] at hs
    exact hs

end QOU.Core.ExtendedBlochRing
