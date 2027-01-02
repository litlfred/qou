import Mathlib.Algebra.Star.Module
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# A state is bounded by one on words in the entries of a unitary

`A` is a complex `*`-algebra and `h` a state on it: linear, `h 1 = 1`, and `h (a* a)` real and
nonnegative. No norm on `A` is needed.

* `IsState.norm_sq_le`: `|h a|² ≤ h (a* a)`, the Cauchy–Schwarz inequality with `1`.
* `IsState.norm_word_le`: `|h (g₁ g₂ ⋯ gₙ)| ≤ 1` if each `gᵢ` is one of a finite family of elements
  whose squares `g* g` add up to `1` (`InPartition`). The entries of a column of a unitary matrix
  over `A` form such a family.

For the second, remove the first letter: `h (y* g* g y) ≤ ∑ h (y* gₖ* gₖ y) = h (y* y)`.
-/

namespace StateOnWords

open Finset

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]

/-- A state on a complex `*`-algebra. -/
structure IsState (h : A → ℂ) : Prop where
  add : ∀ a b, h (a + b) = h a + h b
  smul : ∀ (c : ℂ) a, h (c • a) = c * h a
  one : h 1 = 1
  im_eq : ∀ a, (h (star a * a)).im = 0
  nonneg : ∀ a, 0 ≤ (h (star a * a)).re

namespace IsState

variable {h : A → ℂ}

omit [StarModule ℂ A] in
theorem sub (hs : IsState h) (a b : A) : h (a - b) = h a - h b := by
  have e : a - b = a + (-1 : ℂ) • b := by rw [neg_smul, one_smul, sub_eq_add_neg]
  rw [e, hs.add, hs.smul]; ring

omit [StarModule ℂ A] in
theorem sum (hs : IsState h) {ι : Type*} (s : Finset ι) (f : ι → A) :
    h (∑ i ∈ s, f i) = ∑ i ∈ s, h (f i) := by
  have h0 : h 0 = 0 := by simpa using hs.smul 0 0
  exact map_sum (AddMonoidHom.mk ⟨h, h0⟩ hs.add) f s

/-- A state takes adjoints to conjugates. -/
theorem map_star (hs : IsState h) (a : A) : h (star a) = star (h a) := by
  have e1 := hs.im_eq (1 + a)
  have e2 := hs.im_eq (1 + Complex.I • a)
  have e0 := hs.im_eq a
  have x1 : star (1 + a) * (1 + a) = 1 + a + star a + star a * a := by
    rw [star_add, star_one]; noncomm_ring
  have x2 : star (1 + Complex.I • a) * (1 + Complex.I • a) =
      1 + Complex.I • a + (-Complex.I) • star a + star a * a := by
    rw [star_add, star_one, star_smul, Complex.star_def, Complex.conj_I, add_mul, mul_add, mul_add,
      one_mul, one_mul, mul_one, smul_mul_smul_comm, neg_mul, Complex.I_mul_I, neg_neg, one_smul]
    abel
  rw [x1] at e1
  rw [x2] at e2
  simp only [hs.add, hs.smul, hs.one, Complex.add_im, Complex.mul_im, Complex.one_im,
    Complex.I_re, Complex.I_im, Complex.neg_re, Complex.neg_im, e0] at e1 e2
  refine Complex.ext ?_ ?_
  · rw [Complex.star_def, Complex.conj_re]; linarith
  · rw [Complex.star_def, Complex.conj_im]; linarith

/-- **Cauchy–Schwarz with `1`.** -/
theorem norm_sq_le (hs : IsState h) (a : A) : ‖h a‖ ^ 2 ≤ (h (star a * a)).re := by
  have h1 := hs.nonneg (a - (h a) • 1)
  have x1 : star (a - (h a) • (1 : A)) * (a - (h a) • 1) =
      star a * a - (h a) • star a - star (h a) • a + (star (h a) * h a) • 1 := by
    rw [star_sub, star_smul, star_one, sub_mul, mul_sub, mul_sub, mul_smul_comm, mul_one,
      smul_mul_assoc, one_mul, smul_mul_smul_comm, one_mul]
    abel
  rw [x1] at h1
  simp only [hs.add, hs.sub, hs.smul, hs.one, hs.map_star, mul_one] at h1
  rw [mul_comm (h a) (star (h a)), sub_add_cancel, Complex.sub_re] at h1
  have h2 : (star (h a) * h a).re = ‖h a‖ ^ 2 := by
    rw [Complex.star_def, ← Complex.normSq_eq_conj_mul_self, Complex.ofReal_re,
      Complex.normSq_eq_norm_sq]
  linarith

/-- `g` belongs to a finite family whose squares `g* g` add up to `1`. -/
def InPartition (g : A) : Prop :=
  ∃ (n : ℕ) (f : Fin n → A) (k : Fin n), f k = g ∧ ∑ i, star (f i) * f i = 1

omit [Algebra ℂ A] [StarModule ℂ A] in
theorem InPartition.of_fintype {ι : Type*} [Fintype ι] (f : ι → A) (k : ι)
    (hf : ∑ i, star (f i) * f i = 1) : InPartition (f k) :=
  ⟨Fintype.card ι, f ∘ (Fintype.equivFin ι).symm, Fintype.equivFin ι k, by simp,
    by rw [← hf]; exact Fintype.sum_equiv (Fintype.equivFin ι).symm _ _ fun _ => rfl⟩

omit [StarModule ℂ A] in
/-- Removing the first letter can only increase the square. -/
theorem sq_le_of_partition (hs : IsState h) {g : A} (hg : InPartition g) (y : A) :
    (h (star (g * y) * (g * y))).re ≤ (h (star y * y)).re := by
  obtain ⟨n, f, k, rfl, hf⟩ := hg
  have h1 : star y * y = ∑ i, star (f i * y) * (f i * y) := by
    have : ∀ i, star (f i * y) * (f i * y) = star y * (star (f i) * f i) * y := fun i => by
      rw [star_mul]; noncomm_ring
    simp only [this]
    rw [← sum_mul, ← mul_sum, hf, mul_one]
  rw [h1, hs.sum, Complex.re_sum]
  exact single_le_sum (f := fun i => (h (star (f i * y) * (f i * y))).re)
    (fun i _ => hs.nonneg _) (mem_univ k)

/-- **A state is bounded by one on words.** -/
theorem norm_word_le (hs : IsState h) (w : List A) (hw : ∀ g ∈ w, InPartition g) :
    ‖h w.prod‖ ≤ 1 := by
  have key : (h (star w.prod * w.prod)).re ≤ 1 := by
    induction w with
    | nil => simp [hs.one]
    | cons g w ih =>
      rw [List.prod_cons]
      exact (hs.sq_le_of_partition (hw g (List.mem_cons_self ..)) _).trans
        (ih fun g' hg' => hw g' (List.mem_cons_of_mem _ hg'))
  have h2 := (hs.norm_sq_le w.prod).trans key
  nlinarith [norm_nonneg (h w.prod)]

end IsState

end StateOnWords
