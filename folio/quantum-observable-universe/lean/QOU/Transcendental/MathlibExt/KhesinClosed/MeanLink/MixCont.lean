import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops

/-!
# The mean linking number of random loops with geodesic parts: `Mix.cont`

One step towards `mean_link`; see `MeanLink.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*} {G : Metric2 I M} {D : ℝ}

/-- The random loops `X` consist of shortest geodesics `c` and of the spread out curves `a`. -/
structure Mix (G : Metric2 I M) (D : ℝ) (P : Measure Z) (ν : Measure M)
    (X a c : S → Z → ℝ → M) : Prop where
  loops : Loops I {e | ∃ p z, e = X p z}
  meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X p z t
  scat : Scatter I P ν a
  geo : ∀ p z, ∃ x y, Shortest G (c p z) x y
  short : ∀ p z, (curveLength G (c p z)).toReal ≤ D
  geo_meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => c p z t
  sub : ∀ p z, ∀ s ∈ Icc (0 : ℝ) 1, ∃ s' ∈ Icc (0 : ℝ) 1, c p z s = X p z s'
  dG_le : ∀ k R p z (e : ℝ → M), dG k R (X p z) e ≤ dG k R (c p z) e + dG k R (a p z) e
  swing_le : ∀ k r p z q, swing k r (X p z) q ≤ swing k r (c p z) q + swing k r (a p z) q

variable {X a c : S → Z → ℝ → M} {Y b d : S' → Z' → ℝ → M}

lemma Mix.cont (h : Mix G D P ν X a c) (p : S) (z : Z) : ContinuousOn (X p z) (Icc 0 1) :=
  continuousOn_of_piecewise (h.loops.loop _ ⟨p, z, rfl⟩).piecewise

end

end MathlibExt.KhesinClosed
