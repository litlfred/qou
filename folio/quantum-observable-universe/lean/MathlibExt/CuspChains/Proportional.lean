/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.OrbitChains
import Mathlib.Algebra.Order.Field.Basic

/-!
# The norm of a chain proportional to one with a large pairing

An invariant alternating cocycle `F` vanishes on relations and boundaries (`pairing_eq_zero`). Let `z`
and `w` be chains that are proportional modulo these, and let `F w > 0` and `V ‖w‖ ≤ F w`. Then `z` has a
representative `c` with `V ‖c‖ ≤ |F z|` (`exists_rep_le`).
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains GromovNorm

variable {G X : Type} [Group G] [MulAction G X] {n : ℕ}

/-- **Invariant alternating cocycles vanish on relations and boundaries.** -/
theorem pairing_eq_zero {R : Type} [CommRing R] {F : (Fin n → X) → R}
    (h1 : ∀ s : Fin n → X, ¬ Function.Injective s → F s = 0) (h2 : ∀ (g : G) s, F (g • s) = F s)
    (h3 : ∀ (s : Fin n → X) (π : Equiv.Perm (Fin n)),
      F (s ∘ π) = ((Equiv.Perm.sign π : ℤ) : R) * F s)
    (h4 : ∀ s : Fin (n + 1) → X, ∑ i : Fin (n + 1), (-1 : R) ^ (i : ℕ) * F (s ∘ i.succAbove) = 0)
    {c : C R X n} (hc : c ∈ bd R G X n) : linearCombination R F c = 0 := by
  have key : bd R G X n ≤ (⊥ : Submodule R R).comap (linearCombination R F) := by
    refine bd_le_comap _ ⊥ (fun s hs => ?_) (fun s g => ?_) (fun s π => ?_) fun s => ?_
    · simp [h1 s hs]
    · simp [h2]
    · simp [h3]
    · simpa [dS] using h4 s
  exact key hc

/-- **The representative with a small norm.** -/
theorem exists_rep_le {R : Type} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    {F : C R X n →ₗ[R] R} (hF : ∀ c ∈ bd R G X n, F c = 0) {z w : C R X n} {N : ℕ} (hN : N ≠ 0)
    (h : ∃ a b : R, N • (a • z - b • w) ∈ bd R G X n ∧ (a = 0 → N • w ∈ bd R G X n))
    (hw : 0 < F w) {V : R} (hV : V * l1 w ≤ F w) :
    ∃ c : C R X n, c - z ∈ bd R G X n ∧ V * l1 c ≤ |F z| := by
  obtain ⟨a, b, h1, h2⟩ := h
  have hN' : (N : R) ≠ 0 := Nat.cast_ne_zero.2 hN
  have ha : a ≠ 0 := fun ha => by
    have := hF _ (h2 ha)
    rw [map_nsmul, nsmul_eq_mul] at this
    exact (mul_ne_zero hN' hw.ne') this
  have hz : (b / a) • w - z ∈ bd R G X n := by
    have := Submodule.smul_mem _ (-(a * N)⁻¹) h1
    convert this using 1
    rw [← Nat.cast_smul_eq_nsmul R, smul_smul, smul_sub, smul_smul, smul_smul]
    have e1 : -(a * (N : R))⁻¹ * N * a = -1 := by field_simp
    have e2 : -(a * (N : R))⁻¹ * N * b = -(b / a) := by field_simp
    rw [e1, e2, neg_smul, neg_smul, one_smul]
    abel
  refine ⟨_, hz, ?_⟩
  have := hF _ hz
  rw [map_sub, sub_eq_zero, map_smul, smul_eq_mul] at this
  rw [← this, l1_smul, abs_mul, abs_of_pos hw, mul_left_comm]
  exact mul_le_mul_of_nonneg_left hV (abs_nonneg _)

end MathlibExt.CuspChains
