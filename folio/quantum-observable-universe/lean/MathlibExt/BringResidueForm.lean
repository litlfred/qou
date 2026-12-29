/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringResidueForm.Words
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The residue form of Bring's curve, as algebra

Let `v` and `w` be vectors with five entries in a commutative ring such that `Σ q(vᵢ) vᵢ = Σ q(vᵢ) wᵢ = 0` for each
polynomial `q` of degree at most two. Along Bring's curve `Σ zᵢ = Σ zᵢ² = Σ zᵢ³ = 0` the vectors `z` and `dz` have this
property. Then the minor `vᵢ wⱼ - vⱼ wᵢ` is, up to the sign of a permutation, the Vandermonde product of the other three
entries of `v` times one element `l`, the same for all `i, j` (`IsResidue`).

* `exists_isResidue`: such an `l` exists if one of the Vandermonde products is a unit.
* `IsResidue.comp`: a permutation `σ` of the entries multiplies `l` by the sign of `σ`.
* `IsResidue.scale`: if `v` is multiplied by a unit `g` and `w` changes as the derivative of `g v`, then `l` is divided by `g`.

**Why.** Take `q = (X - vₖ)(X - vₗ)`. Three terms are left in each sum, and eliminating one of them compares two minors.
-/

set_option autoImplicit false

namespace MathlibExt.BringResidueForm

open Equiv Finset

variable {R : Type*} [CommRing R]

/-- `Σ q(vᵢ) wᵢ = 0` for each polynomial `q` of degree at most two. -/
structure Orth (v w : Fin 5 → R) : Prop where
  s0 : ∑ i, w i = 0
  s1 : ∑ i, v i * w i = 0
  s2 : ∑ i, v i ^ 2 * w i = 0

theorem Orth.comp {v w : Fin 5 → R} (h : Orth v w) (σ : Perm (Fin 5)) : Orth (v ∘ σ) (w ∘ σ) :=
  ⟨(Equiv.sum_comp σ w).trans h.s0, (Equiv.sum_comp σ fun i => v i * w i).trans h.s1,
    (Equiv.sum_comp σ fun i => v i ^ 2 * w i).trans h.s2⟩

/-- The Vandermonde product of the entries at `2, 3, 4`. -/
def van (v : Fin 5 → R) : R := (v 3 - v 2) * (v 4 - v 2) * (v 4 - v 3)

/-- The minor of the entries at `0, 1`. -/
def minor (v w : Fin 5 → R) : R := v 0 * w 1 - v 1 * w 0

/-- **`l` is the residue of `(v, w)`.** -/
def IsResidue (v w : Fin 5 → R) (l : R) : Prop :=
  ∀ π : Perm (Fin 5), minor (v ∘ π) (w ∘ π) = (Perm.sign π : ℤ) * (van (v ∘ π) * l)

/-- **A permutation acts by its sign.** -/
theorem IsResidue.comp {v w : Fin 5 → R} {l : R} (h : IsResidue v w l) (σ : Perm (Fin 5)) :
    IsResidue (v ∘ σ) (w ∘ σ) ((Perm.sign σ : ℤ) * l) := fun π => by
  have h1 := h (σ * π)
  have h2 : ((Perm.sign σ : ℤ) : R) * (Perm.sign σ : ℤ) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  rw [Perm.sign_mul, Units.val_mul, Int.cast_mul] at h1
  refine h1.trans ?_
  show _ = _ * (van (v ∘ ⇑(σ * π)) * _)
  ring

/-! ## Two pairs of entries -/

/-- `q = (X - v 3) (X - v 4)` leaves three terms. -/
theorem Orth.three {v w : Fin 5 → R} (h : Orth v w) : (v 0 - v 3) * (v 0 - v 4) * w 0 + (v 1 - v 3) * (v 1 - v 4) * w 1 +
    (v 2 - v 3) * (v 2 - v 4) * w 2 = 0 := by
  have h0 := h.s0; have h1 := h.s1; have h2 := h.s2
  rw [Fin.sum_univ_five] at h0 h1 h2
  linear_combination h2 - (v 3 + v 4) * h1 + v 3 * v 4 * h0

theorem Orth.three' {v w : Fin 5 → R} (h : Orth v w) : (v 0 - v 2) * (v 0 - v 4) * w 0 + (v 1 - v 2) * (v 1 - v 4) * w 1 +
    (v 3 - v 2) * (v 3 - v 4) * w 3 = 0 := by
  have h0 := h.s0; have h1 := h.s1; have h2 := h.s2
  rw [Fin.sum_univ_five] at h0 h1 h2
  linear_combination h2 - (v 2 + v 4) * h1 + v 2 * v 4 * h0

/-- The pairs `0, 1` and `0, 2`. -/
theorem minor_one {v w : Fin 5 → R} (hv : Orth v v) (hw : Orth v w) :
    (v 0 * w 2 - v 2 * w 0) * ((v 2 - v 3) * (v 2 - v 4)) = -(minor v w * ((v 1 - v 3) * (v 1 - v 4))) := by
  unfold minor
  linear_combination v 0 * hw.three - w 0 * hv.three

/-- The pairs `0, 1` and `2, 3`. -/
theorem minor_two {v w : Fin 5 → R} (hv : Orth v v) (hw : Orth v w) :
    (v 2 * w 3 - v 3 * w 2) * ((v 2 - v 3) * (v 2 - v 4) * ((v 3 - v 2) * (v 3 - v 4))) =
      minor v w * ((v 0 - v 4) * (v 1 - v 4) * ((v 0 - v 3) * (v 1 - v 2) - (v 1 - v 3) * (v 0 - v 2))) := by
  unfold minor
  linear_combination (v 2 - v 3) * (v 2 - v 4) * v 2 * hw.three' - (v 2 - v 3) * (v 2 - v 4) * w 2 * hv.three' -
    ((v 0 - v 2) * (v 0 - v 4) * w 0 + (v 1 - v 2) * (v 1 - v 4) * w 1) * hv.three +
    ((v 0 - v 2) * (v 0 - v 4) * v 0 + (v 1 - v 2) * (v 1 - v 4) * v 1) * hw.three

/-! ## All pairs of entries -/

/-- The relation for one permutation, with a condition `P` on the Vandermonde product. -/
def Good (P : R → Prop) (v w : Fin 5 → R) (l : R) (π : Perm (Fin 5)) : Prop :=
  minor (v ∘ π) (w ∘ π) = (Perm.sign π : ℤ) * (van (v ∘ π) * l) ∧ P (van (v ∘ π))

theorem Good.keep {P : R → Prop} (hP : ∀ x, P x → P (-x)) {v w : Fin 5 → R} {l : R} {π : Perm (Fin 5)} (h : Good P v w l π)
    (a : Fin 2) (b : Fin 3) (c : Fin 2) : Good P v w l (π * keep a b c) := by
  have gen : ∀ g ∈ ({swap 0 1, swap 2 3, swap 3 4} : Set (Perm (Fin 5))), ∀ π, Good P v w l π → Good P v w l (π * g) := by
    rintro g (rfl | rfl | rfl) π ⟨h1, h2⟩
    · have e : van (v ∘ ⇑(π * swap 0 1 : Perm (Fin 5))) = van (v ∘ π) := rfl
      refine ⟨?_, e ▸ h2⟩
      have h3 : minor (v ∘ ⇑(π * swap 0 1 : Perm (Fin 5))) (w ∘ ⇑(π * swap 0 1 : Perm (Fin 5))) = -minor (v ∘ π) (w ∘ π) := by
        show v (π 1) * w (π 0) - v (π 0) * w (π 1) = -(v (π 0) * w (π 1) - v (π 1) * w (π 0)); ring
      rw [h3, h1, e, Perm.sign_mul, Perm.sign_swap (by decide)]
      push_cast; ring
    · have e : van (v ∘ ⇑(π * swap 2 3 : Perm (Fin 5))) = -van (v ∘ π) := by
        show (v (π 2) - v (π 3)) * (v (π 4) - v (π 3)) * (v (π 4) - v (π 2)) =
          -((v (π 3) - v (π 2)) * (v (π 4) - v (π 2)) * (v (π 4) - v (π 3))); ring
      refine ⟨?_, e ▸ hP _ h2⟩
      refine h1.trans ?_
      rw [e, Perm.sign_mul, Perm.sign_swap (by decide)]
      push_cast; ring
    · have e : van (v ∘ ⇑(π * swap 3 4 : Perm (Fin 5))) = -van (v ∘ π) := by
        show (v (π 4) - v (π 2)) * (v (π 3) - v (π 2)) * (v (π 3) - v (π 4)) =
          -((v (π 3) - v (π 2)) * (v (π 4) - v (π 2)) * (v (π 4) - v (π 3))); ring
      refine ⟨?_, e ▸ hP _ h2⟩
      refine h1.trans ?_
      rw [e, Perm.sign_mul, Perm.sign_swap (by decide)]
      push_cast; ring
  have pow : ∀ g, (∀ π, Good P v w l π → Good P v w l (π * g)) → ∀ (n : ℕ) π, Good P v w l π → Good P v w l (π * g ^ n) := by
    intro g hg n
    induction n with
    | zero => intro π h; simpa using h
    | succ n ih => intro π h; rw [pow_succ, ← mul_assoc]; exact hg _ (ih π h)
  unfold BringResidueForm.keep
  rw [← mul_assoc, ← mul_assoc]
  refine pow _ (gen _ (by simp)) _ _ (pow _ (fun π h => ?_) _ _ (pow _ (gen _ (by simp)) _ _ h))
  rw [← mul_assoc]
  exact gen _ (by simp) _ (gen _ (by simp) _ h)

theorem Good.move {v w : Fin 5 → R} {l : R} (hv : Orth v v) (hw : Orth v w) {π : Perm (Fin 5)} (h : Good IsUnit v w l π)
    (i : Fin 3) :
    minor (v ∘ ⇑(π * move i : Perm (Fin 5))) (w ∘ ⇑(π * move i : Perm (Fin 5))) =
      (Perm.sign (π * move i) : ℤ) * (van (v ∘ ⇑(π * move i : Perm (Fin 5))) * l) := by
  obtain ⟨h1, h2⟩ := h
  have hu := h2
  unfold van at hu
  obtain ⟨⟨u1, u2⟩, u3⟩ := (IsUnit.mul_iff.1 hu).imp_left IsUnit.mul_iff.1
  have hv' := hv.comp π
  have hw' := hw.comp π
  fin_cases i
  · show minor (v ∘ ⇑(π * 1 : Perm (Fin 5))) _ = (Perm.sign (π * 1) : ℤ) * (van (v ∘ ⇑(π * 1 : Perm (Fin 5))) * l)
    rw [mul_one]; exact h1
  · have h3 := minor_one hv' hw'
    rw [h1] at h3
    refine (u1.mul u2).mul_right_cancel ?_
    show (v (π 0) * w (π 2) - v (π 2) * w (π 0)) * _ = (Perm.sign (π * swap 1 2) : ℤ) *
      ((v (π 3) - v (π 1)) * (v (π 4) - v (π 1)) * (v (π 4) - v (π 3)) * l) * _
    rw [Perm.sign_mul, Perm.sign_swap (by decide)]
    unfold van at h3
    simp only [Function.comp_apply] at h3 ⊢
    push_cast
    linear_combination h3
  · have h3 := minor_two hv' hw'
    rw [h1] at h3
    refine (((u1.mul u2).mul u1).mul u3).mul_right_cancel ?_
    show (v (π 2) * w (π 3) - v (π 3) * w (π 2)) * _ = (Perm.sign (π * (swap 0 2 * swap 1 3)) : ℤ) *
      ((v (π 1) - v (π 0)) * (v (π 4) - v (π 0)) * (v (π 4) - v (π 1)) * l) * _
    rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_swap (by decide), Perm.sign_swap (by decide)]
    unfold van at h3
    simp only [Function.comp_apply] at h3 ⊢
    push_cast
    linear_combination -h3

/-- **The residue exists.** -/
theorem exists_isResidue {v w : Fin 5 → R} (hv : Orth v v) (hw : Orth v w) {π₀ : Perm (Fin 5)}
    (hu : IsUnit (van (v ∘ π₀))) : ∃ l, IsResidue v w l := by
  obtain ⟨u, hu'⟩ := hu
  have h0 : Good IsUnit v w ((Perm.sign π₀ : ℤ) * ((u⁻¹ : Rˣ) : R) * minor (v ∘ π₀) (w ∘ π₀)) π₀ := by
    have h2 : ((Perm.sign π₀ : ℤ) : R) * (Perm.sign π₀ : ℤ) = 1 := by
      rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
    refine ⟨?_, ⟨u, hu'⟩⟩
    rw [← hu']
    linear_combination (-minor (v ∘ π₀) (w ∘ π₀)) * h2 -
      ((Perm.sign π₀ : ℤ) : R) * (Perm.sign π₀ : ℤ) * minor (v ∘ π₀) (w ∘ π₀) * u.mul_inv
  refine ⟨(Perm.sign π₀ : ℤ) * ((u⁻¹ : Rˣ) : R) * minor (v ∘ π₀) (w ∘ π₀), fun ρ => ?_⟩
  obtain ⟨i, a, b, c, a', b', c', h⟩ := exists_word (π₀⁻¹ * ρ)
  have e : ρ = π₀ * keep a b c * move i * keep a' b' c' := by
    rw [mul_assoc, mul_assoc, ← mul_assoc (keep a b c), ← h, mul_inv_cancel_left]
  have h1 := (h0.keep (fun _ => IsUnit.neg) a b c).move hv hw i
  rw [e]
  exact (Good.keep (P := fun _ => True) (fun _ _ => trivial) ⟨h1, trivial⟩ a' b' c').1

/-- The residue is unique. -/
theorem IsResidue.unique {v w : Fin 5 → R} {l l' : R} (h : IsResidue v w l) (h' : IsResidue v w l') {π : Perm (Fin 5)}
    (hu : IsUnit (van (v ∘ π))) : l = l' := by
  have h2 : ((Perm.sign π : ℤ) : R) * (Perm.sign π : ℤ) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  refine hu.mul_left_cancel ?_
  linear_combination (-((Perm.sign π : ℤ) : R)) * ((h' π).symm.trans (h π)) + (van (v ∘ π) * l' - van (v ∘ π) * l) * h2

/-- **Change of the homogeneous coordinates**: `v` and `w` replaced by `g v` and `g w + g' v`. -/
theorem IsResidue.scale {v w : Fin 5 → R} {l : R} (h : IsResidue v w l) (g : Rˣ) (g' : R) :
    IsResidue (fun i => g * v i) (fun i => g * w i + g' * v i) (((g⁻¹ : Rˣ) : R) * l) := fun π => by
  have h1 := h π
  unfold minor van at h1 ⊢
  simp only [Function.comp_apply] at h1 ⊢
  linear_combination (g : R) ^ 2 * h1 - (g : R) ^ 2 * (Perm.sign π : ℤ) *
    ((v (π 3) - v (π 2)) * (v (π 4) - v (π 2)) * (v (π 4) - v (π 3)) * l) * g.mul_inv

/-- The tangent vector can be multiplied by a scalar. -/
theorem IsResidue.smul {v w : Fin 5 → R} {l : R} (h : IsResidue v w l) (t : R) :
    IsResidue v (fun i => t * w i) (t * l) := fun π => by
  have h1 := h π
  unfold minor at h1 ⊢
  simp only [Function.comp_apply] at h1 ⊢
  linear_combination t * h1

end MathlibExt.BringResidueForm
