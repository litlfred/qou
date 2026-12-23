import QOU.Transcendental.MathlibExt.FormsFromFunctions
import QOU.Transcendental.MathlibExt.EquivariantForms
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 1 of 8: `eq`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.eq`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A smooth representative of a square-integrable vector. -/
structure IsRep (F : MeasureTheory.Lp E 2 ν) (U : A → E) : Prop where
  contDiffOn : ContDiffOn ℝ ∞ U {x | IsUnit x}
  mul_right : ∀ a : Aˣ, ∀ b ∈ Λ, U (a * b) = U a
  ae_eq : ∀ᵐ y ∂ν, ∀ a : Aˣ, (a : Aˣ ⧸ Λ) = y → F y = U a

namespace IsRep

variable {F F' : Lp E 2 ν} {U U' : A → E}

omit [FiniteDimensional ℝ A] [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] in
/-- **The representative is unique** on the units. -/
theorem eq [ν.IsOpenPosMeasure] (h : IsRep F U) (h' : IsRep F U') (a : Aˣ) : U a = U' a := by
  by_contra ha
  have hc {V : A → E} (hV : ContDiffOn ℝ ∞ V {x | IsUnit x}) : Continuous fun a : Aˣ => V a :=
    hV.continuousOn.comp_continuous Units.continuous_val fun a => a.isUnit
  let S : Set Aˣ := {a | U a ≠ U' a}
  have hS : IsOpen S := isOpen_ne_fun (hc h.contDiffOn) (hc h'.contDiffOn)
  have hO : IsOpen ((↑) '' S : Set (Aˣ ⧸ Λ)) := QuotientGroup.isOpenMap_coe S hS
  refine (hO.measure_pos ν ⟨a, a, ha, rfl⟩).ne' (measure_mono_null ?_
    (ae_iff.1 (h.ae_eq.and h'.ae_eq)))
  rintro _ ⟨b, hb, rfl⟩ hy
  exact hb ((hy.1 b rfl).symm.trans (hy.2 b rfl))

end IsRep

end MathlibExt.SquareIntegrableForms
