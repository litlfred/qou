import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.ExistsChartBall

/-!
# The mean linking number of a family of loops with a fixed loop: `offFam_curve`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 offFam_curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
variable [CompactSpace M] [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {P Q : Type*} {m : M}
  {μ : ThreeForm I M}

/-- A family of continuous curves that is spread out near `m`. -/
structure OffFam (ν : Measure M) (m : M) (e : Q → M → ℝ → M) : Prop where
  off : Off ν m e
  meas : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y t
  cont : ∀ q y, ContinuousOn (e q y) (Icc 0 1)

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [BorelSpace M] in
lemma offFam_curve {e : ℝ → M} (he : ContinuousOn e (Icc 0 1))
    (hm : ∀ t ∈ Icc (0 : ℝ) 1, e t ≠ m) : OffFam ν m fun (_ : Q) _ => e :=
  ⟨off_curve he hm, fun _ _ _ => measurable_const, fun _ _ => he⟩

end

end MathlibExt.KhesinClosed
