/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import MathlibExt.OrderedConeCocyclePerm
import MathlibExt.StraightDegree.DegreeGerm
import Mathlib.Algebra.Group.Action.Sum

/-!
# Simplices with vertices at the cusps, and their volume

Let `Y` be a geometry with a measure and an action of `Γ`. A system of ideal vertices (`Geom.Ideal`) gives
to each cusp `c ∈ S` a vector, so that all simplices with vertices in `Y` or at the cusps have finite volume,
and `Γ` preserves their degree. In hyperbolic space these are the ideal points, with their null vectors.

The signed volume over a `Γ`-invariant set `B` of a simplex with vertices in `Y ⊔ S` (`Geom.Ideal.vol`) is
zero if two vertices are equal, is invariant under `Γ`, alternating, and a cocycle
(`Geom.Ideal.vol_cocycle`).

Archimedean step: T3 Geom.Ideal.vol_cocycle
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {Y : Type*} [TopologicalSpace Y]
  [MeasurableSpace Y] {Γ S : Type*} [Group Γ] [MulAction Γ S] [MulAction Γ Y]

/-- Ideal vertices: a vector for each cusp, such that all simplices with vertices in `Y` or at the cusps
have finite volume, and `Γ` preserves the measure and the degree. -/
structure Geom.Ideal (g : Geom d V Y) (ν : Measure Y) (Γ S : Type*) [Group Γ] [MulAction Γ S]
    [MulAction Γ Y] where
  /-- The vector of a cusp. -/
  b : S → V
  /-- A functional that is positive on `Y` and at the cusps. -/
  ψ : V →ₗ[ℝ] ℝ
  ψ_L : ∀ y, 0 < ψ (g.L y)
  ψ_b : ∀ c, 0 < ψ (b c)
  fin : ∀ w : Fin (d + 1) → Y ⊕ S, ν {y | g.L y ∈ cone (K := ℝ) (Sum.elim g.L b ∘ w)} ≠ ⊤
  symm : ∀ γ : Γ, ∃ f : Y ≃ₜ Y, (∀ y, f y = γ • y) ∧ MeasurePreserving f ν ν
  deg_smul : ∀ (γ : Γ) (w : Fin (d + 1) → Y ⊕ S) y,
    deg g.ω (Sum.elim g.L b ∘ (γ • w)) (g.L (γ • y)) = deg g.ω (Sum.elim g.L b ∘ w) (g.L y)

namespace Geom.Ideal

variable {g : Geom d V Y} {ν : Measure Y} (J : g.Ideal ν Γ S)

/-- The degree at `y` of the simplex with vertices `w`. -/
def dg (w : Fin (d + 1) → Y ⊕ S) (y : Y) : ℤ := deg g.ω (Sum.elim g.L J.b ∘ w) (g.L y)

/-- The signed volume over `B` of the simplex with vertices `w`. -/
def vol (B : Set Y) (w : Fin (d + 1) → Y ⊕ S) : ℝ := ∫ y in B, (J.dg w y : ℝ) ∂ν

/-- For vertices in `Y` this is the volume of the geometry. -/
theorem vol_inl (B : Set Y) (v : Fin (d + 1) → Y) : J.vol B (Sum.inl ∘ v) = g.svol ν B v := rfl

/-- **The signed volume of simplices with ideal vertices** is integrable, vanishes if two vertices are
equal, and is invariant under `Γ`, alternating and a cocycle. -/
theorem vol_cocycle [BorelSpace Y] (hν : g.NullPlanes ν) :
    (∀ w, Integrable (fun y => (J.dg w y : ℝ)) ν) ∧
    ∀ {B : Set Y}, (∀ γ : Γ, ∀ y, γ • y ∈ B ↔ y ∈ B) →
      (∀ w, ¬ Function.Injective w → J.vol B w = 0) ∧ (∀ (γ : Γ) w, J.vol B (γ • w) = J.vol B w) ∧
      (∀ w (π : Equiv.Perm (Fin (d + 1))), J.vol B (w ∘ π) = ((Equiv.Perm.sign π : ℤ) : ℝ) * J.vol B w) ∧
      ∀ u : Fin (d + 2) → Y ⊕ S, ∑ j : Fin (d + 2), (-1 : ℝ) ^ (j : ℕ) * J.vol B (u ∘ j.succAbove) = 0 := by
  haveI := g.finiteDimensional
  have hint : ∀ w, Integrable (fun y => (J.dg w y : ℝ)) ν := fun w => by
    by_cases hD : g.ω (Sum.elim g.L J.b ∘ w) = 0
    · simp [dg, deg_of_apply_eq_zero hD]
    have e : (fun y => (J.dg w y : ℝ)) = {y | g.L y ∈ cone (K := ℝ) (Sum.elim g.L J.b ∘ w)}.indicator
        fun _ => (((SignType.sign (g.ω (Sum.elim g.L J.b ∘ w)) : SignType) : ℤ) : ℝ) := by
      funext y
      by_cases h : g.L y ∈ cone (K := ℝ) (Sum.elim g.L J.b ∘ w)
      · rw [Set.indicator_of_mem (by exact h), dg, deg_of_mem h]
      · rw [Set.indicator_of_notMem (by exact h), dg, deg_of_notMem h, Int.cast_zero]
    have hcl : IsClosed {y | g.L y ∈ cone (K := ℝ) (Sum.elim g.L J.b ∘ w)} := by
      have : {y | g.L y ∈ cone (K := ℝ) (Sum.elim g.L J.b ∘ w)} = ⋂ i, {y | 0 ≤
          g.ω (Sum.elim g.L J.b ∘ w) * coord g.ω (Sum.elim g.L J.b ∘ w) (g.L y) i} := by
        ext y; rw [mem_iInter]; exact mem_cone_iff g.top hD
      rw [this]
      exact isClosed_iInter fun i => isClosed_le continuous_const
        (continuous_const.mul ((LinearMap.continuous_of_finiteDimensional
          (g.ω.toMultilinearMap.toLinearMap (Sum.elim g.L J.b ∘ w) i)).comp g.ind.continuous))
    rw [e]
    exact (integrable_indicator_iff hcl.measurableSet).2 (integrableOn_const (J.fin w))
  refine ⟨hint, fun {B} hB => ⟨fun w hw => ?_, fun γ w => ?_, fun w π => ?_, fun u => ?_⟩⟩
  · have : g.ω (Sum.elim g.L J.b ∘ w) = 0 :=
      g.ω.map_eq_zero_of_not_injective _ fun h => hw h.of_comp
    simp [vol, dg, deg_of_apply_eq_zero this]
  · obtain ⟨f, hf, hmp⟩ := J.symm γ
    have hfB : f ⁻¹' B = B := by ext y; rw [mem_preimage, hf, hB]
    rw [vol, ← hmp.setIntegral_preimage_emb f.measurableEmbedding, hfB]
    refine integral_congr_ae (Eventually.of_forall fun y => congrArg _ ?_)
    show J.dg (γ • w) (f y) = J.dg w y
    rw [hf]; exact J.deg_smul γ w y
  · rw [vol, vol, ← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    show ((deg g.ω ((Sum.elim g.L J.b ∘ w) ∘ π) (g.L y) : ℤ) : ℝ) = _
    rw [deg_perm, Int.cast_mul]; rfl
  · simp only [vol, ← integral_const_mul]
    rw [← integral_finset_sum _ fun j _ => ((hint _).restrict).const_mul _]
    refine integral_eq_zero_of_ae (ae_restrict_of_ae ?_)
    have h : ∀ᵐ y ∂ν, ∀ i j, i ≠ j → ¬ Special (K := ℝ) (Sum.elim g.L J.b ∘ u) i j (g.L y) := by
      refine eventually_all.2 fun i => eventually_all.2 fun j => ?_
      by_cases hij : i = j
      · exact Eventually.of_forall fun _ h => absurd hij h
      · obtain ⟨χ, hχ, hk⟩ := exists_kill_special g.rank (Sum.elim g.L J.b ∘ u) hij
        filter_upwards [(ae_iff (p := fun y => χ (g.L y) ≠ 0)).2 (by simpa using hν χ hχ)] with y hy _ hs
          using hy (hk _ hs)
    filter_upwards [h] with y hy
    have := sum_deg_faces g.top g.ω (Sum.elim g.L J.b ∘ u) J.ψ (fun k => by
      show 0 < J.ψ (Sum.elim g.L J.b (u k))
      cases u k with
      | inl y => exact J.ψ_L y
      | inr c => exact J.ψ_b c) hy
    show ∑ j : Fin (d + 2), (-1 : ℝ) ^ (j : ℕ) * (J.dg (u ∘ j.succAbove) y : ℝ) = 0
    exact_mod_cast this

end Geom.Ideal

end MathlibExt.StraightDegree
