import QOU.Transcendental.MathlibExt.SquareIntegrableBound.ExistsLintegralLeEnorm

/-!
# The class of a form bounds its integrals over compact subsets of the cone

Let `Λ` be a subgroup of the units `Aˣ` of a real Banach algebra of finite dimension with a
continuous involution, and `ν` an invariant finite measure on `Aˣ/Λ` that is positive on open sets.
Let `ζ` be a smooth form on the cone whose components `g ↦ (g* ζ)(1)(v)` are, as functions of the
class of `g⁻¹`, square-integrable.  Then the integral of `|ζ|` over a compact subset of the cone is
bounded by a constant, that does not depend on `ζ`, times the sum of the norms of the components in
`L²(Aˣ/Λ)`.

* `SquareIntegrableForms.exists_enorm_le`: the bound of a form by its components on a compact set.
* `SquareIntegrableForms.lintegral_translate_le`: the bound of the integral of a component.
* `SquareIntegrableForms.exists_lintegral_le_sum`: the bound.

Archimedean step: T3 `SquareIntegrableForms.exists_lintegral_le_sum`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
  HomogeneousRepresentation
open scoped Topology ContDiff ENNReal NNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [IsFiniteMeasureOnCompacts l]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ}

/-- **The components of a form bound its integrals** over the compact subsets of the cone. -/
theorem exists_lintegral_le_sum [ν.IsOpenPosMeasure] [l.IsMulRightInvariant] [l.IsOpenPosMeasure]
    {m : Measure (Herm A)} [m.IsAddHaarMeasure]
    {β : Type*} [Fintype β] (b : Module.Basis β ℝ (Herm A)) {C : Set (Herm A)} (hC : IsCompact C)
    (hCU : C ⊆ cone A) : ∃ M : ℝ≥0, ∀ (ζ : smoothForms E (cone A) n) (F : (Fin n → β) → Lp E 2 ν),
      (∀ x, IsRep (F x) fun a => translate ζ.1 (fun i => b (x i)) (Ring.inverse a)) →
        ∫⁻ x in C, ‖ζ.1 x‖ₑ ∂m ≤ M * ∑ x, ‖F x‖ₑ := by
  obtain ⟨K, hK, -, M₁, h₁⟩ := exists_lintegral_le (l := l) (ν := m) (G₀ := ⊤) isOpen_univ
    (fun x ⟨g, hg⟩ => ⟨g, trivial, Subtype.ext ((sandwich_one (g : A)).trans hg.symm)⟩) hC hCU
  obtain ⟨M₂, h₂⟩ := exists_enorm_le (E := E) (n := n) b hK
  obtain ⟨M₃, h₃⟩ := exists_lintegral_le_enorm (E := E) (l := l) (ν := ν) hK
  refine ⟨M₁ * (M₂ * M₃), fun ζ F hF => ?_⟩
  have hm : Measurable fun x => ‖ζ.1 x‖ₑ := by
    refine measurable_of_restrict_of_restrict_compl (cone A).isOpen.measurableSet
      ζ.2.1.continuousOn.restrict.enorm.measurable ?_
    have h : (cone A : Set (Herm A))ᶜ.domRestrict (fun x => ‖ζ.1 x‖ₑ) = fun _ => 0 :=
      funext fun x => by
        change ‖ζ.1 x‖ₑ = 0
        rw [ζ.2.2 x x.2]
        rw [enorm_eq_nnnorm, nnnorm_zero, ENNReal.coe_zero]
    rw [h]
    exact measurable_const
  have hT (x : Fin n → β) : Measurable fun g : Aˣ =>
      ‖translate ζ.1 (fun i => b (x i)) (g : A)‖ₑ :=
    ((contDiffOn_translate ζ _).continuousOn.comp_continuous Units.continuous_val
      fun a => a.isUnit).enorm.measurable
  refine (h₁ _ hm).trans ?_
  rw [ENNReal.coe_mul, ENNReal.coe_mul, mul_assoc, mul_assoc]
  refine mul_le_mul_right ?_ _
  refine (setLIntegral_mono' hK.measurableSet fun g hg => h₂ ζ.1 g hg).trans ?_
  rw [lintegral_const_mul _ (Finset.measurable_sum _ fun x _ => hT x),
    lintegral_finset_sum _ fun x _ => hT x]
  refine mul_le_mul_right ?_ _
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun x _ => ?_
  have h₄ := h₃ (F x) _ (hF x)
  simpa only [Ring.inverse_unit, inv_inv] using h₄

end MathlibExt.SquareIntegrableForms
