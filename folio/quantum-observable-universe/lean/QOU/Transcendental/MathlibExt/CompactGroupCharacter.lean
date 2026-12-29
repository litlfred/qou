import MathlibExt.MeanCharacter
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Analysis.Complex.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# The Haar average of a character of a compact group

Let `G` be a compact group with normalised Haar measure `μ`. Right translations preserve `μ`, and for a continuous representation of
finite dimension the integral of the character is the dimension of the space of invariant vectors.

*Proof.* The image of `μ` under a right translation is a left-invariant probability measure, so it is `μ`. For the character, the
integral is an invariant mean on the continuous functions, and `MathlibExt.MeanCharacter.mean_character` applies. ∎

Archimedean step: T3 `haar_character`
-/

set_option autoImplicit false

open MeasureTheory

namespace MathlibExt.CompactGroupCharacter

universe u v

/-- **The Haar average of a character.** -/
theorem haar_character {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G]
    [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure] [IsProbabilityMeasure μ] :
    (∀ (f : G → ℂ) (y : G), ∫ x, f (x * y) ∂μ = ∫ x, f x ∂μ) ∧
    ∀ (W : Type v) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (π : Representation ℂ G W),
      (∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun g => φ (π g w)) →
        ∫ g, LinearMap.trace ℂ W (π g) ∂μ = Module.finrank ℂ π.invariants := by
  refine ⟨fun f y => ?_, fun W _ _ _ π hπ => ?_⟩
  · have hm : μ.map (· * y) = μ := by
      haveI : IsProbabilityMeasure (μ.map (· * y)) := (Measure.isProbabilityMeasure_map_iff (measurable_mul_const y).aemeasurable).2 inferInstance
      exact Measure.isHaarMeasure_eq_of_isProbabilityMeasure _ _
    calc ∫ x, f (x * y) ∂μ = ∫ x, f x ∂(μ.map (· * y)) :=
        ((MeasurableEquiv.mulRight y).measurableEmbedding.integral_map f).symm
      _ = _ := by rw [hm]
  · let S : Submodule ℂ (G → ℂ) :=
      { carrier := {f | Continuous f}
        add_mem' := fun ha hb => ha.add hb
        zero_mem' := continuous_const
        smul_mem' := fun c _ h => h.const_smul c }
    have int : ∀ f : S, Integrable f.1 μ := fun f =>
      Continuous.integrable_of_hasCompactSupport f.2 (HasCompactSupport.of_compactSpace _)
    let m : S →ₗ[ℂ] ℂ :=
      { toFun := fun f => ∫ g, f.1 g ∂μ
        map_add' := fun a b => integral_add (int a) (int b)
        map_smul' := fun c a => integral_const_mul c a.1 }
    obtain ⟨P, hc, -, -, -, h⟩ := MathlibExt.MeanCharacter.mean_character π S m continuous_const
      (by change ∫ _, (1 : ℂ) ∂μ = 1; simp) hπ fun h φ w _ => integral_mul_left_eq_self (fun g => φ (π g w)) h
    exact h inferInstance inferInstance

end MathlibExt.CompactGroupCharacter
