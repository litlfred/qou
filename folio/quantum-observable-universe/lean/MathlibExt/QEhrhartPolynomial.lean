/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticePolytopeVertexFormula
import MathlibExt.OrderPolytopeQEhrhart

/-!
# Chapoton's `q`-Ehrhart polynomial of a lattice polytope

Let `P` be a lattice polytope of any dimension and `ℓ` an integral linear form that is non-negative
at the vertices of `P` and takes different values at the ends of every edge. Put
`W(t) = Σ q^ℓ(x)`, over the lattice points `x` of `t P`, and let `m` be the largest value of `ℓ` at a
vertex.

* `beckKunze`: `W(t) = Σᵢ ρᵢ ((q - 1)[t] + 1)^ℓ(sᵢ)`, over the vertices `sᵢ`, where `ρᵢ` is the value
  at `q^ℓ` of the integer-point transform of the vertex cone (Beck and Kunze, arXiv 2505.22900,
  Theorem 2). Here `q` is a unit of infinite order in any commutative domain.
* `exists_poly_mul`: `ρᵢ ∏ (1 - q^|ℓ(sₖ) - ℓ(sᵢ)|)`, over the edges `sᵢsₖ`, is a polynomial in `q` with
  integer coefficients.
* `chapoton`: over `ℚ(q)` there is exactly one polynomial `L` with `L([t]) = W(t)` for all `t ≥ 0`;
  its degree is `m`, and its coefficients have poles only at roots of unity of order at most `m`
  (Chapoton, arXiv 1301.1844, Theorem 2.1). The order `m` does occur: for the segment `[0, 2]` with
  `ℓ(x) = x` the denominator is `1 + q`, so the bound cannot be "less than `m`".
-/

set_option autoImplicit false

namespace MathlibExt.QEhrhartPolynomial

open Finset Polynomial LexMinimalCone GenericConeDecomposition LatticeFunctionTorsion
  BrionVertexCones ConeTransform PolytopeEdges LatticePolytopeVertexFormula PPartitionLinearExtension
  OrderPolytopeQEhrhart

variable {n d : ℕ} {R : Type*} [CommRing R]

/-! ### The linear form over the rationals -/

/-- The rational extension of an integral linear form. -/
def ratForm (ℓ : (Fin d → ℤ) →+ ℤ) : (Fin d → ℚ) →ₗ[ℚ] ℚ :=
  ∑ j, (ℓ (Pi.single j 1) : ℚ) • LinearMap.proj j

theorem ratForm_rat (ℓ : (Fin d → ℤ) →+ ℤ) (x : Fin d → ℤ) : ratForm ℓ (rat x) = ℓ x := by
  have hx : x = ∑ j, x j • (Pi.single j 1 : Fin d → ℤ) := by
    ext i; simp [Finset.sum_apply, Pi.single_apply]
  conv_rhs => rw [hx, map_sum]
  rw [Int.cast_sum, ratForm, LinearMap.sum_apply]
  refine sum_congr rfl fun j _ => ?_
  rw [map_zsmul, smul_eq_mul, Int.cast_mul, mul_comm]; rfl

theorem ratForm_comb (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (i : Fin n) (a : Fin n → ℚ) :
    ratForm ℓ (comb (diff (ratPts s) i) a) = ∑ k, a k * ((ℓ (s k) - ℓ (s i) : ℤ) : ℚ) := by
  rw [comb, map_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [map_smul, diff, map_sub, ratPts, ratPts, ratForm_rat, ratForm_rat, smul_eq_mul, Int.cast_sub]

/-! ### Clearing the denominators -/

/-- The value at `q` of a polynomial with integer coefficients. -/
noncomputable def ev (q : R) : ℤ[X] →+* R := eval₂RingHom (Int.castRingHom R) q

@[simp] theorem ev_X (q : R) : ev q X = q := eval₂_X _ _

@[simp] theorem ev_C (q : R) (a : ℤ) : ev q (C a) = a := eval₂_C _ _

/-- The sum of the drops of `ℓ` along the descending edges at `sᵢ`. -/
noncomputable def drop (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (i : Fin n) : ℕ :=
  ∑ k ∈ nbrs s i, (ℓ (s i) - ℓ (s k)).toNat

theorem neg_drop_le {s : Fin n → Fin d → ℤ} {ℓ : (Fin d → ℤ) →+ ℤ} {i : Fin n} {x : Fin d → ℤ}
    (hx : InZonotope (diff (ratPts s) i) (nbrs s i) (rat x)) : 0 ≤ ℓ x + drop s ℓ i := by
  obtain ⟨a, ha, h01, hax⟩ := hx
  have h1 : (ℓ x : ℚ) = ∑ k ∈ nbrs s i, a k * ((ℓ (s k) - ℓ (s i) : ℤ) : ℚ) := by
    rw [← ratForm_rat, ← hax, ratForm_comb]
    exact (sum_subset (subset_univ _) fun k _ hk => by rw [ha k hk, zero_mul]).symm
  have h2 : (0 : ℚ) ≤ ℓ x + drop s ℓ i := by
    rw [h1, drop, Nat.cast_sum, ← sum_add_distrib]
    refine sum_nonneg fun k _ => ?_
    have h3 : ((ℓ (s i) - ℓ (s k) : ℤ) : ℚ) ≤ ((ℓ (s i) - ℓ (s k)).toNat : ℚ) := by
      exact_mod_cast Int.self_le_toNat _
    have h4 : (0 : ℚ) ≤ ((ℓ (s i) - ℓ (s k)).toNat : ℚ) := Nat.cast_nonneg _
    have h5 := h01 k
    push_cast at h3 ⊢
    nlinarith
  exact_mod_cast h2

/-- The product `∏ (1 - q^|ℓ(sₖ) - ℓ(sᵢ)|)` over the edges at `sᵢ`. -/
noncomputable def edgeProd {S : Type*} [CommRing S] (s : Fin n → Fin d → ℤ)
    (ℓ : (Fin d → ℤ) →+ ℤ) (i : Fin n) (q : S) : S :=
  ∏ k ∈ nbrs s i, (1 - q ^ (ℓ (s k) - ℓ (s i)).natAbs)

theorem exists_sign (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (i : Fin n) :
    ∃ c : ℕ, (q : R) ^ drop s ℓ i * wt q ℓ (∏ k ∈ nbrs s i, (1 - mon (s k - s i))) =
      (-1) ^ c * edgeProd s ℓ i (q : R) := by
  refine ⟨∑ k ∈ nbrs s i, if ℓ (s k) < ℓ (s i) then 1 else 0, ?_⟩
  rw [drop, ← prod_pow_eq_pow_sum, map_prod, ← prod_mul_distrib, edgeProd, ← prod_pow_eq_pow_sum,
    ← prod_mul_distrib]
  refine prod_congr rfl fun k _ => ?_
  rw [map_sub, map_one, wt_mon, map_sub]
  split_ifs with h
  · obtain ⟨j, hj⟩ : ∃ j : ℕ, ℓ (s i) - ℓ (s k) = j := ⟨_, (Int.toNat_of_nonneg (by omega)).symm⟩
    rw [hj, Int.toNat_natCast, show ℓ (s k) - ℓ (s i) = -(j : ℤ) by omega, Int.natAbs_neg,
      Int.natAbs_natCast, mul_sub, mul_one, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
      ← zpow_natCast, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
    ring
  · obtain ⟨j, hj⟩ : ∃ j : ℕ, ℓ (s k) - ℓ (s i) = j := ⟨_, (Int.toNat_of_nonneg (by omega)).symm⟩
    rw [show (ℓ (s i) - ℓ (s k)).toNat = 0 by omega, hj, Int.natAbs_natCast, zpow_natCast,
      Units.val_pow_eq_pow_val, pow_zero, pow_zero]

/-- At a vertex all of whose edges descend, the numerator is `1` at the origin and has no other term
of non-negative weight. -/
theorem numerator_top {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    {i : Fin n} (htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) (x : Fin d → ℤ) (hx : 0 ≤ ℓ x) :
    act (∏ k ∈ nbrs s i, (1 - mon (s k - s i))) (ind (· ∈ vertexCone s i)) x =
      if x = 0 then 1 else 0 := by
  have hK : ∀ x : Fin d → ℤ, 0 ≤ ℓ x → ind (· ∈ vertexCone s i) x = if x = 0 then 1 else 0 := by
    intro x hx
    by_cases h0 : x = 0
    · rw [if_pos h0, ind_of]
      exact ⟨0, fun _ => le_rfl, by simp [h0, comb]⟩
    · rw [if_neg h0, ind_of_not]
      intro hmem
      obtain ⟨a, ha0, ha1, hax⟩ := exists_edge_comb hs.inj hs.2 i hmem
      have hterm : ∀ k ∈ univ, a k * ((ℓ (s k) - ℓ (s i) : ℤ) : ℚ) ≤ 0 := fun k _ => by
        by_cases hk : IsEdge (ratPts s) i k
        · have : ((ℓ (s k) - ℓ (s i) : ℤ) : ℚ) < 0 := by
            exact_mod_cast sub_neg.2 (htop k (mem_nbrs.2 hk))
          exact mul_nonpos_of_nonneg_of_nonpos (ha0 k) this.le
        · rw [ha1 k hk, zero_mul]
      have hsum : (0 : ℚ) ≤ ∑ k, a k * ((ℓ (s k) - ℓ (s i) : ℤ) : ℚ) := by
        rw [← ratForm_comb, hax, ratForm_rat]; exact_mod_cast hx
      have hz := (sum_eq_zero_iff_of_nonpos hterm).1 (le_antisymm (sum_nonpos hterm) hsum)
      have ha : a = 0 := funext fun k => by
        by_cases hk : IsEdge (ratPts s) i k
        · refine (mul_eq_zero.1 (hz k (mem_univ k))).resolve_right ?_
          exact_mod_cast (sub_neg.2 (htop k (mem_nbrs.2 hk))).ne
        · exact ha1 k hk
      refine h0 (rat_injective ?_)
      rw [← hax, ha, map_zero]; simp [comb]
  have key : ∀ J ⊆ nbrs s i, ∀ x, 0 ≤ ℓ x →
      act (∏ k ∈ J, (1 - mon (s k - s i))) (ind (· ∈ vertexCone s i)) x =
        if x = 0 then 1 else 0 := by
    intro J
    induction J using Finset.induction_on with
    | empty => intro _ x hx; rw [prod_empty, map_one]; exact hK x hx
    | insert j J hj ih =>
      intro hJ x hx
      have hJ' := (subset_insert _ _).trans hJ
      have hlt := htop j (hJ (mem_insert_self _ _))
      have h1 : 0 < ℓ (x - (s j - s i)) := by rw [map_sub, map_sub]; omega
      have h2 : x - (s j - s i) ≠ 0 := by
        intro h; rw [h, map_zero] at h1; exact lt_irrefl _ h1
      rw [prod_insert hj, act_mul, act_one_sub_mon, ih hJ' x hx, ih hJ' _ h1.le, if_neg h2, sub_zero]
  exact key _ subset_rfl x hx

/-- **The poles of the vertex contributions.** `ρᵢ ∏ (1 - q^|ℓ(sₖ) - ℓ(sᵢ)|)` is an integral
polynomial in `q`, and a non-zero one when all edges at `sᵢ` descend. -/
theorem exists_poly_mul [IsDomain R] {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} (i : Fin n) {ρ : R} (hρ : HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) ρ) :
    ∃ P : ℤ[X], ρ * edgeProd s ℓ i (q : R) = ev (q : R) P ∧
      ((∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) → P ≠ 0) := by
  obtain ⟨N, hN, hsupp⟩ := exists_denominator hs i
  obtain ⟨c, hc⟩ := exists_sign s ℓ q i
  obtain ⟨D', N', hD', hf', hρ'⟩ := hρ
  -- the value with the edge denominator
  have hval : ρ * wt q ℓ (∏ k ∈ nbrs s i, (1 - mon (s k - s i))) = wt q ℓ N := by
    set D := ∏ k ∈ nbrs s i, (1 - mon (s k - s i)) with hD
    have h1 : D' * N = D * N' := by
      refine AddMonoidAlgebra.ext (Finsupp.ext fun x => ?_)
      rw [← congrFun (act_coe D' N) x, ← congrFun (act_coe D N') x, ← hN, ← hf', ← act_mul,
        ← act_mul, mul_comm]
    have h2 := congrArg (wt q ℓ) h1
    rw [map_mul, map_mul, ← hρ'] at h2
    refine mul_left_cancel₀ hD' ?_
    linear_combination -h2
  let P : ℤ[X] := ∑ x ∈ N.coeff.support, C (N.coeff x) * X ^ (ℓ x + drop s ℓ i).toNat
  have hP : ev (q : R) P = (q : R) ^ drop s ℓ i * wt q ℓ N := by
    rw [wt_apply, mul_sum, map_sum]
    refine sum_congr rfl fun x hx => ?_
    have h0 := neg_drop_le (ℓ := ℓ) (hsupp x (Finsupp.mem_support_iff.1 hx))
    rw [map_mul, map_pow, ev_X, ev_C,
      ← Units.val_pow_eq_pow_val, ← zpow_natCast, Int.toNat_of_nonneg h0, zpow_add, Units.val_mul,
      zpow_natCast, Units.val_pow_eq_pow_val]
    ring
  refine ⟨(-1) ^ c * P, ?_, fun htop h0 => ?_⟩
  · have hsq : ((-1 : R) ^ c) * (-1) ^ c = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
    rw [map_mul, map_pow, map_neg, map_one, hP, ← hval]
    linear_combination (-(ρ * edgeProd s ℓ i (q : R))) * hsq - (-1) ^ c * ρ * hc
  · have hP0 : P = 0 := (mul_eq_zero.1 h0).resolve_left (pow_ne_zero _ (by norm_num))
    have hcoef : P.coeff (drop s ℓ i) = 1 := by
      have hN0 : ∀ x, 0 ≤ ℓ x → N.coeff x = if x = 0 then 1 else 0 := fun x hx => by
        rw [← congrFun hN x]; exact numerator_top hs htop x hx
      have h00 : N.coeff 0 = 1 := by simpa using hN0 0 (by simp)
      rw [finset_sum_coeff, sum_eq_single_of_mem (0 : Fin d → ℤ)
        (Finsupp.mem_support_iff.2 (by rw [h00]; exact one_ne_zero))]
      · simp [h00]
      · intro x hx hx0
        have hx1 := Finsupp.mem_support_iff.1 hx
        have hneg : ℓ x < 0 := by
          by_contra h
          exact hx1 ((hN0 x (not_lt.1 h)).trans (if_neg hx0))
        have h0 := neg_drop_le (ℓ := ℓ) (hsupp x hx1)
        rw [coeff_C_mul, coeff_X_pow, if_neg (by omega), mul_zero]
    rw [hP0, coeff_zero] at hcoef
    exact zero_ne_one hcoef

/-! ### The polynomial -/

/-- `Σᵢ ρᵢ ((q - 1) x + 1)^ℓ(sᵢ)`. -/
noncomputable def vertexPoly (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ)
    (ρ : Fin n → R) : R[X] :=
  ∑ i, C (ρ i) * (C ((q : R) - 1) * X + 1) ^ (ℓ (s i)).toNat

theorem sub_one_mul_qz (q : Rˣ) (t : ℕ) : ((q : R) - 1) * qz q t + 1 = (q : R) ^ t := by
  rw [qz_natCast, mul_comm, geom_sum_mul, sub_add_cancel]

/-- **Beck and Kunze, Theorem 2.** The weighted count of the lattice points of `t P` is
`Σᵢ ρᵢ ((q - 1)[t] + 1)^ℓ(sᵢ)`. Over `ℚ(q)` and for a generic form the `ρᵢ` exist
(`exists_value`).

Cited result: arxiv-2505.22900v2#theorem:2 -/
theorem beckKunze [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hpos : ∀ i, 0 ≤ ℓ (s i)) {q : Rˣ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) (ρ i)) (t : ℕ) :
    weight s ℓ q t = ∑ i, ρ i * (((q : R) - 1) * qz q t + 1) ^ (ℓ (s i)).toNat := by
  rw [vertex_formula hn hs hρ t]
  refine sum_congr rfl fun i _ => ?_
  obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (hpos i)
  rw [sub_one_mul_qz, hj, Int.toNat_natCast, ← pow_mul, ← Nat.cast_mul, zpow_natCast,
    Units.val_pow_eq_pow_val]

theorem eval_vertexPoly (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (ρ : Fin n → R)
    (x : R) : (vertexPoly s ℓ q ρ).eval x =
      ∑ i, ρ i * (((q : R) - 1) * x + 1) ^ (ℓ (s i)).toNat := by
  simp [vertexPoly, eval_finset_sum]

theorem natDegree_factor_le (q : Rˣ) (e : ℕ) :
    ((C ((q : R) - 1) * X + 1) ^ e).natDegree ≤ e := by
  have h1 : (C ((q : R) - 1) * X + 1).natDegree ≤ 1 := by
    rw [← C_1]; exact natDegree_linear_le
  simpa using natDegree_pow_le_of_le e h1

/-- Two vertices cannot share the largest value of a generic form. -/
theorem lt_of_ne_top {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    {i : Fin n} (htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) (hmax : ∀ k, ℓ (s k) ≤ ℓ (s i))
    {k : Fin n} (hk : k ≠ i) : ℓ (s k) < ℓ (s i) := by
  refine lt_of_le_of_ne (hmax k) fun he => hk ?_
  -- the difference lies in the vertex cone and has weight zero
  have hmem : InCone (diff (ratPts s) i) (diff (ratPts s) i k) :=
    ⟨e k, fun j => by
      by_cases hj : j = k
      · subst hj; simp
      · simp [hj], comb_single _ _⟩
  obtain ⟨a, ha0, ha1, hax⟩ := exists_edge_comb hs.inj hs.2 i hmem
  have hzero : ∑ j, a j * ((ℓ (s j) - ℓ (s i) : ℤ) : ℚ) = 0 := by
    rw [← ratForm_comb, hax, diff, map_sub, ratPts, ratPts, ratForm_rat, ratForm_rat, he, sub_self]
  have hterm : ∀ j ∈ univ, a j * ((ℓ (s j) - ℓ (s i) : ℤ) : ℚ) ≤ 0 := fun j _ =>
    mul_nonpos_of_nonneg_of_nonpos (ha0 j) (by exact_mod_cast sub_nonpos.2 (hmax j))
  have ha : a = 0 := funext fun j => by
    by_cases hj : IsEdge (ratPts s) i j
    · refine (mul_eq_zero.1 ((sum_eq_zero_iff_of_nonpos hterm).1 hzero j (mem_univ j))).resolve_right ?_
      exact_mod_cast (sub_neg.2 (htop j (mem_nbrs.2 hj))).ne
    · exact ha1 j hj
  rw [ha] at hax
  have h2 : diff (ratPts s) i k = 0 := by rw [← hax]; simp [comb]
  exact hs.inj (sub_eq_zero.1 h2)

/-- The degree is the largest value of `ℓ` at a vertex. -/
theorem natDegree_vertexPoly [IsDomain R] {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} (hq : (q : R) ≠ 1) {ρ : Fin n → R} {i : Fin n} {m : ℕ}
    (hm : ℓ (s i) = m) (htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i))
    (hmax : ∀ k, ℓ (s k) ≤ ℓ (s i)) (hpos : ∀ k, 0 ≤ ℓ (s k)) (hρ : ρ i ≠ 0) : (vertexPoly s ℓ q ρ).natDegree = m := by
  refine le_antisymm (natDegree_sum_le_of_forall_le _ _ fun k _ => ?_)
    (le_natDegree_of_ne_zero ?_)
  · refine (natDegree_C_mul_le _ _).trans ((natDegree_factor_le q _).trans ?_)
    have := hmax k; omega
  · rw [vertexPoly, finset_sum_coeff, sum_eq_single_of_mem i (mem_univ i) fun k _ hk => ?_]
    · rw [coeff_C_mul, hm, Int.toNat_natCast]
      have h1 := coeff_pow_of_natDegree_le (p := C ((q : R) - 1) * X + 1) (m := m) (n := 1)
        (by rw [← C_1]; exact natDegree_linear_le)
      rw [mul_one] at h1
      rw [h1]
      simpa [coeff_one] using mul_ne_zero hρ (pow_ne_zero m (sub_ne_zero.2 hq))
    · rw [coeff_C_mul, coeff_eq_zero_of_natDegree_lt, mul_zero]
      refine (natDegree_factor_le q _).trans_lt ?_
      have h1 := lt_of_ne_top hs htop hmax hk; have h2 := hpos k; omega

/-- The coefficients of the factors are integral polynomials in `q`. -/
theorem coeff_factor (q : Rˣ) (e c : ℕ) : ∃ P : ℤ[X],
    ((C ((q : R) - 1) * X + 1) ^ e).coeff c = ev (q : R) P := by
  refine ⟨((C (X - 1 : ℤ[X]) * X + 1) ^ e).coeff c, ?_⟩
  have h : (C ((q : R) - 1) * X + 1) ^ e =
      ((C (X - 1 : ℤ[X]) * X + 1) ^ e).map (ev (q : R)) := by
    simp [Polynomial.map_pow]
  rw [h, coeff_map]

/-- **The poles of the coefficients.** Multiplied by the product over all edges at all vertices, every
coefficient is an integral polynomial in `q`. -/
theorem coeff_vertexPoly_mul [IsDomain R] {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) (ρ i)) (c : ℕ) :
    ∃ P : ℤ[X], (vertexPoly s ℓ q ρ).coeff c * ∏ i, edgeProd s ℓ i (q : R) = ev (q : R) P := by
  choose P hP _ using fun i => exists_poly_mul hs i (hρ i)
  choose Q hQ using fun i => coeff_factor (R := R) q (ℓ (s i)).toNat c
  refine ⟨∑ i, P i * Q i * ∏ k ∈ univ.erase i, edgeProd s ℓ k (X : ℤ[X]), ?_⟩
  have hE : ∀ k, ev (q : R) (edgeProd s ℓ k (X : ℤ[X])) = edgeProd s ℓ k (q : R) := fun k => by
    simp [edgeProd, map_prod]
  rw [vertexPoly, finset_sum_coeff, sum_mul, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [map_mul, map_mul, map_prod, prod_congr rfl fun k _ => hE k, ← hP, ← hQ, coeff_C_mul,
    ← mul_prod_erase univ _ (mem_univ i)]
  ring

/-! ### Over `ℚ(q)` -/

theorem ratQ_zpow_ne_one (k : ℤ) (hk : k ≠ 0) : ratQ ^ k ≠ 1 := by
  have hnat : ∀ j : ℕ, j ≠ 0 → ratQ ^ j ≠ 1 := fun j hj h => by
    have h1 : (ratQ : RatFunc ℚ) ^ j = 1 := by rw [← Units.val_pow_eq_pow_val, h, Units.val_one]
    refine hj (qz_ratQ_injective ?_)
    have hne : (ratQ : RatFunc ℚ) - 1 ≠ 0 := fun h0 => by
      have h2 : (ratQ : RatFunc ℚ) = 1 := sub_eq_zero.1 h0
      have h3 : qz ratQ ((2 : ℕ) : ℤ) = 2 := by rw [qz_natCast]; simp [h2]
      have h4 := congrArg natDegree (RatFunc.algebraMap_injective ℚ
        (show algebraMap ℚ[X] (RatFunc ℚ) X = algebraMap ℚ[X] (RatFunc ℚ) 1 by
          rw [RatFunc.algebraMap_X, map_one]; exact h2))
      simp at h4
    refine mul_left_cancel₀ hne ?_
    have h5 := sub_one_mul_qz ratQ j
    have h6 := sub_one_mul_qz ratQ 0
    rw [h1] at h5
    rw [pow_zero] at h6
    exact add_right_cancel (h5.trans h6.symm)
  intro h
  rcases Int.natAbs_eq k with h1 | h1
  · rw [h1, zpow_natCast] at h; exact hnat _ (Int.natAbs_ne_zero.2 hk) h
  · rw [h1, zpow_neg, zpow_natCast, inv_eq_one] at h; exact hnat _ (Int.natAbs_ne_zero.2 hk) h

theorem ev_ratQ_ne_zero {P : ℤ[X]} (hP : P ≠ 0) : ev (ratQ : RatFunc ℚ) P ≠ 0 := by
  have h : ev (ratQ : RatFunc ℚ) =
      (algebraMap ℚ[X] (RatFunc ℚ)).comp (mapRingHom (Int.castRingHom ℚ)) := by
    refine Polynomial.ringHom_ext (fun a => by simp) ?_
    rw [ev_X, RingHom.comp_apply, coe_mapRingHom, map_X, RatFunc.algebraMap_X]; rfl
  rw [h]
  refine (map_ne_zero_iff _ (RatFunc.algebraMap_injective ℚ)).2 ?_
  exact (Polynomial.map_ne_zero_iff (Int.cast_injective (α := ℚ))).2 hP

/-- Over `ℚ(q)` the transform of every vertex cone has a value at `q^ℓ`. -/
theorem exists_value {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (i : Fin n) :
    ∃ ρ : RatFunc ℚ, HasValue (wt ratQ ℓ) (ind (· ∈ vertexCone s i)) ρ := by
  obtain ⟨N, hN, -⟩ := exists_denominator hs i
  have h0 := wt_denominator (R := RatFunc ℚ) hℓ ratQ_zpow_ne_one i
  exact ⟨_, _, N, h0, hN, div_mul_cancel₀ (wt ratQ ℓ N) h0⟩

/-- **Chapoton's theorem.** Let `s` list the vertices of a lattice polytope and let the integral form
`ℓ` be non-negative at the vertices, with largest value `m`, and take different values at the ends of
every edge. There is a polynomial `L` over `ℚ(q)` with `L([t]) = Σ q^ℓ(x)`, over the lattice points
`x` of the `t`-fold polytope, for every `t ≥ 0`. It is unique and has degree `m`. A product of
factors `1 - q^j` with `1 ≤ j ≤ m` clears the denominators of its coefficients, so these have poles
only at roots of unity of order at most `m`. The source prints "less than `m`", which fails for the
segment `[0, 2]`.
Cited result: arxiv-1301.1844v2#theorem:2.1 (corrected: poles of order at most `m`) -/
theorem chapoton {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {m : ℕ}
    (hm : IsGreatest (Set.range fun i => ℓ (s i)) m) :
    ∃ L : (RatFunc ℚ)[X], (∀ t : ℕ, L.eval (qz ratQ t) = weight s ℓ ratQ t) ∧
      (∀ L' : (RatFunc ℚ)[X], (∀ t : ℕ, L'.eval (qz ratQ t) = weight s ℓ ratQ t) → L' = L) ∧
      L.natDegree = m ∧
      ∃ J : Multiset ℕ, (∀ j ∈ J, 1 ≤ j ∧ j ≤ m) ∧ ∀ c, ∃ P : ℤ[X],
        L.coeff c * (J.map fun j => 1 - (ratQ : RatFunc ℚ) ^ j).prod =
          ev (ratQ : RatFunc ℚ) P := by
  obtain ⟨⟨i, hi⟩, hmax⟩ := hm
  have hi : ℓ (s i) = m := hi
  have hmax : ∀ k, ℓ (s k) ≤ ℓ (s i) := fun k => hi ▸ hmax ⟨k, rfl⟩
  have htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i) := fun k hk =>
    lt_of_le_of_ne (hmax k) (hℓ i k (mem_nbrs.1 hk)).symm
  choose ρ hρ using exists_value hs hℓ
  have hL : ∀ t : ℕ, (vertexPoly s ℓ ratQ ρ).eval (qz ratQ t) = weight s ℓ ratQ t := fun t => by
    rw [eval_vertexPoly, beckKunze i.pos hs hpos hρ]
  have hρi : ρ i ≠ 0 := fun h0 => by
    obtain ⟨P, hP, hP0⟩ := exists_poly_mul hs i (hρ i)
    rw [h0, zero_mul] at hP
    exact ev_ratQ_ne_zero (hP0 htop) hP.symm
  refine ⟨_, hL, fun L' hL' => ?_, ?_, ∑ i, (nbrs s i).val.map fun k => (ℓ (s k) - ℓ (s i)).natAbs,
    fun j hj => ?_, fun c => ?_⟩
  · refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective qz_ratQ_injective).mono ?_)
    rintro _ ⟨t, rfl⟩
    exact (hL' t).trans (hL t).symm
  · refine natDegree_vertexPoly hs (fun h => ratQ_zpow_ne_one 1 one_ne_zero ?_) hi htop hmax hpos hρi
    rw [zpow_one]; exact Units.ext h
  · obtain ⟨i', -, hj⟩ := Multiset.mem_sum.1 hj
    obtain ⟨k, hk, rfl⟩ := Multiset.mem_map.1 hj
    have h1 := hℓ i' k (mem_nbrs.1 hk)
    have h2 := hpos i'; have h3 := hpos k; have h4 := hmax i'; have h5 := hmax k
    omega
  · obtain ⟨P, hP⟩ := coeff_vertexPoly_mul hs hρ c
    refine ⟨P, ?_⟩
    rw [← hP]
    congr 1
    rw [← Multiset.coe_mapAddMonoidHom, map_sum, Multiset.prod_sum]
    refine prod_congr rfl fun i _ => ?_
    rw [Multiset.coe_mapAddMonoidHom, Multiset.map_map]; rfl

end MathlibExt.QEhrhartPolynomial
