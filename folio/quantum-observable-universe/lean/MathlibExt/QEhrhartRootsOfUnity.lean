/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ChapotonNewtonConjecture
import MathlibExt.QEhrhartSeries

/-!
# The `q`-Ehrhart polynomial at a root of unity

Let `L` be the `q`-Ehrhart polynomial over `ℚ(q)` of a lattice polytope and a form with largest
value `m`. Its coefficients have poles only at roots of unity of order at most `m`. So `L` has a
value at every unit `ξ` of a commutative domain with `ξʲ ≠ 1` for `1 ≤ j ≤ m`. To avoid fractions,
the value is written with a common denominator: `L = P / D` with `P ∈ ℤ[q][x]`, `D ∈ ℤ[q]` and
`D(ξ) ≠ 0`.

* `ratQ_injective`: an identity between Laurent polynomials holds if it holds in `ℚ(q)`.
* `exists_specialization`: the values of `P` at the integers `[n]_ξ` are `D(ξ)` times the weighted
  counts at `q = ξ`, and for `n < 0` they satisfy the reciprocity theorem.
* `periodic` (Chapoton, arXiv 1301.1844, Proposition 3.5): if `ξ` is a primitive root of unity of
  order `N > m`, the values at `[n]_ξ` have the period `N`.
* `weight_eq_zero`: if moreover `r P` has no lattice point in its relative interior, the weighted
  count of `(k N - r) P` vanishes at `q = ξ`.
-/

set_option autoImplicit false

namespace MathlibExt.QEhrhartRootsOfUnity

open Finset Polynomial LatticePolytopeVertexFormula PPartitionLinearExtension QEhrhartPolynomial
  LatticePolytopeQReciprocity QEhrhartSeries
open OrderPolytopeQEhrhart (ratQ)
open OrderPolytopeNewtonPolygon (qv sub sub_X)
open ChapotonNewtonConjecture (map_qz ev_ratQ_injective)

variable {n d : ℕ} {R S : Type*} [CommRing R] [CommRing S]

/-! ### Laurent polynomials -/

/-- The value of a Laurent polynomial at a unit. -/
noncomputable def lev (q : Rˣ) : LaurentPolynomial ℤ →+* R :=
  LaurentPolynomial.eval₂ (Int.castRingHom R) q

theorem lev_T (q : Rˣ) (k : ℤ) : lev q (LaurentPolynomial.T k) = ((q ^ k : Rˣ) : R) :=
  LaurentPolynomial.eval₂_T _ _ _

theorem map_lev (q : Rˣ) : Units.map (lev q : LaurentPolynomial ℤ →* R) qv = q := Units.ext (by
  show lev q (LaurentPolynomial.T 1) = q
  rw [lev_T, zpow_one])

theorem lev_sub (q : Rˣ) : (lev q).comp (sub 1) = ev (q : R) := by
  refine Polynomial.ringHom_ext (fun a => by simp) ?_
  rw [RingHom.comp_apply, sub_X, ev_X, lev_T, zpow_one]

theorem ratQ_injective : Function.Injective (lev ratQ) :=
  (injective_iff_map_eq_zero _).2 fun f hf => by
    obtain ⟨k, P, hP⟩ := LaurentPolynomial.exists_T_pow f
    have h1 : sub 1 P = f * LaurentPolynomial.T k := by
      rw [← hP]
      have h2 : (sub 1 : ℤ[X] →+* LaurentPolynomial ℤ) = Polynomial.toLaurent := by
        refine Polynomial.ringHom_ext (fun a => by simp) ?_
        rw [sub_X, Polynomial.toLaurent_X]
      rw [h2]
    have h3 : ev (ratQ : RatFunc ℚ) P = 0 := by
      rw [← lev_sub, RingHom.comp_apply, h1, map_mul, hf, zero_mul]
    have h4 : P = 0 := ev_ratQ_injective (h3.trans (map_zero _).symm)
    rw [h4, map_zero] at h1
    have h5 := congrArg (· * LaurentPolynomial.T (-(k : ℤ))) h1.symm
    simp only [zero_mul] at h5
    rwa [mul_assoc, ← LaurentPolynomial.T_add, add_neg_cancel, LaurentPolynomial.T_zero,
      mul_one] at h5

theorem map_finsum_zpow (f : R →+* S) {A : Set (Fin d → ℤ)} (hA : A.Finite)
    (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) : f (∑ᶠ x ∈ A, ((q ^ ℓ x : Rˣ) : R)) =
      ∑ᶠ x ∈ A, ((Units.map (f : R →* S) q ^ ℓ x : Sˣ) : S) := by
  refine ((f : R →+ S).map_finsum_mem _ hA).trans (finsum_mem_congr rfl fun x _ => ?_)
  rw [← map_zpow]; rfl

theorem map_weight (hn : 0 < n) (f : R →+* S) (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ)
    (q : Rˣ) (t : ℕ) : f (weight s ℓ q t) = weight s ℓ (Units.map (f : R →* S) q) t :=
  map_finsum_zpow f (finite_latticePts hn s t) ℓ q

theorem map_interiorWeight (hn : 0 < n) (f : R →+* S) (s : Fin n → Fin d → ℤ)
    (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (t : ℕ) :
    f (interiorWeight s ℓ q⁻¹ t) = interiorWeight s ℓ (Units.map (f : R →* S) q)⁻¹ t := by
  rw [← map_inv]
  exact map_finsum_zpow f ((finite_dilatePts hn s (Nat.cast_nonneg t)).subset
    (interiorPts_subset hn s (Nat.cast_nonneg t))) ℓ q⁻¹

/-! ### The value at a unit -/

/-- An identity `P([n]) = D w` over `ℚ(q)` holds at every unit. -/
theorem transfer {P : ℤ[X][X]} {D : ℤ[X]} {w : LaurentPolynomial ℤ} {k : ℤ}
    (h : (P.map (ev (ratQ : RatFunc ℚ))).eval (qz ratQ k) = ev (ratQ : RatFunc ℚ) D * lev ratQ w)
    (ξ : Rˣ) : (P.map (ev (ξ : R))).eval (qz ξ k) = ev (ξ : R) D * lev ξ w := by
  have h1 : ∀ {A : Type} [CommRing A] (q : Aˣ), (P.map (ev (q : A))).eval (qz q k) =
      lev q ((P.map (sub 1)).eval (qz qv k)) := fun q => by
    rw [← eval₂_at_apply, ← eval_map, Polynomial.map_map, lev_sub, map_qz, map_lev]
  have h1' : (P.map (ev (ξ : R))).eval (qz ξ k) = lev ξ ((P.map (sub 1)).eval (qz qv k)) := by
    rw [← eval₂_at_apply, ← eval_map, Polynomial.map_map, lev_sub, map_qz, map_lev]
  have h2 : (P.map (sub 1)).eval (qz qv k) = sub 1 D * w := by
    refine ratQ_injective ?_
    rw [← h1, h, map_mul, ← RingHom.comp_apply, lev_sub]
  rw [h1', h2, map_mul, ← RingHom.comp_apply, lev_sub]

/-- **The `q`-Ehrhart polynomial at `q = ξ`.** Let `ξʲ ≠ 1` for `1 ≤ j ≤ m`, where `m` is the
largest value of `ℓ` at a vertex. The `q`-Ehrhart polynomial is `P / D` with `D(ξ) ≠ 0`. The values
of `P` at `q = ξ` and `x = [k]_ξ` are `D(ξ)` times the weighted counts at `q = ξ`. -/
theorem exists_specialization [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ}
    (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i))
    {m : ℕ} (hm : IsGreatest (Set.range fun i => ℓ (s i)) m) {ξ : Rˣ}
    (hξ : ∀ j : ℕ, 1 ≤ j → j ≤ m → (ξ : R) ^ j ≠ 1) {L : (RatFunc ℚ)[X]}
    (hL : ∀ t : ℕ, L.eval (qz ratQ t) = weight s ℓ ratQ t) :
    ∃ (P : ℤ[X][X]) (D : ℤ[X]), ev (ξ : R) D ≠ 0 ∧ P.natDegree = m ∧
      P.map (ev (ratQ : RatFunc ℚ)) = C (ev (ratQ : RatFunc ℚ) D) * L ∧
      (∀ t : ℕ, (P.map (ev (ξ : R))).eval (qz ξ t) = ev (ξ : R) D * weight s ℓ ξ t) ∧
      ∀ t : ℕ, 1 ≤ t → (P.map (ev (ξ : R))).eval (qz ξ (-(t : ℤ))) =
        ev (ξ : R) D * ((-1) ^ dim s * interiorWeight s ℓ ξ⁻¹ t) := by
  obtain ⟨L', hL', huniq, hdeg, J, hJ, hc⟩ := chapoton hs hℓ hpos hm
  obtain rfl := huniq L hL
  let D : ℤ[X] := (J.map fun j => 1 - X ^ j).prod
  have hD : ∀ {A : Type} [CommRing A] (q : A), ev q D = (J.map fun j => 1 - q ^ j).prod :=
    fun q => by
      rw [map_multiset_prod, Multiset.map_map]
      exact congrArg _ (Multiset.map_congr rfl fun j _ => by simp)
  have hDξ : ev (ξ : R) D ≠ 0 := by
    rw [map_multiset_prod, Multiset.map_map]
    refine Multiset.prod_ne_zero fun h => ?_
    obtain ⟨j, hj, h0⟩ := Multiset.mem_map.1 h
    have h1 : 1 - (ξ : R) ^ j = 0 := by simpa using h0
    exact hξ j (hJ j hj).1 (hJ j hj).2 (sub_eq_zero.1 h1).symm
  have hlift : C (ev (ratQ : RatFunc ℚ) D) * L ∈ lifts (ev (ratQ : RatFunc ℚ)) := by
    rw [lifts_iff_coeff_lifts]
    intro c
    obtain ⟨P, hP⟩ := hc c
    exact ⟨P, by rw [coeff_C_mul, hD, mul_comm, hP]⟩
  obtain ⟨P, hP, hPdeg⟩ := exists_degree_eq_of_mem_lifts hlift
  have hD0 : ev (ratQ : RatFunc ℚ) D ≠ 0 := ev_ratQ_ne_zero fun h => hDξ (by rw [h, map_zero])
  refine ⟨P, D, hDξ, ?_, hP, fun t => ?_, fun t ht => ?_⟩
  · rw [natDegree_eq_of_degree_eq hPdeg, natDegree_C_mul hD0, hdeg]
  · rw [transfer (w := weight s ℓ qv t) (D := D) ?_ ξ, map_weight hn, map_lev]
    rw [hP, eval_mul, eval_C, hL, map_weight hn, map_lev]
  · rw [transfer (w := (-1) ^ dim s * interiorWeight s ℓ qv⁻¹ t) (D := D) ?_ ξ, map_mul, map_pow,
      map_neg, map_one, map_interiorWeight hn, map_lev]
    rw [hP, eval_mul, eval_C, chapoton_reciprocity hs hn hℓ hpos hL ht, map_mul, map_pow, map_neg,
      map_one, map_interiorWeight hn, map_lev]

theorem qz_add_period [IsDomain R] {ξ : Rˣ} (h1 : (ξ : R) ≠ 1) {N : ℕ} (hN : (ξ : R) ^ N = 1)
    (k : ℤ) : qz ξ (k + N) = qz ξ k := by
  have h2 := sub_one_mul_qz ξ N
  rw [hN, add_eq_right] at h2
  rw [qz_add, (mul_eq_zero.1 h2).resolve_left (sub_ne_zero.2 h1), mul_zero, add_zero]

/-- **Chapoton, Proposition 3.5.** At a primitive root of unity of order `N > m`, the values of the
`q`-Ehrhart polynomial at the `q`-integers have the period `N`. -/
theorem periodic [IsDomain R] {N m : ℕ} (hNm : m < N) {ξ : Rˣ} (hξ : IsPrimitiveRoot (ξ : R) N)
    {P : ℤ[X][X]} (hP : P.natDegree = m) (k : ℤ) :
    (P.map (ev (ξ : R))).eval (qz ξ (k + N)) = (P.map (ev (ξ : R))).eval (qz ξ k) := by
  by_cases h1 : (ξ : R) = 1
  · have h2 : N ≤ 1 := Nat.le_of_dvd one_pos (hξ.dvd_of_pow_eq_one 1 (by rw [h1, one_pow]))
    obtain ⟨a, ha⟩ := natDegree_eq_zero.1 (show P.natDegree = 0 by omega)
    rw [← ha, map_C, eval_C, eval_C]
  · rw [qz_add_period h1 hξ.pow_eq_one]

/-- **Vanishing at a root of unity.** Let `ξ` be a primitive root of unity of order `N > m`. If the
relative interior of `r P` has no lattice point, then the weighted count of the lattice points of
`t P` vanishes at `q = ξ` for every `t ≥ 0` with `N ∣ t + r`. -/
theorem weight_eq_zero [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {m N : ℕ}
    (hm : IsGreatest (Set.range fun i => ℓ (s i)) m) (hNm : m < N) {ξ : Rˣ}
    (hξ : IsPrimitiveRoot (ξ : R) N) {r t : ℕ} (hr : 1 ≤ r) (h0 : interiorPts s r = ∅)
    (hN : N ∣ t + r) : weight s ℓ ξ t = 0 := by
  obtain ⟨L, hL, -⟩ := chapoton hs hℓ hpos hm
  obtain ⟨P, D, hD, hP, -, h1, h2⟩ := exists_specialization hn hs hℓ hpos hm (ξ := ξ)
    (fun j hj hjm => hξ.pow_ne_one_of_pos_of_lt (by omega) (by omega)) hL
  obtain ⟨c, hc⟩ := hN
  have h3 : ∀ c : ℕ, (P.map (ev (ξ : R))).eval (qz ξ (-(r : ℤ) + (N * c : ℕ))) =
      (P.map (ev (ξ : R))).eval (qz ξ (-(r : ℤ))) := fun c => by
    induction c with
    | zero => simp
    | succ c ih =>
      rw [← ih, ← periodic hNm hξ hP (-(r : ℤ) + (N * c : ℕ))]
      congr 2; push_cast; ring
  have h4 := h3 c
  rw [← hc, show -(r : ℤ) + ((t + r : ℕ) : ℤ) = t by push_cast; ring, h1, h2 r hr, interiorWeight,
    h0, finsum_mem_empty, mul_zero, mul_zero] at h4
  exact (mul_eq_zero.1 h4).resolve_left hD

end MathlibExt.QEhrhartRootsOfUnity
