import MathlibExt.FormalGaussian.Average
import Mathlib.RingTheory.PowerSeries.Substitution

/-!
# The count of contractions

A power series in `t = ħ^{1/2}` is graded if the coefficient of `t^m` is a polynomial in `x` whose
monomials have degree at most `3 m` and of the parity of `m`. These series form a ring, closed under
the exponential. So in the average of such a series at most `3 n` pairs are contracted at `ħ^n`.
For connected Feynman diagrams this is the count of at most `3 n - 3` edges at `n` loops.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, Remark 1.10.
-/

set_option autoImplicit false

open MvPolynomial Finset

namespace MathlibExt.FormalGaussian

variable {ι K : Type*} [CommRing K] (P : Subring K)

/-- The polynomials with coefficients in `P` whose monomials have degree at most `3 m` and of the
parity of `m`. -/
def layer (m : ℕ) : AddSubgroup (MvPolynomial ι K) where
  carrier := {a | ∀ s : ι →₀ ℕ, a.coeff s ∈ P ∧ (a.coeff s ≠ 0 → s.degree ≤ 3 * m ∧ s.degree % 2 = m % 2)}
  zero_mem' s := by simp [P.zero_mem]
  add_mem' {a b} ha hb s := by
    refine ⟨by rw [MvPolynomial.coeff_add]; exact P.add_mem (ha s).1 (hb s).1, fun h => ?_⟩
    by_cases h1 : a.coeff s = 0
    · rw [MvPolynomial.coeff_add, h1, zero_add] at h
      exact (hb s).2 h
    · exact (ha s).2 h1
  neg_mem' {a} ha s := by
    rw [MvPolynomial.coeff_neg]
    exact ⟨P.neg_mem (ha s).1, fun h => (ha s).2 (neg_ne_zero.1 h)⟩

variable {P}

theorem monomial_mem_layer {m : ℕ} {s : ι →₀ ℕ} {c : K} (hc : c ∈ P) (h1 : s.degree ≤ 3 * m)
    (h2 : s.degree % 2 = m % 2) : monomial s c ∈ layer P m := by
  intro t
  by_cases h : s = t
  · subst h
    exact ⟨by rwa [show (monomial s c).coeff s = c from Finsupp.single_eq_same], fun _ => ⟨h1, h2⟩⟩
  · have h3 : (monomial s c).coeff t = 0 := Finsupp.single_eq_of_ne (Ne.symm h)
    exact ⟨by rw [h3]; exact P.zero_mem, fun h4 => absurd h3 h4⟩

theorem mul_mem_layer {m n : ℕ} {a b : MvPolynomial ι K} (ha : a ∈ layer P m) (hb : b ∈ layer P n) :
    a * b ∈ layer P (m + n) := by
  rw [MvPolynomial.mul_def]
  refine AddSubgroup.sum_mem _ fun s hs => AddSubgroup.sum_mem _ fun t ht => ?_
  obtain ⟨h1, h2⟩ := (ha s).2 (mem_support_iff.1 hs)
  obtain ⟨h3, h4⟩ := (hb t).2 (mem_support_iff.1 ht)
  refine monomial_mem_layer (P.mul_mem (ha s).1 (hb t).1) ?_ ?_ <;>
    rw [map_add Finsupp.degree] <;> omega

variable (ι P) in
/-- The power series in `t` whose coefficient of `t^m` is in `layer P m`. -/
def graded : Subring (PowerSeries (MvPolynomial ι K)) where
  carrier := {g | ∀ m, PowerSeries.coeff m g ∈ layer P m}
  zero_mem' m := by rw [map_zero]; exact AddSubgroup.zero_mem _
  one_mem' m := by
    rw [PowerSeries.coeff_one]
    split_ifs with h
    · subst h; exact monomial_mem_layer P.one_mem (by simp) (by simp)
    · exact AddSubgroup.zero_mem _
  add_mem' {a b} ha hb m := by rw [map_add]; exact AddSubgroup.add_mem _ (ha m) (hb m)
  neg_mem' {a} ha m := by rw [map_neg]; exact AddSubgroup.neg_mem _ (ha m)
  mul_mem' {a b} ha hb m := by
    rw [PowerSeries.coeff_mul]
    refine AddSubgroup.sum_mem _ fun x hx => ?_
    rw [← mem_antidiagonal.1 hx]
    exact mul_mem_layer (ha _) (hb _)

theorem exp_mem_graded [Algebra ℚ K] (hP : ∀ r : ℚ, algebraMap ℚ K r ∈ P)
    {g : PowerSeries (MvPolynomial ι K)} (hg : g ∈ graded ι P)
    (h0 : PowerSeries.constantCoeff g = 0) :
    (PowerSeries.exp (MvPolynomial ι K)).subst g ∈ graded ι P := by
  intro m
  rw [PowerSeries.coeff_subst' (PowerSeries.HasSubst.of_constantCoeff_zero' h0)]
  refine finsum_induction (· ∈ layer P m) (AddSubgroup.zero_mem _)
    (fun _ _ => AddSubgroup.add_mem _) fun j => ?_
  have h1 := (graded ι P).pow_mem hg j m
  have h2 : PowerSeries.coeff j (PowerSeries.exp (MvPolynomial ι K)) =
      C (algebraMap ℚ K (PowerSeries.coeff j (PowerSeries.exp ℚ))) := by
    rw [PowerSeries.coeff_exp, PowerSeries.coeff_exp, IsScalarTower.algebraMap_apply ℚ K,
      algebraMap_eq]
    rfl
  have h3 : C (algebraMap ℚ K (PowerSeries.coeff j (PowerSeries.exp ℚ))) ∈ layer (ι := ι) P 0 :=
    monomial_mem_layer (hP _) (by simp) (by simp)
  have h4 := mul_mem_layer h3 h1
  rw [zero_add] at h4
  rwa [h2, smul_eq_mul]

variable [Fintype ι] [DecidableEq ι] {H G : ι → ι → K} {E : MvPolynomial ι K →ₗ[K] K}

/-- **The count of contractions.** In the average of a graded series the odd powers of `t` drop out,
and the coefficient of `t^(2n)` has at most `3 n` factors `d` in the denominator. -/
theorem IsAverage.graded_mem (hE : IsAverage H E) (hG : IsInverse H G) {d : K} (hd : d ∈ P)
    (hdG : ∀ i j, d * G i j ∈ P) {g : PowerSeries (MvPolynomial ι K)} (hg : g ∈ graded ι P) :
    (∀ n, E (PowerSeries.coeff (2 * n + 1) g) = 0) ∧
      ∀ n, d ^ (3 * n) * E (PowerSeries.coeff (2 * n) g) ∈ P := by
  have key : ∀ m, E (PowerSeries.coeff m g) = ∑ s ∈ (PowerSeries.coeff m g).support,
      (PowerSeries.coeff m g).coeff s * E (monomial s 1) := by
    intro m
    conv_lhs => rw [(PowerSeries.coeff m g).as_sum]
    rw [map_sum]
    refine sum_congr rfl fun s _ => ?_
    rw [← smul_eq_mul, ← map_smul, smul_monomial, smul_eq_mul, mul_one]
  refine ⟨fun n => ?_, fun n => ?_⟩
  · rw [key]
    refine sum_eq_zero fun s hs => ?_
    have h1 := (hg _ s).2 (mem_support_iff.1 hs)
    rw [(hE.monomial_mem hG P hdG _ s rfl).1 (by omega), mul_zero]
  · rw [key, mul_sum]
    refine P.sum_mem fun s hs => ?_
    have h1 := (hg _ s).2 (mem_support_iff.1 hs)
    have h2 := (hE.monomial_mem hG P hdG _ s rfl).2
    have h3 := P.mul_mem (P.mul_mem (P.pow_mem hd (3 * n - s.degree / 2)) (hg (2 * n) s).1) h2
    convert h3 using 1
    rw [show 3 * n = 3 * n - s.degree / 2 + s.degree / 2 by omega, pow_add,
      show 3 * n - s.degree / 2 + s.degree / 2 - s.degree / 2 = 3 * n - s.degree / 2 by omega]
    ring

end MathlibExt.FormalGaussian
