/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Convex.Extreme
import MathlibExt.GenericConeDecomposition

/-!
# The edges at a vertex of a polytope span its vertex cone

Let `q₁, …, qₙ` be distinct points over `ℚ`, each an extreme point of their convex hull `P`. The
cone at `qᵢ` spanned by all differences `qₖ - qᵢ` is already spanned by those for which the segment
from `qᵢ` to `qₖ` is an edge, that is, an extreme subset of `P` (`exists_edge_comb`).

A minimal spanning set of differences consists of edges: the cone is pointed, so a decomposition
of a point on such a ray must stay on the ray.
-/

set_option autoImplicit false

namespace MathlibExt.PolytopeEdges

open Finset LexMinimalCone GenericConeDecomposition

variable {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℚ V] {q : Fin n → V}

/-- The polytope with vertices `q`. -/
def hull (q : Fin n → V) : Set V := convexHull ℚ (Set.range q)

theorem mem_hull_iff {x : V} :
    x ∈ hull q ↔ ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ ∑ k, a k = 1 ∧ comb q a = x := by
  constructor
  · intro hx
    rw [hull, convexHull_range_eq_exists_affineCombination] at hx
    obtain ⟨s, w, h0, h1, rfl⟩ := hx
    classical
    refine ⟨fun k => if k ∈ s then w k else 0, fun k => ?_, by simpa using h1, ?_⟩
    · dsimp only; split_ifs with h
      · exact h0 k h
      · exact le_rfl
    · rw [affineCombination_eq_linear_combination _ _ _ h1]
      simp [comb, ite_smul]
  · rintro ⟨a, h0, h1, rfl⟩
    exact (convex_convexHull ℚ _).sum_mem (fun k _ => h0 k) h1
      fun k _ => subset_convexHull ℚ _ ⟨k, rfl⟩

/-- Each `qᵢ` has only one representation as a convex combination. -/
theorem eq_single (hq : Function.Injective q) (hext : ∀ i, q i ∈ (hull q).extremePoints ℚ)
    {i : Fin n} {a : Fin n → ℚ} (h0 : ∀ k, 0 ≤ a k) (h1 : ∑ k, a k = 1) (ha : comb q a = q i) :
    a = Pi.single i 1 := by
  classical
  have hz : ∀ j, j ≠ i → a j = 0 := by
    intro j hji
    by_contra hj
    have hj : 0 < a j := lt_of_le_of_ne (h0 j) (Ne.symm hj)
    have hsplit : ∑ k ∈ univ.erase j, a k = 1 - a j := by
      rw [← h1, ← add_sum_erase univ a (mem_univ j)]; ring
    have hcomb : a j • q j + ∑ k ∈ univ.erase j, a k • q k = q i := by
      rw [← ha, comb, ← add_sum_erase univ _ (mem_univ j)]
    have hle : 0 ≤ 1 - a j := hsplit ▸ sum_nonneg fun k _ => h0 k
    rcases hle.eq_or_lt with he | hlt
    · have hzero : ∀ k ∈ univ.erase j, a k = 0 :=
        (sum_eq_zero_iff_of_nonneg fun k _ => h0 k).1 (hsplit.trans he.symm)
      rw [sum_eq_zero fun k hk => by rw [hzero k hk, zero_smul], add_zero,
        show a j = 1 by linarith, one_smul] at hcomb
      exact hji (hq hcomb)
    · have hmem : comb q (fun k => if k = j then 0 else (1 - a j)⁻¹ * a k) ∈ hull q := by
        refine mem_hull_iff.2 ⟨_, fun k => ?_, ?_, rfl⟩
        · dsimp only; split_ifs
          · exact le_rfl
          · exact mul_nonneg (inv_nonneg.2 hle) (h0 k)
        · rw [← add_sum_erase univ _ (mem_univ j), if_pos rfl, zero_add,
            sum_congr rfl fun k hk => if_neg (ne_of_mem_erase hk), ← mul_sum, hsplit,
            inv_mul_cancel₀ hlt.ne']
      have hopen : q i ∈ openSegment ℚ (q j)
          (comb q (fun k => if k = j then 0 else (1 - a j)⁻¹ * a k)) := by
        refine ⟨a j, 1 - a j, hj, hlt, by ring, ?_⟩
        rw [← hcomb, comb, ← add_sum_erase univ _ (mem_univ j), if_pos rfl, zero_smul, zero_add,
          smul_sum]
        refine congrArg _ (sum_congr rfl fun k hk => ?_)
        rw [if_neg (ne_of_mem_erase hk), smul_smul, mul_inv_cancel_left₀ hlt.ne']
      exact hji (hq ((mem_extremePoints.1 (hext i)).2 _ (hext j).1 _ hmem hopen).1)
  funext k
  by_cases hk : k = i
  · subst hk
    rw [Pi.single_eq_same, ← h1, sum_eq_single_of_mem k (mem_univ k) fun j _ hj => hz j hj]
  · rw [hz k hk, Pi.single_eq_of_ne hk]

/-- `qᵢqₖ` is an edge: the segment is an extreme subset of the polytope. -/
def IsEdge (q : Fin n → V) (i k : Fin n) : Prop :=
  i ≠ k ∧ IsExtreme ℚ (hull q) (segment ℚ (q i) (q k))

/-- The differences at `qᵢ`. -/
def diff (q : Fin n → V) (i k : Fin n) : V := q k - q i

theorem comb_diff (i : Fin n) (a : Fin n → ℚ) :
    comb (diff q i) a = comb q a - (∑ k, a k) • q i := by
  simp [comb, diff, smul_sub, sum_sub_distrib, sum_smul]

/-- The cone at a vertex is pointed. -/
theorem eq_zero_of_comb_diff (hq : Function.Injective q)
    (hext : ∀ i, q i ∈ (hull q).extremePoints ℚ) {i : Fin n} {a : Fin n → ℚ} (h0 : ∀ k, 0 ≤ a k)
    (h : comb (diff q i) a = 0) {k : Fin n} (hk : k ≠ i) : a k = 0 := by
  rcases (sum_nonneg fun k (_ : k ∈ univ) => h0 k).eq_or_lt with hS | hS
  · exact (sum_eq_zero_iff_of_nonneg fun k _ => h0 k).1 hS.symm k (mem_univ k)
  · rw [comb_diff, sub_eq_zero] at h
    have h1 := eq_single hq hext (i := i) (a := (∑ k, a k)⁻¹ • a)
      (fun k => mul_nonneg (inv_nonneg.2 hS.le) (h0 k))
      (by simp only [Pi.smul_apply, smul_eq_mul, ← mul_sum, inv_mul_cancel₀ hS.ne'])
      (by rw [comb_smul, h, smul_smul, inv_mul_cancel₀ hS.ne', one_smul])
    have h2 := congrFun h1 k
    rw [Pi.single_eq_of_ne hk, Pi.smul_apply, smul_eq_mul] at h2
    exact (mul_eq_zero.1 h2).resolve_left (inv_ne_zero hS.ne')

/-- The unit coordinate vectors. -/
def e (j : Fin n) : Fin n → ℚ := Pi.single j 1

@[simp] theorem e_same (j : Fin n) : e j j = 1 := Pi.single_eq_same j 1

@[simp] theorem e_ne {j k : Fin n} (h : k ≠ j) : e j k = 0 := Pi.single_eq_of_ne h 1

theorem sum_e (j : Fin n) : ∑ k, e j k = 1 := by simp [e]

theorem comb_single (w : Fin n → V) (j : Fin n) : comb w (e j) = w j := by
  classical
  simp [comb, e, Pi.single_apply]

theorem sub_single_nonneg {ε : Fin n → ℚ} (h : ∀ k, 0 ≤ ε k) {j : Fin n} {c : ℚ} (hc : c ≤ ε j)
    (k : Fin n) : 0 ≤ (ε - c • e j : Fin n → ℚ) k := by
  by_cases hkj : k = j
  · subst hkj; simpa using hc
  · simpa [hkj] using h k

/-- A point of the polytope on the ray from `qᵢ` through `qⱼ` lies on the segment. -/
theorem mem_segment_of_ray (hq : Function.Injective q)
    (hext : ∀ i, q i ∈ (hull q).extremePoints ℚ) {i j : Fin n} (hji : j ≠ i) {x : V}
    (hx : x ∈ hull q) {c : ℚ} (hc : 0 ≤ c) (h : c • diff q i j = x - q i) :
    x ∈ segment ℚ (q i) (q j) := by
  have hxe : x = q i + c • diff q i j := by rw [h]; abel
  have hle : c ≤ 1 := by
    by_contra hgt
    have hgt := not_le.1 hgt
    obtain ⟨β, hβ0, hβ1, hβ⟩ := mem_hull_iff.1 hx
    have hpos : 0 < c := zero_lt_one.trans hgt
    have hinv : c⁻¹ < 1 := inv_lt_one_of_one_lt₀ hgt
    have hcomb : comb q ((1 - c⁻¹) • e i + c⁻¹ • β) = q j := by
      rw [comb_add, comb_smul, comb_smul, hβ, comb_single, hxe, smul_add, smul_smul,
        inv_mul_cancel₀ hpos.ne', one_smul, diff, sub_smul, one_smul]
      abel
    have hsum : ∑ k, ((1 - c⁻¹) • e i + c⁻¹ • β : Fin n → ℚ) k = 1 := by
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, sum_add_distrib, ← mul_sum, hβ1, sum_e]
      ring
    have hnn : ∀ k, 0 ≤ ((1 - c⁻¹) • e i + c⁻¹ • β : Fin n → ℚ) k := fun k => by
      have h1 : 0 ≤ e i k := by
        by_cases hk : k = i
        · subst hk; simp
        · simp [hk]
      exact add_nonneg (mul_nonneg (by linarith) h1) (mul_nonneg (inv_nonneg.2 hpos.le) (hβ0 k))
    have h2 := congrFun (eq_single hq hext hnn hsum hcomb) i
    rw [Pi.single_eq_of_ne hji.symm] at h2
    simp only [Pi.add_apply, Pi.smul_apply, e_same, smul_eq_mul, mul_one] at h2
    have h3 := mul_nonneg (inv_nonneg.2 hpos.le) (hβ0 i)
    linarith
  refine ⟨1 - c, c, by linarith, hc, by ring, ?_⟩
  rw [hxe, diff, smul_sub, sub_smul, one_smul]
  abel

/-- The differences with index in `J` span the cone at `qᵢ`. -/
def SpansCone (q : Fin n → V) (i : Fin n) (J : Finset (Fin n)) : Prop :=
  ∀ x, InCone (diff q i) x → ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ SuppIn J a ∧ comb (diff q i) a = x

/-- If the difference at `j` cannot be left out, a point on its ray has only one representation. -/
theorem eq_zero_of_comb_eq (hq : Function.Injective q)
    (hext : ∀ i, q i ∈ (hull q).extremePoints ℚ) {i j : Fin n} {J : Finset (Fin n)}
    (hJi : i ∉ J) (hJ : SpansCone q i J) (hmin : ¬ SpansCone q i (J.erase j))
    {γ : Fin n → ℚ} (hγ0 : ∀ k, 0 ≤ γ k) (hγJ : SuppIn J γ) {τ : ℚ}
    (hγ : comb (diff q i) γ = τ • diff q i j) {k : Fin n} (hkj : k ≠ j) : γ k = 0 := by
  have hsingle : ∀ c : ℚ, comb (diff q i) (γ - c • e j) = (τ - c) • diff q i j :=
    fun c => by rw [comb_sub, comb_smul, hγ, comb_single, sub_smul]
  rcases lt_or_ge (γ j) τ with hlt | hge
  · -- then the difference at `j` can be left out
    refine absurd (fun x hx => ?_) hmin
    obtain ⟨δ, hδ0, hδJ, hδ⟩ := hJ x hx
    have hpos : 0 < τ - γ j := sub_pos.2 hlt
    have hrest : comb (diff q i) ((τ - γ j)⁻¹ • (γ - γ j • e j)) = diff q i j := by
      rw [comb_smul, hsingle, smul_smul, inv_mul_cancel₀ hpos.ne', one_smul]
    refine ⟨(δ - δ j • e j) + δ j • ((τ - γ j)⁻¹ • (γ - γ j • e j)),
      fun k => ?_, fun k hk => ?_, ?_⟩
    · exact add_nonneg (sub_single_nonneg hδ0 le_rfl k) (mul_nonneg (hδ0 j)
        (mul_nonneg (inv_nonneg.2 hpos.le) (sub_single_nonneg hγ0 le_rfl k)))
    · by_cases hkj : k = j
      · subst hkj; simp
      · have hkJ : k ∉ J := fun h => hk (mem_erase.2 ⟨hkj, h⟩)
        simp [hkj, hδJ k hkJ, hγJ k hkJ]
    · rw [comb_add, comb_smul _ (δ j), hrest, comb_sub, comb_smul, hδ, comb_single,
        sub_add_cancel]
  · by_cases hki : k = i
    · subst hki; exact hγJ k hJi
    · have h1 := eq_zero_of_comb_diff hq hext (sub_single_nonneg hγ0 hge)
        (by rw [hsingle, sub_self, zero_smul]) hki
      simpa [hkj] using h1

/-- A difference that cannot be left out is an edge. -/
theorem isEdge_of_minimal (hq : Function.Injective q)
    (hext : ∀ i, q i ∈ (hull q).extremePoints ℚ) {i j : Fin n} {J : Finset (Fin n)}
    (hJi : i ∉ J) (hj : j ∈ J) (hJ : SpansCone q i J) (hmin : ¬ SpansCone q i (J.erase j)) :
    IsEdge q i j := by
  have hji : j ≠ i := by rintro rfl; exact hJi hj
  have hcone : ∀ x ∈ hull q, InCone (diff q i) (x - q i) := fun x hx => by
    obtain ⟨β, hβ0, hβ1, hβ⟩ := mem_hull_iff.1 hx
    exact ⟨β, hβ0, by rw [comb_diff, hβ, hβ1, one_smul]⟩
  refine ⟨hji.symm, (convex_convexHull ℚ _).segment_subset (hext i).1 (hext j).1, ?_⟩
  rintro x hx y hy z ⟨τ', τ, hτ', hτ, hττ, rfl⟩ ⟨a, b, ha, hb, hab, hz⟩
  obtain ⟨α, hα0, hαJ, hα⟩ := hJ _ (hcone x hx)
  obtain ⟨β, hβ0, hβJ, hβ⟩ := hJ _ (hcone y hy)
  have hγ : comb (diff q i) (a • α + b • β) = τ • diff q i j := by
    have h1 : a • q i + b • q i = q i := by rw [← add_smul, hab, one_smul]
    have h2 : τ' • q i + τ • q i = q i := by rw [← add_smul, hττ, one_smul]
    calc comb (diff q i) (a • α + b • β) = (a • x + b • y) - (a • q i + b • q i) := by
          rw [comb_add, comb_smul, comb_smul, hα, hβ, smul_sub, smul_sub]; abel
      _ = (τ' • q i + τ • q j) - (τ' • q i + τ • q i) := by rw [hz, h1, h2]
      _ = τ • diff q i j := by rw [diff, smul_sub]; abel
  have hα' : ∀ k, k ≠ j → α k = 0 := fun k hk => by
    have h1 : a * α k + b * β k = 0 := eq_zero_of_comb_eq hq hext hJi hJ hmin
      (fun k => add_nonneg (mul_nonneg ha.le (hα0 k)) (mul_nonneg hb.le (hβ0 k)))
      ((hαJ.smul a).add (hβJ.smul b)) hγ hk
    have h2 := mul_nonneg ha.le (hα0 k)
    have h3 := mul_nonneg hb.le (hβ0 k)
    exact (mul_eq_zero.1 (by linarith : a * α k = 0)).resolve_left ha.ne'
  refine mem_segment_of_ray hq hext hji hx (hα0 j) ?_
  rw [← hα, comb, sum_eq_single_of_mem j (mem_univ j) fun k _ hk => by rw [hα' k hk, zero_smul]]

/-- **The edges span the vertex cone.** -/
theorem exists_edge_comb (hq : Function.Injective q) (hext : ∀ i, q i ∈ (hull q).extremePoints ℚ)
    (i : Fin n) {x : V} (hx : InCone (diff q i) x) :
    ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ (∀ k, ¬ IsEdge q i k → a k = 0) ∧ comb (diff q i) a = x := by
  classical
  have hstart : SpansCone q i (univ.erase i) := by
    rintro _ ⟨a, h0, rfl⟩
    refine ⟨a - a i • e i, sub_single_nonneg h0 le_rfl, fun k hk => ?_, ?_⟩
    · obtain rfl : k = i := by simpa using hk
      simp
    · rw [comb_sub, comb_smul, comb_single, diff, sub_self, smul_zero, sub_zero]
  obtain ⟨J, hJ, hmin⟩ := (univ.filter fun J => J ⊆ univ.erase i ∧ SpansCone q i J).exists_minimal
    ⟨univ.erase i, mem_filter.2 ⟨mem_univ _, subset_rfl, hstart⟩⟩
  obtain ⟨-, h1, h2⟩ := mem_filter.1 hJ
  obtain ⟨a, h0, hs, ha⟩ := h2 x hx
  refine ⟨a, h0, fun k hk => hs k fun hkJ => hk ?_, ha⟩
  refine isEdge_of_minimal hq hext (fun h => notMem_erase i univ (h1 h)) hkJ h2 fun hS => ?_
  exact notMem_erase k J (hmin (mem_filter.2 ⟨mem_univ _, (erase_subset _ _).trans h1, hS⟩)
    (erase_subset _ _) hkJ)

end MathlibExt.PolytopeEdges
