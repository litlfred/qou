/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QEhrhartQuasiPolynomial
import MathlibExt.QPolynomialSeries

/-!
# The `q`-Ehrhart series of a lattice polytope

Let `P` be a lattice polytope with vertices `sᵢ`, and let `ℓ` be an integral linear form that is
non-negative at the vertices and takes different values at the ends of every edge. The `q`-Ehrhart
series is `F(t) = Σ_{n ≥ 0} W(n) tⁿ`, where `W(n) = Σ q^ℓ(x)` over the lattice points of `n P`. The
statements are those of Chapoton, arXiv 1301.1844.

* `exists_numerator` (Proposition 1.1): `F ∏ⱼ (1 - qʲ t)` is a polynomial in `t` and `q` with
  integer coefficients, where `j` runs once over each value of `ℓ` at a vertex, and its degree in
  `t` is smaller than the number of factors.
* `extreme_poles` (Proposition 1.4): the factors for the least and the largest value of `ℓ` divide
  every denominator of `F`.
* `weight_reversal`, `series_reversal` (Proposition 3.2): the polytope `sᵢ - P`.
* `weight_pyramid`, `series_pyramid` (Proposition 3.4): the pyramid over `P`.
-/

set_option autoImplicit false

namespace MathlibExt.QEhrhartSeries

open Finset Polynomial LexMinimalCone GenericConeDecomposition LatticeFunctionTorsion
  BrionVertexCones LatticeConeCount PolytopeEdges LatticePolytopeVertexFormula
  PPartitionLinearExtension QEhrhartPolynomial LatticePolytopeQReciprocity
  QEhrhartQuasiPolynomial QPolynomialSeries
open OrderPolytopeQEhrhart (ratQ)

variable {n d : ℕ} {R : Type*} [CommRing R]

/-- The `q`-Ehrhart series. -/
noncomputable def ehr (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) : PowerSeries R :=
  PowerSeries.mk fun t => weight s ℓ q t

/-- The values of `ℓ` at the vertices, each once. -/
def values (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) : Finset ℕ :=
  univ.image fun i => (ℓ (s i)).toNat

/-- The sum of the contributions of the vertices with the value `j`. -/
def levelSum (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (ρ : Fin n → R) (j : ℕ) : R :=
  ∑ i with (ℓ (s i)).toNat = j, ρ i

theorem vertexPoly_eq (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (ρ : Fin n → R) :
    vertexPoly s ℓ q ρ = expPoly q (values s ℓ) (levelSum s ℓ ρ) := by
  rw [vertexPoly, expPoly, ← sum_fiberwise_of_maps_to (g := fun i => (ℓ (s i)).toNat)
    (t := values s ℓ) fun i _ => mem_image_of_mem _ (mem_univ i)]
  refine sum_congr rfl fun j _ => ?_
  rw [levelSum, map_sum, sum_mul]
  exact sum_congr rfl fun i hi => by rw [(mem_filter.1 hi).2]

theorem weight_eq_expSum [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hpos : ∀ i, 0 ≤ ℓ (s i)) {q : Rˣ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) (ρ i)) (t : ℕ) :
    weight s ℓ q t = expSum q (values s ℓ) (levelSum s ℓ ρ) t := by
  rw [← eval_expPoly, ← vertexPoly_eq, eval_vertexPoly, beckKunze hn hs hpos hρ]

/-! ### Rationality -/

theorem nonneg_of_mem (hn : 0 < n) {s : Fin n → Fin d → ℤ} {ℓ : (Fin d → ℤ) →+ ℤ}
    (hpos : ∀ i, 0 ≤ ℓ (s i)) {T : ℚ} (hT : 0 ≤ T) {x : Fin d → ℤ} (hx : x ∈ dilatePts s T) :
    0 ≤ ℓ x := by
  obtain ⟨a, h0, -, h2⟩ := inCone_ptAt_iff.1 ((mem_dilatePts_iff hn hT).1 hx)
  have h3 : ((ℓ x : ℤ) : ℚ) = ∑ k, a k * (ℓ (s k) : ℚ) := by
    rw [← ratForm_rat, ← h2]; exact ratForm_comb_rat ℓ s a
  have h4 : (0 : ℚ) ≤ ℓ x := by
    rw [h3]; exact sum_nonneg fun k _ => mul_nonneg (h0 k) (by exact_mod_cast hpos k)
  exact_mod_cast h4

/-- The weighted counts are polynomials in `q` with integer coefficients. -/
theorem weight_integral (hn : 0 < n) {s : Fin n → Fin d → ℤ} {ℓ : (Fin d → ℤ) →+ ℤ}
    (hpos : ∀ i, 0 ≤ ℓ (s i)) (q : Rˣ) (t : ℕ) : weight s ℓ q t ∈ (ev (q : R)).range := by
  rw [weight, finsum_mem_eq_finite_toFinset_sum _ (finite_latticePts hn s t)]
  refine sum_mem fun x hx => ?_
  have hx := (Set.Finite.mem_toFinset _).1 hx
  obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le
    (nonneg_of_mem hn hpos (Nat.cast_nonneg t) (show x ∈ dilatePts s t from hx))
  exact ⟨X ^ j, by rw [map_pow, ev_X, hj, zpow_natCast, Units.val_pow_eq_pow_val]⟩

/-- **Chapoton, Proposition 1.1.** The `q`-Ehrhart series, multiplied by the factors `1 - qʲ t`, one
for each value `j` of `ℓ` at a vertex, is a polynomial `N(t, q)` with integer coefficients, of
smaller degree in `t`. -/
theorem exists_numerator (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) :
    ∃ N : ℤ[X][X], N.natDegree < (values s ℓ).card ∧
      ehr s ℓ ratQ * ((∏ j ∈ values s ℓ, (1 - C ((ratQ : RatFunc ℚ) ^ j) * X) : (RatFunc ℚ)[X]) :
        PowerSeries (RatFunc ℚ)) = (N.map (ev (ratQ : RatFunc ℚ)) : PowerSeries (RatFunc ℚ)) := by
  choose ρ hρ using exists_value hs hℓ
  have hJ : (values s ℓ).Nonempty := ⟨_, mem_image_of_mem _ (mem_univ (⟨0, hn⟩ : Fin n))⟩
  have h1 : ehr s ℓ ratQ * (den ratQ (values s ℓ) : PowerSeries (RatFunc ℚ)) =
      (num ratQ (values s ℓ) (levelSum s ℓ ρ) : PowerSeries (RatFunc ℚ)) := by
    rw [← series_mul_den, ehr]
    congr 2
    exact funext fun t => weight_eq_expSum hn hs hpos hρ t
  have h2 : den ratQ (values s ℓ) =
      (∏ j ∈ values s ℓ, (1 - C (X ^ j) * X) : ℤ[X][X]).map (ev (ratQ : RatFunc ℚ)) := by
    rw [den, Polynomial.map_prod]
    exact prod_congr rfl fun j _ => by simp
  have h3 : num ratQ (values s ℓ) (levelSum s ℓ ρ) ∈ lifts (ev (ratQ : RatFunc ℚ)) := by
    rw [lifts_iff_coeff_lifts]
    intro k
    rw [← Polynomial.coeff_coe, ← h1, PowerSeries.coeff_mul]
    refine sum_mem (S := (ev (ratQ : RatFunc ℚ)).range) fun p _ => mul_mem ?_ ?_
    · rw [ehr, PowerSeries.coeff_mk]; exact weight_integral hn hpos _ _
    · rw [Polynomial.coeff_coe, h2, coeff_map]; exact ⟨_, rfl⟩
  obtain ⟨N, hN, hdeg⟩ := exists_degree_eq_of_mem_lifts h3
  exact ⟨N, by rw [natDegree_eq_of_degree_eq hdeg]; exact natDegree_num_lt _ hJ _,
    by rw [hN]; exact h1⟩

/-! ### The extreme values -/

/-- At a vertex all of whose edges ascend, the contribution is not zero. -/
theorem value_ne_zero_of_bot {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    {i : Fin n} (hbot : ∀ k ∈ nbrs s i, ℓ (s i) < ℓ (s k)) {ρ : RatFunc ℚ}
    (hρ : HasValue (wt ratQ ℓ) (ind (· ∈ vertexCone s i)) ρ) : ρ ≠ 0 := by
  rw [← wt_inv_neg] at hρ
  obtain ⟨P, hP, hP0⟩ := exists_poly_mul hs i hρ
  intro h0
  rw [h0, zero_mul] at hP
  exact ev_ratQ_inv_ne_zero (hP0 fun k hk => neg_lt_neg (hbot k hk)) hP.symm

theorem value_ne_zero_of_top {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    {i : Fin n} (htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) {ρ : RatFunc ℚ}
    (hρ : HasValue (wt ratQ ℓ) (ind (· ∈ vertexCone s i)) ρ) : ρ ≠ 0 := by
  obtain ⟨P, hP, hP0⟩ := exists_poly_mul hs i hρ
  intro h0
  rw [h0, zero_mul] at hP
  exact ev_ratQ_ne_zero (hP0 htop) hP.symm

/-- **Chapoton, Proposition 1.4.** If `ℓ` is least or largest at the vertex `sᵢ`, then every
denominator `D(t)` of the `q`-Ehrhart series vanishes at `t = q^(-ℓ(sᵢ))`, so the factor
`1 - q^ℓ(sᵢ) t` divides `D`. -/
theorem extreme_poles {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {i : Fin n}
    (hi : (∀ k, ℓ (s k) ≤ ℓ (s i)) ∨ ∀ k, ℓ (s i) ≤ ℓ (s k)) {D N : (RatFunc ℚ)[X]}
    (h : ehr s ℓ ratQ * (D : PowerSeries (RatFunc ℚ)) = (N : PowerSeries (RatFunc ℚ))) :
    D.eval ((ratQ ^ (-ℓ (s i)) : (RatFunc ℚ)ˣ) : RatFunc ℚ) = 0 := by
  choose ρ hρ using exists_value hs hℓ
  have hgen : ∀ k ∈ nbrs s i, ℓ (s i) ≠ ℓ (s k) := fun k hk => hℓ i k (mem_nbrs.1 hk)
  have huniq : ∀ k, k ≠ i → ℓ (s k) ≠ ℓ (s i) := by
    intro k hk
    rcases hi with hi | hi
    · exact (lt_of_ne_top hs (fun k hk => lt_of_le_of_ne (hi k) (hgen k hk).symm) hi hk).ne
    · have h1 := lt_of_ne_top hs (ℓ := -ℓ) (i := i)
        (fun k hk => neg_lt_neg (lt_of_le_of_ne (hi k) (hgen k hk))) (fun k => neg_le_neg (hi k)) hk
      exact (neg_lt_neg_iff.1 h1).ne'
  have hρi : ρ i ≠ 0 := by
    rcases hi with hi | hi
    · exact value_ne_zero_of_top hs (fun k hk => lt_of_le_of_ne (hi k) (hgen k hk).symm) (hρ i)
    · exact value_ne_zero_of_bot hs (fun k hk => lt_of_le_of_ne (hi k) (hgen k hk)) (hρ i)
  have hc : levelSum s ℓ ρ (ℓ (s i)).toNat = ρ i := by
    refine sum_eq_single_of_mem i (mem_filter.2 ⟨mem_univ i, rfl⟩) fun k hk hki => ?_
    have h1 := (mem_filter.1 hk).2
    have h2 := hpos i; have h3 := hpos k
    exact absurd (show ℓ (s k) = ℓ (s i) by omega) (huniq k hki)
  have h1 := eval_den_eq_zero ratQ_zpow_ne_one (J := values s ℓ) (c := levelSum s ℓ ρ)
    (mem_image_of_mem _ (mem_univ i)) (by rw [hc]; exact hρi) (D := D) (N := N) (by
      rw [← h, ehr]
      congr 2
      exact funext fun t => (weight_eq_expSum i.pos hs hpos hρ t).symm)
  rwa [Int.toNat_of_nonneg (hpos i)] at h1

/-! ### Reversal -/

/-- The vertices of `sᵢ - P`. -/
def reversal (s : Fin n → Fin d → ℤ) (i : Fin n) (k : Fin n) : Fin d → ℤ := s i - s k

theorem mem_latticePts_iff {s : Fin n → Fin d → ℤ} (hn : 0 < n) {t : ℕ} {x : Fin d → ℤ} :
    x ∈ latticePts s t ↔ ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ ∑ k, a k = t ∧
      ∀ j, ∑ k, a k * (s k j : ℚ) = x j := by
  refine (mem_dilatePts_iff (T := t) hn (Nat.cast_nonneg t)).trans (inCone_ptAt_iff.trans ?_)
  refine exists_congr fun a => and_congr_right fun _ => and_congr_right fun _ => ?_
  rw [funext_iff]
  refine forall_congr' fun j => ?_
  rw [comb, Finset.sum_apply]; rfl

theorem reversal_mem (hn : 0 < n) {s : Fin n → Fin d → ℤ} (i : Fin n) {t : ℕ} {x : Fin d → ℤ}
    (hx : x ∈ latticePts s t) : t • s i - x ∈ latticePts (reversal s i) t := by
  obtain ⟨a, h0, h1, h2⟩ := (mem_latticePts_iff hn).1 hx
  refine (mem_latticePts_iff hn).2 ⟨a, h0, h1, fun j => ?_⟩
  have h4 : (((t • s i) j : ℤ) : ℚ) = t * s i j := by
    rw [Pi.smul_apply, nsmul_eq_mul, Int.cast_mul, Int.cast_natCast]
  simp only [reversal, Pi.sub_apply, Int.cast_sub, mul_sub, sum_sub_distrib, h2, ← sum_mul, h1, h4]

theorem reversal_reversal (s : Fin n → Fin d → ℤ) (i : Fin n) (x : Fin d → ℤ) {t : ℕ}
    (hn : 0 < n) (hx : x ∈ latticePts (reversal s i) t) : t • s i - x ∈ latticePts s t := by
  obtain ⟨a, h0, h1, h2⟩ := (mem_latticePts_iff hn).1 hx
  refine (mem_latticePts_iff hn).2 ⟨a, h0, h1, fun j => ?_⟩
  have h3 := h2 j
  simp only [reversal, Pi.sub_apply, Int.cast_sub, mul_sub, sum_sub_distrib, ← sum_mul, h1] at h3
  have h4 : (((t • s i) j : ℤ) : ℚ) = t * s i j := by
    rw [Pi.smul_apply, nsmul_eq_mul, Int.cast_mul, Int.cast_natCast]
  rw [Pi.sub_apply, Int.cast_sub, h4]
  linear_combination -h3

/-- **Chapoton, Proposition 3.2**, for the coefficients, for every point `sᵢ` and every form. -/
theorem weight_reversal (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (i : Fin n)
    (t : ℕ) : weight (reversal s i) ℓ q t = ((q ^ (ℓ (s i) * t) : Rˣ) : R) * weight s ℓ q⁻¹ t := by
  rw [weight, weight, mul_finsum_mem' _ _ (finite_latticePts i.pos s t)]
  symm
  refine finsum_mem_eq_of_bijOn (fun x => t • s i - x)
    ⟨fun x hx => reversal_mem i.pos i hx, (sub_right_injective).injOn, fun x hx =>
      ⟨t • s i - x, reversal_reversal s i x i.pos hx, sub_sub_cancel _ _⟩⟩ fun x _ => ?_
  rw [← Units.val_mul, inv_zpow, ← zpow_neg, ← zpow_add, map_sub, map_nsmul, nsmul_eq_mul,
    sub_eq_add_neg, mul_comm (ℓ (s i))]

/-- **Chapoton, Proposition 3.2.** The series of `sᵢ - P` is `F(q^m t, 1 / q)`, where
`m = ℓ(sᵢ)`. -/
theorem series_reversal (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (i : Fin n) :
    ehr (reversal s i) ℓ q = PowerSeries.rescale ((q ^ ℓ (s i) : Rˣ) : R) (ehr s ℓ q⁻¹) := by
  ext t
  rw [PowerSeries.coeff_rescale, ehr, ehr, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
    weight_reversal, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]

/-! ### Pyramids -/

/-- The vertices of the pyramid over `{0} × P` with apex `(1, 0)`. -/
def pyramid (s : Fin n → Fin d → ℤ) : Fin (n + 1) → Fin (d + 1) → ℤ :=
  Fin.cons (Fin.cons 1 0) fun k => Fin.cons 0 (s k)

/-- The form `(k, x) ↦ k m + ℓ(x)`. -/
def pyramidForm (ℓ : (Fin d → ℤ) →+ ℤ) (m : ℤ) : (Fin (d + 1) → ℤ) →+ ℤ where
  toFun x := x 0 * m + ℓ (Fin.tail x)
  map_zero' := by
    rw [show Fin.tail (0 : Fin (d + 1) → ℤ) = 0 from rfl, map_zero]; simp
  map_add' x y := by
    rw [show Fin.tail (x + y) = Fin.tail x + Fin.tail y from rfl, map_add, Pi.add_apply]; ring

theorem mem_pyramid_iff (hn : 0 < n) {s : Fin n → Fin d → ℤ} {t : ℕ} {x : Fin (d + 1) → ℤ} :
    x ∈ latticePts (pyramid s) t ↔
      ∃ i ≤ t, x 0 = (i : ℕ) ∧ Fin.tail x ∈ latticePts s (t - i) := by
  rw [mem_latticePts_iff (Nat.succ_pos n)]
  constructor
  · rintro ⟨a, h0, h1, h2⟩
    have h3 : a 0 = x 0 := by
      have := h2 0
      rw [Fin.sum_univ_succ] at this
      simpa [pyramid] using this
    have h4 : (0 : ℚ) ≤ x 0 := h3 ▸ h0 0
    obtain ⟨i, hi⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ x 0 by exact_mod_cast h4)
    rw [Fin.sum_univ_succ, h3, hi, Int.cast_natCast] at h1
    have h5 : (0 : ℚ) ≤ ∑ k : Fin n, a k.succ := sum_nonneg fun k _ => h0 _
    have hit : i ≤ t := by
      have : (i : ℚ) ≤ t := by linarith
      exact_mod_cast this
    refine ⟨i, hit, hi, (mem_latticePts_iff hn).2 ⟨fun k => a k.succ, fun k => h0 _, ?_,
      fun j => ?_⟩⟩
    · rw [Nat.cast_sub hit]; linarith
    · have := h2 j.succ
      rw [Fin.sum_univ_succ] at this
      simpa [pyramid, Fin.tail] using this
  · rintro ⟨i, hit, hi, hx⟩
    obtain ⟨a, h0, h1, h2⟩ := (mem_latticePts_iff hn).1 hx
    refine ⟨Fin.cons i a, Fin.cases (by simp) (by simpa using h0), ?_, Fin.cases ?_ fun j => ?_⟩
    · rw [Fin.sum_univ_succ]; simp only [Fin.cons_zero, Fin.cons_succ]
      rw [h1, Nat.cast_sub hit]; ring
    · rw [Fin.sum_univ_succ]; simp [pyramid, hi]
    · rw [Fin.sum_univ_succ]; simpa [pyramid, Fin.tail] using h2 j

/-- **Chapoton, Proposition 3.4**, for the coefficients, for every form and every `m`. -/
theorem weight_pyramid (hn : 0 < n) (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (m : ℤ)
    (q : Rˣ) (t : ℕ) : weight (pyramid s) (pyramidForm ℓ m) q t =
      ∑ i ∈ range (t + 1), ((q ^ (m * i) : Rˣ) : R) * weight s ℓ q (t - i) := by
  have h1 : latticePts (pyramid s) t = ⋃ i ∈ (range (t + 1) : Finset ℕ),
      (fun x : Fin d → ℤ => (Fin.cons (i : ℤ) x : Fin (d + 1) → ℤ)) '' latticePts s (t - i) := by
    ext x
    rw [mem_pyramid_iff hn]
    simp only [Set.mem_iUnion, Set.mem_image, mem_range, Nat.lt_succ_iff, exists_prop]
    refine exists_congr fun i => and_congr_right fun _ => ⟨fun ⟨h2, h3⟩ => ⟨_, h3, ?_⟩, ?_⟩
    · rw [← h2]; exact Fin.cons_self_tail x
    · rintro ⟨y, hy, rfl⟩; exact ⟨rfl, by rwa [Fin.tail_cons]⟩
  have hinj : ∀ i : ℕ, Function.Injective
      fun x : Fin d → ℤ => (Fin.cons (i : ℤ) x : Fin (d + 1) → ℤ) := fun i =>
    Fin.cons_right_injective (α := fun _ => ℤ) _
  have hfin := fun i : ℕ => finite_latticePts hn s (t - i)
  have h2 := finsum_mem_biUnion (I := ((range (t + 1) : Finset ℕ) : Set ℕ))
    (t := fun i : ℕ => (fun x : Fin d → ℤ => (Fin.cons (i : ℤ) x : Fin (d + 1) → ℤ)) ''
      latticePts s (t - i))
    (f := fun x => ((q ^ pyramidForm ℓ m x : Rˣ) : R))
    (fun i _ j _ hij => Set.disjoint_left.2 (by
      rintro _ ⟨x, -, rfl⟩ ⟨y, -, h⟩
      have h3 := congrFun h 0
      simp only [Fin.cons_zero] at h3
      exact hij (Int.ofNat.inj h3).symm))
    (finite_toSet _) fun i _ => (hfin i).image _
  rw [weight, h1]
  refine (h2.trans (finsum_mem_coe_finset _ _)).trans (sum_congr rfl fun i _ => ?_)
  rw [finsum_mem_image (hinj i).injOn, weight, mul_finsum_mem' _ _ (hfin i)]
  refine finsum_mem_congr rfl fun x _ => ?_
  rw [← Units.val_mul, ← zpow_add, mul_comm m]; rfl

/-- **Chapoton, Proposition 3.4.** The series of the pyramid is `F(t) / (1 - q^m t)`. -/
theorem series_pyramid (hn : 0 < n) (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (m : ℤ)
    (q : Rˣ) : ehr (pyramid s) (pyramidForm ℓ m) q *
      ((1 - C ((q ^ m : Rˣ) : R) * X : R[X]) : PowerSeries R) = ehr s ℓ q := by
  ext t
  rw [Polynomial.coe_sub, Polynomial.coe_mul, Polynomial.coe_C, Polynomial.coe_X,
    Polynomial.coe_one, mul_sub, mul_one, mul_left_comm, map_sub, PowerSeries.coeff_C_mul]
  cases t with
  | zero =>
    rw [PowerSeries.coeff_zero_mul_X, mul_zero, sub_zero, ehr, ehr, PowerSeries.coeff_mk,
      PowerSeries.coeff_mk, weight_pyramid hn]
    simp
  | succ t =>
    rw [PowerSeries.coeff_succ_mul_X, ehr, ehr, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
      PowerSeries.coeff_mk, weight_pyramid hn, weight_pyramid hn, sum_range_succ' _ (t + 1),
      mul_sum]
    have h : ∀ i ∈ range (t + 1), ((q ^ (m * ((i + 1 : ℕ) : ℤ)) : Rˣ) : R) *
        weight s ℓ q (t + 1 - (i + 1)) =
        ((q ^ m : Rˣ) : R) * (((q ^ (m * i) : Rˣ) : R) * weight s ℓ q (t - i)) := fun i _ => by
      rw [← mul_assoc, ← Units.val_mul, ← zpow_add, Nat.add_sub_add_right]
      push_cast; ring_nf
    rw [sum_congr rfl h]
    simp

end MathlibExt.QEhrhartSeries
