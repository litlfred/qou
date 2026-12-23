/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticePolytopeQReciprocity

/-!
# The `q`-Ehrhart quasi-polynomial of a rational polytope

Let `P` be a lattice polytope of dimension `D` with vertices `sᵢ`, and let `ℓ` be an integral linear
form that is non-negative at the vertices, with largest value `m`, and takes different values at the
ends of every edge. For a rational number `T` put `W(T) = Σ q^ℓ(x)`, over the lattice points of `T P`.
A rational polytope `Q` with denominator `p` is `P / p`, and `W(k + r / p)` is the weighted count of
`(k p + r) Q`. So the statements below, for a fixed rational `u ≥ 0`, are the statements about
rational polytopes in Beck and Kunze, arXiv 2505.22900; the case `u = 0` is that of lattice polytopes.

* `quasiPolynomial` (Theorems 1, 9 and 12): there is exactly one polynomial `L` over `ℚ(q)` with
  `L([k]) = W(u + k)` for all `k ≥ 0`, and `L([-k]) = (-1)^D W°(k - u, q⁻¹)` for `k > u`. If the
  affine hull of `u P` contains a lattice point, then `L` has degree `m`; if not, then `L = 0`. This
  condition is missing in the printed Theorem 9. It holds when `u` is an integer or `D = d`.
* `exists_poly_mul_at` (Theorem 3): if `gₖ` is a lattice vector along the edge from `sᵢ` to `sₖ`, then
  the denominator of the value `ρᵢ` divides `∏ₖ (1 - q^|ℓ(gₖ)|)`. The sharpest choice is the
  primitive vector, which exists by `exists_primitive_directions`.
* `coeff_vertexPoly`, `coeff_top` (Corollaries 4 and 5): the coefficients.
* `eval_limit` (Corollaries 6 and 10): `L(1 / (1 - q))` is `ρᵢ` if `ℓ(sᵢ) = 0`, and `0` if `ℓ` has no
  zero among the vertices. The printed statement asks instead whether the origin is a vertex.
  `limit_ne_zero` shows that it fails for every lattice polytope with a vertex `sᵢ ≠ 0` at which
  `ℓ` vanishes.
* `coeff_zero_eq` (Corollaries 7 and 11): the constant term is `W(u)`, which is `1` for `u = 0`.
-/

set_option autoImplicit false

namespace MathlibExt.QEhrhartQuasiPolynomial

open Finset Polynomial LexMinimalCone GenericConeDecomposition LatticeFunctionTorsion
  BrionVertexCones ConeTransform LatticeConeCount PolytopeEdges LatticePolytopeVertexFormula
  PPartitionLinearExtension OrderPolytopeQEhrhart QEhrhartPolynomial LatticeConeReciprocity
  LatticePolytopeQReciprocity

variable {n d : ℕ}

/-! ### Primitive vectors along the edges -/

/-- `g` is not a proper multiple of a lattice vector. -/
def IsPrimitive (g : Fin d → ℤ) : Prop := ∀ (k : ℤ) (h : Fin d → ℤ), g = k • h → IsUnit k

theorem exists_primitive {v : Fin d → ℤ} (hv : v ≠ 0) :
    ∃ (c : ℕ) (g : Fin d → ℤ), 0 < c ∧ v = c • g ∧ IsPrimitive g := by
  obtain ⟨j, hj⟩ := Function.ne_iff.1 hv
  have hj : v j ≠ 0 := hj
  -- take the largest divisor
  let S : Set ℕ := {c | ∃ g : Fin d → ℤ, v = c • g}
  have hb : ∀ c ∈ S, c ≤ (v j).natAbs := by
    rintro c ⟨g, hg⟩
    refine Nat.le_of_dvd (Int.natAbs_pos.2 hj) (Int.natCast_dvd.1 ⟨g j, ?_⟩)
    have := congrFun hg j
    simpa using this
  have hne : S.Nonempty := ⟨1, v, (one_smul _ _).symm⟩
  obtain ⟨g, hg⟩ : sSup S ∈ S := Nat.sSup_mem hne ⟨_, hb⟩
  have hpos : 0 < sSup S := by
    refine Nat.pos_of_ne_zero fun h0 => hv ?_
    rw [hg, h0, zero_smul]
  refine ⟨sSup S, g, hpos, hg, fun k h hk => ?_⟩
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hv (by rw [hg, hk, zero_smul, smul_zero])
  have h1 : sSup S * k.natAbs ∈ S := by
    refine ⟨k.sign • h, ?_⟩
    rw [hg, hk, mul_smul, ← natCast_zsmul (k.sign • h) k.natAbs, smul_smul, mul_comm,
      Int.sign_mul_natAbs]
  have h2 := le_csSup ⟨_, hb⟩ h1
  have h3 : k.natAbs ≤ 1 := Nat.le_of_mul_le_mul_left (by rwa [mul_one]) hpos
  have h4 := Int.natAbs_pos.2 hk0
  exact Int.isUnit_iff_natAbs_eq.2 (le_antisymm h3 h4)

theorem ne_of_mem_nbrs {s : Fin n → Fin d → ℤ} {i k : Fin n} (hk : k ∈ nbrs s i) : k ≠ i := by
  have h := mem_nbrs.1 hk
  exact h.1.symm

/-- There are primitive lattice vectors along the edges at every vertex. -/
theorem exists_primitive_directions {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) (i : Fin n) :
    ∃ g, IsEdgeDirection s i g ∧ ∀ k ∈ nbrs s i, IsPrimitive (g k) := by
  have h : ∀ k ∈ nbrs s i, ∃ g, (∃ c : ℕ, 0 < c ∧ s k - s i = c • g) ∧ IsPrimitive g :=
    fun k hk => by
      obtain ⟨c, g, h1, h2, h3⟩ :=
        exists_primitive (sub_ne_zero.2 (hs.1.ne (ne_of_mem_nbrs hk)))
      exact ⟨g, ⟨c, h1, h2⟩, h3⟩
  choose! g h1 h2 using h
  exact ⟨g, h1, h2⟩

/-! ### Lattice points of the affine hull -/

/-- The lattice points of the affine hull of `u P`. -/
def affinePts (s : Fin n → Fin d → ℤ) (u : ℚ) : Set (Fin d → ℤ) :=
  {x | ∃ a : Fin n → ℚ, ∑ k, a k = u ∧ comb (ratPts s) a = rat x}

/-- The cone `u sᵢ + Kᵢ` contains a lattice point if and only if the affine hull of `u P` does. -/
theorem coneAt_nonempty_iff {s : Fin n → Fin d → ℤ} {i : Fin n} {u : ℚ} :
    (coneAt s i u).Nonempty ↔ (affinePts s u).Nonempty := by
  constructor
  · rintro ⟨x, a, -, hax⟩
    refine ⟨x, a + (u - ∑ k, a k) • e i, ?_, ?_⟩
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, sum_add_distrib, ← mul_sum, sum_e]
      ring
    · rw [comb_diff] at hax
      rw [comb_add, comb_smul, comb_single, sub_smul, ← sub_add_cancel (rat x) (u • ratPts s i),
        ← hax]
      abel
  · rintro ⟨x, a, ha, hax⟩
    obtain ⟨N, hN⟩ := exists_nat_ge (∑ k, |a k|)
    refine ⟨x + N • ∑ k, (s k - s i), fun k => a k + N, fun k => ?_, ?_⟩
    · have h1 := single_le_sum (fun k _ => abs_nonneg (a k)) (mem_univ k)
      have h2 := neg_abs_le (a k)
      show 0 ≤ a k + N
      linarith
    · have h1 : rat (∑ k, (s k - s i)) = ∑ k, diff (ratPts s) i k := by
        rw [map_sum]; exact sum_congr rfl fun k _ => map_sub _ _ _
      have h2 : comb (diff (ratPts s) i) (fun k => a k + N) =
          comb (diff (ratPts s) i) a + (N : ℚ) • ∑ k, diff (ratPts s) i k := by
        simp only [comb, add_smul, sum_add_distrib, smul_sum]
      rw [h2, map_add, map_nsmul, h1, comb_diff, hax, ha, Nat.cast_smul_eq_nsmul]
      abel

/-- For an integral `u` the affine hull contains lattice points. -/
theorem affinePts_intCast_nonempty (hn : 0 < n) (s : Fin n → Fin d → ℤ) (k : ℤ) :
    (affinePts s k).Nonempty := by
  refine ⟨k • s ⟨0, hn⟩, (k : ℚ) • e ⟨0, hn⟩, by simp [← mul_sum, sum_e], ?_⟩
  rw [comb_smul, comb_single, map_zsmul, ← Int.cast_smul_eq_zsmul ℚ]; rfl

/-- If the cone over the polytope spans the space, every affine hull contains all lattice points. -/
theorem affinePts_eq_univ {s : Fin n → Fin d → ℤ} (hs : Spans (vec s) univ) (u : ℚ) :
    affinePts s u = Set.univ := by
  refine Set.eq_univ_of_forall fun x => ?_
  obtain ⟨a, -, ha⟩ := hs (rat x, u)
  rw [comb_ratPts, Prod.mk.injEq] at ha
  exact ⟨a, ha.2, ha.1⟩

/-! ### The poles of the vertex contributions -/

variable {R : Type*} [CommRing R]

theorem ratForm_comb_rat (ℓ : (Fin d → ℤ) →+ ℤ) (g : Fin n → Fin d → ℤ) (a : Fin n → ℚ) :
    ratForm ℓ (comb (fun k => rat (g k)) a) = ∑ k, a k * (ℓ (g k) : ℚ) := by
  rw [comb, map_sum]
  exact sum_congr rfl fun k _ => by rw [map_smul, ratForm_rat, smul_eq_mul]

/-- The sum of the drops of `ℓ` along the vectors that descend. -/
def dropAlong (ℓ : (Fin d → ℤ) →+ ℤ) (g : Fin n → Fin d → ℤ) (J : Finset (Fin n)) : ℕ :=
  ∑ k ∈ J, (-ℓ (g k)).toNat

theorem neg_dropAlong_le {ℓ : (Fin d → ℤ) →+ ℤ} {g : Fin n → Fin d → ℤ} {J : Finset (Fin n)}
    {y : Fin d → ℚ} (hy : InZonotope (fun k => rat (g k)) J y) :
    0 ≤ ratForm ℓ y + dropAlong ℓ g J := by
  obtain ⟨a, ha, h01, rfl⟩ := hy
  have h1 : ratForm ℓ (comb (fun k => rat (g k)) a) = ∑ k ∈ J, a k * (ℓ (g k) : ℚ) := by
    rw [ratForm_comb_rat]
    exact (sum_subset (subset_univ _) fun k _ hk => by rw [ha k hk, zero_mul]).symm
  rw [h1, dropAlong, Nat.cast_sum, ← sum_add_distrib]
  refine sum_nonneg fun k _ => ?_
  have h3 : ((-ℓ (g k) : ℤ) : ℚ) ≤ ((-ℓ (g k)).toNat : ℚ) := by exact_mod_cast Int.self_le_toNat _
  have h4 : (0 : ℚ) ≤ ((-ℓ (g k)).toNat : ℚ) := Nat.cast_nonneg _
  have h5 := h01 k
  push_cast at h3 ⊢
  nlinarith

theorem exists_sign_along (ℓ : (Fin d → ℤ) →+ ℤ) (g : Fin n → Fin d → ℤ) (J : Finset (Fin n))
    (q : Rˣ) : ∃ c : ℕ, (q : R) ^ dropAlong ℓ g J * wt q ℓ (∏ k ∈ J, (1 - mon (g k))) =
      (-1) ^ c * ∏ k ∈ J, (1 - (q : R) ^ (ℓ (g k)).natAbs) := by
  refine ⟨∑ k ∈ J, if ℓ (g k) < 0 then 1 else 0, ?_⟩
  rw [dropAlong, ← prod_pow_eq_pow_sum, map_prod, ← prod_mul_distrib, ← prod_pow_eq_pow_sum,
    ← prod_mul_distrib]
  refine prod_congr rfl fun k _ => ?_
  rw [map_sub, map_one, wt_mon]
  split_ifs with h
  · obtain ⟨j, hj⟩ : ∃ j : ℕ, -ℓ (g k) = j := ⟨_, (Int.toNat_of_nonneg (by omega)).symm⟩
    rw [hj, Int.toNat_natCast, show ℓ (g k) = -(j : ℤ) by omega, Int.natAbs_neg,
      Int.natAbs_natCast, mul_sub, mul_one, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
      ← zpow_natCast, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
    ring
  · obtain ⟨j, hj⟩ : ∃ j : ℕ, ℓ (g k) = j := ⟨_, (Int.toNat_of_nonneg (by omega)).symm⟩
    rw [show (-ℓ (g k)).toNat = 0 by omega, hj, Int.natAbs_natCast, zpow_natCast,
      Units.val_pow_eq_pow_val, pow_zero, pow_zero]

/-- Where `ℓ` is largest on the support of a function, vectors along which `ℓ` descends do not
change the function. -/
theorem act_prod_of_top {ℓ : (Fin d → ℤ) →+ ℤ} {g : Fin n → Fin d → ℤ} {f : (Fin d → ℤ) → ℤ}
    {M : ℤ} (hf : ∀ x, M < ℓ x → f x = 0) (J : Finset (Fin n)) (hJ : ∀ k ∈ J, ℓ (g k) < 0) :
    ∀ x, M ≤ ℓ x → act (∏ k ∈ J, (1 - mon (g k))) f x = f x := by
  induction J using Finset.induction_on with
  | empty => intro x _; rw [prod_empty, map_one]; rfl
  | insert j J hj ih =>
    intro x hx
    have ih := ih fun k hk => hJ k (mem_insert_of_mem hk)
    have h1 : M < ℓ (x - g j) := by
      have := hJ j (mem_insert_self _ _)
      rw [map_sub]; omega
    rw [prod_insert hj, act_mul, act_one_sub_mon, ih x hx, ih _ h1.le, hf _ h1, sub_zero]

/-- On the cone at a vertex all of whose edges descend, `ℓ` is at most `u ℓ(sᵢ)`. -/
theorem le_of_mem_coneAt {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    {i : Fin n} (htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) {u : ℚ} {x : Fin d → ℤ}
    (hx : x ∈ coneAt s i u) : (ℓ x : ℚ) ≤ u * ℓ (s i) := by
  obtain ⟨a, ha0, ha1, hax⟩ := exists_edge_comb hs.inj hs.2 i hx
  have h1 := congrArg (ratForm ℓ) hax
  rw [ratForm_comb, map_sub, map_smul, ratPts, ratForm_rat, ratForm_rat, smul_eq_mul] at h1
  have h2 : ∑ k, a k * ((ℓ (s k) - ℓ (s i) : ℤ) : ℚ) ≤ 0 := sum_nonpos fun k _ => by
    by_cases hk : IsEdge (ratPts s) i k
    · exact mul_nonpos_of_nonneg_of_nonpos (ha0 k)
        (by exact_mod_cast (sub_neg.2 (htop k (mem_nbrs.2 hk))).le)
    · rw [ha1 k hk, zero_mul]
  linarith

/-- **The poles of the vertex contributions** (Beck and Kunze, Theorem 3, also for a rational apex).
Let `gₖ` be lattice vectors along the edges at `sᵢ`. Then `ρᵢ ∏ₖ (1 - q^|ℓ(gₖ)|)` is a polynomial in
`q` with integer coefficients. It is non-zero if all edges at `sᵢ` descend and the affine hull of
`u P` contains a lattice point. -/
theorem exists_poly_mul_at [IsDomain R] {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {i : Fin n} {g : Fin n → Fin d → ℤ}
    (hg : IsEdgeDirection s i g) {u : ℚ} (hu : 0 ≤ u * ℓ (s i)) {ρ : R}
    (hρ : HasValue (wt q ℓ) (ind (· ∈ coneAt s i u)) ρ) :
    ∃ P : ℤ[X], ρ * ∏ k ∈ nbrs s i, (1 - (q : R) ^ (ℓ (g k)).natAbs) = ev (q : R) P ∧
      ((∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) → (affinePts s u).Nonempty → P ≠ 0) := by
  obtain ⟨N, hN, hsupp⟩ := exists_denominator_at hs hg u
  obtain ⟨c, hc⟩ := exists_sign_along ℓ g (nbrs s i) q
  have hval := value_mul_eq hρ hN
  set δ := dropAlong ℓ g (nbrs s i)
  have hnonneg : ∀ x, N x ≠ 0 → 0 ≤ ℓ x + δ := fun x hx => by
    have h1 := neg_dropAlong_le (ℓ := ℓ) (hsupp x hx)
    rw [map_sub, map_smul, ratPts, ratForm_rat, ratForm_rat, smul_eq_mul] at h1
    have h2 : (0 : ℚ) ≤ ℓ x + δ := by linarith
    exact_mod_cast h2
  let P : ℤ[X] := ∑ x ∈ N.support, C (N x) * X ^ (ℓ x + δ).toNat
  have hP : ev (q : R) P = (q : R) ^ δ * wt q ℓ N := by
    rw [wt_apply, mul_sum, map_sum]
    refine sum_congr rfl fun x hx => ?_
    have h0 := hnonneg x (Finsupp.mem_support_iff.1 hx)
    rw [map_mul, map_pow, ev_X, ev_C, ← Units.val_pow_eq_pow_val, ← zpow_natCast,
      Int.toNat_of_nonneg h0, zpow_add, Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val]
    ring
  refine ⟨(-1) ^ c * P, ?_, fun htop hne h0 => ?_⟩
  · have hsq : ((-1 : R) ^ c) * (-1) ^ c = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
    rw [map_mul, map_pow, map_neg, map_one, hP, ← hval]
    linear_combination (-(ρ * ∏ k ∈ nbrs s i, (1 - (q : R) ^ (ℓ (g k)).natAbs))) * hsq -
      (-1) ^ c * ρ * hc
  · have hP0 : P = 0 := (mul_eq_zero.1 h0).resolve_left (pow_ne_zero _ (by norm_num))
    -- the largest value of `ℓ` on the cone
    obtain ⟨M, ⟨x₀, hx₀, hx₀M⟩, hM⟩ : ∃ M, IsGreatest (ℓ '' coneAt s i u) M := by
      refine Int.exists_greatest_of_bdd ⟨⌊u * ℓ (s i)⌋, ?_⟩ ?_
      · rintro _ ⟨x, hx, rfl⟩
        exact Int.le_floor.2 (le_of_mem_coneAt hs htop hx)
      · obtain ⟨x, hx⟩ := (coneAt_nonempty_iff (i := i)).2 hne
        exact ⟨_, x, hx, rfl⟩
    have hgneg : ∀ k ∈ nbrs s i, ℓ (g k) < 0 := fun k hk => by
      obtain ⟨c, hc, h⟩ := hg k hk
      have h1 := congrArg ℓ h
      rw [map_sub, map_nsmul, nsmul_eq_mul] at h1
      have h2 := htop k hk
      have h3 : (0 : ℤ) < c := by exact_mod_cast hc
      by_contra h4
      have := mul_nonneg h3.le (not_lt.1 h4)
      omega
    have hNtop : ∀ x, M ≤ ℓ x → N x = ind (· ∈ coneAt s i u) x := fun x hx => by
      rw [← congrFun hN x]
      exact act_prod_of_top (fun y hy => ind_of_not fun h => absurd (hM ⟨y, h, rfl⟩) (not_le.2 hy))
        _ hgneg x hx
    have hx₀N : N x₀ = 1 := by rw [hNtop x₀ hx₀M.ge, ind_of hx₀]
    have hM0 := hnonneg x₀ (by rw [hx₀N]; exact one_ne_zero)
    have hcoef : 0 < P.coeff (M + δ).toNat := by
      rw [finset_sum_coeff]
      refine sum_pos' (fun x hx => ?_)
        ⟨x₀, Finsupp.mem_support_iff.2 (by rw [hx₀N]; exact one_ne_zero), ?_⟩
      · have h1 := hnonneg x (Finsupp.mem_support_iff.1 hx)
        rw [coeff_C_mul, coeff_X_pow]
        split_ifs with h
        · have h2 : ℓ x = M := by omega
          rw [mul_one, hNtop x h2.ge]
          exact Set.indicator_nonneg (fun _ _ => zero_le_one) _
        · rw [mul_zero]
      · rw [hx₀M, coeff_C_mul_X_pow, if_pos rfl, hx₀N]; exact one_pos
    rw [hP0, coeff_zero] at hcoef
    exact lt_irrefl _ hcoef

end MathlibExt.QEhrhartQuasiPolynomial
