/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLScaling.Definitions
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!

This file is split into a chain under `PLScaling/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 linear_eq_of_rcone
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section pres
variable {ι : Type} [Fintype ι] {κ : ι → Type} [∀ j, Fintype (κ j)]
  (φ : (j : ι) → κ j → E →ₗ[ℝ] ℝ) (r : (j : ι) → κ j → ℝ)

variable {φ r}

omit [Fintype ι] [∀ j, Fintype (κ j)] in
lemma add_smul_mem_piece {j : ι} {y x : E} (hy : y ∈ piece φ r j) (hx : x ∈ rcone φ j)
    {s : ℝ} (hs : 0 ≤ s) : y + s • x ∈ piece φ r j := fun i => by
  have := mul_nonpos_of_nonneg_of_nonpos hs (hx i)
  simp only [map_add, map_smul, smul_eq_mul]
  linarith [hy i]

omit [Fintype ι] [∀ j, Fintype (κ j)] in
lemma smul_mem_rcone {j : ι} {x : E} (hx : x ∈ rcone φ j) {s : ℝ} (hs : 0 ≤ s) :
    s • x ∈ rcone φ j := fun i => by
  simp only [map_smul, smul_eq_mul]
  exact mul_nonpos_of_nonneg_of_nonpos hs (hx i)

omit [∀ j, Fintype (κ j)] in
/-- **The recession cones of the nonempty pieces cover.** -/
theorem rcone_cover (hcov : ∀ x, ∃ j, x ∈ piece φ r j) (x : E) :
    ∃ j, (piece φ r j).Nonempty ∧ x ∈ rcone φ j := by
  classical
  choose J hJ using fun n : ℕ => hcov ((n : ℝ) • x)
  haveI : Nonempty ι := ⟨J 0⟩
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber J
  have hinf : (J ⁻¹' {j}).Infinite := Set.infinite_coe_iff.mp hj
  obtain ⟨n₀, hn₀, -⟩ := hinf.exists_gt 0
  refine ⟨j, ⟨_, (show J n₀ = j from hn₀) ▸ hJ n₀⟩, fun i => ?_⟩
  by_contra hpos
  push_neg at hpos
  obtain ⟨n, hn, hlt⟩ := hinf.exists_gt ⌈r j i / φ j i x⌉₊
  have hmem := (show J n = j from hn) ▸ hJ n
  have h1 := hmem i
  rw [map_smul, smul_eq_mul] at h1
  have h2 : r j i / φ j i x < n := by
    have := Nat.le_ceil (r j i / φ j i x)
    exact lt_of_le_of_lt this (by exact_mod_cast hlt)
  rw [div_lt_iff₀ hpos] at h2
  linarith

variable (A : ι → E →ᵃ[ℝ] E)

omit [Fintype ι] [∀ j, Fintype (κ j)] in
/-- **Two recession cones give the same linear part where they meet** (for a Lipschitz `f`). -/
theorem linear_eq_of_rcone {f : E → E} (hfA : ∀ j, EqOn f (A j) (piece φ r j)) {C : ℝ}
    (hC : ∀ a b, ‖f b - f a‖ ≤ C * ‖b - a‖) {j l : ι} (hj : (piece φ r j).Nonempty)
    (hl : (piece φ r l).Nonempty) {x : E} (hxj : x ∈ rcone φ j) (hxl : x ∈ rcone φ l) :
    (A j).linear x = (A l).linear x := by
  obtain ⟨y, hy⟩ := hj
  obtain ⟨z, hz⟩ := hl
  set d := (A j).linear x - (A l).linear x
  set D := A j y - A l z
  have hbound : ∀ n : ℕ, (n : ℝ) * ‖d‖ ≤ C * ‖y - z‖ + ‖D‖ := by
    intro n
    have hy' := add_smul_mem_piece hy hxj (Nat.cast_nonneg n)
    have hz' := add_smul_mem_piece hz hxl (Nat.cast_nonneg n)
    have h := hC (z + (n : ℝ) • x) (y + (n : ℝ) • x)
    rw [hfA j hy', hfA l hz', affine_apply_eq ℝ (A j), affine_apply_eq ℝ (A l), map_add, map_add,
      map_smul, map_smul] at h
    have e : (A j).linear y + (n : ℝ) • (A j).linear x + A j 0 -
        ((A l).linear z + (n : ℝ) • (A l).linear x + A l 0) = D + (n : ℝ) • d := by
      simp only [D, d, affine_apply_eq ℝ (A j) y, affine_apply_eq ℝ (A l) z, smul_sub]
      abel
    rw [e, show y + (n : ℝ) • x - (z + (n : ℝ) • x) = y - z by abel] at h
    have h3 : ‖(n : ℝ) • d‖ ≤ ‖D + (n : ℝ) • d‖ + ‖D‖ := by
      have := norm_sub_le (D + (n : ℝ) • d) D
      rwa [add_sub_cancel_left] at this
    rw [norm_smul, Real.norm_natCast] at h3
    linarith
  have hd : ‖d‖ = 0 := by
    by_contra hne
    have hpos : 0 < ‖d‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne)
    obtain ⟨n, hn⟩ := exists_nat_gt ((C * ‖y - z‖ + ‖D‖) / ‖d‖)
    rw [div_lt_iff₀ hpos] at hn
    linarith [hbound n]
  exact sub_eq_zero.mp (norm_eq_zero.mp hd)

/-- **The cone map at infinity.** -/
noncomputable def coneMap (hcov : ∀ x, ∃ j, x ∈ piece φ r j) (x : E) : E :=
  (A (rcone_cover hcov x).choose).linear x

omit [∀ j, Fintype (κ j)] in
theorem coneMap_eq {f : E → E} (hfA : ∀ j, EqOn f (A j) (piece φ r j)) {C : ℝ}
    (hC : ∀ a b, ‖f b - f a‖ ≤ C * ‖b - a‖) (hcov : ∀ x, ∃ j, x ∈ piece φ r j) {j : ι}
    (hj : (piece φ r j).Nonempty) {x : E} (hx : x ∈ rcone φ j) :
    coneMap A hcov x = (A j).linear x :=
  linear_eq_of_rcone A hfA hC (rcone_cover hcov x).choose_spec.1 hj
    (rcone_cover hcov x).choose_spec.2 hx
end pres

lemma scalFun_zero (f G : E → E) (x : E) : scalFun f G 0 x = G x := by simp [scalFun]

lemma scalFun_of_ne (f G : E → E) {s : ℝ} (hs : s ≠ 0) (x : E) :
    scalFun f G s x = s • f (s⁻¹ • x) := by simp [scalFun, hs]

lemma scalFun_one (f G : E → E) (x : E) : scalFun f G 1 x = f x := by simp [scalFun]

section track

variable {ι : Type} [Fintype ι] {κ : ι → Type} [∀ j, Fintype (κ j)]
  {φ : (j : ι) → κ j → E →ₗ[ℝ] ℝ} {r : (j : ι) → κ j → ℝ} (A : ι → E →ᵃ[ℝ] E)

local notation "π₁" => LinearMap.fst ℝ ℝ E
local notation "π₂" => LinearMap.snd ℝ ℝ E

/-- **The scaling track is PL.** -/
theorem isPL_scalTrack {f : E → E} (hcov : ∀ x, ∃ j, x ∈ piece φ r j)
    (hfA : ∀ j, EqOn f (A j) (piece φ r j)) {C : ℝ} (hC : ∀ a b, ‖f b - f a‖ ≤ C * ‖b - a‖) :
    IsPL ℝ fun p : ℝ × E => scalFun f (coneMap A hcov) (clamp01 p.1 : ℝ) p.2 := by
  classical
  let N := {j // (piece φ r j).Nonempty}
  let P : ι ⊕ N ⊕ N → Set (ℝ × E) :=
    Sum.elim (fun j => highSet (piece φ r j))
      (Sum.elim (fun j => {p | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ ∀ i, φ j.1 i p.2 ≤ p.1 * r j.1 i})
        (fun j => {p | p.1 ≤ 0 ∧ ∀ i, φ j.1 i p.2 ≤ 0}))
  let B : ι ⊕ N ⊕ N → ℝ × E →ᵃ[ℝ] E :=
    Sum.elim (fun j => (A j).comp (π₂ : ℝ × E →ₗ[ℝ] E).toAffineMap)
      (Sum.elim (fun j => ((A j.1).linear.comp π₂ +
          (LinearMap.fst ℝ ℝ E).smulRight (A j.1 0)).toAffineMap)
        (fun j => ((A j.1).linear.comp π₂).toAffineMap))
  refine ⟨_, inferInstance, P, B, ?_, ?_, ?_⟩
  · rintro (j | j | j)
    · exact isPolyhedron_highSet ⟨κ j, inferInstance, φ j, r j, rfl⟩
    · have : {p : ℝ × E | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ ∀ i, φ j.1 i p.2 ≤ p.1 * r j.1 i} =
          {p : ℝ × E | 0 ≤ p.1 ∧ p.1 ≤ 1} ∩ ⋂ i, {p : ℝ × E | φ j.1 i p.2 ≤ p.1 * r j.1 i} := by
        ext p; simp [and_assoc]
      show IsPolyhedron ℝ {p : ℝ × E | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ ∀ i, φ j.1 i p.2 ≤ p.1 * r j.1 i}
      rw [this]
      exact isPolyhedron_slab.inter (IsPolyhedron.iInter fun i =>
        IsPolyhedron.of_iff ℝ ((φ j.1 i).comp π₂ - r j.1 i • π₁) 0 fun p => by
          simp; constructor <;> intro h <;> linarith)
    · have : {p : ℝ × E | p.1 ≤ 0 ∧ ∀ i, φ j.1 i p.2 ≤ 0} =
          {p : ℝ × E | p.1 ≤ 0} ∩ ⋂ i, {p : ℝ × E | φ j.1 i p.2 ≤ 0} := by
        ext p; simp
      show IsPolyhedron ℝ {p : ℝ × E | p.1 ≤ 0 ∧ ∀ i, φ j.1 i p.2 ≤ 0}
      rw [this]
      exact isPolyhedron_lowSet.inter (IsPolyhedron.iInter fun i =>
        IsPolyhedron.of_iff ℝ ((φ j.1 i).comp π₂) 0 fun p => by simp)
  · refine eq_univ_of_forall fun p => ?_
    obtain ⟨t, x⟩ := p
    simp only [mem_iUnion]
    rcases le_or_gt t 0 with ht0 | ht0
    · obtain ⟨j, hj, hx⟩ := rcone_cover hcov x
      refine ⟨Sum.inr (Sum.inr ⟨j, hj⟩), ?_⟩
      simp only [P, Sum.elim_inr, mem_setOf_eq]
      exact ⟨ht0, hx⟩
    rcases le_or_gt 1 t with ht1 | ht1
    · obtain ⟨j, hj⟩ := hcov x
      refine ⟨Sum.inl j, ?_⟩
      simp only [P, Sum.elim_inl, highSet, mem_setOf_eq]
      exact ⟨ht1, hj⟩
    obtain ⟨j, hj⟩ := hcov (t⁻¹ • x)
    refine ⟨Sum.inr (Sum.inl ⟨j, _, hj⟩), ?_⟩
    simp only [P, Sum.elim_inr, Sum.elim_inl, mem_setOf_eq]
    refine ⟨ht0.le, ht1.le, fun i => ?_⟩
    have := hj i
    rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ ht0] at this
    exact this
  · rintro (j | j | j) ⟨t, x⟩ hp
    · simp only [P, Sum.elim_inl, highSet, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inl]
      rw [clamp01_of_one_le hp.1, scalFun_one]
      simp [hfA j hp.2]
    · simp only [P, Sum.elim_inr, Sum.elim_inl, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inr, Sum.elim_inl]
      obtain ⟨h0, h1, hφ⟩ := hp
      rw [clamp01_of_mem h0 h1]
      rcases h0.eq_or_lt with rfl | ht
      · rw [scalFun_zero, coneMap_eq A hfA hC hcov j.2 (fun i => by simpa using hφ i)]
        simp
      · rw [scalFun_of_ne _ _ ht.ne']
        have hmem : t⁻¹ • x ∈ piece φ r j.1 := fun i => by
          rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ ht]
          exact hφ i
        rw [hfA j.1 hmem, affine_apply_eq ℝ (A j.1)]
        simp [smul_add, smul_smul, ht.ne']
    · simp only [P, Sum.elim_inr, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inr]
      rw [clamp01_of_nonpos hp.1, scalFun_zero, coneMap_eq A hfA hC hcov j.2 hp.2]
      simp

end track

section main

/-- A PL map with an explicit half-space presentation of its pieces. -/
lemma IsPL.exists_pres {f : E → E} (hf : IsPL ℝ f) :
    ∃ (ι : Type) (_ : Fintype ι) (κ : ι → Type) (_ : ∀ j, Fintype (κ j))
      (φ : (j : ι) → κ j → E →ₗ[ℝ] ℝ) (r : (j : ι) → κ j → ℝ) (A : ι → E →ᵃ[ℝ] E),
      (∀ x, ∃ j, x ∈ piece φ r j) ∧ ∀ j, EqOn f (A j) (piece φ r j) := by
  obtain ⟨ι, hι, K, A, hK, hKu, hfA⟩ := hf
  choose κ hκ φ r hKeq using hK
  refine ⟨ι, hι, κ, hκ, φ, r, A, fun x => ?_, fun j => ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hKu ▸ mem_univ x)
    exact ⟨j, by rw [hKeq j] at hj; exact hj⟩
  · have := hfA j
    rwa [hKeq j] at this

lemma clamp01_zero : (clamp01 0 : ℝ) = 0 := clamp01_of_nonpos le_rfl
end main
end QOU.MathlibExt.PL
