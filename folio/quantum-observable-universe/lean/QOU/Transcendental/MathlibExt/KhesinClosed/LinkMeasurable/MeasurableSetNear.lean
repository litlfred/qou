import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.MeasurableSetApart

/-!
# The linking number is a measurable function of the loops: `measurableSet_near`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 measurableSet_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]
variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]

/-- The curves that are uniformly near a given curve. -/
lemma measurableSet_near {X : Z → ℝ → M} (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (cX : ∀ z, ContinuousOn (X z) (Icc 0 1)) {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (δ : ℝ) :
    MeasurableSet {z | ∀ s ∈ Icc (0 : ℝ) 1, dist (X z s) (a s) ≤ δ} := by
  have h1 : {z | ∀ s ∈ Icc (0 : ℝ) 1, dist (X z s) (a s) ≤ δ} =
      ⋂ s ∈ ratTimes, {z | dist (X z s) (a s) ≤ δ} := by
    ext z
    simp only [mem_setOf_eq, mem_iInter]
    exact ⟨fun h s hs => h s hs.1, forall_icc_of_rat (contOn_dist (cX z) ha) continuousOn_const⟩
  rw [h1]
  exact MeasurableSet.biInter countable_ratTimes fun s hs =>
    measurableSet_le ((hX s hs.1).dist measurable_const) measurable_const

end MathlibExt.KhesinClosed
