import QOU.Core.MomentTransformUnique
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# What the trace-paired Fourier transform sees on a block decomposition

Bean `qou-1zh7`. Let `1 = Σ pⱼ` be orthogonal idempotents of an algebra of endomorphisms and let the
generator act on the block `j` as the scalar `xⱼ`, so `Y = Σ xⱼ pⱼ`.

* `fourier_blocks`: `𝓕[f](ξ) = Σⱼ tr (pⱼ f) exp_q(i xⱼ ξ)`.
* `fourier_eq_iff`: if the differences `xⱼ − x_k` are not zero divisors, two endomorphisms have the same
  transform exactly when they have the same trace on every block.
* `fourier_block_not_mul`: the transform does not turn the product of endomorphisms into the product of
  series: for `f = pⱼ` this forces `tr pⱼ = 1` and `xⱼ = 0`.

Ref: [leitner2026] docs/audits/2026-12-27-fourier-peter-weyl.md
-/

set_option autoImplicit false

namespace QOU.Core.FourierBlockTraces

open PowerSeries Finset QOU.Core.LaplaceProductObstruction QOU.Core.MomentTransformUnique

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- `exp_q(c ξ)` as a power series in `ξ`. -/
noncomputable def expSeries (e : ℕ → R) (c : R) : PowerSeries R := PowerSeries.mk fun n => e n * c ^ n

/-- Orthogonal idempotents with sum `1`. -/
structure IsBlocks (p : ι → A) : Prop where
  mul : ∀ j k, p j * p k = if j = k then p j else 0
  sum : ∑ j, p j = 1

theorem pow_blocks {p : ι → A} (hp : IsBlocks p) (x : ι → R) (n : ℕ) :
    (∑ j, x j • p j) ^ n = ∑ j, x j ^ n • p j := by
  induction n with
  | zero => simp [hp.sum]
  | succ n ih =>
    rw [pow_succ, ih, sum_mul]
    refine sum_congr rfl fun j _ => ?_
    rw [mul_sum, sum_eq_single j]
    · rw [smul_mul_smul_comm, hp.mul, if_pos rfl, pow_succ]
    · intro k _ hk
      rw [smul_mul_smul_comm, hp.mul, if_neg (Ne.symm hk), smul_zero]
    · intro h
      exact absurd (mem_univ j) h

variable {tr : A → R} (ht : IsTrace tr)
include ht

theorem moment_blocks {p : ι → A} (hp : IsBlocks p) (x : ι → R) (f : A) (n : ℕ) :
    tr ((∑ j, x j • p j) ^ n * f) = ∑ j, x j ^ n * tr (p j * f) := by
  rw [pow_blocks hp, sum_mul, ht.sum]
  exact sum_congr rfl fun j _ => by rw [smul_mul_assoc, ht.smul]

/-- **The transform is the sum of the block traces against the exponentials.** -/
theorem fourier_blocks {p : ι → A} (hp : IsBlocks p) (x : ι → R) (i : R) (e : ℕ → R) (f : A) :
    fourier i e tr (∑ j, x j • p j) f = ∑ j, C (tr (p j * f)) * expSeries e (i * x j) := by
  rw [← fourier_pairing ht]
  ext n
  rw [map_sum]
  simp only [momentTransform, coeff_mk, coeff_C_mul, expSeries]
  rw [moment_blocks ht hp, mul_sum]
  exact sum_congr rfl fun j _ => by rw [mul_pow]; ring

omit ht in
/-- If all power sums `Σ xⱼⁿ cⱼ` vanish and the nodes differ by non-zero-divisors, every `cⱼ` is `0`. -/
theorem coeff_eq_zero_of_moments {x c : ι → R}
    (hx : ∀ j k, j ≠ k → ∀ r, (x j - x k) * r = 0 → r = 0)
    (h : ∀ n : ℕ, ∑ j, x j ^ n * c j = 0) (j : ι) : c j = 0 := by
  have poly : ∀ P : Polynomial R, ∑ k, P.eval (x k) * c k = 0 := by
    intro P
    induction P using Polynomial.induction_on' with
    | add P Q hP hQ => simp only [Polynomial.eval_add, add_mul, sum_add_distrib, hP, hQ, add_zero]
    | monomial n a =>
      simp only [Polynomial.eval_monomial, mul_assoc]
      rw [← mul_sum, h n, mul_zero]
  have hj := poly (∏ k ∈ univ.erase j, (Polynomial.X - Polynomial.C (x k)))
  simp only [Polynomial.eval_prod, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at hj
  rw [sum_eq_single j] at hj
  · have cancel : ∀ s : Finset ι, j ∉ s → ∀ r, (∏ k ∈ s, (x j - x k)) * r = 0 → r = 0 := by
      intro s
      induction s using Finset.cons_induction with
      | empty => intro _ r hr; simpa using hr
      | cons a s ha ih =>
        intro hjs r hr
        rw [prod_cons, mul_assoc] at hr
        have h1 : j ≠ a := fun h => hjs (h ▸ mem_cons_self a s)
        exact ih (fun h => hjs (mem_cons_of_mem h)) r (hx j a h1 _ hr)
    exact cancel _ (notMem_erase j _) _ hj
  · intro k _ hk
    rw [prod_eq_zero (mem_erase.2 ⟨hk, mem_univ k⟩) (sub_self _), zero_mul]
  · intro h
    exact absurd (mem_univ j) h

/-- **The transform determines the block traces, and nothing more.** -/
theorem fourier_eq_iff {p : ι → A} (hp : IsBlocks p) (x : ι → R)
    (hx : ∀ j k, j ≠ k → ∀ r, (x j - x k) * r = 0 → r = 0) (i v : R) (hi : v * i = 1)
    (e ei : ℕ → R) (hei : ∀ n, ei n * e n = 1) (f g : A) :
    fourier i e tr (∑ j, x j • p j) f = fourier i e tr (∑ j, x j • p j) g ↔
      ∀ j, tr (p j * f) = tr (p j * g) := by
  constructor
  · intro H j
    rw [← fourier_pairing ht, ← fourier_pairing ht] at H
    have hm := (momentTransform_bijective i v hi e ei hei).1 H
    have key := coeff_eq_zero_of_moments (c := fun k => tr (p k * f) - tr (p k * g)) hx
      (fun n => by
        have := congrFun hm n
        simp only [moment_blocks ht hp] at this
        simp only [mul_sub, sum_sub_distrib, this, sub_self]) j
    exact sub_eq_zero.1 key
  · intro H
    rw [fourier_blocks ht hp, fourier_blocks ht hp]
    exact sum_congr rfl fun j _ => by rw [H j]

/-- **No product on the blocks.** If the transform turned `pⱼ pⱼ` into the square of the transform of
`pⱼ`, the block would have trace `1` and the generator would vanish on it. -/
theorem fourier_block_not_mul [IsDomain R] {p : ι → A} (hp : IsBlocks p) (x : ι → R) (i : R)
    (hi : i ≠ 0) (e : ℕ → R) (h0 : e 0 = 1) (h1 : e 1 ≠ 0) (j : ι) (hd : tr (p j) ≠ 0)
    (H : fourier i e tr (∑ k, x k • p k) (p j * p j)
      = fourier i e tr (∑ k, x k • p k) (p j) * fourier i e tr (∑ k, x k • p k) (p j)) :
    tr (p j) = 1 ∧ x j = 0 := by
  have hz : tr 0 = 0 := ht.zero
  have hF : fourier i e tr (∑ k, x k • p k) (p j) = C (tr (p j)) * expSeries e (i * x j) := by
    rw [fourier_blocks ht hp, sum_eq_single j]
    · rw [hp.mul, if_pos rfl]
    · intro k _ hk
      rw [hp.mul, if_neg hk, hz, map_zero, zero_mul]
    · intro h
      exact absurd (mem_univ j) h
  rw [hp.mul, if_pos rfl, hF] at H
  have k0 := congrArg (coeff 0) H
  have k1 := congrArg (coeff 1) H
  have hs : antidiagonal 1 = {((0 : ℕ), 1), (1, 0)} := rfl
  rw [coeff_C_mul, coeff_mul, antidiagonal_zero, sum_singleton] at k0
  rw [coeff_C_mul, coeff_mul, hs, sum_pair (by simp)] at k1
  simp only [coeff_C_mul, expSeries, coeff_mk, pow_zero, pow_one, mul_one, h0] at k0 k1
  have d1 : tr (p j) = 1 := mul_left_cancel₀ hd (by linear_combination -k0)
  refine ⟨d1, ?_⟩
  rw [d1] at k1
  have : e 1 * (i * x j) = 0 := by linear_combination -k1
  exact (mul_eq_zero.1 ((mul_eq_zero.1 this).resolve_left h1)).resolve_left hi

/-- **`prop:fourier-block-traces`.** The transform is the sum of the block traces against the
exponentials; it determines the block traces and nothing more; and over a domain it is not
multiplicative on a block of non-zero trace, except in the case `tr pⱼ = 1`, `xⱼ = 0`. -/
theorem fourier_block_traces {p : ι → A} (hp : IsBlocks p) (x : ι → R)
    (hx : ∀ j k, j ≠ k → ∀ r, (x j - x k) * r = 0 → r = 0) (i : R) (hi : i * i = -1)
    (e ei : ℕ → R) (hei : ∀ n, ei n * e n = 1) (h0 : e 0 = 1) :
    (∀ f, fourier i e tr (∑ j, x j • p j) f = ∑ j, C (tr (p j * f)) * expSeries e (i * x j)) ∧
    (∀ f g, fourier i e tr (∑ j, x j • p j) f = fourier i e tr (∑ j, x j • p j) g ↔
      ∀ j, tr (p j * f) = tr (p j * g)) ∧
    (IsDomain R → ∀ j, tr (p j) ≠ 0 →
      fourier i e tr (∑ k, x k • p k) (p j * p j)
        = fourier i e tr (∑ k, x k • p k) (p j) * fourier i e tr (∑ k, x k • p k) (p j) →
      tr (p j) = 1 ∧ x j = 0) := by
  refine ⟨fourier_blocks ht hp x i e,
    fourier_eq_iff ht hp x hx i (-i) (by linear_combination -hi) e ei hei, fun hR j hd H => ?_⟩
  refine fourier_block_not_mul ht hp x i ?_ e h0 (fun h => ?_) j hd H
  · rintro rfl
    exact one_ne_zero (α := R) (by linear_combination hi)
  · have := hei 1
    rw [h, mul_zero] at this
    exact zero_ne_one this

end QOU.Core.FourierBlockTraces
