import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Tactic

/-!
# Formal Gaussian integration

The integral of a polynomial against `exp (-xᵀ H x / 2)`, divided by the integral of the weight, is
characterised by two properties: the average of `1` is `1`, and total derivatives have integral `0`
(`IsAverage`). If `H` has an inverse `G`, then `x_j` is contracted with the other variables by `G`
(`IsAverage.wick`), so the average is unique. If `G` is symmetric, it exists: it is
`exp (½ ∑ G_{ij} ∂ᵢ ∂ⱼ)` at `x = 0` (`isAverage_average`). Only the existence uses `ℚ ⊆ K`.

`IsAverage.monomial_mem`: the average of a monomial of degree `2 k` has denominator at most `d^k`,
if `d` is a common denominator of the entries of `G`.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §1.5, equation (1.10).
-/

set_option autoImplicit false

open MvPolynomial Finset

namespace MathlibExt.FormalGaussian

variable {ι K : Type*} [Fintype ι] [CommRing K]

/-- `E` is the formal integration against `exp (-xᵀ H x / 2)`, divided by the integral of the
weight: the average of `1` is `1`, and total derivatives have integral `0`, so
`⟨∂ᵢ p⟩ = ⟨(H x)ᵢ p⟩`. -/
structure IsAverage (H : ι → ι → K) (E : MvPolynomial ι K →ₗ[K] K) : Prop where
  one : E 1 = 1
  byParts : ∀ i p, E (pderiv i p) = ∑ j, H i j * E (X j * p)

/-- `G` is a two-sided inverse of the square array `H`. -/
structure IsInverse [DecidableEq ι] (H G : ι → ι → K) : Prop where
  left : ∀ i j, ∑ k, G i k * H k j = if i = j then 1 else 0
  right : ∀ i j, ∑ k, H i k * G k j = if i = j then 1 else 0

variable [DecidableEq ι] {H G : ι → ι → K} {E E' : MvPolynomial ι K →ₗ[K] K}

/-- **Wick's rule**: `x_j` is contracted with the other variables by `G = H⁻¹`. -/
theorem IsAverage.wick (hE : IsAverage H E) (hG : IsInverse H G) (j : ι) (p : MvPolynomial ι K) :
    E (X j * p) = ∑ i, G j i * E (pderiv i p) := by
  simp_rw [hE.byParts, mul_sum, ← mul_assoc]
  rw [sum_comm]
  simp_rw [← sum_mul, hG.left]
  simp

/-- Wick's rule on a monomial. -/
theorem IsAverage.wick_monomial (hE : IsAverage H E) (hG : IsInverse H G) (j : ι) (s : ι →₀ ℕ) :
    E (monomial (s + Finsupp.single j 1) 1) =
      ∑ i, G j i * (s i * E (monomial (s - Finsupp.single i 1) 1)) := by
  rw [add_comm, ← one_mul (1 : K), ← monomial_mul, ← X, hE.wick hG]
  refine sum_congr rfl fun i _ => ?_
  rw [pderiv_monomial, one_mul,
    show monomial (s - Finsupp.single i 1) ((s i : ℕ) : K) =
      ((s i : ℕ) : K) • monomial (s - Finsupp.single i 1) 1 by
        rw [smul_monomial, smul_eq_mul, mul_one],
    map_smul, smul_eq_mul, mul_one]

omit [Fintype ι] [DecidableEq ι] in
theorem exists_add_single {s : ι →₀ ℕ} (hs : s ≠ 0) :
    ∃ (j : ι) (t : ι →₀ ℕ), s = t + Finsupp.single j 1 := by
  obtain ⟨j, hj⟩ := Finsupp.ne_iff.1 hs
  exact ⟨j, s - Finsupp.single j 1, (tsub_add_cancel_of_le
    (Finsupp.single_le_iff.2 (Nat.one_le_iff_ne_zero.2 hj))).symm⟩

/-- **The average of a monomial.** An odd monomial has average `0`. If the entries of `d H⁻¹` are in
a subring `P`, then each of the contractions of a monomial of degree `2 k` costs one factor `d`. -/
theorem IsAverage.monomial_mem (hE : IsAverage H E) (hG : IsInverse H G) (P : Subring K) {d : K}
    (hd : ∀ i j, d * G i j ∈ P) : ∀ (n : ℕ) (s : ι →₀ ℕ), s.degree = n →
      (n % 2 = 1 → E (monomial s 1) = 0) ∧ d ^ (n / 2) * E (monomial s 1) ∈ P := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro s hs
  rcases eq_or_ne s 0 with rfl | h0
  · have : n = 0 := by simpa using hs.symm
    subst this
    refine ⟨by simp, ?_⟩
    rw [show (monomial (0 : ι →₀ ℕ)) (1 : K) = 1 from rfl, hE.one]
    simp
  obtain ⟨j, t, rfl⟩ := exists_add_single h0
  rw [Finsupp.degree_add, Finsupp.degree_single] at hs
  rw [hE.wick_monomial hG]
  have key : ∀ i, t i ≠ 0 → (t - Finsupp.single i 1).degree = n - 2 ∧ 2 ≤ n := by
    intro i hi
    have h1 : t - Finsupp.single i 1 + Finsupp.single i 1 = t := tsub_add_cancel_of_le
      (Finsupp.single_le_iff.2 (Nat.one_le_iff_ne_zero.2 hi))
    have h2 := congrArg Finsupp.degree h1
    rw [Finsupp.degree_add, Finsupp.degree_single] at h2
    omega
  constructor
  · intro hn
    refine sum_eq_zero fun i _ => ?_
    rcases eq_or_ne (t i) 0 with hi | hi
    · simp [hi]
    obtain ⟨h1, h2⟩ := key i hi
    rw [(ih (n - 2) (by omega) _ h1).1 (by omega), mul_zero, mul_zero]
  · rw [mul_sum]
    refine P.sum_mem fun i _ => ?_
    rcases eq_or_ne (t i) 0 with hi | hi
    · simp [hi]
    obtain ⟨h1, h2⟩ := key i hi
    have h3 := P.mul_mem (P.mul_mem (hd j i) (natCast_mem P (t i))) (ih (n - 2) (by omega) _ h1).2
    convert h3 using 1
    rw [show n / 2 = (n - 2) / 2 + 1 by omega, pow_succ]
    ring

/-- The average is unique. -/
theorem IsAverage.unique (hE : IsAverage H E) (hE' : IsAverage H E') (hG : IsInverse H G) :
    E = E' := by
  have key : ∀ (n : ℕ) (s : ι →₀ ℕ), s.degree = n → E (monomial s 1) = E' (monomial s 1) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
    intro s hs
    rcases eq_or_ne s 0 with rfl | h0
    · exact hE.one.trans hE'.one.symm
    obtain ⟨j, t, rfl⟩ := exists_add_single h0
    rw [Finsupp.degree_add, Finsupp.degree_single] at hs
    rw [hE.wick_monomial hG, hE'.wick_monomial hG]
    refine sum_congr rfl fun i _ => ?_
    have : (t - Finsupp.single i 1).degree < n := by
      have h1 : (t - Finsupp.single i 1).degree ≤ t.degree := by
        obtain ⟨u, hu⟩ := exists_add_of_le (tsub_le_self : t - Finsupp.single i 1 ≤ t)
        have h3 := congrArg Finsupp.degree hu
        rw [Finsupp.degree_add] at h3
        omega
      omega
    rw [ih _ this _ rfl]
  refine MvPolynomial.basisMonomials ι K |>.ext fun s => ?_
  rw [coe_basisMonomials]
  exact key _ s rfl

/-! ### Existence -/

section Existence

variable [Algebra ℚ K]

/-- The partial derivative as an endomorphism. -/
noncomputable def der (i : ι) : Module.End K (MvPolynomial ι K) := (pderiv i).toLinearMap

/-- Multiplication by the variable `x_j`. -/
noncomputable def var (j : ι) : Module.End K (MvPolynomial ι K) := LinearMap.mulLeft K (X j)

/-- The operator `½ ∑ G_{ij} ∂ᵢ ∂ⱼ`. -/
noncomputable def contract (G : ι → ι → K) : Module.End K (MvPolynomial ι K) :=
  ∑ i, ∑ j, (algebraMap ℚ K 2⁻¹ * G i j) • (der i * der j)

/-- The operator `∑ G_{ji} ∂ᵢ`. -/
noncomputable def along (G : ι → ι → K) (j : ι) : Module.End K (MvPolynomial ι K) :=
  ∑ i, G j i • der i

omit [Fintype ι] [Algebra ℚ K] in
theorem der_mul_var (i j : ι) :
    (der i * var j : Module.End K (MvPolynomial ι K)) = var j * der i + if i = j then 1 else 0 := by
  refine LinearMap.ext fun p => ?_
  simp only [der, var, Module.End.mul_apply, LinearMap.add_apply, LinearMap.mulLeft_apply,
    Derivation.coeFn_coe, pderiv_mul, pderiv_X, Pi.single_apply, eq_comm (a := j)]
  split_ifs <;> simp [add_comm]

omit [Fintype ι] [Algebra ℚ K] in
theorem der_comm (i j : ι) : Commute (der i : Module.End K (MvPolynomial ι K)) (der j) := by
  have : ⁅(pderiv i : Derivation K (MvPolynomial ι K) (MvPolynomial ι K)),
      (pderiv j : Derivation K (MvPolynomial ι K) (MvPolynomial ι K))⁆ = 0 := by
    refine derivation_ext fun k => ?_
    rw [Derivation.commutator_apply, pderiv_X, pderiv_X]
    simp only [Pi.single_apply]
    split_ifs <;> simp
  refine LinearMap.ext fun p => ?_
  have h := DFunLike.congr_fun this p
  rw [Derivation.commutator_apply, Derivation.zero_apply, sub_eq_zero] at h
  exact h

theorem contract_comm_along (j : ι) : Commute (contract G) (along G j) := by
  refine Commute.sum_left _ _ _ fun a _ => Commute.sum_left _ _ _ fun b _ =>
    Commute.sum_right _ _ _ fun c _ => ?_
  exact (((der_comm a c).mul_left (der_comm b c)).smul_left _).smul_right _

theorem contract_mul_var (hs : ∀ i j, G i j = G j i) (j : ι) :
    contract G * var j = var j * contract G + along G j := by
  have h1 : ∀ a b, (der a * der b * var j : Module.End K (MvPolynomial ι K)) =
      var j * (der a * der b) + ((if b = j then der a else 0) + if a = j then der b else 0) := by
    intro a b
    rw [mul_assoc, der_mul_var, mul_add, ← mul_assoc, der_mul_var, add_mul, mul_assoc]
    split_ifs <;> simp [add_comm, add_assoc]
  simp only [contract, along, sum_mul, mul_sum, smul_mul_assoc, h1, smul_add, sum_add_distrib,
    mul_smul_comm, smul_ite, smul_zero]
  congr 1
  rw [sum_comm (f := fun x y => if x = j then _ else _)]
  simp only [sum_ite_eq', mem_univ, if_true]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [← add_smul, hs i j, ← add_mul, ← map_add]
  norm_num

theorem contract_pow_mul_var (hs : ∀ i j, G i j = G j i) (j : ι) (m : ℕ) :
    contract G ^ (m + 1) * var j =
      var j * contract G ^ (m + 1) + (m + 1 : ℕ) • (contract G ^ m * along G j) := by
  induction m with
  | zero => simp [contract_mul_var hs]
  | succ m ih =>
    rw [pow_succ', mul_assoc, ih, mul_add, ← mul_assoc, contract_mul_var hs, add_mul,
      mul_smul_comm, ← mul_assoc, ← pow_succ', mul_assoc (var j), ← pow_succ',
      ← ((contract_comm_along j).pow_left (m + 1)).eq, add_assoc, ← succ_nsmul']

theorem exists_contract_pow (hs : ∀ i j, G i j = G j i) (p : MvPolynomial ι K) :
    ∃ M, ∀ m, M ≤ m → (contract G ^ m) p = 0 := by
  induction p using MvPolynomial.induction_on with
  | C a =>
    refine ⟨1, fun m hm => ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hm
    rw [pow_succ, Module.End.mul_apply]
    simp [contract, der, LinearMap.sum_apply]
  | add p q hp hq =>
    obtain ⟨M, hM⟩ := hp
    obtain ⟨N, hN⟩ := hq
    exact ⟨max M N, fun m hm => by
      rw [map_add, hM m (le_of_max_le_left hm), hN m (le_of_max_le_right hm), add_zero]⟩
  | mul_X p j hp =>
    obtain ⟨M, hM⟩ := hp
    refine ⟨M + 1, fun m hm => ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.one_le_of_lt hm)
    have h := LinearMap.congr_fun (contract_pow_mul_var hs j m) p
    rw [((contract_comm_along j).pow_left m).eq] at h
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply] at h
    rw [hM m (by omega), hM (m + 1) (by omega)] at h
    simpa [var, mul_comm] using h

/-- The terms `(½ ∑ G ∂∂)^m p / m!` at `x = 0`. -/
noncomputable def term (G : ι → ι → K) (p : MvPolynomial ι K) (m : ℕ) : K :=
  PowerSeries.coeff m (PowerSeries.exp K) * constantCoeff ((contract G ^ m) p)

theorem term_finite (hs : ∀ i j, G i j = G j i) (p : MvPolynomial ι K) :
    (Function.support (term G p)).Finite := by
  obtain ⟨M, hM⟩ := exists_contract_pow hs p
  refine (Set.finite_lt_nat M).subset fun m hm => ?_
  by_contra hn
  exact hm (by rw [term, hM m (not_lt.1 hn), map_zero, mul_zero])

/-- **The average** `exp (½ ∑ G ∂∂) p` at `x = 0`. -/
noncomputable def average (hs : ∀ i j, G i j = G j i) : MvPolynomial ι K →ₗ[K] K where
  toFun p := ∑ᶠ m, term G p m
  map_add' p q := by
    rw [← finsum_add_distrib (term_finite hs p) (term_finite hs q)]
    exact finsum_congr fun m => by simp only [term, map_add, mul_add]
  map_smul' c p := by
    rw [RingHom.id_apply, smul_finsum' c (term_finite hs p)]
    refine finsum_congr fun m => ?_
    simp only [term, map_smul, constantCoeff_smul, smul_eq_mul]
    ring

omit [Fintype ι] [DecidableEq ι] in
theorem coeff_exp_succ (m : ℕ) : PowerSeries.coeff (m + 1) (PowerSeries.exp K) * ((m + 1 : ℕ) : K) =
    PowerSeries.coeff m (PowerSeries.exp K) := by
  rw [PowerSeries.coeff_exp, PowerSeries.coeff_exp, ← map_natCast (algebraMap ℚ K), ← map_mul]
  congr 1
  rw [Nat.factorial_succ, Nat.cast_mul, one_div, mul_inv_rev, mul_assoc,
    inv_mul_cancel₀ (Nat.cast_ne_zero.2 m.succ_ne_zero), mul_one, one_div]

theorem average_var_mul (hs : ∀ i j, G i j = G j i) (j : ι) (p : MvPolynomial ι K) :
    average hs (X j * p) = average hs (along G j p) := by
  show ∑ᶠ m, term G _ m = ∑ᶠ m, term G _ m
  obtain ⟨M, hM⟩ := exists_contract_pow hs (X j * p)
  obtain ⟨N, hN⟩ := exists_contract_pow hs (along G j p)
  have h : ∀ (q : MvPolynomial ι K) (L : ℕ), (∀ m, L ≤ m → (contract G ^ m) q = 0) →
      ∑ᶠ m, term G q m = ∑ m ∈ range L, term G q m := fun q L hL =>
    finsum_eq_sum_of_support_subset _ fun m hm => by
      rw [coe_range, Set.mem_Iio]
      by_contra hn
      exact hm (by rw [term, hL m (not_lt.1 hn), map_zero, mul_zero])
  rw [h _ (M + N + 1) fun m hm => hM m (by omega), h _ (M + N) fun m hm => hN m (by omega),
    sum_range_succ']
  have h0 : term G (X j * p) 0 = 0 := by simp [term]
  rw [h0, add_zero]
  refine sum_congr rfl fun m _ => ?_
  have h1 := LinearMap.congr_fun (contract_pow_mul_var hs j m) p
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply] at h1
  have h2 : var j p = X j * p := rfl
  rw [h2] at h1
  have h3 : constantCoeff (var j ((contract G ^ (m + 1)) p)) = 0 := by simp [var]
  rw [term, term, h1, map_add, h3, zero_add, map_nsmul, nsmul_eq_mul, ← mul_assoc]
  congr 1
  exact coeff_exp_succ m

/-- **The average exists** when `H` has a symmetric inverse `G`. -/
theorem isAverage_average (hs : ∀ i j, G i j = G j i) (hG : IsInverse H G) :
    IsAverage H (average hs) where
  one := by
    show ∑ᶠ m, term G _ m = 1
    rw [finsum_eq_single _ 0]
    · simp [term]
    · intro m hm
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm
      rw [term, Nat.succ_eq_add_one, pow_succ, Module.End.mul_apply]
      simp [contract, der, LinearMap.sum_apply]
  byParts i p := by
    simp_rw [average_var_mul hs, along, LinearMap.sum_apply, LinearMap.smul_apply, map_sum,
      map_smul, smul_eq_mul, mul_sum, ← mul_assoc]
    rw [sum_comm]
    simp_rw [← sum_mul, hG.right]
    simp [der]

end Existence

end MathlibExt.FormalGaussian
