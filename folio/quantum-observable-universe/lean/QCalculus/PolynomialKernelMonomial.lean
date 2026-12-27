import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.RingTheory.PowerSeries.Trunc

/-!
# A rational solution of a first-order `q`-difference equation with polynomial kernel is a monomial

Let `K` be a field and `q ∈ K` non-zero and not a root of unity. Let `G` be a power series with
`G(qx) = R(x) G(x)` for a polynomial `R`. If `G` is rational, then at most one coefficient of `G` is
non-zero.

* `denominator_const`, `at_most_one_coeff`: the polynomial identities.
* `rational_solution_monomial`: the statement for a power series `G` with `Q G = P`.
* `const_rel_monomial`: the statement for a sequence whose terms satisfy, from some index on, a linear
  relation with constant coefficients that are not all zero.
* `periods_monomial`: the statement for the periods `φ (M ^ n v₀)` of an endomorphism of a
  finite-dimensional space.
-/

set_option autoImplicit false

namespace QCalculus.PolynomialKernel

open Polynomial

variable {K : Type*} [Field K]

/-- The substitution `x ↦ q x` on polynomials. -/
noncomputable def dil (q : K) : K[X] →+* K[X] := compRingHom (C q * X)

theorem coeff_dil (q : K) (p : K[X]) (n : ℕ) : (dil q p).coeff n = p.coeff n * q ^ n := by
  simp [dil, comp_C_mul_X_coeff]

theorem natDegree_dil {q : K} (hq : q ≠ 0) (p : K[X]) : (dil q p).natDegree = p.natDegree := by
  refine le_antisymm (natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_)
    (natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_)
  · rw [coeff_dil, coeff_eq_zero_of_natDegree_lt hn, zero_mul]
  · have := coeff_eq_zero_of_natDegree_lt hn
    rw [coeff_dil] at this
    exact (mul_eq_zero.mp this).resolve_right (pow_ne_zero _ hq)

/-- The denominator of a rational solution is constant. -/
theorem denominator_const {q : K} (hq : q ≠ 0) (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) {P Q R : K[X]}
    (hcop : IsCoprime P Q) (hQ0 : Q.coeff 0 ≠ 0) (h : dil q P * Q = R * P * dil q Q) :
    Q = C (Q.coeff 0) := by
  have hQ : Q ≠ 0 := fun h0 => hQ0 (by rw [h0, coeff_zero])
  have hdvd : dil q Q ∣ Q := (hcop.map (dil q)).symm.dvd_of_dvd_mul_left ⟨R * P, by rw [h]; ring⟩
  obtain ⟨c, hc⟩ := hdvd
  have hc0 : c ≠ 0 := fun h0 => hQ (by rw [hc, h0, mul_zero])
  have hd0 : dil q Q ≠ 0 := fun h0 => hQ (by rw [hc, h0, zero_mul])
  have hdeg : c.natDegree = 0 := by
    have := congrArg natDegree hc
    rw [natDegree_mul hd0 hc0, natDegree_dil hq] at this
    omega
  obtain ⟨u, rfl⟩ := natDegree_eq_zero.mp hdeg
  have hk : ∀ k, Q.coeff k = Q.coeff k * q ^ k * u := fun k => by
    conv_lhs => rw [hc]
    rw [coeff_mul_C, coeff_dil]
  have hu : u = 1 := by
    have := hk 0
    rw [pow_zero, mul_one] at this
    exact (mul_eq_left₀ hQ0).mp this.symm
  ext k
  rcases Nat.eq_zero_or_pos k with rfl | hpos
  · rw [coeff_C_zero]
  · rw [coeff_C_ne_zero hpos.ne']
    by_contra hne
    have := hk k
    rw [hu, mul_one] at this
    exact hroot k hpos ((mul_eq_left₀ hne).mp this.symm)

/-- A polynomial solution has at most one non-zero coefficient. -/
theorem at_most_one_coeff {q : K} (hq : q ≠ 0) (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) {P R : K[X]}
    (h : dil q P = R * P) {k l : ℕ} (hk : P.coeff k ≠ 0) (hl : P.coeff l ≠ 0) : k = l := by
  have hP : P ≠ 0 := fun h0 => hk (by rw [h0, coeff_zero])
  have hR : R ≠ 0 := fun h0 => by
    have : (dil q P).coeff k = 0 := by rw [h, h0, zero_mul, coeff_zero]
    rw [coeff_dil] at this
    exact (mul_ne_zero hk (pow_ne_zero _ hq)) this
  have hdeg : R.natDegree = 0 := by
    have := congrArg natDegree h
    rw [natDegree_mul hR hP, natDegree_dil hq] at this
    omega
  obtain ⟨r, rfl⟩ := natDegree_eq_zero.mp hdeg
  have key : ∀ m, P.coeff m ≠ 0 → q ^ m = r := fun m hm => by
    have := congrArg (fun p => p.coeff m) h
    simp only [coeff_dil, coeff_C_mul] at this
    exact mul_left_cancel₀ hm (this.trans (mul_comm _ _))
  have hkl : q ^ k = q ^ l := (key k hk).trans (key l hl).symm
  have aux : ∀ {a b : ℕ}, a < b → q ^ a = q ^ b → False := fun {a b} hab he => by
    refine hroot (b - a) (by omega) ?_
    have : q ^ a * q ^ (b - a) = q ^ a * 1 := by rw [← pow_add, mul_one, he]; congr 1; omega
    exact mul_left_cancel₀ (pow_ne_zero _ hq) this
  rcases lt_trichotomy k l with h1 | h1 | h1
  · exact (aux h1 hkl).elim
  · exact h1
  · exact (aux h1 hkl.symm).elim

theorem rescale_coe (q : K) (p : K[X]) :
    PowerSeries.rescale q (p : PowerSeries K) = (dil q p : PowerSeries K) := by
  ext n
  rw [PowerSeries.coeff_rescale, coeff_coe, coeff_coe, coeff_dil, mul_comm]

/-- **Rational solutions are monomials.** If `Q G = P` with a polynomial `Q ≠ 0`, and
`G(qx) = R(x) G(x)` with a polynomial `R`, then `G` has at most one non-zero coefficient. -/
theorem rational_solution_monomial {q : K} (hq : q ≠ 0) (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1)
    {G : PowerSeries K} {P₀ Q₀ R : K[X]} (hQ₀ : Q₀ ≠ 0)
    (hG : (Q₀ : PowerSeries K) * G = P₀) (h : PowerSeries.rescale q G = R * G) {k l : ℕ}
    (hk : PowerSeries.coeff k G ≠ 0) (hl : PowerSeries.coeff l G ≠ 0) : k = l := by
  classical
  obtain ⟨P, Q, hcop, hQG⟩ : ∃ P Q : K[X], IsCoprime P Q ∧ (Q : PowerSeries K) * G = P := by
    have hg : EuclideanDomain.gcd P₀ Q₀ ≠ 0 := fun h0 =>
      hQ₀ (EuclideanDomain.gcd_eq_zero_iff.mp h0).2
    obtain ⟨P, hP⟩ := EuclideanDomain.gcd_dvd_left P₀ Q₀
    obtain ⟨Q, hQ⟩ := EuclideanDomain.gcd_dvd_right P₀ Q₀
    refine ⟨P, Q, ?_, ?_⟩
    · have hb := EuclideanDomain.gcd_eq_gcd_ab P₀ Q₀
      refine ⟨EuclideanDomain.gcdA P₀ Q₀, EuclideanDomain.gcdB P₀ Q₀, mul_left_cancel₀ hg ?_⟩
      set g := EuclideanDomain.gcd P₀ Q₀
      calc g * (EuclideanDomain.gcdA P₀ Q₀ * P + EuclideanDomain.gcdB P₀ Q₀ * Q)
          = g * P * EuclideanDomain.gcdA P₀ Q₀ + g * Q * EuclideanDomain.gcdB P₀ Q₀ := by ring
        _ = g * 1 := by rw [← hP, ← hQ, ← hb, mul_one]
    · have hg' : ((EuclideanDomain.gcd P₀ Q₀ : K[X]) : PowerSeries K) ≠ 0 :=
        fun h0 => hg (coe_eq_zero_iff.mp h0)
      refine mul_left_cancel₀ hg' ?_
      rw [← mul_assoc, ← coe_mul, ← coe_mul, ← hQ, ← hP, hG]
  have hQ0 : Q.coeff 0 ≠ 0 := fun h0 => by
    have hP0 : P.coeff 0 = 0 := by
      rw [← coeff_coe, ← hQG, PowerSeries.coeff_mul, Finset.antidiagonal_zero,
        Finset.sum_singleton, coeff_coe, h0, zero_mul]
    exact not_isUnit_X (hcop.isUnit_of_dvd' (X_dvd_iff.mpr hP0) (X_dvd_iff.mpr h0))
  have hdil : dil q P * Q = R * P * dil q Q := by
    apply coe_injective K
    have h1 : ((dil q Q : K[X]) : PowerSeries K) * PowerSeries.rescale q G = dil q P := by
      rw [← rescale_coe, ← rescale_coe, ← map_mul, hQG]
    rw [coe_mul, coe_mul, coe_mul, ← h1, h, ← hQG]; ring
  have hQc := denominator_const hq hroot hcop hQ0 hdil
  set u := Q.coeff 0
  have hdC : dil q (C u) = C u := by simp [dil]
  have hP : dil q P = R * P := by
    rw [hQc, hdC] at hdil
    exact mul_right_cancel₀ (C_ne_zero.mpr hQ0) hdil
  have hc : ∀ m, P.coeff m = u * PowerSeries.coeff m G := fun m => by
    rw [← coeff_coe, ← hQG, hQc, coe_C, PowerSeries.coeff_C_mul]
  exact at_most_one_coeff hq hroot hP (by rw [hc]; exact mul_ne_zero hQ0 hk)
    (by rw [hc]; exact mul_ne_zero hQ0 hl)

/-- **The two structures together leave one term.** Let `B` satisfy, from some index on, a relation
`∑ j ≤ d, a j * B (n+j) = 0` with constants that are not all zero, and let its generating series
satisfy `G(qx) = R(x) G(x)` with a polynomial `R`. Then at most one `B n` is non-zero. -/
theorem const_rel_monomial {q : K} (hq : q ≠ 0) (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) {B : ℕ → K}
    {R : K[X]} (h : PowerSeries.rescale q (PowerSeries.mk B) = R * PowerSeries.mk B) {d N : ℕ}
    {a : ℕ → K} (ha : ∃ j ≤ d, a j ≠ 0)
    (hrel : ∀ n ≥ N, ∑ j ∈ Finset.range (d + 1), a j * B (n + j) = 0) {k l : ℕ}
    (hk : B k ≠ 0) (hl : B l ≠ 0) : k = l := by
  set Q : K[X] := ∑ i ∈ Finset.range (d + 1), monomial i (a (d - i)) with hQdef
  have hQc : ∀ i ≤ d, Q.coeff i = a (d - i) := fun i hi => by
    rw [hQdef, finset_sum_coeff, Finset.sum_eq_single i]
    · rw [coeff_monomial, if_pos rfl]
    · intro b _ hb; rw [coeff_monomial, if_neg hb]
    · intro hn; exact absurd (Finset.mem_range.mpr (by omega)) hn
  have hQ : Q ≠ 0 := by
    obtain ⟨j, hj, hne⟩ := ha
    intro h0
    have := hQc (d - j) (by omega)
    rw [h0, coeff_zero, show d - (d - j) = j by omega] at this
    exact hne this.symm
  have hz : ∀ n ≥ N + d, PowerSeries.coeff n ((Q : PowerSeries K) * PowerSeries.mk B) = 0 := by
    intro n hn
    rw [PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    rw [← Finset.sum_subset (Finset.range_mono (show d + 1 ≤ n + 1 by omega))]
    · rw [← hrel (n - d) (by omega), ← Finset.sum_range_reflect]
      refine Finset.sum_congr rfl fun i hi => ?_
      have := Finset.mem_range.mp hi
      dsimp only
      rw [coeff_coe, PowerSeries.coeff_mk, hQc (d + 1 - 1 - i) (by omega)]
      congr 2 <;> omega
    · intro i _ hi
      have hi' : d < i := by rw [Finset.mem_range] at hi; omega
      rw [coeff_coe, hQdef, finset_sum_coeff, Finset.sum_eq_zero, zero_mul]
      intro b hb
      rw [coeff_monomial, if_neg (by have := Finset.mem_range.mp hb; omega)]
  have hP : (Q : PowerSeries K) * PowerSeries.mk B =
      (PowerSeries.trunc (N + d) ((Q : PowerSeries K) * PowerSeries.mk B) : K[X]) := by
    ext n
    rw [coeff_coe, PowerSeries.coeff_trunc]
    split_ifs with hn
    · rfl
    · exact hz n (by omega)
  exact rational_solution_monomial hq hroot hQ hP h (by rwa [PowerSeries.coeff_mk])
    (by rwa [PowerSeries.coeff_mk])

/-- **`prop:binding-series-one-body-order`.** Let `M` be an endomorphism of a finite-dimensional
space and let `B n = m * φ (M ^ n v₀)` for all large `n`. If the generating series of `B` satisfies
`G(qx) = R(x) G(x)` with a polynomial `R`, then at most one `B n` is non-zero. -/
theorem periods_monomial {q : K} (hq : q ≠ 0) (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) {W : Type*}
    [AddCommGroup W] [Module K W] [Module.Finite K W] (M : Module.End K W) (φ : W →ₗ[K] K) (v₀ : W)
    (m : K) {B : ℕ → K} {N : ℕ} (hB : ∀ n ≥ N, B n = m * φ ((M ^ n) v₀)) {R : K[X]}
    (h : PowerSeries.rescale q (PowerSeries.mk B) = R * PowerSeries.mk B) {k l : ℕ}
    (hk : B k ≠ 0) (hl : B l ≠ 0) : k = l := by
  obtain ⟨p, hp, h0⟩ := LinearMap.exists_monic_and_aeval_eq_zero K M
  refine const_rel_monomial hq hroot h (d := p.natDegree) (a := p.coeff) (N := N)
    ⟨p.natDegree, le_rfl, by rw [hp.coeff_natDegree]; exact one_ne_zero⟩ (fun n hn => ?_) hk hl
  have h1 : m * φ ((M ^ n) (aeval M p v₀)) = 0 := by rw [h0]; simp
  rw [aeval_eq_sum_range, LinearMap.sum_apply, map_sum, map_sum, Finset.mul_sum] at h1
  rw [← h1]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [hB (n + j) (by omega), pow_add, LinearMap.smul_apply, map_smul, map_smul, smul_eq_mul,
    Module.End.mul_apply]
  ring

end QCalculus.PolynomialKernel


