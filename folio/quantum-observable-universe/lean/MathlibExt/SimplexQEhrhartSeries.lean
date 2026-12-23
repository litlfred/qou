/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QEhrhartRootsOfUnity

/-!
# The `q`-Ehrhart series of a lattice simplex

Let `s₁, …, s_n` be affinely independent lattice points and `ℓ` an integral linear form. Every point
of a dilate of the simplex is a unique combination of the `sᵢ`. Let `W_S(t)` be the sum of `q^ℓ(x)`
over the lattice points `x = Σ aᵢ sᵢ` with `aᵢ ≥ 0`, `Σ aᵢ = t`, and `aᵢ < 1` for `i ∈ S`. For
`j ∉ S` the points with `a_j ≥ 1` are the translates by `s_j`, so
`W_{S ∪ {j}}(t + 1) = W_S(t + 1) - q^ℓ(s_j) W_S(t)`.

* `series_mul_prod`: `F(t) ∏ᵢ (1 - q^ℓ(sᵢ) t) = Σ_{k < n} W(k) t^k`, where `W` counts the lattice
  points of the half-open box, over any commutative ring.
* `numerator_ne_zero`: over `ℚ(q)` the numerator does not vanish at any power of `q`.
* `simplex_poles` (Chapoton, arXiv 1301.1844, Proposition 1.3): every denominator of the series
  vanishes at `t = q^(-ℓ(sᵢ))` for each `i`. So if the `ℓ(sᵢ)` are distinct, the reduced
  denominator is exactly the product of the factors `1 - q^ℓ(sᵢ) t`.
-/

set_option autoImplicit false

namespace MathlibExt.SimplexQEhrhartSeries

open Finset Polynomial LexMinimalCone LatticePolytopeVertexFormula PPartitionLinearExtension
  QEhrhartPolynomial LatticePolytopeQReciprocity QEhrhartSeries QEhrhartRootsOfUnity
open OrderPolytopeQEhrhart (ratQ)
open OrderPolytopeNewtonPolygon (qv)

variable {n d : ℕ} {R : Type*} [CommRing R]

/-- The lattice points `Σ aᵢ sᵢ` with `aᵢ ≥ 0` and `Σ aᵢ = t`, and with `aᵢ < 1` for `i ∈ S`. -/
def partPts (s : Fin n → Fin d → ℤ) (S : Finset (Fin n)) (t : ℕ) : Set (Fin d → ℤ) :=
  {x | ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ (∀ k ∈ S, a k < 1) ∧ ∑ k, a k = t ∧
    comb (ratPts s) a = rat x}

/-- The sum of `q^ℓ(x)` over `partPts`. -/
noncomputable def partWeight (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ)
    (S : Finset (Fin n)) (t : ℕ) : R := ∑ᶠ x ∈ partPts s S t, ((q ^ ℓ x : Rˣ) : R)

theorem partPts_empty (hn : 0 < n) (s : Fin n → Fin d → ℤ) (t : ℕ) :
    partPts s ∅ t = latticePts s t := by
  ext x
  refine Iff.trans ?_ (inCone_ptAt_iff.symm.trans
    (mem_dilatePts_iff (T := t) hn (Nat.cast_nonneg t)).symm)
  simp [partPts]

theorem partPts_subset (hn : 0 < n) (s : Fin n → Fin d → ℤ) (S : Finset (Fin n)) (t : ℕ) :
    partPts s S t ⊆ latticePts s t := by
  rw [← partPts_empty hn]
  rintro x ⟨a, h0, -, h1, h2⟩
  exact ⟨a, h0, by simp, h1, h2⟩

theorem finite_partPts (hn : 0 < n) (s : Fin n → Fin d → ℤ) (S : Finset (Fin n)) (t : ℕ) :
    (partPts s S t).Finite := (finite_latticePts hn s t).subset (partPts_subset hn s S t)

/-- The coordinates of a point are unique. -/
theorem coord_unique {s : Fin n → Fin d → ℤ} (hs : AffineIndependent ℚ (ratPts s))
    {a b : Fin n → ℚ} (h1 : ∑ k, a k = ∑ k, b k)
    (h2 : comb (ratPts s) a = comb (ratPts s) b) : a = b := by
  have h := affineIndependent_iff.1 hs univ (fun k => a k - b k)
    (by rw [sum_sub_distrib, h1, sub_self]) (by
      simp only [sub_smul, sum_sub_distrib]; exact sub_eq_zero.2 h2)
  exact funext fun k => sub_eq_zero.1 (h k (mem_univ k))

theorem comb_sub_single (s : Fin n → Fin d → ℤ) (a : Fin n → ℚ) (j : Fin n) (c : ℚ) :
    comb (ratPts s) (fun k => a k + if k = j then c else 0) =
      comb (ratPts s) a + c • ratPts s j := by
  simp only [comb, add_smul, sum_add_distrib, ite_smul, zero_smul, sum_ite_eq', mem_univ, if_true]

theorem partPts_succ {s : Fin n → Fin d → ℤ} (hs : AffineIndependent ℚ (ratPts s))
    {S : Finset (Fin n)} {j : Fin n} (hj : j ∉ S) (t : ℕ) :
    partPts s S (t + 1) = partPts s (insert j S) (t + 1) ∪ (fun x => x + s j) '' partPts s S t ∧
      Disjoint (partPts s (insert j S) (t + 1)) ((fun x => x + s j) '' partPts s S t) := by
  constructor
  · ext x
    constructor
    · rintro ⟨a, h0, hS, h1, h2⟩
      by_cases haj : a j < 1
      · exact .inl ⟨a, h0, fun k hk => (mem_insert.1 hk).elim (fun h => h ▸ haj) (hS k), h1, h2⟩
      · refine .inr ⟨x - s j, ⟨fun k => a k + if k = j then -1 else 0, fun k => ?_, fun k hk => ?_,
          ?_, ?_⟩, sub_add_cancel _ _⟩
        · show 0 ≤ a k + if k = j then -1 else 0
          split_ifs with h
          · rw [h]; linarith [not_lt.1 haj]
          · rw [add_zero]; exact h0 k
        · show (a k + if k = j then -1 else 0) < 1
          rw [if_neg (ne_of_mem_of_not_mem hk hj), add_zero]; exact hS k hk
        · rw [sum_add_distrib, h1, sum_ite_eq', if_pos (mem_univ j)]; push_cast; ring
        · rw [comb_sub_single, h2, map_sub, neg_one_smul, ← sub_eq_add_neg]; rfl
    · rintro (⟨a, h0, hS, h1, h2⟩ | ⟨y, ⟨a, h0, hS, h1, h2⟩, rfl⟩)
      · exact ⟨a, h0, fun k hk => hS k (mem_insert_of_mem hk), h1, h2⟩
      · refine ⟨fun k => a k + if k = j then 1 else 0, fun k => ?_, fun k hk => ?_, ?_, ?_⟩
        · show 0 ≤ a k + if k = j then 1 else 0
          have := h0 k; split_ifs <;> linarith
        · show (a k + if k = j then 1 else 0) < 1
          rw [if_neg (ne_of_mem_of_not_mem hk hj), add_zero]; exact hS k hk
        · rw [sum_add_distrib, h1, sum_ite_eq', if_pos (mem_univ j)]; push_cast; ring
        · rw [comb_sub_single, h2, map_add, one_smul]; rfl
  · refine Set.disjoint_left.2 ?_
    rintro _ ⟨b, -, hS, h3, h4⟩ ⟨y, ⟨a, h0, -, h1, h2⟩, rfl⟩
    have h5 := coord_unique hs (a := b) (b := fun k => a k + if k = j then 1 else 0)
      (by rw [h3, sum_add_distrib, h1, sum_ite_eq', if_pos (mem_univ j)]; push_cast; ring)
      (by rw [comb_sub_single, h2, h4, map_add, one_smul]; rfl)
    have h6 := hS j (mem_insert_self j S)
    rw [h5] at h6
    simp only [if_true] at h6
    linarith [h0 j]

theorem partPts_zero {s : Fin n → Fin d → ℤ} (S : Finset (Fin n)) :
    partPts s S 0 = {0} := by
  ext x
  constructor
  · rintro ⟨a, h0, -, h1, h2⟩
    have ha : a = 0 := funext fun k =>
      (sum_eq_zero_iff_of_nonneg fun k _ => h0 k).1 (by simpa using h1) k (mem_univ k)
    refine rat_injective ?_
    rw [← h2, ha, map_zero]; simp [comb]
  · rintro rfl
    exact ⟨0, fun _ => le_rfl, fun _ _ => one_pos, by simp, by simp [comb]⟩

theorem partPts_univ (hn : 0 < n) (s : Fin n → Fin d → ℤ) {t : ℕ} (ht : n ≤ t) :
    partPts s univ t = ∅ := by
  refine Set.eq_empty_of_forall_notMem ?_
  rintro x ⟨a, -, hS, h1, -⟩
  have h2 : ∑ k, a k < ∑ _k : Fin n, (1 : ℚ) :=
    sum_lt_sum_of_nonempty ⟨⟨0, hn⟩, mem_univ _⟩ hS
  rw [h1] at h2
  have h3 : (t : ℚ) < n := by simpa using h2
  exact absurd ht (not_le.2 (by exact_mod_cast h3))

theorem partWeight_succ (hn : 0 < n) {s : Fin n → Fin d → ℤ}
    (hs : AffineIndependent ℚ (ratPts s)) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) {S : Finset (Fin n)}
    {j : Fin n} (hj : j ∉ S) (t : ℕ) : partWeight s ℓ q S (t + 1) =
      partWeight s ℓ q (insert j S) (t + 1) +
        ((q ^ ℓ (s j) : Rˣ) : R) * partWeight s ℓ q S t := by
  obtain ⟨h1, h2⟩ := partPts_succ hs hj t
  rw [partWeight, h1, finsum_mem_union h2 (finite_partPts hn s _ _)
    ((finite_partPts hn s _ _).image _), finsum_mem_image (add_left_injective _).injOn, partWeight,
    partWeight, mul_finsum_mem' _ _ (finite_partPts hn s _ _)]
  refine congrArg _ (finsum_mem_congr rfl fun x _ => ?_)
  rw [map_add, zpow_add, Units.val_mul, mul_comm]

/-- The product of the factors for the vertices in `S`. -/
noncomputable def factors (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ)
    (S : Finset (Fin n)) : R[X] := ∏ i ∈ S, (1 - C ((q ^ ℓ (s i) : Rˣ) : R) * X)

theorem series_mul_factors (hn : 0 < n) {s : Fin n → Fin d → ℤ}
    (hs : AffineIndependent ℚ (ratPts s)) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (S : Finset (Fin n)) :
    ehr s ℓ q * (factors s ℓ q S : PowerSeries R) = PowerSeries.mk (partWeight s ℓ q S) := by
  induction S using Finset.induction_on with
  | empty =>
    rw [factors, prod_empty, Polynomial.coe_one, mul_one, ehr]
    exact congrArg _ (funext fun t => by rw [partWeight, partPts_empty hn]; rfl)
  | insert j S hj ih =>
    rw [factors, prod_insert hj, Polynomial.coe_mul, mul_left_comm]
    show _ * (_ * (factors s ℓ q S : PowerSeries R)) = _
    rw [ih, Polynomial.coe_sub, Polynomial.coe_mul, Polynomial.coe_C, Polynomial.coe_X,
      Polynomial.coe_one, sub_mul, one_mul, mul_assoc]
    ext t
    rw [map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_mk, PowerSeries.coeff_mk]
    cases t with
    | zero =>
      rw [PowerSeries.coeff_zero_X_mul, mul_zero, sub_zero, partWeight, partWeight, partPts_zero,
        partPts_zero]
    | succ t =>
      rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_mk, partWeight_succ hn hs ℓ q hj]; ring

/-- The numerator: the weighted lattice points of the half-open box, by height. -/
noncomputable def boxPoly (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) : R[X] :=
  ∑ t ∈ range n, C (partWeight s ℓ q univ t) * X ^ t

/-- **The series of a simplex**, over any commutative ring and for any form. -/
theorem series_mul_prod (hn : 0 < n) {s : Fin n → Fin d → ℤ}
    (hs : AffineIndependent ℚ (ratPts s)) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) :
    ehr s ℓ q * ((∏ i, (1 - C ((q ^ ℓ (s i) : Rˣ) : R) * X) : R[X]) : PowerSeries R) =
      (boxPoly s ℓ q : PowerSeries R) := by
  refine (series_mul_factors hn hs ℓ q univ).trans ?_
  ext t
  rw [PowerSeries.coeff_mk, Polynomial.coeff_coe, boxPoly, finset_sum_coeff]
  simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
  rw [sum_ite_eq]
  split_ifs with ht
  · rfl
  · rw [partWeight, partPts_univ hn s (by rw [mem_range] at ht; omega), finsum_mem_empty]

/-- The numerator does not vanish at a power of `q`: put `q = 1` in a Laurent polynomial. -/
theorem numerator_ne_zero (hn : 0 < n) (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (k : ℤ) :
    (boxPoly s ℓ ratQ).eval ((ratQ ^ k : (RatFunc ℚ)ˣ) : RatFunc ℚ) ≠ 0 := by
  let w : LaurentPolynomial ℤ := (boxPoly s ℓ qv).eval ((qv ^ k : (LaurentPolynomial ℤ)ˣ) : _)
  have hmap : ∀ {A : Type} [CommRing A] (q : Aˣ),
      lev q w = (boxPoly s ℓ q).eval ((q ^ k : Aˣ) : A) := fun {A} _ q => by
    simp only [w, boxPoly, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X, map_sum, map_mul,
      map_pow]
    refine sum_congr rfl fun t _ => ?_
    have h1 : lev q ((qv ^ k : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = (q ^ k : Aˣ) := by
      conv_rhs => rw [← map_lev q, ← map_zpow]
      rfl
    rw [h1, partWeight, map_finsum_zpow _ (finite_partPts hn s _ _), map_lev]; rfl
  rw [← hmap]
  refine fun h => ?_
  have hw : w = 0 := ratQ_injective (h.trans (map_zero _).symm)
  have h1 := hmap (1 : ℤˣ)
  rw [hw, map_zero] at h1
  simp only [boxPoly, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X, one_zpow, Units.val_one,
    one_pow, mul_one] at h1
  have h2 : ∀ t, 0 ≤ partWeight s ℓ (1 : ℤˣ) univ t := fun t => by
    rw [partWeight, finsum_mem_eq_finite_toFinset_sum _ (finite_partPts hn s _ _)]
    exact sum_nonneg fun x _ => by simp
  have h3 := (sum_eq_zero_iff_of_nonneg fun t _ => h2 t).1 h1.symm 0 (mem_range.2 hn)
  rw [partWeight, partPts_zero, finsum_mem_singleton] at h3
  simp at h3

/-- **Chapoton, Proposition 1.3.** Let `s` be affinely independent and let `D(t)` be a denominator
of the `q`-Ehrhart series of the simplex over `ℚ(q)`. Then `D` vanishes at `q^(-ℓ(sᵢ))` for each
`i`. -/
theorem simplex_poles {s : Fin n → Fin d → ℤ} (hs : AffineIndependent ℚ (ratPts s))
    (ℓ : (Fin d → ℤ) →+ ℤ) {D N : (RatFunc ℚ)[X]}
    (h : ehr s ℓ ratQ * (D : PowerSeries (RatFunc ℚ)) = (N : PowerSeries (RatFunc ℚ))) (i : Fin n) :
    D.eval ((ratQ ^ (-ℓ (s i)) : (RatFunc ℚ)ˣ) : RatFunc ℚ) = 0 := by
  have h1 : boxPoly s ℓ ratQ * D = N * factors s ℓ ratQ univ := by
    refine Polynomial.coe_injective _ ?_
    rw [Polynomial.coe_mul, Polynomial.coe_mul, ← h, ← series_mul_prod i.pos hs]
    simp only [factors]; ring
  have h2 := congrArg (Polynomial.eval ((ratQ ^ (-ℓ (s i)) : (RatFunc ℚ)ˣ) : RatFunc ℚ)) h1
  rw [eval_mul, eval_mul, factors, eval_prod, prod_eq_zero (mem_univ i), mul_zero] at h2
  · exact (mul_eq_zero.1 h2).resolve_left (numerator_ne_zero i.pos s ℓ _)
  · rw [eval_sub, eval_one, eval_mul, eval_C, eval_X, ← Units.val_mul, ← zpow_add, add_neg_cancel,
      zpow_zero, Units.val_one, sub_self]

/-- If the values `ℓ(sᵢ)` are distinct, the product of the factors `1 - q^ℓ(sᵢ) t` divides every
denominator. By `series_mul_prod` it is a denominator itself. -/
theorem prod_dvd {s : Fin n → Fin d → ℤ} (hs : AffineIndependent ℚ (ratPts s))
    {ℓ : (Fin d → ℤ) →+ ℤ} (hinj : Function.Injective fun i => ℓ (s i)) {D N : (RatFunc ℚ)[X]}
    (h : ehr s ℓ ratQ * (D : PowerSeries (RatFunc ℚ)) = (N : PowerSeries (RatFunc ℚ))) :
    (∏ i, (1 - C ((ratQ ^ ℓ (s i) : (RatFunc ℚ)ˣ) : RatFunc ℚ) * X) : (RatFunc ℚ)[X]) ∣ D := by
  let u : Fin n → RatFunc ℚ := fun i => ((ratQ ^ (-ℓ (s i)) : (RatFunc ℚ)ˣ) : RatFunc ℚ)
  have hu : Function.Injective u := fun i j hij => by
    by_contra hne
    have h1 : ratQ ^ (-ℓ (s i)) = ratQ ^ (-ℓ (s j)) := Units.ext hij
    refine ratQ_zpow_ne_one (-ℓ (s i) - -ℓ (s j))
      (fun h0 => hne (hinj (show ℓ (s i) = ℓ (s j) by omega))) ?_
    rw [zpow_sub, h1, mul_inv_cancel]
  have h1 : (∏ i, (X - C (u i)) : (RatFunc ℚ)[X]) ∣ D :=
    Finset.prod_dvd_of_coprime (fun i _ j _ hij => pairwise_coprime_X_sub_C hu hij)
      fun i _ => dvd_iff_isRoot.2 (simplex_poles hs ℓ h i)
  refine dvd_trans (prod_dvd_prod_of_dvd _ (fun i => X - C (u i)) fun i _ => ?_) h1
  refine ⟨C (-u i), ?_⟩
  have h2 : ((ratQ ^ ℓ (s i) : (RatFunc ℚ)ˣ) : RatFunc ℚ) * u i = 1 := by
    rw [← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
  have h3 : (C ((ratQ ^ ℓ (s i) : (RatFunc ℚ)ˣ) : RatFunc ℚ) * C (u i) : (RatFunc ℚ)[X]) = 1 := by
    rw [← C_mul, h2, C_1]
  rw [C_neg]
  linear_combination (-X) * h3

end MathlibExt.SimplexQEhrhartSeries
