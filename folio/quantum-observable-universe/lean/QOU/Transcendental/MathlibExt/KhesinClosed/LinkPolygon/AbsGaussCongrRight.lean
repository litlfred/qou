import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry

/-!
# Linking numbers with random polygons: `absGauss_congr_right`

One step towards `pol_link`; see `LinkPolygon.lean`.

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

variable (I) in
/-- A set of loops with bounded speeds. -/
structure Loops (𝒜 : Set (ℝ → M)) : Prop where
  loop : ∀ a ∈ 𝒜, IsLoop I a
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ a ∈ 𝒜, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ℓ (a t) (vel a t) ≤ C
  equi : ∀ ε > 0, ∃ δ > 0, ∀ a ∈ 𝒜, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
    dist (a s) (a t) < ε

omit [ChartedSpace H M] in
lemma absGauss_congr_right {k : OpenPartialHomeomorph M R3} {R : ℝ} {a e e' : ℝ → M}
    (h : ∀ t ∈ Icc (0 : ℝ) 1, e t = e' t) : absGauss k R a e = absGauss k R a e' := by
  have h1 : ∀ x v, gaussL k e x v = gaussL k e' x v := fun x v => lineL_congr h
  simp only [absGauss, h1]

end

end MathlibExt.KhesinClosed
