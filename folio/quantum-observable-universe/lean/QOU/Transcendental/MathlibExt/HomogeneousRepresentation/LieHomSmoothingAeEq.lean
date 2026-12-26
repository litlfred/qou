import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.SmoothingAeEq

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 18 of 19: `lieHom_smoothing_ae_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.lieHom_smoothing_ae_eq`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function SmoothVectors
open scoped ENNReal ContDiff Topology

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
variable [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [R1Space Y] [MulAction Aˣ Y] [ContinuousSMul Aˣ Y] [MeasurableSMul Aˣ Y] {ν : Measure Y}
variable [IsFiniteMeasure ν] [ν.InnerRegularCompactLTTop]
variable [SMulInvariantMeasure Aˣ Y ν] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (p ≠ ⊤)] {l : Measure Aˣ} [l.IsMulLeftInvariant]
variable [IsFiniteMeasureOnCompacts l] {y₀ : Y} {f : A → ℝ} {K : Set A}

/-- **The Lie algebra on a smoothed vector.** -/
theorem lieHom_smoothing_ae_eq (hy : ∀ U ∈ 𝓝 (1 : Aˣ), ν ((· • y₀) '' U) ≠ 0)
    (hf : ContDiff ℝ ∞ f) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) (F : Lp E p ν) {F' : smoothVectors (rep Aˣ E ν p)}
    (hF' : (F' : Lp E p ν) = smoothing (rep Aˣ E ν p) l f F) (x : A) :
    ∀ᵐ y ∂ν, ∀ a : Aˣ, a • y₀ = y →
      (lieHom (rep Aˣ E ν p) x F' : Lp E p ν) y = -fderiv ℝ (meanFun l f F y₀) a (x * a) := by
  refine lieHom_rep_ae_eq (fun a => ?_) F' (hF' ▸ smoothing_ae_eq hf.continuous hK hKu hfK F) x
  exact ((contDiffOn_meanFun hy hf hK hKu hfK (Lp.stronglyMeasurable F)
    ((Lp.memLp F).integrable Fact.out)).contDiffAt
      ((Units.isOpen (R := A)).mem_nhds a.isUnit)).differentiableAt (by simp)

end MathlibExt.HomogeneousRepresentation
