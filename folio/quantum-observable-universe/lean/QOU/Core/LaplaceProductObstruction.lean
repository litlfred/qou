import Mathlib.Algebra.Algebra.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.NatAntidiagonal

/-!
# No product on endomorphisms makes the Laplace transform multiplicative

Bean `qou-w7qw`, on `conj:categorical-laplace-monoidal`. The transform of `f` in an algebra `A`
of endomorphisms is the power series `L[f](s) = tr (exp_q(-s X) f) = Σ (-1)ⁿ eₙ tr (Xⁿ f) sⁿ` with
`eₙ = 1/[n]_q!`. The conjecture asks for a product `⋆` on `A`, dual to the coproduct
`xⁿ ↦ Σ [n choose k]_q xᵏ ⊗ xⁿ⁻ᵏ`, with `L[f ⋆ g] = L[f] L[g]`.

* `laplace_mul_iff`: `L[h] = L[f] L[g]` holds exactly when the moments `tr (Xⁿ h)` are the
  convolution of those of `f` and `g`. So the dual product is the only candidate.
* `moments_vanish`: let `X` satisfy a monic polynomial, as every endomorphism of a finite-rank
  module does. If some product on `A` makes `L` multiplicative, then `tr (Xⁿ f) = 0` for all
  `n ≥ 1` and all `f`: every transform is a constant.
* `generator_eq_zero`: if the trace pairing is also nondegenerate, then `X = 0`.
* `rank_one_fails`: an explicit failure, `A = R`, `f = g = 1`, for every `X ≠ 0`.
* `dualLaplace_mul`, `dualLaplace_bijective`: on the full dual of the coalgebra, all sequences of
  moments, the dual product exists and `L` is multiplicative and bijective.

The coefficients `e` and binomials `b` are arbitrary with `e (i+j) * b i j = e i * e j`, the
grouplike property; `QOU.QExponentialExists.q_exponential_exists` proves it for the `q`-exponential.
So the obstruction does not depend on the deformation.

Ref: [leitner2026] docs/audits/2026-12-27-laplace-product-obstruction.md
-/

set_option autoImplicit false

namespace QOU.Core.LaplaceProductObstruction

open PowerSeries Finset

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The transform `Σ (-1)ⁿ eₙ tr (Xⁿ f) sⁿ`. -/
noncomputable def laplace (e : ℕ → R) (tr : A → R) (X : A) (f : A) : PowerSeries R :=
  PowerSeries.mk fun n => (-1) ^ n * e n * tr (X ^ n * f)

/-- `tr` is `R`-linear. -/
structure IsTrace (tr : A → R) : Prop where
  add : ∀ a b, tr (a + b) = tr a + tr b
  smul : ∀ (r : R) a, tr (r • a) = r * tr a

namespace IsTrace

variable {tr : A → R} (ht : IsTrace tr)
include ht

theorem zero : tr 0 = 0 := by
  have := ht.smul 0 0
  rwa [zero_smul, zero_mul] at this

theorem sum {ι : Type*} (s : Finset ι) (f : ι → A) : tr (∑ i ∈ s, f i) = ∑ i ∈ s, tr (f i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using ht.zero
  | cons a s ha ih => rw [sum_cons, sum_cons, ht.add, ih]

end IsTrace

omit [Algebra R A] in
/-- **The dual product is the only candidate.** With the grouplike property and `eₙ` invertible,
`L[h] = L[f] L[g]` if and only if the moments of `h` are the convolution of those of `f` and `g`. -/
theorem laplace_mul_iff (e ei : ℕ → R) (b : ℕ → ℕ → R) (hei : ∀ n, ei n * e n = 1)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) (tr : A → R) (X f g h : A) :
    laplace e tr X h = laplace e tr X f * laplace e tr X g ↔
      ∀ n, tr (X ^ n * h)
        = ∑ p ∈ antidiagonal n, b p.1 p.2 * (tr (X ^ p.1 * f) * tr (X ^ p.2 * g)) := by
  have key : ∀ n, coeff n (laplace e tr X f * laplace e tr X g)
      = (-1) ^ n * e n *
        ∑ p ∈ antidiagonal n, b p.1 p.2 * (tr (X ^ p.1 * f) * tr (X ^ p.2 * g)) := by
    intro n
    rw [coeff_mul, mul_sum]
    refine sum_congr rfl fun p hp => ?_
    have hn : p.1 + p.2 = n := mem_antidiagonal.mp hp
    simp only [laplace, coeff_mk]
    have h1 := hb p.1 p.2
    rw [hn] at h1
    have h2 : (-1 : R) ^ n = (-1) ^ p.1 * (-1) ^ p.2 := by rw [← hn, pow_add]
    rw [h2]
    linear_combination (-((-1) ^ p.1 * (-1) ^ p.2 * (tr (X ^ p.1 * f) * tr (X ^ p.2 * g)))) * h1
  have sgn : ∀ n : ℕ, ((-1 : R) ^ n) * (-1) ^ n = 1 := by
    intro n; rw [← mul_pow]; simp
  constructor
  · intro H n
    have hn := congrArg (coeff n) H
    rw [key] at hn
    simp only [laplace, coeff_mk] at hn
    calc tr (X ^ n * h)
        = ((-1) ^ n * (-1) ^ n) * (ei n * e n) * tr (X ^ n * h) := by rw [sgn, hei]; ring
      _ = (-1) ^ n * ei n * ((-1) ^ n * e n * tr (X ^ n * h)) := by ring
      _ = ((-1) ^ n * (-1) ^ n) * (ei n * e n) *
          ∑ p ∈ antidiagonal n, b p.1 p.2 * (tr (X ^ p.1 * f) * tr (X ^ p.2 * g)) := by
          rw [hn]; ring
      _ = _ := by rw [sgn, hei]; ring
  · intro H
    ext n
    rw [key, ← H n]
    simp [laplace]

section Obstruction

variable (e : ℕ → R) {tr : A → R} (ht : IsTrace tr) (X : A)
include ht

theorem laplace_add_smul (r : R) (f g : A) :
    laplace e tr X (f + r • g) = laplace e tr X f + C r * laplace e tr X g := by
  ext n
  rw [map_add, coeff_C_mul]
  simp only [laplace, coeff_mk, mul_add, ht.add, mul_smul_comm, ht.smul]
  ring

/-- A transform whose first `N` coefficients vanish is zero, `N` the degree of the monic relation. -/
theorem laplace_eq_zero_of_low [IsDomain R] (he : ∀ n, e n ≠ 0) (N : ℕ) (c : ℕ → R)
    (hX : X ^ N = ∑ i ∈ range N, c i • X ^ i) (f : A)
    (low : ∀ n < N, coeff n (laplace e tr X f) = 0) : laplace e tr X f = 0 := by
  have mom : ∀ n, tr (X ^ n * f) = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      by_cases hn : n < N
      · have h := low n hn
        simp only [laplace, coeff_mk] at h
        exact (mul_eq_zero.mp h).resolve_left
          (mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) (he n))
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.mp hn)
        rw [pow_add, hX, sum_mul, sum_mul, ht.sum]
        refine sum_eq_zero fun i hi => ?_
        rw [smul_mul_assoc, smul_mul_assoc, ht.smul, ← pow_add,
          ih (i + k) (by have := mem_range.mp hi; omega), mul_zero]
  ext n
  simp [laplace, mom n]

/-- **The obstruction.** If `X` satisfies a monic polynomial and some operation `star` on `A` makes
the transform multiplicative, then all moments `tr (Xⁿ f)`, `n ≥ 1`, vanish. -/
theorem moments_vanish [IsDomain R] (h0 : e 0 = 1) (he : ∀ n, e n ≠ 0) (N : ℕ) (c : ℕ → R)
    (hX : X ^ N = ∑ i ∈ range N, c i • X ^ i) (star : A → A → A)
    (hstar : ∀ f g, laplace e tr X (star f g) = laplace e tr X f * laplace e tr X g)
    (f : A) (n : ℕ) (hn : n ≠ 0) : tr (X ^ n * f) = 0 := by
  have c0 : coeff 0 (laplace e tr X f) = tr f := by simp [laplace, h0]
  have pw : ∀ i : ℕ, ∃ h, laplace e tr X h
      = laplace e tr X f * (laplace e tr X f - C (tr f)) ^ i := by
    intro i
    induction i with
    | zero => exact ⟨f, by simp⟩
    | succ i ih =>
      obtain ⟨h, hh⟩ := ih
      refine ⟨star f h + (-(tr f)) • h, ?_⟩
      rw [laplace_add_smul e ht, hstar, hh, map_neg]
      ring
  obtain ⟨h, hh⟩ := pw N
  have hdvd : (PowerSeries.X : PowerSeries R) ∣ laplace e tr X f - C (tr f) := by
    rw [X_dvd_iff, map_sub, ← coeff_zero_eq_constantCoeff_apply, c0]
    simp
  have hz : laplace e tr X h = 0 := by
    apply laplace_eq_zero_of_low e ht X he N c hX
    rw [hh]
    exact X_pow_dvd_iff.mp (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd hdvd N) _)
  rw [hh] at hz
  have cn : coeff n (laplace e tr X f) = 0 := by
    rcases mul_eq_zero.mp hz with h | h
    · rw [h, map_zero]
    · rw [sub_eq_zero.mp (IsReduced.eq_zero _ ⟨N, h⟩), coeff_C, if_neg hn]
  simp only [laplace, coeff_mk] at cn
  exact (mul_eq_zero.mp cn).resolve_left
    (mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) (he n))

/-- With a nondegenerate trace pairing the generator itself must vanish. -/
theorem generator_eq_zero [IsDomain R] (h0 : e 0 = 1) (he : ∀ n, e n ≠ 0) (N : ℕ) (c : ℕ → R)
    (hX : X ^ N = ∑ i ∈ range N, c i • X ^ i) (star : A → A → A)
    (hstar : ∀ f g, laplace e tr X (star f g) = laplace e tr X f * laplace e tr X g)
    (nd : ∀ a : A, (∀ f, tr (a * f) = 0) → a = 0) : X = 0 := by
  apply nd
  intro f
  have := moments_vanish e ht X h0 he N c hX star hstar f 1 one_ne_zero
  rwa [pow_one] at this

end Obstruction

/-- **Explicit failure in rank one.** Let `A = R` with `tr` the identity and `X = x ≠ 0`. No `h`
satisfies `L[h] = L[1] L[1]`. -/
theorem rank_one_fails [IsDomain R] (e : ℕ → R) (h0 : e 0 = 1) (h1 : e 1 ≠ 0) (x : R) (hx : x ≠ 0)
    (h : R) : laplace e (fun r : R => r) x h
      ≠ laplace e (fun r : R => r) x 1 * laplace e (fun r : R => r) x 1 := by
  intro H
  have k0 := congrArg (coeff 0) H
  have k1 := congrArg (coeff 1) H
  have hs : antidiagonal 1 = {((0 : ℕ), 1), (1, 0)} := rfl
  rw [coeff_mul, Finset.Nat.antidiagonal_zero, sum_singleton] at k0
  rw [coeff_mul, hs, sum_pair (by simp)] at k1
  simp only [laplace, coeff_mk, pow_zero, pow_one, one_mul, mul_one, h0] at k0 k1
  apply mul_ne_zero h1 hx
  rw [k0] at k1
  linear_combination k1

section Dual

/-- The product on sequences dual to the coproduct `xⁿ ↦ Σ b i j xⁱ ⊗ xʲ`. -/
def dualMul (b : ℕ → ℕ → R) (m m' : ℕ → R) : ℕ → R :=
  fun n => ∑ p ∈ antidiagonal n, b p.1 p.2 * (m p.1 * m' p.2)

/-- The transform on the dual of the coalgebra. -/
noncomputable def dualLaplace (e : ℕ → R) (m : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => (-1) ^ n * e n * m n

/-- **The corrected statement.** On the dual of the coalgebra the transform is multiplicative. -/
theorem dualLaplace_mul (e : ℕ → R) (b : ℕ → ℕ → R)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) (m m' : ℕ → R) :
    dualLaplace e (dualMul b m m') = dualLaplace e m * dualLaplace e m' := by
  ext n
  rw [coeff_mul]
  simp only [dualLaplace, dualMul, coeff_mk]
  rw [mul_sum]
  refine sum_congr rfl fun p hp => ?_
  have hn : p.1 + p.2 = n := mem_antidiagonal.mp hp
  have h1 := hb p.1 p.2
  rw [hn] at h1
  have h2 : (-1 : R) ^ n = (-1) ^ p.1 * (-1) ^ p.2 := by rw [← hn, pow_add]
  rw [h2]
  linear_combination ((-1) ^ p.1 * (-1) ^ p.2 * (m p.1 * m' p.2)) * h1

/-- It is a bijection onto power series when the `eₙ` are invertible. -/
theorem dualLaplace_bijective (e ei : ℕ → R) (hei : ∀ n, ei n * e n = 1) :
    Function.Bijective (dualLaplace e) := by
  have sgn : ∀ n : ℕ, ((-1 : R) ^ n) * (-1) ^ n = 1 := by
    intro n; rw [← mul_pow]; simp
  constructor
  · intro m m' H
    funext n
    have hn := congrArg (coeff n) H
    simp only [dualLaplace, coeff_mk] at hn
    linear_combination ((-1) ^ n * ei n) * hn - (ei n * e n * (m n - m' n)) * sgn n
      - (m n - m' n) * hei n
  · intro F
    refine ⟨fun n => (-1) ^ n * ei n * coeff n F, ?_⟩
    ext n
    simp only [dualLaplace, coeff_mk]
    linear_combination (ei n * e n * coeff n F) * sgn n + coeff n F * hei n

/-- **`prop:categorical-laplace-dual`.** With invertible `eₙ` and `e_{i+j} b i j = e_i e_j` the transform of sequences
is a bijection onto power series that turns the dual product into the product. -/
theorem dualLaplace_ring_iso (e ei : ℕ → R) (b : ℕ → ℕ → R) (hei : ∀ n, ei n * e n = 1)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) :
    Function.Bijective (dualLaplace e) ∧
      ∀ m m' : ℕ → R, dualLaplace e (dualMul b m m') = dualLaplace e m * dualLaplace e m' :=
  ⟨dualLaplace_bijective e ei hei, dualLaplace_mul e b hb⟩

end Dual

end QOU.Core.LaplaceProductObstruction
