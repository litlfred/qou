/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# The Alexander track is piecewise linear

The Alexander family of a map `f` is `s • f (s⁻¹ • x)`, and `x` at `s = 0`. When `f` is
piecewise linear and is the identity outside a box, the family is piecewise linear in `(s, x)`
together: each polyhedral piece of `f` becomes a cone, and the rest is a few half-spaces.

* `alexFun`: the family, with `alexFun_zero`, `alexFun_one`, `alexFun_of_ne`.
* `clamp01`: the clamp of `ℝ` onto the unit interval, with its three cases.
* `lowSet`, `highSet`, `coneSet`, `outSet`: the pieces, each a polyhedron.
* `isPL_alexTrack`: the track is piecewise linear.

Linear forms and the order of `ℝ`; no limit, norm or topology (`Mathlib.Topology.UnitInterval` is
imported for the name of the interval `[0, 1]`). Moved out of
`QOU.Transcendental.BraidKnotOctonion.PLAlexander` by the per-theorem transcendental strangler
(bean `qou-tnz4`), names unchanged. That the family is a continuous isotopy, which is the
Alexander trick, stays there.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-! ## The Alexander family -/

/-- The Alexander family as a function: `x` at `s = 0`, else `s • f (s⁻¹ • x)`. -/
noncomputable def alexFun (f : E → E) (s : ℝ) (x : E) : E :=
  if s = 0 then x else s • f (s⁻¹ • x)

lemma alexFun_zero (f : E → E) (x : E) : alexFun f 0 x = x := by simp [alexFun]

lemma alexFun_one (f : E → E) (x : E) : alexFun f 1 x = f x := by simp [alexFun]

lemma alexFun_of_ne (f : E → E) {s : ℝ} (hs : s ≠ 0) (x : E) :
    alexFun f s x = s • f (s⁻¹ • x) := by simp [alexFun, hs]

/-- The clamp of `ℝ` onto the unit interval. -/
noncomputable abbrev clamp01 (t : ℝ) : unitInterval := projIcc 0 1 zero_le_one t

/-! ## The track is PL -/

lemma clamp01_coe (t : ℝ) : (clamp01 t : ℝ) = max 0 (min 1 t) := by
  simp [clamp01, coe_projIcc]

lemma clamp01_of_nonpos {t : ℝ} (ht : t ≤ 0) : (clamp01 t : ℝ) = 0 := by
  rw [clamp01_coe]; rw [min_eq_right (by linarith)]; exact max_eq_left ht

lemma clamp01_of_one_le {t : ℝ} (ht : 1 ≤ t) : (clamp01 t : ℝ) = 1 := by
  rw [clamp01_coe, min_eq_left ht]; exact max_eq_right zero_le_one

lemma clamp01_of_mem {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : (clamp01 t : ℝ) = t := by
  rw [clamp01_coe, min_eq_right h1]; exact max_eq_right h0

section track

variable {n : ℕ} (c : Fin n → E →ₗ[ℝ] ℝ) (R : ℝ)

local notation "π₁" => LinearMap.fst ℝ ℝ E
local notation "π₂" => LinearMap.snd ℝ ℝ E

/-- `t ≤ 0`. -/
def lowSet : Set (ℝ × E) := {p | p.1 ≤ 0}

/-- `t ≥ 1` and `x ∈ K`. -/
def highSet (K : Set E) : Set (ℝ × E) := {p | 1 ≤ p.1 ∧ p.2 ∈ K}

/-- `0 ≤ t ≤ 1`, `φ i x ≤ t * r i` for all `i`, and `|c k x| ≤ t * R` for all `k`. -/
def coneSet {κ : Type} (φ : κ → E →ₗ[ℝ] ℝ) (r : κ → ℝ) : Set (ℝ × E) :=
  {p | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ (∀ i, φ i p.2 ≤ p.1 * r i) ∧
    ∀ k, c k p.2 ≤ p.1 * R ∧ -c k p.2 ≤ p.1 * R}

/-- `0 ≤ t ≤ 1` and `t * R ≤ ψ x`. -/
def outSet (ψ : E →ₗ[ℝ] ℝ) : Set (ℝ × E) := {p | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.1 * R ≤ ψ p.2}

lemma isPolyhedron_lowSet : IsPolyhedron ℝ (lowSet (E := E)) :=
  IsPolyhedron.of_iff ℝ π₁ 0 fun p => by simp

lemma isPolyhedron_highSet {K : Set E} (hK : IsPolyhedron ℝ K) : IsPolyhedron ℝ (highSet K) := by
  have : highSet K = {p : ℝ × E | 1 ≤ p.1} ∩ (π₂ : ℝ × E →ₗ[ℝ] E).toAffineMap ⁻¹' K := by
    ext p; simp [highSet]
  rw [this]
  exact (IsPolyhedron.of_iff ℝ (-π₁) (-1) fun p => by simp).inter (hK.preimage _)

lemma isPolyhedron_slab : IsPolyhedron ℝ {p : ℝ × E | 0 ≤ p.1 ∧ p.1 ≤ 1} := by
  rw [setOf_and]
  exact (IsPolyhedron.of_iff ℝ (-π₁) 0 fun p => by simp).inter
    (IsPolyhedron.of_iff ℝ π₁ 1 fun p => by simp)

lemma isPolyhedron_coneSet {κ : Type} [Fintype κ] (φ : κ → E →ₗ[ℝ] ℝ) (r : κ → ℝ) :
    IsPolyhedron ℝ (coneSet c R φ r) := by
  have : coneSet c R φ r = {p : ℝ × E | 0 ≤ p.1 ∧ p.1 ≤ 1} ∩
      ((⋂ i, {p : ℝ × E | φ i p.2 ≤ p.1 * r i}) ∩
        ⋂ k, ({p : ℝ × E | c k p.2 ≤ p.1 * R} ∩ {p : ℝ × E | -c k p.2 ≤ p.1 * R})) := by
    ext p; simp [coneSet, and_assoc]
  rw [this]
  refine isPolyhedron_slab.inter ((IsPolyhedron.iInter fun i => ?_).inter
    (IsPolyhedron.iInter fun k => (?_ : IsPolyhedron ℝ _).inter ?_))
  · exact IsPolyhedron.of_iff ℝ ((φ i).comp π₂ - r i • π₁) 0 fun p => by
      simp; constructor <;> intro h <;> linarith
  · exact IsPolyhedron.of_iff ℝ ((c k).comp π₂ - R • π₁) 0 fun p => by
      simp; constructor <;> intro h <;> linarith
  · exact IsPolyhedron.of_iff ℝ (-(c k).comp π₂ - R • π₁) 0 fun p => by
      simp; constructor <;> intro h <;> linarith

lemma isPolyhedron_outSet (ψ : E →ₗ[ℝ] ℝ) : IsPolyhedron ℝ (outSet R ψ) := by
  have : outSet R ψ = {p : ℝ × E | 0 ≤ p.1 ∧ p.1 ≤ 1} ∩ {p | p.1 * R ≤ ψ p.2} := by
    ext p; simp [outSet, and_assoc]
  rw [this]
  exact isPolyhedron_slab.inter (IsPolyhedron.of_iff ℝ (R • π₁ - ψ.comp π₂) 0 fun p => by
    simp; constructor <;> intro h <;> linarith)

/-- **The Alexander track is PL.** -/
theorem isPL_alexTrack (hc : ∀ y, (∀ k, c k y = 0) → y = 0) {f : E → E} (hf : IsPL ℝ f)
    (hR : ∀ y, (∃ k, R ≤ |c k y|) → f y = y) :
    IsPL ℝ fun p : ℝ × E => alexFun f (clamp01 p.1 : ℝ) p.2 := by
  classical
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  choose κ hκ φ r hKeq using hK
  haveI : ∀ j, Fintype (κ j) := hκ
  let P : Unit ⊕ ι ⊕ ι ⊕ (Fin n ⊕ Fin n) → Set (ℝ × E) :=
    Sum.elim (fun _ => lowSet) (Sum.elim (fun j => highSet (K j))
      (Sum.elim (fun j => coneSet c R (φ j) (r j))
        (Sum.elim (fun k => outSet R (c k)) (fun k => outSet R (-c k)))))
  let B : Unit ⊕ ι ⊕ ι ⊕ (Fin n ⊕ Fin n) → ℝ × E →ᵃ[ℝ] E :=
    Sum.elim (fun _ => (π₂ : ℝ × E →ₗ[ℝ] E).toAffineMap)
      (Sum.elim (fun j => (A j).comp (π₂ : ℝ × E →ₗ[ℝ] E).toAffineMap)
        (Sum.elim (fun j => ((A j).linear.comp π₂ +
            (LinearMap.fst ℝ ℝ E).smulRight (A j 0)).toAffineMap)
          (fun _ => (π₂ : ℝ × E →ₗ[ℝ] E).toAffineMap)))
  refine ⟨_, inferInstance, P, B, ?_, ?_, ?_⟩
  · rintro (_ | j | j | k | k)
    · exact isPolyhedron_lowSet
    · exact isPolyhedron_highSet ⟨κ j, hκ j, φ j, r j, hKeq j⟩
    · exact isPolyhedron_coneSet c R (φ j) (r j)
    · exact isPolyhedron_outSet R (c k)
    · exact isPolyhedron_outSet R (-c k)
  · refine eq_univ_of_forall fun p => ?_
    obtain ⟨t, x⟩ := p
    simp only [mem_iUnion]
    rcases le_or_gt t 0 with ht0 | ht0
    · refine ⟨Sum.inl (), ?_⟩
      simp only [P, Sum.elim_inl, lowSet, mem_setOf_eq]
      exact ht0
    rcases le_or_gt 1 t with ht1 | ht1
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hKu ▸ mem_univ x)
      refine ⟨Sum.inr (Sum.inl j), ?_⟩
      simp only [P, Sum.elim_inl, Sum.elim_inr, highSet, mem_setOf_eq]
      exact ⟨ht1, hj⟩
    by_cases hp : ∃ k, t * R ≤ c k x
    · obtain ⟨k, hk⟩ := hp
      refine ⟨Sum.inr (Sum.inr (Sum.inr (Sum.inl k))), ?_⟩
      simp only [P, Sum.elim_inr, outSet]
      exact ⟨ht0.le, ht1.le, hk⟩
    by_cases hm : ∃ k, t * R ≤ -c k x
    · obtain ⟨k, hk⟩ := hm
      refine ⟨Sum.inr (Sum.inr (Sum.inr (Sum.inr k))), ?_⟩
      simp only [P, Sum.elim_inr, outSet, mem_setOf_eq]
      exact ⟨ht0.le, ht1.le, by simpa using hk⟩
    push_neg at hp hm
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hKu ▸ mem_univ (t⁻¹ • x))
    rw [hKeq j, mem_setOf_eq] at hj
    refine ⟨Sum.inr (Sum.inr (Sum.inl j)), ?_⟩
    simp only [P, Sum.elim_inl, Sum.elim_inr, coneSet, mem_setOf_eq]
    refine ⟨ht0.le, ht1.le, fun i => ?_, fun k => ⟨(hp k).le, (hm k).le⟩⟩
    have := hj i
    rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ ht0] at this
    exact this
  · rintro (_ | j | j | k | k) ⟨t, x⟩ hp
    · simp only [P, Sum.elim_inl, lowSet, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inl]
      rw [clamp01_of_nonpos hp, alexFun_zero]
      simp
    · simp only [P, Sum.elim_inl, Sum.elim_inr, highSet, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inr]
      rw [clamp01_of_one_le hp.1, alexFun_one]
      simp [hfA j hp.2]
    · simp only [P, Sum.elim_inl, Sum.elim_inr, coneSet, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inr]
      obtain ⟨h0, h1, hφ, hck⟩ := hp
      rw [clamp01_of_mem h0 h1]
      rcases h0.eq_or_lt with rfl | ht
      · have hx : x = 0 := hc x fun k => by
          have := hck k
          simp only [zero_mul] at this
          linarith [this.1, this.2]
        subst hx
        simp [alexFun_zero]
      · rw [alexFun_of_ne _ ht.ne']
        have hmem : t⁻¹ • x ∈ K j := by
          rw [hKeq j, mem_setOf_eq]
          intro i
          rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ ht]
          exact hφ i
        rw [hfA j hmem, affine_apply_eq ℝ (A j)]
        simp [smul_add, smul_smul, ht.ne']
    · simp only [P, Sum.elim_inr, outSet] at hp
      simp only [B, Sum.elim_inr]
      obtain ⟨h0, h1, hk⟩ := hp
      rw [clamp01_of_mem h0 h1]
      rcases h0.eq_or_lt with rfl | ht
      · simp [alexFun_zero]
      · rw [alexFun_of_ne _ ht.ne']
        have hfix : f (t⁻¹ • x) = t⁻¹ • x := by
          refine hR _ ⟨k, le_trans ?_ (le_abs_self _)⟩
          rw [map_smul, smul_eq_mul, le_inv_mul_iff₀ ht]
          exact hk
        rw [hfix, smul_smul, mul_inv_cancel₀ ht.ne', one_smul]
        simp
    · simp only [P, Sum.elim_inr, outSet, mem_setOf_eq] at hp
      simp only [B, Sum.elim_inr]
      obtain ⟨h0, h1, hk⟩ := hp
      rw [clamp01_of_mem h0 h1]
      rcases h0.eq_or_lt with rfl | ht
      · simp [alexFun_zero]
      · rw [alexFun_of_ne _ ht.ne']
        have hfix : f (t⁻¹ • x) = t⁻¹ • x := by
          refine hR _ ⟨k, le_trans ?_ (neg_le_abs _)⟩
          rw [map_smul, smul_eq_mul, ← mul_neg, le_inv_mul_iff₀ ht]
          simpa using hk
        rw [hfix, smul_smul, mul_inv_cancel₀ ht.ne', one_smul]
        simp

end track

end QOU.MathlibExt.PL
