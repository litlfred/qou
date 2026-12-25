/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Dimension.LinearMap
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.Algebra.Star.Module
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false

/-!
# The complex span of a real subspace

For a real subspace `S` of a complex algebra, the complex span of `S` is `S + I S`
(`mem_span_real`), and it is closed under commutators when `S` is (`lie_mem_span_real`). When `S`
consists of skew-adjoint elements, a skew-adjoint element of the complex span of the commutators of
the complex span of `S` is a real combination of commutators of `S` (`mem_span_lie_of_skew`): this
is `𝔤 ∩ [𝔤_ℂ, 𝔤_ℂ] = [𝔤, 𝔤]` for a real form `𝔤`. `exists_coordinates` gives linear coordinates on
the span of a set, with respect to finitely many of its elements.
-/

namespace Submodule

open Complex

/-- Finitely many elements of a spanning set, with linear coordinates. -/
theorem exists_coordinates {𝓡 : Type*} [AddCommGroup 𝓡] [Module ℝ 𝓡] [FiniteDimensional ℝ 𝓡]
    (s : Set 𝓡) : ∃ (M : ℕ) (e : Fin M → 𝓡) (x : Fin M → 𝓡 →ₗ[ℝ] ℝ), (∀ i, e i ∈ s) ∧
      ∀ X ∈ Submodule.span ℝ s, X = ∑ i, x i X • e i := by
  obtain ⟨t, hts, ht⟩ := (Submodule.fg_span_iff_fg_span_finset_subset s).1
    (IsNoetherian.noetherian (Submodule.span ℝ s))
  let e : Fin t.card → 𝓡 := fun i => (t.equivFin.symm i : 𝓡)
  let Φ : (Fin t.card → ℝ) →ₗ[ℝ] 𝓡 := Fintype.linearCombination ℝ e
  have hr : LinearMap.range Φ = Submodule.span ℝ s := by
    rw [ht, Fintype.range_linearCombination]
    congr 1
    ext y
    constructor
    · rintro ⟨i, rfl⟩; exact (t.equivFin.symm i).2
    · intro hy; exact ⟨t.equivFin ⟨y, hy⟩, by simp [e]⟩
  obtain ⟨g, hg⟩ := Φ.rangeRestrict.exists_rightInverse_of_surjective Φ.range_rangeRestrict
  obtain ⟨G, hG⟩ := LinearMap.exists_extend g
  refine ⟨t.card, e, fun i => (LinearMap.proj i).comp G, fun i => hts (t.equivFin.symm i).2, ?_⟩
  intro X hX
  rw [← hr] at hX
  have h1 : Φ (g ⟨X, hX⟩) = X := congrArg Subtype.val (LinearMap.congr_fun hg ⟨X, hX⟩)
  have h2 : G X = g ⟨X, hX⟩ := LinearMap.congr_fun hG ⟨X, hX⟩
  conv_lhs => rw [← h1, ← h2]
  exact Fintype.linearCombination_apply ℝ e (G X)

variable {𝓐 : Type*} [Ring 𝓐] [Algebra ℂ 𝓐] {S : Submodule ℝ 𝓐}

/-- The complex span of a real subspace `S` is `S + I S`. -/
theorem mem_span_real {Z : 𝓐} :
    Z ∈ span ℂ (S : Set 𝓐) ↔ ∃ X ∈ S, ∃ Y ∈ S, Z = X + I • Y := by
  constructor
  · intro h
    induction h using Submodule.span_induction with
    | mem X hX => exact ⟨X, hX, 0, Submodule.zero_mem _, by simp⟩
    | zero => exact ⟨0, Submodule.zero_mem _, 0, Submodule.zero_mem _, by simp⟩
    | add Z Z' _ _ h h' =>
      obtain ⟨X, hX, Y, hY, rfl⟩ := h
      obtain ⟨X', hX', Y', hY', rfl⟩ := h'
      exact ⟨X + X', Submodule.add_mem _ hX hX', Y + Y', Submodule.add_mem _ hY hY', by module⟩
    | smul z Z _ h =>
      obtain ⟨X, hX, Y, hY, rfl⟩ := h
      refine ⟨z.re • X - z.im • Y, Submodule.sub_mem _ (Submodule.smul_mem _ _ hX)
        (Submodule.smul_mem _ _ hY), z.im • X + z.re • Y, Submodule.add_mem _
        (Submodule.smul_mem _ _ hX) (Submodule.smul_mem _ _ hY), ?_⟩
      have r : ∀ (t : ℝ) (W : 𝓐), t • W = (t : ℂ) • W := fun t W => (Complex.coe_smul t W).symm
      rw [r, r, r, r]
      conv_lhs => rw [← Complex.re_add_im z]
      have hI : I * I = -1 := I_mul_I
      rw [smul_add, add_smul, add_smul, smul_add, smul_smul I, smul_smul I, smul_smul (_ * I) I,
        mul_assoc, hI, smul_smul _ I]
      module
  · rintro ⟨X, hX, Y, hY, rfl⟩
    exact Submodule.add_mem _ (Submodule.subset_span hX)
      (Submodule.smul_mem _ _ (Submodule.subset_span hY))

/-- If `S` is closed under commutators, so is its complex span. -/
theorem lie_mem_span_real (hS : ∀ X ∈ S, ∀ Y ∈ S, X * Y - Y * X ∈ S) {X Y : 𝓐}
    (hX : X ∈ span ℂ (S : Set 𝓐)) (hY : Y ∈ span ℂ (S : Set 𝓐)) :
    X * Y - Y * X ∈ span ℂ (S : Set 𝓐) := by
  obtain ⟨A, hA, B, hB, rfl⟩ := mem_span_real.1 hX
  obtain ⟨C, hC, E, hE, rfl⟩ := mem_span_real.1 hY
  have e : (A + I • B) * (C + I • E) - (C + I • E) * (A + I • B) =
      (A * C - C * A) + I • (A * E - E * A) + I • (B * C - C * B) +
        (I * I) • (B * E - E * B) := by
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm]
    module
  have s : ∀ {W : 𝓐}, W ∈ S → W ∈ span ℂ (S : Set 𝓐) := fun h => Submodule.subset_span h
  rw [e]
  exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _
    (s (hS _ hA _ hC)) (Submodule.smul_mem _ _ (s (hS _ hA _ hE))))
    (Submodule.smul_mem _ _ (s (hS _ hB _ hC))))
    (Submodule.smul_mem _ _ (s (hS _ hB _ hE)))

/-- Let `S` consist of skew-adjoint elements. A skew-adjoint complex combination of commutators of the
complex span of `S` is a real combination of commutators of `S`. -/
theorem mem_span_lie_of_skew [StarRing 𝓐] [StarModule ℂ 𝓐] [StarModule ℝ 𝓐]
    (hsk : ∀ X ∈ S, star X = -X) {X : 𝓐} (hX : star X = -X)
    (h : X ∈ span ℂ {Z | ∃ P ∈ span ℂ (S : Set 𝓐), ∃ Q ∈ span ℂ (S : Set 𝓐), Z = P * Q - Q * P}) :
    X ∈ Submodule.span ℝ {Z | ∃ P ∈ S, ∃ Q ∈ S, Z = P * Q - Q * P} := by
  set B' := span ℝ {Z : 𝓐 | ∃ P ∈ S, ∃ Q ∈ S, Z = P * Q - Q * P} with hS
  have hskew : ∀ Z ∈ B', star Z = -Z := by
    intro Z hZ
    induction hZ using Submodule.span_induction with
    | mem Z hZ =>
      obtain ⟨P, hP, Q, hQ, rfl⟩ := hZ
      rw [star_sub, star_mul, star_mul, hsk _ hP,
        hsk _ hQ]
      noncomm_ring
    | zero => simp
    | add Z W _ _ h h' => rw [star_add, h, h']; abel
    | smul r Z _ h => rw [star_smul, h, star_trivial, smul_neg]
  have hbr : ∀ {P Q : 𝓐}, P ∈ S → Q ∈ S → P * Q - Q * P ∈ B' :=
    fun hP hQ => Submodule.subset_span ⟨_, hP, _, hQ, rfl⟩
  have key : ∀ Z ∈ span ℂ {Z | ∃ P ∈ span ℂ (S : Set 𝓐), ∃ Q ∈ span ℂ (S : Set 𝓐),
      Z = P * Q - Q * P},
      ∃ A ∈ B', ∃ B ∈ B', Z = A + I • B := by
    intro Z hZ
    induction hZ using Submodule.span_induction with
    | mem Z hZ =>
      obtain ⟨X, hX, Y, hY, rfl⟩ := hZ
      obtain ⟨A, hA, B, hB, rfl⟩ := mem_span_real.1 hX
      obtain ⟨C, hC, E, hE, rfl⟩ := mem_span_real.1 hY
      refine ⟨_, B'.sub_mem (hbr hA hC) (hbr hB hE), _, B'.add_mem (hbr hA hE) (hbr hB hC), ?_⟩
      have h1 : (I * I) • (B * E - E * B) = -(B * E - E * B) := by rw [I_mul_I, neg_one_smul]
      simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm]
      linear_combination (norm := module) h1
    | zero => exact ⟨0, B'.zero_mem, 0, B'.zero_mem, by simp⟩
    | add Z W _ _ h h' =>
      obtain ⟨A, hA, B, hB, rfl⟩ := h
      obtain ⟨C, hC, E, hE, rfl⟩ := h'
      exact ⟨_, B'.add_mem hA hC, _, B'.add_mem hB hE, by module⟩
    | smul z Z _ h =>
      obtain ⟨A, hA, B, hB, rfl⟩ := h
      refine ⟨_, B'.sub_mem (B'.smul_mem z.re hA) (B'.smul_mem z.im hB), _,
        B'.add_mem (B'.smul_mem z.re hB) (B'.smul_mem z.im hA), ?_⟩
      conv_lhs => rw [← re_add_im z]
      rw [← Complex.coe_smul, ← Complex.coe_smul, ← Complex.coe_smul, ← Complex.coe_smul]
      have : ((z.im : ℂ) * I * I) • B = (-(z.im : ℂ)) • B := by rw [mul_assoc, I_mul_I]; ring_nf
      linear_combination (norm := module) this
  obtain ⟨A, hA, B, hB, e⟩ := key X h
  have h1 : star X = -X := hX
  rw [e, star_add, star_smul, hskew A hA, hskew B hB, RCLike.star_def, conj_I] at h1
  have h2 : (2 * I) • B = 0 := by
    have := sub_eq_zero.2 h1
    calc (2 * I) • B = (-A + -I • -B) - -(A + I • B) := by module
      _ = 0 := this
  rw [e, (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_left (mul_ne_zero two_ne_zero I_ne_zero), smul_zero, add_zero]
  exact hA

end Submodule
