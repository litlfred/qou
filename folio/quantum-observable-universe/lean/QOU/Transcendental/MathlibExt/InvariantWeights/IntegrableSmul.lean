import QOU.Transcendental.MathlibExt.InvariantWeights.ExistsWeight

/-!
# An approximate identity that is invariant under conjugation, step 2 of 4: `integrable_smul`

The overview is in `QOU.Transcendental.MathlibExt.InvariantWeights`.

Archimedean step: T3 `EquivariantDecomposition.integrable_smul`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter SmoothVectors
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [NormedSpace ℝ H] {U : Subgroup Aˣ}
  [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [FiniteDimensional ℝ A]
  [IsFiniteMeasureOnCompacts l]

omit [FiniteDimensional ℝ A] in
/-- The product of a weight and a continuous function is integrable. -/
theorem integrable_smul (w : Weight U) {h : Aˣ → H} (hh : Continuous h) :
    Integrable (fun g : Aˣ => w.f (g : A) • h g) l := by
  refine Continuous.integrable_of_hasCompactSupport
    ((w.contDiff.continuous.comp Units.continuous_val).smul hh) ?_
  refine HasCompactSupport.intro ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
    w.isCompact fun x hx => w.subset hx) fun g hg => ?_
  rw [w.eq_zero _ hg, zero_smul]

end MathlibExt.EquivariantDecomposition
