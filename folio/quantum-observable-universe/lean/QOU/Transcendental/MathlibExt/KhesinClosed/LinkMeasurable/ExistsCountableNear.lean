import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.MeasurableSetNear

/-!
# The linking number is a measurable function of the loops: `exists_countable_near`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 exists_countable_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]
variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]

omit [MeasurableSpace M] [BorelSpace M] in
/-- A set of continuous curves has a countable dense subset. -/
lemma exists_countable_near (S : Set (ℝ → M)) (hS : ∀ a ∈ S, ContinuousOn a (Icc 0 1)) :
    ∃ D ⊆ S, D.Countable ∧ ∀ a ∈ S, ∀ δ > 0, ∃ a' ∈ D, ∀ s ∈ Icc (0 : ℝ) 1,
      dist (a s) (a' s) < δ := by
  let φ : S → C(Icc (0 : ℝ) 1, M) := fun a =>
    ⟨(Icc (0 : ℝ) 1).restrict a.1, (hS a.1 a.2).restrict⟩
  obtain ⟨T, hT, hTc, hTd⟩ := TopologicalSpace.IsSeparable.exists_countable_dense_subset
    (s := range φ) (TopologicalSpace.IsSeparable.of_separableSpace _)
  choose ψ hψ using fun f : T => hT f.2
  refine ⟨range fun f => (ψ f : ℝ → M), ?_, haveI := hTc.to_subtype; countable_range _, fun a ha δ
      hδ => ?_⟩
  · rintro _ ⟨f, rfl⟩; exact (ψ f).2
  · obtain ⟨f, hf, h1⟩ := Metric.mem_closure_iff.1 (hTd ⟨⟨a, ha⟩, rfl⟩) δ hδ
    refine ⟨_, ⟨⟨f, hf⟩, rfl⟩, fun s hs => ?_⟩
    have h2 := (ContinuousMap.dist_apply_le_dist (⟨s, hs⟩ : Icc (0 : ℝ) 1)).trans_lt h1
    have h3 := hψ ⟨f, hf⟩
    simp only at h3
    rw [← h3] at h2
    exact h2

end MathlibExt.KhesinClosed
