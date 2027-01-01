/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticePolytopeQReciprocity

/-!
# The `q`-Ehrhart quasi-polynomial of a rational polytope

Let `P` be a lattice polytope of dimension `D` with vertices `sᵢ`, and let `ℓ` be an integral linear
form that is non-negative at the vertices, with largest value `m`, and takes different values at the
ends of every edge. For a rational number `T` put `W(T) = Σ q^ℓ(x)`, over the lattice points of
`T P`. A rational polytope `Q` with denominator `p` is `P / p`, and `W(k + r / p)` is the weighted
count of `(k p + r) Q`. So the statements below, for a fixed rational `u ≥ 0`, are the statements
about rational polytopes in Beck and Kunze, arXiv 2505.22900; the case `u = 0` is that of lattice
polytopes.

* `quasiPolynomial` (Theorems 1, 9 and 12): there is exactly one polynomial `L` over `ℚ(q)` with
  `L([k]) = W(u + k)` for all `k ≥ 0`, and `L([-k]) = (-1)^D W°(k - u, q⁻¹)` for `k > u`. If the
  affine hull of `u P` contains a lattice point, then `L` has degree `m`; if not, then `L = 0`. This
  condition is missing in the printed Theorem 9. It holds when `u` is an integer or `D = d`.
* `exists_poly_mul_at` (Theorem 3): if `gₖ` is a lattice vector along the edge from `sᵢ` to `sₖ`,
  then the denominator of the value `ρᵢ` divides `∏ₖ (1 - q^|ℓ(gₖ)|)`. The sharpest choice is the
  primitive vector, which exists by `exists_primitive_directions`.
* `coeff_vertexPoly`, `coeff_top` (Corollaries 4 and 5): the coefficients.
* `eval_limit` (Corollaries 6 and 10): `L(1 / (1 - q))` is `ρᵢ` if `ℓ(sᵢ) = 0`, and `0` if `ℓ` has
  no zero among the vertices. The printed statement asks instead whether the origin is a vertex.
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
  have hnonneg : ∀ x, N.coeff x ≠ 0 → 0 ≤ ℓ x + δ := fun x hx => by
    have h1 := neg_dropAlong_le (ℓ := ℓ) (hsupp x hx)
    rw [map_sub, map_smul, ratPts, ratForm_rat, ratForm_rat, smul_eq_mul] at h1
    have h2 : (0 : ℚ) ≤ ℓ x + δ := by linarith
    exact_mod_cast h2
  let P : ℤ[X] := ∑ x ∈ N.coeff.support, C (N.coeff x) * X ^ (ℓ x + δ).toNat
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
    have hNtop : ∀ x, M ≤ ℓ x → N.coeff x = ind (· ∈ coneAt s i u) x := fun x hx => by
      rw [← congrFun hN x]
      exact act_prod_of_top (fun y hy => ind_of_not fun h => absurd (hM ⟨y, h, rfl⟩) (not_le.2 hy))
        _ hgneg x hx
    have hx₀N : N.coeff x₀ = 1 := by rw [hNtop x₀ hx₀M.ge, ind_of hx₀]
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

/-! ### The coefficients and the two special values -/

/-- **Beck and Kunze, Corollary 4.** The coefficient of `x^c` is
`(q - 1)^c Σᵢ binom(ℓ(sᵢ), c) ρᵢ`. -/
theorem coeff_vertexPoly (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (ρ : Fin n → R)
    (c : ℕ) : (vertexPoly s ℓ q ρ).coeff c =
      ((q : R) - 1) ^ c * ∑ i, ((ℓ (s i)).toNat.choose c : R) * ρ i := by
  rw [vertexPoly, finset_sum_coeff, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  have h : (C ((q : R) - 1) * X + 1) ^ (ℓ (s i)).toNat =
      ((X + 1) ^ (ℓ (s i)).toNat).comp (C ((q : R) - 1) * X) := by simp
  rw [coeff_C_mul, h, comp_C_mul_X_coeff, coeff_X_add_one_pow]
  ring

/-- **Beck and Kunze, Corollary 5.** If `ℓ` has its largest value `m` at `sᵢ`, the coefficient of
`x^m` is `(q - 1)^m ρᵢ`. -/
theorem coeff_top {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (q : Rˣ) (ρ : Fin n → R) {i : Fin n} {m : ℕ} (hm : ℓ (s i) = m)
    (htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i)) (hmax : ∀ k, ℓ (s k) ≤ ℓ (s i))
    (hpos : ∀ k, 0 ≤ ℓ (s k)) :
    (vertexPoly s ℓ q ρ).coeff m = ((q : R) - 1) ^ m * ρ i := by
  rw [coeff_vertexPoly, sum_eq_single_of_mem i (mem_univ i) fun k _ hk => ?_, hm,
    Int.toNat_natCast, Nat.choose_self, Nat.cast_one, one_mul]
  have h1 := lt_of_ne_top hs htop hmax hk
  have h2 := hpos k
  rw [Nat.choose_eq_zero_of_lt (by omega), Nat.cast_zero, zero_mul]

/-- `ℓ` has at most one zero among the vertices. -/
theorem eq_of_zero {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {i k : Fin n} (hi : ℓ (s i) = 0)
    (hk : ℓ (s k) = 0) : k = i := by
  by_contra hne
  have h1 := lt_of_ne_top hs (ℓ := -ℓ) (i := i) (fun j hj => ?_) (fun j => ?_) hne
  · rw [AddMonoidHom.neg_apply, AddMonoidHom.neg_apply, hi, hk] at h1
    exact lt_irrefl _ h1
  · have h2 := hℓ i j (mem_nbrs.1 hj)
    have h3 := hpos j
    rw [AddMonoidHom.neg_apply, AddMonoidHom.neg_apply]; omega
  · have h3 := hpos j
    rw [AddMonoidHom.neg_apply, AddMonoidHom.neg_apply]; omega

/-- **Beck and Kunze, Corollaries 6 and 10, corrected.** At `x = 1 / (1 - q)` the polynomial has the
value `ρᵢ` if `ℓ(sᵢ) = 0`, and `0` if `ℓ` is positive at all vertices. -/
theorem eval_limit {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {q : Rˣ} (ρ : Fin n → R) {x : R}
    (hx : x * (1 - (q : R)) = 1) :
    (∀ i, ℓ (s i) = 0 → (vertexPoly s ℓ q ρ).eval x = ρ i) ∧
      ((∀ i, ℓ (s i) ≠ 0) → (vertexPoly s ℓ q ρ).eval x = 0) := by
  have h0 : ((q : R) - 1) * x + 1 = 0 := by linear_combination -hx
  have hterm : ∀ k, ℓ (s k) ≠ 0 → ρ k * (((q : R) - 1) * x + 1) ^ (ℓ (s k)).toNat = 0 :=
    fun k hk => by
      have := hpos k
      rw [h0, zero_pow (by omega), mul_zero]
  constructor
  · intro i hi
    rw [eval_vertexPoly, sum_eq_single_of_mem i (mem_univ i) fun k _ hk =>
      hterm k fun hk0 => hk (eq_of_zero hs hℓ hpos hi hk0), hi, Int.toNat_zero, pow_zero, mul_one]
  · intro h
    rw [eval_vertexPoly]
    exact sum_eq_zero fun k _ => hterm k (h k)

/-! ### Over `ℚ(q)` -/

/-- Over `ℚ(q)` every cone `u sᵢ + Kᵢ` has a value at `q^ℓ`. -/
theorem exists_value_at {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (u : ℚ) (i : Fin n) :
    ∃ ρ : RatFunc ℚ, HasValue (wt ratQ ℓ) (ind (· ∈ coneAt s i u)) ρ := by
  obtain ⟨N, hN, -⟩ := exists_denominator_at hs (isEdgeDirection_sub s i) u
  have h0 := wt_denominator (R := RatFunc ℚ) hℓ ratQ_zpow_ne_one i
  exact ⟨_, _, N, h0, hN, div_mul_cancel₀ (wt ratQ ℓ N) h0⟩

theorem wt_inv_neg (q : Rˣ) (ℓ : (Fin d → ℤ) →+ ℤ) : wt q⁻¹ (-ℓ) = wt q ℓ := by
  refine RingHom.ext fun N => ?_
  rw [wt_apply, wt_apply]
  simp only [AddMonoidHom.neg_apply, inv_zpow, zpow_neg, inv_inv]

theorem ev_ratQ_inv_ne_zero {P : ℤ[X]} (hP : P ≠ 0) :
    ev ((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) P ≠ 0 := by
  letI : Invertible ((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) := ⟨ratQ, by simp, by simp⟩
  have h := eval₂_reverse_mul_pow (Int.castRingHom (RatFunc ℚ))
    ((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) P
  show eval₂ _ _ P ≠ 0
  rw [← h]
  exact mul_ne_zero (ev_ratQ_ne_zero (mt reverse_eq_zero.1 hP)) (pow_ne_zero _ (Units.ne_zero _))

/-- At a vertex where `ℓ` vanishes the value `ρᵢ` is not zero. -/
theorem value_ne_zero_of_zero {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {i : Fin n}
    (hi : ℓ (s i) = 0) {u : ℚ} (hu : (affinePts s u).Nonempty) {ρ : RatFunc ℚ}
    (hρ : HasValue (wt ratQ ℓ) (ind (· ∈ coneAt s i u)) ρ) : ρ ≠ 0 := by
  rw [← wt_inv_neg] at hρ
  obtain ⟨P, hP, hP0⟩ := exists_poly_mul_at hs (isEdgeDirection_sub s i)
    (by rw [AddMonoidHom.neg_apply, hi]; simp) hρ
  intro h0
  rw [h0, zero_mul] at hP
  refine ev_ratQ_inv_ne_zero (hP0 (fun k hk => ?_) hu) hP.symm
  have h1 := hℓ i k (mem_nbrs.1 hk)
  have h2 := hpos k
  rw [AddMonoidHom.neg_apply, AddMonoidHom.neg_apply]; omega

theorem ratQ_ne_one : (ratQ : RatFunc ℚ) ≠ 1 := fun h =>
  ratQ_zpow_ne_one 1 one_ne_zero (by rw [zpow_one]; exact Units.ext h)

/-- **The `q`-Ehrhart quasi-polynomial** (Beck and Kunze, Theorems 1, 3, 9 and 12). Let `s` list the
vertices of a lattice polytope `P` of dimension `D`, let the integral form `ℓ` be non-negative at
the vertices, with largest value `m`, and take different values at the ends of every edge, and let
`u ≥ 0` be rational. There is a polynomial `L` over `ℚ(q)` such that

* `L([k])` is the sum of `q^ℓ(x)` over the lattice points `x` of `(u + k) P`, for every `k ≥ 0`, and
  `L` is the only polynomial with this property;
* `L` has degree `m` if the affine hull of `u P` contains a lattice point, and `L = 0` if not;
* `L([-k])` is `(-1)^D` times the sum of `q^(-ℓ(x))` over the lattice points of the relative
  interior of `(k - u) P`, for every `k > u`;
* `∏ (1 - q^|ℓ(g)|)` clears the denominators of the coefficients, where the product runs over all
  edges at all vertices and `g` is any chosen lattice vector along the edge;
* the constant term is the sum of `q^ℓ(x)` over the lattice points of `u P`. -/
theorem quasiPolynomial {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {m : ℕ}
    (hm : IsGreatest (Set.range fun i => ℓ (s i)) m) {u : ℚ} (hu : 0 ≤ u) :
    ∃ L : (RatFunc ℚ)[X], (∀ k : ℕ, L.eval (qz ratQ k) = weightAt s ℓ ratQ (u + k)) ∧
      (∀ L' : (RatFunc ℚ)[X],
        (∀ k : ℕ, L'.eval (qz ratQ k) = weightAt s ℓ ratQ (u + k)) → L' = L) ∧
      ((affinePts s u).Nonempty → L.degree = m) ∧ (¬ (affinePts s u).Nonempty → L = 0) ∧
      (∀ k : ℕ, u < k → L.eval (qz ratQ (-(k : ℤ))) =
        (-1) ^ dim s * interiorWeight s ℓ ratQ⁻¹ (k - u)) ∧
      (∀ g : Fin n → Fin n → Fin d → ℤ, (∀ i, IsEdgeDirection s i (g i)) → ∀ c, ∃ P : ℤ[X],
        L.coeff c * ∏ i, ∏ k ∈ nbrs s i, (1 - (ratQ : RatFunc ℚ) ^ (ℓ (g i k)).natAbs) =
          ev (ratQ : RatFunc ℚ) P) ∧
      L.coeff 0 = weightAt s ℓ ratQ u := by
  obtain ⟨⟨i, hi⟩, hmax⟩ := hm
  have hi : ℓ (s i) = m := hi
  have hmax : ∀ k, ℓ (s k) ≤ ℓ (s i) := fun k => hi ▸ hmax ⟨k, rfl⟩
  have htop : ∀ k ∈ nbrs s i, ℓ (s k) < ℓ (s i) := fun k hk =>
    lt_of_le_of_ne (hmax k) (hℓ i k (mem_nbrs.1 hk)).symm
  choose ρ hρ using exists_value_at hs hℓ u
  have hupos : ∀ i, 0 ≤ u * ℓ (s i) := fun i => mul_nonneg hu (by exact_mod_cast hpos i)
  have hev : ∀ k : ℤ, (vertexPoly s ℓ ratQ ρ).eval (qz ratQ k) =
      ∑ i, ρ i * ((ratQ ^ (k * ℓ (s i)) : (RatFunc ℚ)ˣ) : RatFunc ℚ) := fun k => by
    rw [eval_vertexPoly]
    refine sum_congr rfl fun i _ => ?_
    obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (hpos i)
    rw [sub_one_mul_qz_int, hj, Int.toNat_natCast, zpow_mul, zpow_natCast,
      Units.val_pow_eq_pow_val]
  have hL : ∀ k : ℕ, (vertexPoly s ℓ ratQ ρ).eval (qz ratQ k) = weightAt s ℓ ratQ (u + k) :=
    fun k => by
      have h := vertex_formula_at i.pos hs hρ (k := k) (by positivity)
      rw [hev, ← h, Int.cast_natCast]
  refine ⟨_, hL, fun L' hL' => ?_, fun hne => ?_, fun hne => ?_, fun k hk => ?_,
    fun g hg c => ?_, ?_⟩
  · refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective qz_ratQ_injective).mono ?_)
    rintro _ ⟨t, rfl⟩
    exact (hL' t).trans (hL t).symm
  · have hρi : ρ i ≠ 0 := fun h0 => by
      obtain ⟨P, hP, hP0⟩ := exists_poly_mul_at hs (isEdgeDirection_sub s i) (hupos i) (hρ i)
      rw [h0, zero_mul] at hP
      exact ev_ratQ_ne_zero (hP0 htop hne) hP.symm
    have h1 : (vertexPoly s ℓ ratQ ρ).coeff m ≠ 0 := by
      rw [coeff_top hs ratQ ρ hi htop hmax hpos]
      exact mul_ne_zero (pow_ne_zero _ (sub_ne_zero.2 ratQ_ne_one)) hρi
    have h2 : vertexPoly s ℓ ratQ ρ ≠ 0 := fun h => h1 (by rw [h, coeff_zero])
    rw [degree_eq_natDegree h2, natDegree_vertexPoly hs ratQ_ne_one hi htop hmax hpos hρi]
  · have h0 : ∀ i, ρ i = 0 := fun i => by
      have h1 : ind (· ∈ coneAt s i u) = 0 := funext fun x => ind_of_not fun hx =>
        hne (coneAt_nonempty_iff.1 ⟨x, hx⟩)
      have h2 := hρ i
      rw [h1] at h2
      exact h2.eq_zero_of_isTorsion _ isTorsion_zero
    rw [vertexPoly]
    exact sum_eq_zero fun i _ => by rw [h0 i, C_0, zero_mul]
  · have h := vertex_reciprocity_at i.pos hs hρ (k := -(k : ℤ)) (by push_cast; linarith)
    rw [hev, h]
    congr 2; push_cast; ring
  · choose P hP _ using fun i => exists_poly_mul_at hs (hg i) (hupos i) (hρ i)
    choose Q hQ using fun i => coeff_factor (R := RatFunc ℚ) ratQ (ℓ (s i)).toNat c
    refine ⟨∑ i, P i * Q i * ∏ k ∈ univ.erase i, ∏ l ∈ nbrs s k,
      (1 - (X : ℤ[X]) ^ (ℓ (g k l)).natAbs), ?_⟩
    have hE : ∀ k, ev (ratQ : RatFunc ℚ) (∏ l ∈ nbrs s k, (1 - (X : ℤ[X]) ^ (ℓ (g k l)).natAbs)) =
        ∏ l ∈ nbrs s k, (1 - (ratQ : RatFunc ℚ) ^ (ℓ (g k l)).natAbs) := fun k => by
      simp [map_prod]
    rw [vertexPoly, finset_sum_coeff, sum_mul, map_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [map_mul, map_mul, map_prod, prod_congr rfl fun k _ => hE k, ← hP, ← hQ, coeff_C_mul,
      ← mul_prod_erase univ _ (mem_univ i)]
    ring
  · have h := hL 0
    rwa [Nat.cast_zero, Nat.cast_zero, qz_zero, add_zero, ← coeff_zero_eq_eval_zero] at h

/-- **Beck and Kunze, Corollary 7.** For `u = 0` the sum over the lattice points of `u P` is `1`. -/
theorem coeff_zero_eq [Nontrivial R] (hn : 0 < n) (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ)
    (q : Rˣ) : weightAt s ℓ q 0 = 1 := by
  have h : dilatePts s 0 = {0} := by
    ext x
    rw [mem_dilatePts_iff hn le_rfl, inCone_ptAt_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨a, h0, h1, h2⟩
      have ha : a = 0 := funext fun k =>
        (sum_eq_zero_iff_of_nonneg fun k _ => h0 k).1 h1 k (mem_univ k)
      refine rat_injective ?_
      rw [← h2, ha, map_zero]; simp [comb]
    · rintro rfl
      exact ⟨0, fun _ => le_rfl, by simp, by simp [comb]⟩
  rw [weightAt, h, finsum_mem_singleton, map_zero, zpow_zero, Units.val_one]

/-- **The printed Corollary 6 fails** for every lattice polytope with a vertex `sᵢ` at which `ℓ`
vanishes, unless `sᵢ` is the origin: the value of the `q`-Ehrhart polynomial at `1 / (1 - q)` is not
zero, although the origin is not a vertex. -/
theorem limit_ne_zero {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {i : Fin n} (hi : ℓ (s i) = 0) (h0 : s i ≠ 0)
    {L : (RatFunc ℚ)[X]} (hL : ∀ t : ℕ, L.eval (qz ratQ t) = weight s ℓ ratQ t) :
    L.eval (1 / (1 - (ratQ : RatFunc ℚ))) ≠ 0 ∧ ∀ k, s k ≠ 0 := by
  have hq : (1 : RatFunc ℚ) - ratQ ≠ 0 := sub_ne_zero.2 ratQ_ne_one.symm
  choose ρ hρ using exists_value_at hs hℓ 0
  have h1 : L = vertexPoly s ℓ ratQ ρ := by
    refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective qz_ratQ_injective).mono ?_)
    rintro _ ⟨t, rfl⟩
    exact (hL t).trans (by
      rw [eval_vertexPoly, beckKunze i.pos hs hpos fun k => by rw [← coneAt_zero]; exact hρ k])
  refine ⟨?_, fun k hk => h0 ?_⟩
  · rw [h1, (eval_limit hs hℓ hpos ρ (div_mul_cancel₀ 1 hq)).1 i hi]
    have h2 := affinePts_intCast_nonempty i.pos s 0
    rw [Int.cast_zero] at h2
    exact value_ne_zero_of_zero hs hℓ hpos hi h2 (hρ i)
  · rw [← eq_of_zero hs hℓ hpos hi (k := k) (by rw [hk, map_zero])]; exact hk

end MathlibExt.QEhrhartQuasiPolynomial
