import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A product over a space with its top glued to its bottom

Let `ψ` be a permutation of `Z` and `f ≥ 0` a function on `Z`. In the part `0 ≤ s ≤ f z` of `Z × R`, the point `(z, f z)` of the top is glued to
the point `(ψ z, 0)` of the bottom. `slide ψ f` is the map `(z, s) ↦ (ψ z, s - f z)` of `Z × R`, so glued points lie in one orbit.

* `eqvGen_of_slide`: points of the part `0 ≤ s ≤ f z` in one orbit are glued, also if `f` is zero in places.
* `slide_pow_snd_le`: if the sum of `f` over `M` steps is at least `1`, then the height falls without a bound along an orbit.
* `slide_shear`: the slide for `f` and the slide for the sum of `f` over `N` steps, at `N` times the height, are the same up to a shear of the height.
-/

set_option autoImplicit false

namespace QOU.Core.ClosedProduct

variable {Z R : Type*} [CommRing R]

/-- The map `(z, s) ↦ (ψ z, s - f z)`. -/
def slide (ψ : Equiv.Perm Z) (f : Z → R) : Equiv.Perm (Z × R) where
  toFun p := (ψ p.1, p.2 - f p.1)
  invFun p := (ψ.symm p.1, p.2 + f (ψ.symm p.1))
  left_inv p := by simp
  right_inv p := by simp

@[simp] theorem slide_apply (ψ : Equiv.Perm Z) (f : Z → R) (p : Z × R) : slide ψ f p = (ψ p.1, p.2 - f p.1) := rfl

theorem slide_pow (ψ : Equiv.Perm Z) (f : Z → R) (k : ℕ) (p : Z × R) :
    (slide ψ f ^ k) p = ((ψ ^ k) p.1, p.2 - ∑ j ∈ Finset.range k, f ((ψ ^ j) p.1)) := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, slide_apply, Finset.sum_range_succ, pow_succ', Equiv.Perm.mul_apply]; ext <;> simp; ring

/-- The sum of the first partial sums of `f` along an orbit. -/
def shear (ψ : Equiv.Perm Z) (f : Z → R) (N : ℕ) (z : Z) : R := ∑ k ∈ Finset.range N, ∑ j ∈ Finset.range k, f ((ψ ^ j) z)

/-- **A shear of the height** takes the slide for `f` to the slide for the sum over `N` steps. -/
theorem slide_shear (ψ : Equiv.Perm Z) (f : Z → R) (N : ℕ) (z : Z) :
    shear ψ f N (ψ z) = shear ψ f N z + (∑ j ∈ Finset.range N, f ((ψ ^ j) z)) - N * f z := by
  have h : ∀ k, ∑ j ∈ Finset.range k, f ((ψ ^ j) (ψ z)) = (∑ j ∈ Finset.range k, f ((ψ ^ j) z)) + f ((ψ ^ k) z) - f z := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [Finset.sum_range_succ, ih, Finset.sum_range_succ, ← Equiv.Perm.mul_apply, ← pow_succ]; ring
  simp only [shear, h, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul]

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The part `0 ≤ s ≤ f z` of `Z × R`. -/
def slab (f : Z → R) : Set (Z × R) := {p | 0 ≤ p.2 ∧ p.2 ≤ f p.1}

/-- The top is glued to the bottom by `ψ`. -/
def SlabGlue (ψ : Equiv.Perm Z) (f : Z → R) (p q : slab f) : Prop := p.1.2 = f p.1.1 ∧ q.1 = (ψ p.1.1, 0)

omit [IsStrictOrderedRing R] in
theorem slide_of_glue {ψ : Equiv.Perm Z} {f : Z → R} {p q : slab f} (h : SlabGlue ψ f p q) : slide ψ f p.1 = q.1 := by
  rw [slide_apply, h.1, sub_self, h.2]

/-- **Points of the slab in one orbit are glued.** -/
theorem eqvGen_of_slide {ψ : Equiv.Perm Z} {f : Z → R} (hf : ∀ z, 0 ≤ f z) (k : ℕ) :
    ∀ p q : slab f, (slide ψ f ^ k) p.1 = q.1 → Relation.EqvGen (SlabGlue ψ f) p q := by
  induction k with
  | zero => intro p q h; rw [Subtype.ext (h : p.1 = q.1)]; exact .refl _
  | succ k ih =>
    intro p q h
    rw [pow_succ, Equiv.Perm.mul_apply] at h
    have h2 := congrArg Prod.snd h
    rw [slide_pow] at h2
    have hs := Finset.sum_nonneg fun j (_ : j ∈ Finset.range k) => hf ((ψ ^ j) (slide ψ f p.1).1)
    have h3 : (slide ψ f p.1).2 = p.1.2 - f p.1.1 := rfl
    have h4 := p.2.2; have h5 := q.2.1
    dsimp only at h2
    have e : p.1.2 = f p.1.1 := le_antisymm h4 (by linarith)
    let r : slab f := ⟨slide ψ f p.1, by rw [slide_apply, e, sub_self]; exact ⟨le_rfl, hf _⟩⟩
    exact .trans _ r _ (.rel _ _ ⟨e, by show slide ψ f p.1 = _; rw [slide_apply, e, sub_self]⟩) (ih r q h)

theorem eqvGen_iff_zpow {ψ : Equiv.Perm Z} {f : Z → R} (hf : ∀ z, 0 ≤ f z) (p q : slab f) :
    Relation.EqvGen (SlabGlue ψ f) p q ↔ ∃ k : ℤ, (slide ψ f ^ k) p.1 = q.1 := by
  constructor
  · intro h
    induction h with
    | rel p q h => exact ⟨1, by rw [zpow_one]; exact slide_of_glue h⟩
    | refl p => exact ⟨0, rfl⟩
    | symm p q _ ih => obtain ⟨k, hk⟩ := ih; exact ⟨-k, by rw [zpow_neg, ← hk, Equiv.Perm.inv_def, Equiv.symm_apply_apply]⟩
    | trans p q r _ _ h1 h2 =>
      obtain ⟨k, hk⟩ := h1; obtain ⟨l, hl⟩ := h2
      exact ⟨l + k, by rw [zpow_add, Equiv.Perm.mul_apply, hk, hl]⟩
  · rintro ⟨k | k, hk⟩
    · exact eqvGen_of_slide hf k p q (by simpa using hk)
    · refine .symm _ _ (eqvGen_of_slide hf (k + 1) q p ?_)
      rw [zpow_negSucc] at hk
      rw [← hk, Equiv.Perm.inv_def, Equiv.apply_symm_apply]

/-- **The height falls** by at least `n` in `M n` steps. -/
theorem slide_pow_snd_le {ψ : Equiv.Perm Z} {f : Z → R} {M : ℕ} (hM : ∀ z, 1 ≤ ∑ j ∈ Finset.range M, f ((ψ ^ j) z)) (n : ℕ) (p : Z × R) :
    ((slide ψ f ^ (M * n)) p).2 ≤ p.2 - n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, add_comm, pow_add, Equiv.Perm.mul_apply]
    have h := hM ((slide ψ f ^ (M * n)) p).1
    rw [slide_pow _ _ M]
    rw [Nat.cast_succ]
    refine le_trans (sub_le_sub ih h) (le_of_eq (sub_sub _ _ _))

/-- The height does not grow along an orbit. -/
theorem slide_pow_snd_anti {ψ : Equiv.Perm Z} {f : Z → R} (hf : ∀ z, 0 ≤ f z) (k : ℕ) (p : Z × R) : ((slide ψ f ^ k) p).2 ≤ p.2 := by
  rw [slide_pow]
  have := Finset.sum_nonneg fun j (_ : j ∈ Finset.range k) => hf ((ψ ^ j) p.1)
  dsimp only
  linarith

end QOU.Core.ClosedProduct
