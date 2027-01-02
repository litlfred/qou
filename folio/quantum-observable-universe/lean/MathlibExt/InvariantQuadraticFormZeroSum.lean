import Mathlib.Algebra.BigOperators.Fin
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic

/-!
# Quadratic forms on the zero-sum hyperplane invariant under transpositions

1. A quadratic form `∑ c i j x i x j` with `c i j = c j i` that is unchanged by every transposition of
   the coordinates is `(c i₀ i₀ − c i₀ i₁) ∑ x i ^ 2` on the vectors with sum zero. The hypothesis is
   on the form, not on the coefficients, and nothing is divided by `2`.
2. Every even power sum is unchanged by `k ↦ −k`, every odd one changes sign.
3. A growing part `A qⁿ`, of either sign, is at least `|A| (1 + n (q − 1)) − |B|` in absolute value.
-/

namespace MathlibExt.InvariantQuadraticForm

open Finset

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- The quadratic form with coefficients `c`. -/
def form (c : ι → ι → R) (x : ι → R) : R := ∑ i, ∑ j, c i j * x i * x j

/-- The value at a basis vector. -/
theorem form_single (c : ι → ι → R) (i : ι) : form c (Pi.single i 1) = c i i := by
  simp [form, Pi.single_apply]

/-- The value at the sum of two basis vectors. -/
theorem form_pair (c : ι → ι → R) (i j : ι) :
    form c (Pi.single i 1 + Pi.single j 1) = c i i + c i j + (c j i + c j j) := by
  simp [form, Pi.single_apply, mul_add, sum_add_distrib]
  ring

/-- **A quadratic form with `c i j = c j i` that is unchanged by every transposition is
`(c a a − c a b) ∑ x i ^ 2` on the vectors with sum zero.** Nothing is divided by `2`. -/
theorem invariant_form (c : ι → ι → R) (hs : ∀ i j, c i j = c j i)
    (h : ∀ i j x, form c (x ∘ Equiv.swap i j) = form c x) {a b : ι} (hab : a ≠ b)
    (x : ι → R) (hx : ∑ i, x i = 0) : form c x = (c a a - c a b) * ∑ i, x i ^ 2 := by
  have hσ : ∀ (σ : Equiv.Perm ι) x, form c (x ∘ σ) = form c x := by
    intro σ
    induction σ using Equiv.Perm.swap_induction_on with
    | one => intro x; rfl
    | swap_mul f i j _ ih =>
      intro x
      rw [show x ∘ ⇑(Equiv.swap i j * f) = (x ∘ Equiv.swap i j) ∘ f from rfl, ih, h]
  have hsingle : ∀ (σ : Equiv.Perm ι) i, (Pi.single (σ i) (1 : R) : ι → R) ∘ σ = Pi.single i 1 := by
    intro σ i; funext k; simp [Pi.single_apply]
  have hd : ∀ i, c i i = c a a := by
    intro i
    have e := hσ (Equiv.swap i a) (Pi.single (Equiv.swap i a i) 1)
    rw [hsingle, form_single, form_single, Equiv.swap_apply_left] at e
    exact e
  have ho : ∀ i j, i ≠ j → 2 * c i j = 2 * c a b := by
    intro i j hij
    obtain ⟨σ, h1, h2⟩ : ∃ σ : Equiv.Perm ι, σ i = a ∧ σ j = b := by
      refine ⟨Equiv.swap (Equiv.swap i a j) b * Equiv.swap i a, ?_, by simp⟩
      rw [Equiv.Perm.mul_apply, Equiv.swap_apply_left]
      refine Equiv.swap_apply_of_ne_of_ne (fun e => hij ?_) hab
      have := congrArg (Equiv.swap i a) e
      simpa using this
    have e := hσ σ (Pi.single (σ i) 1 + Pi.single (σ j) 1)
    rw [show ((Pi.single (σ i) (1 : R) + Pi.single (σ j) 1 : ι → R)) ∘ σ =
      Pi.single i 1 + Pi.single j 1 by
        rw [← hsingle σ i, ← hsingle σ j]; rfl, form_pair, form_pair, h1, h2, hd i, hd j, hd b,
      hs j i, hs b a] at e
    linear_combination e
  have hz : ∑ p ∈ (univ : Finset ι).offDiag, (c p.1 p.2 - c a b) * x p.1 * x p.2 = 0 := by
    refine sum_involution (fun p _ => (p.2, p.1)) (fun p hp => ?_) (fun p hp _ e => ?_)
      (fun p hp => ?_) (fun p _ => rfl)
    · have h1 := ho p.1 p.2 (mem_offDiag.1 hp).2.2
      change _ + (c p.2 p.1 - c a b) * x p.2 * x p.1 = 0
      rw [hs p.2 p.1]
      linear_combination x p.1 * x p.2 * h1
    · exact (mem_offDiag.1 hp).2.2 (congrArg Prod.snd e)
    · simpa [eq_comm] using (mem_offDiag.1 hp).2.2
  have hsplit : ∀ f : ι → ι → R, ∑ i, ∑ j, f i j = ∑ i, f i i + ∑ p ∈ univ.offDiag, f p.1 p.2 := by
    intro f
    rw [← sum_product', ← diag_union_offDiag, sum_union (disjoint_diag_offDiag _), sum_diag]
  have hsq : ∑ i, ∑ j, c a b * x i * x j = 0 := by
    simp_rw [mul_assoc, ← mul_sum, hx]; simp
  have e1 : form c x = ∑ i, ∑ j, (c i j - c a b) * x i * x j := by
    rw [← sub_zero (form c x), ← hsq, form, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun j _ => by ring
  rw [e1, hsplit (fun i j => (c i j - c a b) * x i * x j), hz, add_zero, mul_sum]
  exact sum_congr rfl fun i _ => by rw [hd i]; ring

/-- Without `c i j = c j i` the formula with `c a a − c a b` is false: this `c` has the form `0`. -/
theorem symmetry_needed : ∃ c : Fin 5 → Fin 5 → ℤ, (∀ x, form c x = 0) ∧
    ∃ x : Fin 5 → ℤ, ∑ i, x i = 0 ∧ (c 0 0 - c 0 1) * ∑ i, x i ^ 2 ≠ 0 := by
  refine ⟨fun i j => if i = 0 ∧ j = 1 then 1 else if i = 1 ∧ j = 0 then -1 else 0, fun x => ?_,
    ![1, -1, 0, 0, 0], by decide, by decide⟩
  simp [form, Fin.sum_univ_five]
  ring

omit [DecidableEq ι] in
/-- Even power sums are unchanged by `k ↦ −k`, odd ones change sign. -/
theorem power_sums_neg (k : ι → R) (m : ℕ) :
    ∑ i, (-k i) ^ (2 * m) = ∑ i, k i ^ (2 * m) ∧
      ∑ i, (-k i) ^ (2 * m + 1) = -∑ i, k i ^ (2 * m + 1) := by
  refine ⟨sum_congr rfl fun i _ => (even_two_mul m).neg_pow _, ?_⟩
  rw [← sum_neg_distrib]
  exact sum_congr rfl fun i _ => (odd_two_mul_add_one m).neg_pow _

/-- A combination of the growing and the decaying branch is at least `|A| (1 + n (s − 1)) − |B|` in
absolute value, for either sign of `A`. -/
theorem growing_branch {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {s p : S}
    (hsp : s * p = 1) (hs : 1 < s) (A B : S) (n : ℕ) :
    |A| * (1 + n * (s - 1)) - |B| ≤ |A * s ^ n + B * p ^ n| := by
  have hs0 : 0 < s := zero_lt_one.trans hs
  have hp0 : 0 < p := pos_of_mul_pos_right (hsp ▸ zero_lt_one) hs0.le
  have hp1 : p ≤ 1 := by nlinarith
  have h1 : 1 + n * (s - 1) ≤ s ^ n := by
    have := one_add_mul_le_pow (a := s - 1) (by linarith) n
    simpa using this
  have h2 : |A| * (1 + n * (s - 1)) ≤ |A * s ^ n| := by
    rw [abs_mul, abs_of_pos (pow_pos hs0 n)]
    exact mul_le_mul_of_nonneg_left h1 (abs_nonneg A)
  have h3 : |B * p ^ n| ≤ |B| := by
    rw [abs_mul, abs_of_pos (pow_pos hp0 n)]
    exact mul_le_of_le_one_right (abs_nonneg B) (pow_le_one₀ hp0.le hp1)
  have h4 := abs_sub_abs_le_abs_sub (A * s ^ n) (-(B * p ^ n))
  rw [abs_neg, sub_neg_eq_add] at h4
  linarith

end MathlibExt.InvariantQuadraticForm
