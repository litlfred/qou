/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.RationalConvexHull
import QOU.Transcendental.MathlibExt.CitedLatticeCountsReal
import QOU.Transcendental.MathlibExt.OpenSetLineEscape
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Ehrhart's theorem and Ehrhart–Macdonald reciprocity

Proofs of the two cited statements `EhrhartTheorem` and `EhrhartMacdonaldReciprocity`
([beck-robins2015], Theorems 3.8 and 4.1). The lattice points of the dilates of an integral
polytope are the integral points of the rational cone over its vertices, and the interior lattice
points are those that stay in the cone when moved against a direction interior to it. Both are
counted by `LatticeConeCount.exists_poly`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.Ehrhart

open Finset MathlibExt.CitedLattice MathlibExt.LexMinimalCone MathlibExt.GenericConeDecomposition
  MathlibExt.LatticeConeCount MathlibExt.RationalConvexHull
open scoped Pointwise

variable {n d : ℕ} (s : Fin n → Fin d → ℤ)

/-- The real polytope with the given integral points. -/
def polytope : Set (Fin d → ℝ) := convexHull ℝ (Set.range (realPt s))

variable {s}

/-- A step against a rational direction, rescaled to the right height, is a rational point of the
polytope exactly when the moved point lies in the rational cone. -/
theorem step_mem_iff (z : Fin d → ℤ) {t : ℕ} (c : Fin n → ℚ) {ε : ℚ}
    (hε : 0 < t - ε * ∑ i, c i) :
    (fun j => ((z j - ε * ∑ i, c i * s i j : ℚ) : ℝ)) ∈
        ((t - ε * ∑ i, c i : ℚ) : ℝ) • polytope s ↔
      InCone (vec s) (pt z t + ε • -comb (vec s) c) := by
  have h : pt z t + ε • -comb (vec s) c =
      (fun j => z j - ε * ∑ i, c i * s i j, t - ε * ∑ i, c i) := by
    rw [comb_vec]
    ext j <;> simp [pt, sub_eq_add_neg]
  rw [h]
  exact mem_smul_convexHull_iff s (fun j => z j - ε * ∑ i, c i * (s i j : ℚ)) hε

/-- The generators span when the polytope has an interior point. -/
theorem spans_of_interior (h : (interior (polytope s)).Nonempty) : Spans (vec s) univ := by
  by_contra hns
  have hlt : spanOn (vec s) univ < ⊤ := lt_top_iff_ne_top.2 fun h => hns fun x => by
    have : x ∈ spanOn (vec s) univ := h ▸ Submodule.mem_top
    exact this
  obtain ⟨φ, hφ, hker⟩ := Submodule.exists_le_ker_of_lt_top _ hlt
  have hv : ∀ i, φ (vec s i) = 0 := fun i => hker ⟨Pi.single i 1, fun j hj =>
    absurd (mem_univ j) hj, by simp [comb, Pi.single_apply]⟩
  let c : Fin d → ℚ := fun j => φ (Pi.single j 1, 0)
  let e : ℚ := φ (0, 1)
  have hφc : ∀ y : (Fin d → ℚ) × ℚ, φ y = ∑ j, y.1 j * c j + y.2 * e := fun y => by
    have h1 : y = ∑ j, y.1 j • ((Pi.single j 1 : Fin d → ℚ), (0 : ℚ)) + y.2 • (0, 1) := by
      ext j
      · simp [Prod.fst_sum, Finset.sum_apply, Pi.single_apply]
      · simp [Prod.snd_sum]
    conv_lhs => rw [h1]
    rw [map_add, map_sum, map_smul]
    exact congrArg₂ _ (sum_congr rfl fun j _ => map_smul φ _ _) rfl
  let ℓ : (Fin d → ℝ) → ℝ := fun y => ∑ j, y j * (c j : ℝ)
  have hℓ : IsLinearMap ℝ ℓ :=
    ⟨fun x y => by simp [ℓ, add_mul, sum_add_distrib], fun a x => by
      simp [ℓ, mul_sum, mul_assoc]⟩
  have hP : polytope s ⊆ {y | ℓ y = -(e : ℝ)} := by
    refine convexHull_min ?_ (convex_hyperplane hℓ _)
    rintro _ ⟨i, rfl⟩
    have := hv i
    rw [hφc] at this
    have h2 : ∑ j, (s i j : ℚ) * c j = -e := by
      simpa [vec, add_eq_zero_iff_eq_neg] using this
    have h3 := congrArg (fun q : ℚ => (q : ℝ)) h2
    push_cast at h3
    exact h3
  obtain ⟨x, hx⟩ := h
  have hc : ∀ j, c j = 0 := fun j => by
    obtain ⟨N, hN⟩ := OpenSetLineEscape.exists_forall_step_mem_of_isOpen isOpen_interior hx
      (Pi.single j (1 : ℝ)) 0
    have h1 := hP (interior_subset (hN N le_rfl))
    have h2 : ℓ x = -(e : ℝ) := hP (interior_subset hx)
    simp only [mul_zero, sub_zero, inv_one, one_smul, Set.mem_setOf_eq] at h1
    rw [sub_eq_add_neg, hℓ.map_add, h2, ← neg_smul, hℓ.map_smul] at h1
    have h3 : ℓ (Pi.single j (1 : ℝ)) = c j := by simp [ℓ, Pi.single_apply]
    rw [h3] at h1
    have h4 : (0 : ℝ) < 1 / ((N : ℝ) + 1) := by positivity
    have h5 : (c j : ℝ) = 0 := by
      have : -(1 / ((N : ℝ) + 1)) * (c j : ℝ) = 0 := by simpa using h1
      rcases mul_eq_zero.1 this with h | h
      · linarith
      · exact h
    exact_mod_cast h5
  have he : e = 0 := by
    have h2 : ℓ x = -(e : ℝ) := hP (interior_subset hx)
    have h3 : ℓ x = 0 := by simp [ℓ, hc]
    rw [h3] at h2
    exact_mod_cast (neg_eq_zero.1 h2.symm)
  exact hφ (LinearMap.ext fun y => by rw [hφc]; simp [hc, he])

/-- A point of the polytope is a convex combination of the given points. -/
theorem exists_weights {y : Fin d → ℝ} (hy : y ∈ polytope s) :
    ∃ a : Fin n → ℝ, (∀ i, 0 ≤ a i) ∧ ∑ i, a i = 1 ∧ ∑ i, a i • realPt s i = y := by
  rw [polytope, convexHull_range_eq_exists_affineCombination] at hy
  obtain ⟨S, a, ha, ha1, hay⟩ := hy
  rw [affineCombination_eq_linear_combination _ _ _ ha1] at hay
  refine ⟨fun i => if i ∈ S then a i else 0, fun i => ?_, by simpa using ha1, ?_⟩
  · dsimp only
    split_ifs with h
    · exact ha i h
    · exact le_rfl
  · simpa [ite_smul] using hay

/-- **Interior lattice points** are the integral points of the cone that stay in it when moved
against a positive combination of the generators. -/
theorem mem_interior_iff (hP : (interior (polytope s)).Nonempty) {c : Fin n → ℚ}
    (hc : ∀ i, 0 < c i) {t : ℕ} (ht : 1 ≤ t) (z : Fin d → ℤ) :
    (fun j => (z j : ℝ)) ∈ interior ((t : ℝ) • polytope s) ↔
      Stays (vec s) (-comb (vec s) c) (pt z t) := by
  have ht0 : (0 : ℝ) < t := by exact_mod_cast ht
  have ht0' : (0 : ℚ) < t := by exact_mod_cast ht
  obtain ⟨N₀, hN₀⟩ := eventually_pos (α := (t : ℚ)) (γ := -∑ i, c i)
    ⟨ht0'.le, fun h => absurd h ht0'.ne'⟩
  have hpos : ∀ m ≥ N₀, 0 < (t : ℚ) - 1 / ((m : ℚ) + 1) * ∑ i, c i := fun m hm => by
    have := hN₀ m hm; linarith
  constructor
  · intro hz
    obtain ⟨N, hN⟩ := OpenSetLineEscape.exists_forall_step_mem_of_isOpen isOpen_interior hz
      (fun j => ((∑ i, c i * s i j : ℚ) : ℝ)) (((∑ i, c i : ℚ) : ℝ) / t)
    refine ⟨max N N₀, fun m hm => ?_⟩
    have hp := hpos m ((le_max_right _ _).trans hm)
    have hp' : (0 : ℝ) < ((t - 1 / ((m : ℚ) + 1) * ∑ i, c i : ℚ) : ℝ) := by exact_mod_cast hp
    refine (step_mem_iff z c hp).1 ?_
    obtain ⟨y, hy, hyx⟩ := Set.mem_smul_set.1 (interior_subset (hN m ((le_max_left _ _).trans hm)))
    refine Set.mem_smul_set.2 ⟨y, hy, ?_⟩
    have hf : (1 - 1 / ((m : ℝ) + 1) * (((∑ i, c i : ℚ) : ℝ) / t)) =
        ((t - 1 / ((m : ℚ) + 1) * ∑ i, c i : ℚ) : ℝ) / t := by
      push_cast
      rw [sub_div, div_self ht0.ne', mul_div_assoc]
    rw [hf] at hyx
    funext j
    have := congrFun hyx j
    simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul, inv_div] at this
    rw [Pi.smul_apply, smul_eq_mul]
    have h2 : (((t - 1 / ((m : ℚ) + 1) * ∑ i, c i : ℚ) : ℝ)) * y j =
        ((t - 1 / ((m : ℚ) + 1) * ∑ i, c i : ℚ) : ℝ) / t * (t * y j) := by
      rw [← mul_assoc, div_mul_cancel₀ _ ht0.ne']
    rw [h2, this, ← mul_assoc, div_mul_div_cancel₀ ht0.ne', div_self hp'.ne', one_mul]
    push_cast; ring
  · rintro ⟨N, hN⟩
    obtain ⟨a, ha, hax⟩ := hN N le_rfl
    set ε : ℚ := 1 / ((N : ℚ) + 1) with hεdef
    have hε : 0 < ε := by positivity
    obtain ⟨u, hu⟩ := hP
    obtain ⟨b, hb, hb1, hbu⟩ := exists_weights (interior_subset hu)
    have hne : Nonempty (Fin n) := by
      by_contra h
      rw [not_nonempty_iff] at h
      simp at hb1
    obtain ⟨i₀, hi₀⟩ := Finite.exists_min c
    have hb1' : ∀ i, b i ≤ 1 := fun i => hb1 ▸ single_le_sum (fun i _ => hb i) (mem_univ i)
    let δ : ℝ := ε * c i₀ / 2
    have hcε : (0 : ℝ) < ε * c i₀ := by exact_mod_cast mul_pos hε (hc i₀)
    have hδ : 0 < δ := by positivity
    let g : Fin n → ℝ := fun i => a i + ε * c i - δ * b i
    have hg : ∀ i, 0 < g i := fun i => by
      have h1 : (0 : ℝ) ≤ a i := by exact_mod_cast ha i
      have h2 : (ε : ℝ) * c i₀ ≤ ε * c i := by exact_mod_cast mul_le_mul_of_nonneg_left (hi₀ i) hε.le
      have h3 : δ * b i ≤ δ := mul_le_of_le_one_right hδ.le (hb1' i)
      have h4 : δ < ε * c i₀ := half_lt_self hcε
      simp only [g]; linarith
    have hx : comb (vec s) (a + ε • c) = pt z t := by
      rw [comb_add, comb_smul, hax, smul_neg, neg_add_cancel_right]
    rw [comb_vec] at hx
    have hz : ∀ j, ∑ i, ((a i : ℝ) + ε * c i) * s i j = z j := fun j => by
      have := congrFun (congrArg Prod.fst hx) j
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, pt] at this
      exact_mod_cast this
    have hts : ∑ i, ((a i : ℝ) + ε * c i) = t := by
      have := congrArg Prod.snd hx
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, pt] at this
      exact_mod_cast this
    have hG : ∑ i, g i = t - δ := by
      simp only [g]; rw [sum_sub_distrib, hts, ← mul_sum, hb1, mul_one]
    have hGpos : 0 < ∑ i, g i := sum_pos (fun i _ => hg i) univ_nonempty
    let q : Fin d → ℝ := ∑ i, (g i / ∑ i, g i) • realPt s i
    have hq : q ∈ polytope s := (convex_convexHull ℝ _).sum_mem
      (fun i _ => (div_pos (hg i) hGpos).le) (by rw [← sum_div, div_self hGpos.ne'])
      fun i _ => subset_convexHull ℝ _ ⟨i, rfl⟩
    have hcomb : ((∑ i, g i) / t) • q + (δ / t) • u ∈ interior (polytope s) :=
      (convex_convexHull ℝ _).combo_self_interior_mem_interior hq hu (div_pos hGpos ht0).le
        (div_pos hδ ht0) (by rw [hG, ← add_div, sub_add_cancel, div_self ht0.ne'])
    rw [interior_smul₀ ht0.ne']
    refine Set.mem_smul_set.2 ⟨_, hcomb, ?_⟩
    funext j
    have hqj : (∑ i, g i) * q j = ∑ i, g i * s i j := by
      simp only [q, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, realPt]
      rw [mul_sum]
      refine sum_congr rfl fun i _ => ?_
      rw [← mul_assoc, mul_comm (∑ i, g i), div_mul_cancel₀ _ hGpos.ne']
    have huj : δ * u j = ∑ i, δ * b i * s i j := by
      rw [← hbu]
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, realPt, mul_sum, mul_assoc]
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    have : (t : ℝ) * ((∑ i, g i) / t * q j + δ / t * u j) = (∑ i, g i) * q j + δ * u j := by
      have h : ∀ r : ℝ, (t : ℝ) * (r / t) = r := fun r => by
        rw [mul_comm, div_mul_cancel₀ _ ht0.ne']
      rw [mul_add, ← mul_assoc, ← mul_assoc, h, h]
    rw [this, hqj, huj, ← sum_add_distrib, ← hz j]
    exact sum_congr rfl fun i _ => by simp only [g]; ring

/-- Both counts for a full-dimensional integral polytope. -/
theorem exists_count (S : Finset (Fin d → ℤ))
    (hS : (interior (convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))).Nonempty) :
    ∃ p : Polynomial ℚ, p.natDegree = d ∧
      (∀ t : ℕ, 1 ≤ t → ((latticePointsDilate S t).ncard : ℚ) = p.eval (t : ℚ)) ∧
      ∀ t : ℕ, 1 ≤ t → p.eval (-(t : ℚ)) =
        (-1) ^ d * ((interiorLatticePointsDilate S t).ncard : ℚ) := by
  let s : Fin S.card → Fin d → ℤ := fun i => S.equivFin.symm i
  have hrange : (fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S = Set.range (realPt s) := by
    ext y
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact ⟨S.equivFin ⟨v, hv⟩, by funext j; simp [realPt, s]⟩
    · rintro ⟨i, rfl⟩
      exact ⟨s i, (S.equivFin.symm i).2, rfl⟩
  rw [hrange] at hS
  obtain ⟨p, c, hd, hc, h1, h2⟩ := exists_poly (spans_of_interior hS)
  refine ⟨p, hd, fun t ht => ?_, fun t ht => ?_⟩
  · rw [← h1 t ht]
    congr 2
    ext z
    have := mem_smul_convexHull_iff s (fun j => (z j : ℚ)) (τ := t) (by exact_mod_cast ht)
    simp only [Rat.cast_intCast, Rat.cast_natCast] at this
    rw [latticePointsDilate, hrange]
    exact this
  · rw [h2 t ht]
    congr 3
    ext z
    rw [interiorLatticePointsDilate, hrange]
    exact (mem_interior_iff hS hc ht z).symm

/-- **Ehrhart's theorem**: the number of lattice points of the `t`-fold dilate of a full-dimensional
integral polytope in `ℝᵈ` is a polynomial of degree `d` in `t ≥ 1`. -/
theorem ehrhartTheorem (d : ℕ) : EhrhartTheorem d := fun S hS => by
  obtain ⟨p, hd, h, -⟩ := exists_count S hS
  exact ⟨p, hd, h⟩

/-- **Ehrhart–Macdonald reciprocity**: at `-t` the Ehrhart polynomial counts the interior lattice
points of the `t`-fold dilate, up to the sign `(-1) ^ d`. -/
theorem ehrhartMacdonaldReciprocity (d : ℕ) : EhrhartMacdonaldReciprocity d :=
  fun S p hS hp => by
    obtain ⟨p', -, h1, h2⟩ := exists_count S hS
    have : p = p' := Polynomial.eq_of_infinite_eval_eq p p' <|
      (Set.infinite_range_of_injective (f := fun m : ℕ => ((m + 1 : ℕ) : ℚ)) fun a b h => by
        simpa using h).mono <| by
        rintro _ ⟨m, rfl⟩
        exact (hp _ (by omega)).symm.trans (h1 _ (by omega))
    exact this ▸ h2

end QOU.MathlibExt.Ehrhart
