import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Rephasing a mixing matrix: a phase needs three generations

Let `R` be a commutative ring with an involution `star`, and let `V i j` (`i, j` in a finite set)
have orthogonal rows. A *rephasing* multiplies `V i j` by `a i * b j` with `a i`, `b j` unitary.

* `quartet_rephase`: the quartets `V i j · V k l · (V i l)⋆ · (V k j)⋆` do not change.
* `quartet_selfAdjoint_of_card_le_two`: with at most two generations every quartet is
  self-adjoint.
* `exists_rephasing`: over a domain in which every element is self-adjoint up to a unitary
  factor, a matrix with at most two generations has a rephasing with self-adjoint entries.
* `exists_not_rephasable`: for every `n ≥ 3` there is a unitary matrix with no such rephasing.
-/

set_option autoImplicit false

namespace MathlibExt.MixingRephasing

open Finset

variable {R : Type*} [CommRing R] [StarRing R] {ι : Type*}

/-- The rephasing-invariant quartet of the entries in rows `i, k` and columns `j, l`. -/
def quartet (V : ι → ι → R) (i j k l : ι) : R :=
  V i j * V k l * star (V i l) * star (V k j)

/-- `W` is `V` with rows and columns multiplied by unitary elements. -/
def IsRephasing (V W : ι → ι → R) : Prop :=
  ∃ a b : ι → R, (∀ i, a i * star (a i) = 1) ∧ (∀ j, b j * star (b j) = 1) ∧
    ∀ i j, W i j = a i * V i j * b j

theorem quartet_rephase {V W : ι → ι → R} (h : IsRephasing V W) (i j k l : ι) :
    quartet W i j k l = quartet V i j k l := by
  obtain ⟨a, b, ha, hb, h⟩ := h
  simp only [quartet, h, star_mul']
  linear_combination (V i j * V k l * star (V i l) * star (V k j)) *
    ((a k * star (a k)) * (b j * star (b j)) * (b l * star (b l)) * ha i
      + (b j * star (b j)) * (b l * star (b l)) * ha k + (b l * star (b l)) * hb j + hb l)

theorem quartet_selfAdjoint {W : ι → ι → R} (h : ∀ i j, IsSelfAdjoint (W i j)) (i j k l : ι) :
    IsSelfAdjoint (quartet W i j k l) := by
  have hs : ∀ i j, star (W i j) = W i j := h
  rw [IsSelfAdjoint, quartet]
  simp only [star_mul', hs]

variable [Fintype ι]

/-- Two rows are orthogonal. -/
def OrthogonalRows (V : ι → ι → R) : Prop :=
  ∀ i k, i ≠ k → ∑ j, V i j * star (V k j) = 0

theorem orth_two (hι : Fintype.card ι ≤ 2) {V : ι → ι → R} (hV : OrthogonalRows V) {i j k l : ι}
    (hik : i ≠ k) (hjl : j ≠ l) : V i j * star (V k j) + V i l * star (V k l) = 0 := by
  classical
  have hu : ({j, l} : Finset ι) = univ :=
    eq_univ_of_card _ (le_antisymm (card_le_univ _) (by rw [card_pair hjl]; exact hι))
  rw [← hV i k hik, ← hu, sum_pair hjl]

/-- **At most two generations: every quartet is self-adjoint.** -/
theorem quartet_selfAdjoint_of_card_le_two (hι : Fintype.card ι ≤ 2) {V : ι → ι → R}
    (hV : OrthogonalRows V) (i j k l : ι) : IsSelfAdjoint (quartet V i j k l) := by
  classical
  rw [IsSelfAdjoint, quartet]
  simp only [star_mul', star_star]
  by_cases hik : i = k
  · subst hik; ring
  by_cases hjl : j = l
  · subst hjl; ring
  have h1 := orth_two hι hV hik hjl
  have h2 := orth_two hι hV (Ne.symm hik) hjl
  linear_combination (V k j * star (V i j)) * h1 - (V i j * star (V k j)) * h2

/-- The rows are orthonormal. -/
def UnitaryRows [DecidableEq ι] (V : ι → ι → R) : Prop :=
  ∀ i k, ∑ j, V i j * star (V k j) = if i = k then 1 else 0

theorem UnitaryRows.orthogonal [DecidableEq ι] {V : ι → ι → R} (h : UnitaryRows V) :
    OrthogonalRows V := fun i k hik => by rw [h i k, if_neg hik]

/-- **At most two generations: the matrix can be made self-adjoint entrywise.** -/
theorem exists_rephasing [IsDomain R] [DecidableEq ι]
    (hpol : ∀ x : R, ∃ u, u * star u = 1 ∧ IsSelfAdjoint (u * x))
    (hι : Fintype.card ι ≤ 2) {V : ι → ι → R} (hV : UnitaryRows V) :
    ∃ W, IsRephasing V W ∧ ∀ i j, IsSelfAdjoint (W i j) := by
  rcases isEmpty_or_nonempty ι with h0 | ⟨⟨i₀⟩⟩
  · exact ⟨V, ⟨fun _ => 1, fun _ => 1, h0.elim, h0.elim, h0.elim⟩, h0.elim⟩
  choose u hu hus using hpol
  -- the columns make row `i₀` self-adjoint
  let b : ι → R := fun j => u (V i₀ j)
  obtain ⟨l, hl⟩ : ∃ l, V i₀ l ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    have h := hV i₀ i₀
    rw [if_pos rfl, sum_eq_zero fun j _ => by rw [hcon j, zero_mul]] at h
    exact zero_ne_one h
  have hbl : b l * V i₀ l ≠ 0 := mul_ne_zero (left_ne_zero_of_mul_eq_one (hu _)) hl
  have hrow : ∀ i, ∃ a, a * star a = 1 ∧ ∀ j, IsSelfAdjoint (a * V i j * b j) := by
    intro i
    by_cases hi : i = i₀
    · subst hi
      exact ⟨1, by simp, fun j => by rw [one_mul, mul_comm]; exact hus _⟩
    by_cases hj : ∃ j, j ≠ l
    · obtain ⟨j, hj⟩ := hj
      refine ⟨u (V i j * b j), hu _, fun m => ?_⟩
      have hsj : star (u (V i j * b j) * (V i j * b j)) = u (V i j * b j) * (V i j * b j) :=
        hus _
      by_cases hm : m = j
      · subst hm; rw [mul_assoc]; exact hus _
      have hml : m = l := by
        by_contra hml
        have := card_le_univ ({m, j, l} : Finset ι)
        rw [card_insert_of_notMem (by simp [hm, hml]), card_pair hj] at this
        omega
      subst hml
      set a := u (V i j * b j)
      have h1 := orth_two hι hV.orthogonal hi hj
      have h2 := orth_two hι hV.orthogonal (Ne.symm hi) hj
      have hs1 : star (b j) * star (V i₀ j) = b j * V i₀ j := by
        rw [← star_mul']; exact hus _
      have hs2 : star (b m) * star (V i₀ m) = b m * V i₀ m := by
        rw [← star_mul']; exact hus _
      simp only [star_mul'] at hsj
      refine mul_left_cancel₀ hbl ?_
      simp only [star_mul']
      have hj1 : b j * star (b j) = 1 := hu _
      have hm1 : b m * star (b m) = 1 := hu _
      have k1 : (a * (V i j * b j)) * (b j * V i₀ j) + (a * V i m * b m) * (b m * V i₀ m) = 0 := by
        linear_combination a * h1 - a * V i j * b j * hs1 - a * V i m * b m * hs2
          + a * V i j * star (V i₀ j) * hj1 + a * V i m * star (V i₀ m) * hm1
      have k2 : (star a * (star (V i j) * star (b j))) * (b j * V i₀ j)
          + (star a * star (V i m) * star (b m)) * (b m * V i₀ m) = 0 := by
        linear_combination star a * h2 + star a * star (V i j) * V i₀ j * hj1
          + star a * star (V i m) * V i₀ m * hm1
      linear_combination k2 - k1 - (b j * V i₀ j) * hsj
    · push_neg at hj
      refine ⟨u (V i l * b l), hu _, fun m => ?_⟩
      rw [hj m, mul_assoc]; exact hus _
  choose a ha has using hrow
  exact ⟨fun i j => a i * V i j * b j, ⟨a, b, ha, fun _ => hu _, fun _ _ => rfl⟩, has⟩

/-- Pull a mixing matrix back along a bijection of the index sets. -/
theorem UnitaryRows.comp [DecidableEq ι] {κ : Type*} [Fintype κ] [DecidableEq κ] (e : κ ≃ ι)
    {V : ι → ι → R} (h : UnitaryRows V) : UnitaryRows fun i j => V (e i) (e j) := fun i k => by
  rw [e.sum_comp fun j => V (e i) j * star (V (e k) j), h]
  simp

/-- The Fourier matrix `r w^{ij}` on three generations, the identity on the others. -/
def fourier (w r : R) (m : ℕ) : Fin 3 ⊕ Fin m → Fin 3 ⊕ Fin m → R
  | .inl i, .inl j => r * w ^ (i.val * j.val)
  | .inr i, .inr j => if i = j then 1 else 0
  | _, _ => 0

theorem fourier_unitary {w r : R} (hw : 1 + w + w ^ 2 = 0) (hsw : star w = w ^ 2)
    (hr : 3 * (r * star r) = 1) (m : ℕ) : UnitaryRows (fourier w r m) := by
  have hw3 : w ^ 3 = 1 := by linear_combination (w - 1) * hw
  rintro (i | i) (k | k)
  · rw [Fintype.sum_sum_type]
    simp only [fourier, star_zero, mul_zero, sum_const_zero, add_zero, star_mul', star_pow, hsw,
      Sum.inl.injEq, Fin.sum_univ_three]
    generalize star r = r' at hr
    clear hsw
    fin_cases i <;> fin_cases k <;> simp <;> grind
  · simp [fourier]
  · simp [fourier]
  · simp [fourier, Fintype.sum_sum_type, apply_ite star]

/-- **From three generations on, a phase can survive.** `w` is a primitive cube root of unity
with `w⋆ = w²`, and `3 r r⋆ = 1`. -/
theorem exists_not_rephasable {w r : R} (hw : 1 + w + w ^ 2 = 0) (hsw : star w = w ^ 2)
    (hr : 3 * (r * star r) = 1) (hne : w ≠ w ^ 2) {n : ℕ} (hn : 3 ≤ n) :
    ∃ V : Fin n → Fin n → R, UnitaryRows V ∧
      ¬ ∃ W, IsRephasing V W ∧ ∀ i j, IsSelfAdjoint (W i j) := by
  have hw3 : w ^ 3 = 1 := by linear_combination (w - 1) * hw
  let e : Fin n ≃ Fin 3 ⊕ Fin (n - 3) :=
    (finCongr (by omega : n = 3 + (n - 3))).trans finSumFinEquiv.symm
  refine ⟨_, (fourier_unitary hw hsw hr (n - 3)).comp e, ?_⟩
  rintro ⟨W, hW, hs⟩
  have h := quartet_selfAdjoint hs (e.symm (.inl 1)) (e.symm (.inl 1)) (e.symm (.inl 2))
    (e.symm (.inl 2))
  rw [quartet_rephase hW, IsSelfAdjoint] at h
  simp only [quartet, Equiv.apply_symm_apply, fourier, star_mul', star_star, star_pow, hsw] at h
  norm_num at h
  generalize star r = r' at hr h
  clear hsw
  have h4 : (w ^ 3) ^ 4 = 1 := by rw [hw3, one_pow]
  have h8 : (w ^ 3) ^ 8 = 1 := by rw [hw3, one_pow]
  have h9 : (3 * (r * r')) ^ 2 = 1 := by rw [hr, one_pow]
  refine hne ?_
  linear_combination (-w + w ^ 2) * h9 - 9 * (r * r') ^ 2 * (w * h4 - w ^ 2 * h8) - 9 * h

end MathlibExt.MixingRephasing
