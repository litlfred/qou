import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.SpeedPiece

/-!
# The mean linking number of two families of loops: `foot_near`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 foot_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}

/-- The loops of `b` that are near the points `x j` at the times `t j`. -/
def InClass {K : ℕ} (b : Q → M → ℝ → M) (t : ℕ → ℝ) (x : Fin K → M) (δ : ℝ) (q : Q) (y : M) :
    Prop :=
  ∀ j : Fin K, dist (b q y (t j)) (x j) < δ

/-- The starting point of a rung: the point of the loop, if it is near `x`, and otherwise `p`. -/
def foot (b : Q → M → ℝ → M) (t : ℝ) (x : M) (δ : ℝ) (p : M) (q : Q) (y : M) : M :=
  if dist (b q y t) x < δ then b q y t else p

section foot

variable {b : Q → M → ℝ → M} {t : ℝ} {x p : M} {δ : ℝ}

omit [ChartedSpace H M] [MeasurableSpace M] in
lemma foot_near (hp : dist p x < δ) (q : Q) (y : M) : foot b t x δ p q y ∈ Metric.ball x δ := by
  unfold foot
  split_ifs with h
  · exact h
  · exact hp

end foot

end

end MathlibExt.KhesinClosed
