/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CasimirRoots.RootConnection
import Mathlib.Algebra.Lie.Weights.RootSystem

/-!
# The root vectors of a semisimple Lie algebra

A Lie algebra with a non-degenerate Killing form in characteristic zero has root vectors `x α` with `(x α, x (-α)) = 1`. In every
representation they satisfy the relations `RootVectors`, and a choice of positive roots satisfies `IsPositive`. These are the hypotheses
of `CasimirRoots.nabla_commute`, which holds over commutative rings. The statements here need a field: over the integers the Killing form
of `𝔰𝔩₂` takes the value 4 on `(e, f)`, so no root vectors have product 1.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 2.2.
-/

set_option autoImplicit false

open Finset LieAlgebra LieModule LieAlgebra.IsKilling Module

namespace CasimirRoots

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L] [FiniteDimensional K L] [IsKilling K L]
  {H : LieSubalgebra K L} [H.IsCartanSubalgebra] [IsTriangularizable K H L]

/-- **The root vectors of a semisimple Lie algebra.** Let `x α` be a root vector for each root `α`, with `(x α, x (-α)) = 1` in the
Killing form. In every representation the images of the `x α` satisfy the relations `RootVectors`. -/
theorem rootVectors_of_isKilling [DecidableEq (Dual K H)] {E : Type*} [Ring E] [Algebra K E] (ρ : L →ₗ⁅K⁆ E) {Φ : Finset (Dual K H)}
    (hΦ : ∀ v, v ∈ Φ ↔ ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v) {x : Dual K H → L} (h0 : ∀ v ∉ Φ, x v = 0)
    (hx : ∀ v ∈ Φ, x v ∈ rootSpace H v) (h1 : ∀ v ∈ Φ, killingForm K L (x v) (x (-v)) = 1) :
    RootVectors Φ (fun v => ρ (x v)) (fun v => ρ ⁅x v, x (-v)⁆) fun v w => algebraMap K E (killingForm K L ⁅x v, x w⁆ (x (-v - w))) := by
  have hneg : ∀ v ∈ Φ, -v ∈ Φ := fun v hv => by
    obtain ⟨α, h2, rfl⟩ := (hΦ v).1 hv
    exact (hΦ _).2 ⟨-α, h2.neg, rfl⟩
  have h00 : (0 : Dual K H) ∉ Φ := fun h => by
    obtain ⟨α, h2, h3⟩ := (hΦ 0).1 h
    exact h2 (Weight.coe_toLinear_eq_zero_iff.1 h3)
  have hbr : ∀ a b : L, ρ a * ρ b - ρ b * ρ a = ρ ⁅a, b⁆ := fun a b => by rw [LieHom.map_lie, Ring.lie_def]
  have hinv : ∀ a b c : L, killingForm K L ⁅a, b⁆ c = killingForm K L a ⁅b, c⁆ := fun a b c => traceForm_apply_lie_apply K L L a b c
  have hcomm : ∀ a b : L, killingForm K L a b = killingForm K L b a := fun a b => traceForm_comm K L L a b
  refine ⟨hneg, h00, fun v hv => by rw [h0 v hv, map_zero], fun v _ => hbr _ _, fun v hv w hw hne => ?_, fun v w u => Algebra.commutes _ _,
    fun v hv w hw hs => ?_, fun v hv => ?_⟩
  · rw [hbr, ← Algebra.smul_def, ← map_smul]
    congr 1
    have hm : ⁅x v, x w⁆ ∈ rootSpace H ((v + w : Dual K H) : H → K) := lie_mem_genWeightSpace_of_mem_genWeightSpace (hx v hv) (hx w hw)
    by_cases hs : v + w ∈ Φ
    · obtain ⟨γ, h2, h3⟩ := (hΦ _).1 hs
      have h4 : x (v + w) ∈ rootSpace H γ := (congrArg (fun u : Dual K H => x (v + w) ∈ rootSpace H (u : H → K)) h3).mpr (hx _ hs)
      rw [← h3] at hm
      have h5 := finrank_rootSpace_eq_one γ h2
      have h6 : x (v + w) ≠ 0 := fun h => by
        have := h1 _ hs
        rw [h, map_zero, LinearMap.zero_apply] at this
        exact zero_ne_one this
      obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (⟨x (v + w), h4⟩ : rootSpace H γ) fun h => h6 (congrArg Subtype.val h)).1 h5 ⟨_, hm⟩
      have h7 : c • x (v + w) = ⁅x v, x w⁆ := congrArg Subtype.val hc
      rw [← h7, map_smul, LinearMap.smul_apply, show -v - w = -(v + w) by abel, h1 _ hs, smul_eq_mul, mul_one]
    · rw [h0 _ hs, smul_zero]
      by_contra h2
      have h3 : genWeightSpace L ((v + w : Dual K H) : H → K) ≠ ⊥ := fun h => h2 (by rw [rootSpace, h] at hm; exact hm)
      refine hs ((hΦ _).2 ⟨⟨_, h3⟩, fun h4 => hne ?_, rfl⟩)
      have h5 : v + w = 0 := LinearMap.ext fun y => congrFun h4 y
      rw [add_comm] at h5
      exact eq_neg_of_add_eq_zero_left h5
  · rw [← map_neg]
    congr 1
    rw [show -v - (-v - w) = w by abel, ← lie_skew, map_neg, LinearMap.neg_apply, hinv, hcomm]
  · obtain ⟨α, h2, rfl⟩ := (hΦ v).1 hv
    have h3 := hx _ hv
    have h4 := hx _ (hneg _ hv)
    have h5 := lie_eq_killingForm_smul_of_mem_rootSpace_of_mem_rootSpace_neg (α := α) h3 h4
    rw [h1 _ hv, one_smul] at h5
    set y := (cartanEquivDual H).symm α.toLinear
    have e1 : ⁅(y : L), x α.toLinear⁆ = α y • x α.toLinear := lie_eq_smul_of_mem_rootSpace h3 y
    have e2 : ⁅(y : L), x (-α.toLinear)⁆ = -(α y • x (-α.toLinear)) := by
      rw [← neg_smul]; exact lie_eq_smul_of_mem_rootSpace h4 y
    rw [h5]
    have f1 := hbr y (x α.toLinear)
    have f2 := hbr y (x (-α.toLinear))
    rw [e1, map_smul] at f1
    rw [e2, map_neg, map_smul] at f2
    refine sub_eq_zero.1 ?_
    calc _ = (ρ y * ρ (x α.toLinear) - ρ (x α.toLinear) * ρ y) * ρ (x (-α.toLinear)) +
          ρ (x α.toLinear) * (ρ y * ρ (x (-α.toLinear)) - ρ (x (-α.toLinear)) * ρ y) := by noncomm_ring
      _ = 0 := by rw [f1, f2, mul_neg, smul_mul_assoc, mul_smul_comm, add_neg_cancel]

/-- Two positive roots are linearly independent, because the root system is reduced. -/
theorem isPositive_of_isKilling [DecidableEq (Dual K H)] {Φ P : Finset (Dual K H)}
    (hΦ : ∀ v, v ∈ Φ ↔ ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v) (h1 : P ⊆ Φ) (h2 : ∀ v ∈ Φ, v ∈ P ∨ -v ∈ P)
    (h3 : ∀ v ∈ P, -v ∉ P) : IsPositive K Φ P := by
  refine ⟨h1, h2, h3, fun v hv w hw hne m n h => ?_⟩
  obtain ⟨α, a1, rfl⟩ := (hΦ v).1 (h1 hv)
  obtain ⟨β, b1, rfl⟩ := (hΦ w).1 (h1 hw)
  have hw0 : β.toLinear ≠ 0 := fun h => b1 (Weight.coe_toLinear_eq_zero_iff.1 h)
  have hm : m = 0 := by
    by_contra hm
    have e : α.toLinear = (-(m⁻¹ * n)) • β.toLinear := by
      have := congrArg (m⁻¹ • ·) h
      simp only [smul_add, smul_smul, inv_mul_cancel₀ hm, one_smul, smul_zero] at this
      exact (eq_neg_of_add_eq_zero_left this).trans (neg_smul _ _).symm
    rcases eq_neg_or_eq_of_eq_smul β α a1 _ (funext fun y => LinearMap.congr_fun e y) with h4 | h4
    · exact h3 _ hw (by rw [← Weight.toLinear_neg, ← h4]; exact hv)
    · exact hne (by rw [h4])
  refine ⟨hm, ?_⟩
  rw [hm, zero_smul, zero_add] at h
  exact (smul_eq_zero.1 h).resolve_right hw0

/-- Every semisimple Lie algebra has positive roots and root vectors with `(x α, x (-α)) = 1`. -/
theorem exists_rootVectors [DecidableEq (Dual K H)] : ∃ (Φ P : Finset (Dual K H)) (x : Dual K H → L),
    (∀ v, v ∈ Φ ↔ ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v) ∧ P ⊆ Φ ∧ (∀ v ∈ Φ, v ∈ P ∨ -v ∈ P) ∧ (∀ v ∈ P, -v ∉ P) ∧
      (∀ v ∉ Φ, x v = 0) ∧ (∀ v ∈ Φ, x v ∈ rootSpace H v) ∧ ∀ v ∈ Φ, killingForm K L (x v) (x (-v)) = 1 := by
  have hfin : {v : Dual K H | ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v}.Finite :=
    (Set.finite_range (Weight.toLinear K H L)).subset fun v ⟨α, _, e⟩ => ⟨α, e⟩
  have hΦ : ∀ v, v ∈ hfin.toFinset ↔ ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v := fun v => hfin.mem_toFinset
  have hneg : ∀ v ∈ hfin.toFinset, -v ∈ hfin.toFinset := fun v hv => by
    obtain ⟨α, h2, rfl⟩ := (hΦ v).1 hv
    exact (hΦ _).2 ⟨-α, h2.neg, rfl⟩
  have h00 : ∀ v ∈ hfin.toFinset, v ≠ 0 := fun v hv h => by
    obtain ⟨α, h2, h3⟩ := (hΦ v).1 hv
    exact h2 (Weight.coe_toLinear_eq_zero_iff.1 (h3.trans h))
  obtain ⟨P, p1, p2, p3⟩ := exists_half hfin.toFinset hneg fun v hv h => h00 v hv (by
    have h2 : (2 : K) • v = 0 := by rw [two_smul]; nth_rw 1 [← h]; exact neg_add_cancel v
    exact (smul_eq_zero.1 h2).resolve_left two_ne_zero)
  have key : ∀ v ∈ hfin.toFinset, ∃ e f : L, e ∈ rootSpace H v ∧ f ∈ rootSpace H (-v : Dual K H) ∧ killingForm K L e f = 1 := fun v hv => by
    obtain ⟨α, h2, rfl⟩ := (hΦ v).1 hv
    obtain ⟨e, he, he0⟩ := α.exists_ne_zero
    obtain ⟨f, hf, hf0⟩ : ∃ f ∈ rootSpace H (-α), killingForm K L e f ≠ 0 := by
      by_contra! h
      exact he0 (by simpa using mem_ker_killingForm_of_mem_rootSpace_of_forall_rootSpace_neg K L H he h)
    exact ⟨e, (killingForm K L e f)⁻¹ • f, he, Submodule.smul_mem _ _ hf, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hf0]⟩
  choose! e f he hf hef using key
  refine ⟨hfin.toFinset, P, fun v => if v ∈ P then e v else if -v ∈ P then f (-v) else 0, hΦ, p1, p2, p3, fun v hv => ?_, fun v hv => ?_, fun v hv => ?_⟩
  · dsimp only
    rw [if_neg fun h => hv (p1 h), if_neg fun h => hv (by simpa using hneg _ (p1 h))]
  · dsimp only
    split_ifs with h1 h2
    · exact he v hv
    · simpa using hf (-v) (p1 h2)
    · exact absurd ((p2 v hv).resolve_left h1) h2
  · dsimp only
    rcases p2 v hv with h | h
    · rw [if_pos h, if_neg (p3 v h), neg_neg, if_pos h]; exact hef v hv
    · have h' : v ∉ P := fun h1 => p3 v h1 h
      rw [if_neg h', if_pos h, if_pos h]
      exact (traceForm_comm K L L _ _).trans (hef _ (hneg v hv))

end CasimirRoots
