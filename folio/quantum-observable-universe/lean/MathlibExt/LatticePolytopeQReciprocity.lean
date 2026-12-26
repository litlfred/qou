/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticeConeReciprocity
import MathlibExt.QEhrhartPolynomial

/-!
# Brion's formula and reciprocity for rational dilates of a polytope

Let `P` be a lattice polytope of dimension `D` in `ℤᵈ`, with vertices `sᵢ`, and let `T` be a
rational number. The dilates `T P` with `T ≥ 0` are the rational polytopes. Let `Kᵢ` be the cone at
`sᵢ`.

* `brion`: for `T ≥ 0` the lattice points of `T P` have the transform `Σᵢ σ(T sᵢ + Kᵢ)` (Beck and
  Kunze, arXiv 2505.22900, Theorem 13). Values are taken at any ring homomorphism from the group
  ring to a domain that makes sense of the summands.
* `brion_interior`: for `T > 0` the sum `Σᵢ σ(-T sᵢ + Kᵢ)` is `(-1)^D` times the transform at `1/z`
  of the lattice points of the relative interior of `T P`.
* `vertex_reciprocity`, `chapoton_reciprocity`: with weights `q^ℓ(x)` and integral `T`, the
  polynomial `L` with `L([t]) = Σ q^ℓ(x)`, over the lattice points of `t P` for `t ≥ 0`, has
  `L([-t]) = (-1)^D Σ q^(-ℓ(x))`, over the lattice points of the relative interior of `t P`, for
  `t ≥ 1` (Chapoton, arXiv 1301.1844, Theorem 2.5).
-/

set_option autoImplicit false

namespace MathlibExt.LatticePolytopeQReciprocity

open Finset Polynomial LexMinimalCone GenericConeDecomposition LatticeFunctionTorsion
  BrionVertexCones LatticeConeCount PolytopeEdges LatticePolytopeVertexFormula
  PPartitionLinearExtension OrderPolytopeQEhrhart QEhrhartPolynomial LatticeConeReciprocity
open scoped Pointwise

variable {n d : ℕ}

/-! ### Rational dilates -/

/-- The lattice points of the dilate by a rational factor. -/
def dilatePts (s : Fin n → Fin d → ℤ) (T : ℚ) : Set (Fin d → ℤ) := {x | rat x ∈ T • hull (ratPts s)}

/-- The lattice points of the relative interior of the dilate: the combinations of the vertices with
positive coefficients of sum `T`. -/
def interiorPts (s : Fin n → Fin d → ℤ) (T : ℚ) : Set (Fin d → ℤ) :=
  {x | ∃ a : Fin n → ℚ, (∀ k, 0 < a k) ∧ ∑ k, a k = T ∧ comb (ratPts s) a = rat x}

/-- The lattice point `x` at the rational height `T`. -/
def ptAt (x : Fin d → ℤ) (T : ℚ) : (Fin d → ℚ) × ℚ := (rat x, T)

theorem inCone_ptAt_iff {s : Fin n → Fin d → ℤ} {x : Fin d → ℤ} {T : ℚ} :
    InCone (vec s) (ptAt x T) ↔
      ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ ∑ k, a k = T ∧ comb (ratPts s) a = rat x := by
  refine exists_congr fun a => and_congr_right fun _ => ?_
  rw [comb_ratPts, ptAt, Prod.mk.injEq, and_comm]

theorem inOpenCone_ptAt_iff {s : Fin n → Fin d → ℤ} {x : Fin d → ℤ} {T : ℚ} :
    InOpenCone (vec s) (ptAt x T) ↔ x ∈ interiorPts s T := by
  refine exists_congr fun a => and_congr_right fun _ => ?_
  rw [comb_ratPts, ptAt, Prod.mk.injEq, and_comm]

theorem mem_dilatePts_iff (hn : 0 < n) {s : Fin n → Fin d → ℤ} {x : Fin d → ℤ} {T : ℚ}
    (hT : 0 ≤ T) : x ∈ dilatePts s T ↔ InCone (vec s) (ptAt x T) := by
  rw [inCone_ptAt_iff]
  constructor
  · rintro ⟨y, hy, hyx⟩
    obtain ⟨a, h0, h1, rfl⟩ := mem_hull_iff.1 hy
    refine ⟨T • a, fun k => mul_nonneg hT (h0 k), ?_, ?_⟩
    · simp [← mul_sum, h1]
    · rw [comb_smul]; exact hyx
  · rintro ⟨a, h0, h1, h2⟩
    rcases hT.eq_or_lt with rfl | ht
    · have ha : a = 0 := funext fun k =>
        (sum_eq_zero_iff_of_nonneg fun k _ => h0 k).1 h1 k (mem_univ k)
      refine ⟨ratPts s ⟨0, hn⟩, subset_convexHull ℚ _ ⟨_, rfl⟩, ?_⟩
      rw [← h2, ha]; simp [comb]
    · refine ⟨comb (ratPts s) (T⁻¹ • a), mem_hull_iff.2
        ⟨_, fun k => mul_nonneg (inv_nonneg.2 hT) (h0 k), ?_, rfl⟩, ?_⟩
      · simp only [← mul_sum, h1, inv_mul_cancel₀ ht.ne']
      · show T • comb (ratPts s) (T⁻¹ • a) = rat x
        rw [comb_smul, smul_smul, mul_inv_cancel₀ ht.ne', one_smul, h2]

/-- The vertex cones of the slice at height `T`, of either sign, are the cones `T sᵢ + Kᵢ`. -/
theorem vertexCone_ptAt_iff {s : Fin n → Fin d → ℤ} {i : Fin n} {x : Fin d → ℤ} {T : ℚ} :
    VertexCone (vec s) i (ptAt x T) ↔ x ∈ coneAt s i T := by
  have hadd : ∀ N : ℕ, ptAt x T + (N : ℚ) • vec s i = ptAt (x + N • s i) (T + N) := fun N => by
    ext j <;> simp [ptAt, vec, rat]
  have hrat : ∀ N : ℕ, rat (x + N • s i) = rat x + (N : ℚ) • ratPts s i := fun N => by
    rw [map_add, map_nsmul, Nat.cast_smul_eq_nsmul]; rfl
  simp only [VertexCone, hadd, inCone_ptAt_iff, hrat]
  simp only [coneAt, Set.mem_setOf_eq, InCone, comb_diff]
  constructor
  · rintro ⟨N, a, h0, h1, h2⟩
    refine ⟨a, h0, ?_⟩
    rw [h1, h2, add_smul]; abel
  · rintro ⟨a, h0, h1⟩
    obtain ⟨N, hN⟩ := exists_nat_ge (∑ k, a k - T)
    refine ⟨N, a + ((T + N) - ∑ k, a k) • e i, fun k => ?_, ?_, ?_⟩
    · refine add_nonneg (h0 k) (mul_nonneg (by linarith) ?_)
      by_cases hk : k = i
      · subst hk; simp
      · simp [hk]
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, sum_add_distrib, ← mul_sum, sum_e]
      ring
    · rw [comb_add, comb_smul, comb_single, sub_smul, add_smul, sub_eq_iff_eq_add.1 h1]
      abel

/-- Moving the apex by a multiple of the vertex is a lattice translation. -/
theorem mem_coneAt_add_iff {s : Fin n → Fin d → ℤ} {i : Fin n} {x : Fin d → ℤ} {u : ℚ} {k : ℤ} :
    x ∈ coneAt s i (u + k) ↔ x - k • s i ∈ coneAt s i u := by
  have h1 : rat (x - k • s i) - u • ratPts s i = rat x - (u + k) • ratPts s i := by
    rw [map_sub, map_zsmul, ← Int.cast_smul_eq_zsmul ℚ, add_smul]
    show rat x - (k : ℚ) • ratPts s i - _ = _
    abel
  rw [coneAt, coneAt, Set.mem_setOf_eq, Set.mem_setOf_eq, h1]

theorem finite_dilatePts (hn : 0 < n) (s : Fin n → Fin d → ℤ) {T : ℚ} (hT : 0 ≤ T) :
    (dilatePts s T).Finite := by
  refine (finite_of_bounded (ratPts s) T).subset fun x hx => ?_
  obtain ⟨a, h0, h1, h2⟩ := inCone_ptAt_iff.1 ((mem_dilatePts_iff hn hT).1 hx)
  exact ⟨a, fun k => ⟨h0 k, h1 ▸ single_le_sum (fun k _ => h0 k) (mem_univ k)⟩, h2⟩

theorem interiorPts_subset (hn : 0 < n) (s : Fin n → Fin d → ℤ) {T : ℚ} (hT : 0 ≤ T) :
    interiorPts s T ⊆ dilatePts s T := fun _ ⟨a, ha, h1, h2⟩ =>
  (mem_dilatePts_iff hn hT).2 (inCone_ptAt_iff.2 ⟨a, fun k => (ha k).le, h1, h2⟩)

/-- The dimension of the polytope with vertices `s`: one less than the dimension of the cone over
it. -/
noncomputable def dim (s : Fin n → Fin d → ℤ) : ℕ := Module.finrank ℚ (spanOn (vec s) univ) - 1

theorem dim_add_one (hn : 0 < n) (s : Fin n → Fin d → ℤ) :
    dim s + 1 = Module.finrank ℚ (spanOn (vec s) univ) := by
  refine Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.2 fun h0 => ?_)
  have h1 := Module.finrank_zero_iff.1 h0
  have h2 : ConeHalfOpenCover.restr (vec s) ⟨0, hn⟩ = 0 := Subsingleton.elim _ _
  have h3 := congrArg (fun x : spanOn (vec s) univ => (x : (Fin d → ℚ) × ℚ).2) h2
  exact one_ne_zero (α := ℚ) h3

/-- A polytope whose cone spans the space has dimension `d`. -/
theorem dim_eq {s : Fin n → Fin d → ℤ} (hs : Spans (vec s) univ) : dim s = d := by
  have h1 : spanOn (vec s) univ = ⊤ := eq_top_iff.2 fun x _ => hs x
  rw [dim, h1, finrank_top, Module.finrank_prod, Module.finrank_fin_fun, Module.finrank_self,
    Nat.add_sub_cancel]

/-! ### Brion's formula -/

variable {R : Type*} [CommRing R]

/-- The value at `φ` of the sum of `z^x` over a set of lattice points. -/
noncomputable def total (φ : AddMonoidAlgebra ℤ (Fin d → ℤ) →+* R) (S : Set (Fin d → ℤ)) : R :=
  ∑ᶠ x ∈ S, φ (mon x)

theorem hasValue_total [Nontrivial R] (φ : AddMonoidAlgebra ℤ (Fin d → ℤ) →+* R)
    {S : Set (Fin d → ℤ)} (hfin : S.Finite) : HasValue φ (ind (· ∈ S)) (total φ S) := by
  have h := hasValue_coe φ (∑ x ∈ hfin.toFinset, mon x)
  have h1 : φ (∑ x ∈ hfin.toFinset, mon x) = total φ S := by
    rw [map_sum, total, ← finsum_mem_coe_finset, Set.Finite.coe_toFinset]
  have h2 : (fun x => (∑ y ∈ hfin.toFinset, mon y : AddMonoidAlgebra ℤ (Fin d → ℤ)).coeff x) =
      ind (· ∈ S) := by
    funext x
    rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
    show (∑ y ∈ hfin.toFinset, Finsupp.single y (1 : ℤ) x) = _
    simp only [Finsupp.single_apply, sum_ite_eq']
    by_cases hx : x ∈ S
    · rw [if_pos (hfin.mem_toFinset.2 hx), ind_of hx]
    · rw [if_neg (mt hfin.mem_toFinset.1 hx), ind_of_not hx]
  rwa [h1, h2] at h

theorem hasValue_sign {A : Type*} [AddCommGroup A] (φ : AddMonoidAlgebra ℤ A →+* R) {f : A → ℤ}
    {ρ : R} (h : HasValue φ f ρ) (m : ℕ) :
    HasValue φ (fun x => (-1 : ℤ) ^ m * f x) ((-1) ^ m * ρ) := by
  rcases Nat.even_or_odd m with hm | hm
  · simpa only [hm.neg_one_pow, one_mul] using h
  · have h' := h.neg φ
    simp only [hm.neg_one_pow, neg_one_mul] at h' ⊢
    exact h'

/-- The value of a translated cone. -/
theorem hasValue_coneAt_add {φ : AddMonoidAlgebra ℤ (Fin d → ℤ) →+* R} {s : Fin n → Fin d → ℤ}
    {i : Fin n} {u : ℚ} {ρ : R} (h : HasValue φ (ind (· ∈ coneAt s i u)) ρ) (k : ℤ) :
    HasValue φ (ind (· ∈ coneAt s i (u + k))) (φ (mon (k • s i)) * ρ) := by
  have h1 := h.shift φ (k • s i)
  rwa [show (fun x => ind (· ∈ coneAt s i u) (x - k • s i)) = ind (· ∈ coneAt s i (u + k)) from
    funext fun x => ind_congr mem_coneAt_add_iff.symm] at h1

theorem ptAt_sub (s : Fin n → Fin d → ℤ) (T : ℚ) (x : Fin d → ℤ) (i k : Fin n) :
    ptAt (x - (s i - s k)) T = ptAt x T - (vec s i - vec s k) := by
  ext j <;> simp [ptAt, vec, rat]

theorem vec_eq_single {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) (i : Fin n) (a : Fin n → ℚ)
    (h0 : ∀ k, 0 ≤ a k) (ha : comb (vec s) a = vec s i) : a = Pi.single i 1 := by
  rw [comb_ratPts] at ha
  exact eq_single hs.inj hs.2 h0 (congrArg Prod.snd ha) (congrArg Prod.fst ha)

/-- **Brion's formula** for a rational polytope. The sum of `z^x` over the lattice points of `T P`
is the sum of the transforms of the vertex cones `T sᵢ + Kᵢ`. -/
theorem brion [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {φ : AddMonoidAlgebra ℤ (Fin d → ℤ) →+* R} {T : ℚ} (hT : 0 ≤ T) {ρ : Fin n → R}
    (hρ : ∀ i, HasValue φ (ind (· ∈ coneAt s i T)) (ρ i)) :
    total φ (dilatePts s T) = ∑ i, ρ i := by
  have htor := isTorsion_slice_sub (p := fun x => ptAt x T) (ptAt_sub s T) hn hs.1
    (ht := LinearMap.snd ℚ (Fin d → ℚ) ℚ) (fun _ => rfl) (vec_eq_single hs) fun _ => hT
  have h1 := (hasValue_total φ (finite_dilatePts hn s hT)).add φ
    ((hasValue_sum φ univ _ _ fun i _ => hρ i).neg φ)
  have h2 : (ind (· ∈ dilatePts s T) + -∑ i, ind (· ∈ coneAt s i T)) = fun x : Fin d → ℤ =>
      ind (InCone (vec s)) (ptAt x T) - ∑ i, ind (VertexCone (vec s) i) (ptAt x T) := by
    funext x
    rw [Pi.add_apply, Pi.neg_apply, Finset.sum_apply, ← sub_eq_add_neg]
    exact congrArg₂ _ (ind_congr (mem_dilatePts_iff hn hT))
      (sum_congr rfl fun i _ => ind_congr vertexCone_ptAt_iff.symm)
  rw [h2] at h1
  exact add_neg_eq_zero.1 (h1.eq_zero_of_isTorsion φ htor)

/-- **Brion's formula at a negative height.** The transforms of the cones `-T sᵢ + Kᵢ` add up to
`(-1)^D` times the sum of `z^(-x)` over the lattice points of the relative interior of `T P`. -/
theorem brion_interior [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {φ : AddMonoidAlgebra ℤ (Fin d → ℤ) →+* R} {T : ℚ} (hT : 0 < T) {ρ : Fin n → R}
    (hρ : ∀ i, HasValue φ (ind (· ∈ coneAt s i (-T))) (ρ i)) :
    ∑ i, ρ i = (-1) ^ dim s * total φ {x | -x ∈ interiorPts s T} := by
  have hfin : {x | -x ∈ interiorPts s T}.Finite :=
    ((finite_dilatePts hn s hT.le).subset (interiorPts_subset hn s hT.le)).preimage
      (neg_injective.injOn)
  have htor := isTorsion_open_slice (p := fun x => ptAt x (-T)) (ptAt_sub s (-T)) hs.1
    (ht := LinearMap.snd ℚ (Fin d → ℚ) ℚ) (fun _ => rfl) (vec_eq_single hs)
    fun _ => neg_neg_of_pos hT
  have h1 := (hasValue_sum φ univ _ _ fun i _ => hρ i).add φ
    (hasValue_sign φ (hasValue_total φ hfin) (dim s + 1))
  have hneg : ∀ x : Fin d → ℤ, -ptAt x (-T) = ptAt (-x) T := fun x => by
    ext j <;> simp [ptAt, rat]
  have h2 : (∑ i, ind (· ∈ coneAt s i (-T)) + fun x => (-1 : ℤ) ^ (dim s + 1) *
      ind (· ∈ {x | -x ∈ interiorPts s T}) x) = fun x : Fin d → ℤ =>
      ∑ i, ind (VertexCone (vec s) i) (ptAt x (-T)) +
        (-1 : ℤ) ^ Module.finrank ℚ (spanOn (vec s) univ) *
          ind (InOpenCone (vec s)) (-ptAt x (-T)) := by
    funext x
    rw [Pi.add_apply, Finset.sum_apply, dim_add_one hn, hneg]
    exact congrArg₂ _ (sum_congr rfl fun i _ => ind_congr vertexCone_ptAt_iff.symm)
      (congrArg _ (ind_congr inOpenCone_ptAt_iff.symm))
  rw [h2] at h1
  have h3 := h1.eq_zero_of_isTorsion φ htor
  rw [pow_succ] at h3
  linear_combination h3

/-! ### Weights `q^ℓ(x)` -/

/-- The weighted count `Σ q^ℓ(x)` over the lattice points of `T P`. -/
noncomputable def weightAt (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (T : ℚ) : R :=
  ∑ᶠ x ∈ dilatePts s T, ((q ^ ℓ x : Rˣ) : R)

/-- The weighted count `Σ q^ℓ(x)` over the lattice points of the relative interior of `T P`. -/
noncomputable def interiorWeight (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (T : ℚ) :
    R := ∑ᶠ x ∈ interiorPts s T, ((q ^ ℓ x : Rˣ) : R)

theorem weightAt_natCast (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (t : ℕ) :
    weightAt s ℓ q t = weight s ℓ q t := rfl

theorem total_wt (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (T : ℚ) :
    total (wt q ℓ) (dilatePts s T) = weightAt s ℓ q T := by simp only [total, weightAt, wt_mon]

theorem total_wt_neg (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (T : ℚ) :
    total (wt q ℓ) {x | -x ∈ interiorPts s T} = interiorWeight s ℓ q⁻¹ T := by
  simp only [total, interiorWeight, wt_mon]
  refine finsum_mem_eq_of_bijOn Neg.neg ⟨fun x hx => hx, neg_injective.injOn, fun x hx =>
    ⟨-x, by simpa using hx, neg_neg x⟩⟩ fun x _ => ?_
  rw [map_neg, inv_zpow, zpow_neg, inv_inv]

/-- **The vertex formula for rational dilates.** For `u + k ≥ 0` the weighted count of `(u + k) P`
is `Σᵢ ρᵢ q^(k ℓ(sᵢ))`, where `ρᵢ` is the value of the cone `u sᵢ + Kᵢ`. -/
theorem vertex_formula_at [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {u : ℚ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ coneAt s i u)) (ρ i)) {k : ℤ} (hk : 0 ≤ u + k) :
    weightAt s ℓ q (u + k) = ∑ i, ρ i * ((q ^ (k * ℓ (s i)) : Rˣ) : R) := by
  rw [← total_wt, brion hn hs hk fun i => hasValue_coneAt_add (hρ i) k]
  refine sum_congr rfl fun i _ => ?_
  rw [wt_mon, map_zsmul, smul_eq_mul, mul_comm]

/-- **Reciprocity for rational dilates.** For `u + k < 0` the same sum is `(-1)^D` times the count
of the relative interior of `-(u + k) P`, with weights `q^(-ℓ(x))`. -/
theorem vertex_reciprocity_at [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ}
    (hs : IsVertexList s) {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {u : ℚ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ coneAt s i u)) (ρ i)) {k : ℤ} (hk : u + k < 0) :
    ∑ i, ρ i * ((q ^ (k * ℓ (s i)) : Rˣ) : R) =
      (-1) ^ dim s * interiorWeight s ℓ q⁻¹ (-(u + k)) := by
  rw [← total_wt_neg, ← brion_interior hn hs (neg_pos.2 hk) (ρ := fun i =>
    wt q ℓ (mon (k • s i)) * ρ i) fun i => by
      rw [neg_neg]; exact hasValue_coneAt_add (hρ i) k]
  refine sum_congr rfl fun i _ => ?_
  rw [wt_mon, map_zsmul, smul_eq_mul, mul_comm]

/-- **Reciprocity for the vertex formula** at an integral height. -/
theorem vertex_reciprocity [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) (ρ i)) {t : ℕ} (ht : 1 ≤ t) :
    ∑ i, ρ i * ((q ^ (-(t : ℤ) * ℓ (s i)) : Rˣ) : R) =
      (-1) ^ dim s * interiorWeight s ℓ q⁻¹ t := by
  have h0 : (0 : ℚ) < t := by exact_mod_cast ht
  have h := vertex_reciprocity_at hn hs (u := 0) (fun i => by rw [coneAt_zero]; exact hρ i)
    (k := -(t : ℤ)) (by push_cast; linarith)
  rw [h]; congr 2; push_cast; ring

/-- `(q - 1)[k] + 1 = q ^ k` for every integer `k`. -/
theorem sub_one_mul_qz_int (q : Rˣ) (k : ℤ) :
    ((q : R) - 1) * qz q k + 1 = ((q ^ k : Rˣ) : R) := by
  have hstep : ∀ k : ℤ, ((q ^ (k + 1) : Rˣ) : R) = ((q ^ k : Rˣ) : R) * q := fun k => by
    rw [zpow_add_one, Units.val_mul]
  induction k using Int.induction_on with
  | zero => simp
  | succ k ih => rw [qz_succ, hstep]; linear_combination ih
  | pred k ih =>
    have h1 := qz_succ q (-(k : ℤ) - 1)
    have h2 := hstep (-(k : ℤ) - 1)
    rw [sub_add_cancel] at h1 h2
    rw [h1, h2] at ih
    linear_combination ih

/-- **Chapoton, Theorem 2.5.** Let `s` list the vertices of a lattice polytope of dimension `D` and
let the integral form `ℓ` be non-negative at the vertices and take different values at the ends of
every edge. The polynomial `L` with `L([t]) = Σ q^ℓ(x)`, over the lattice points of the `t`-fold
polytope for `t ≥ 0`, has `L([-t]) = (-1)^D Σ q^(-ℓ(x))`, over the lattice points of the relative
interior, for `t ≥ 1`. -/
theorem chapoton_reciprocity {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) (hn : 0 < n)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {L : (RatFunc ℚ)[X]}
    (hL : ∀ t : ℕ, L.eval (qz ratQ t) = weight s ℓ ratQ t) {t : ℕ} (ht : 1 ≤ t) :
    L.eval (qz ratQ (-(t : ℤ))) = (-1) ^ dim s * interiorWeight s ℓ ratQ⁻¹ t := by
  choose ρ hρ using exists_value hs hℓ
  have h1 : L = vertexPoly s ℓ ratQ ρ := by
    refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective qz_ratQ_injective).mono ?_)
    rintro _ ⟨t, rfl⟩
    exact (hL t).trans (by rw [eval_vertexPoly, beckKunze hn hs hpos hρ])
  rw [h1, eval_vertexPoly, ← vertex_reciprocity hn hs hρ ht]
  refine sum_congr rfl fun i _ => ?_
  obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (hpos i)
  rw [sub_one_mul_qz_int, hj, Int.toNat_natCast, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]

end MathlibExt.LatticePolytopeQReciprocity
