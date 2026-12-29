import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.ExistsDistLe

/-!
# The linking number is a measurable function of the loops: `measurableSet_apart`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 measurableSet_apart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]
variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]

/-- The pairs of curves that do not meet form a measurable set. -/
lemma measurableSet_apart {X Y : Z → ℝ → M} (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (cX : ∀ z, ContinuousOn (X z) (Icc 0 1)) (cY : ∀ z, ContinuousOn (Y z) (Icc 0 1)) :
    MeasurableSet {z | ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, X z s ≠ Y z t} := by
  have h1 : {z | ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, X z s ≠ Y z t} =
      ⋃ n : ℕ, ⋂ s ∈ ratTimes, ⋂ t ∈ ratTimes, {z | 1 / ((n : ℝ) + 1) ≤ dist (X z s) (Y z t)} := by
    ext z
    simp only [mem_setOf_eq, mem_iUnion, mem_iInter]
    refine ⟨fun h => ?_, fun ⟨n, h⟩ s hs t ht e => ?_⟩
    · obtain ⟨n, hn⟩ := exists_dist_le (cX z) (cY z) h
      exact ⟨n, fun s hs t ht => hn s hs.1 t ht.1⟩
    · have h2 : ∀ s ∈ ratTimes, ∀ t ∈ Icc (0 : ℝ) 1, 1 / ((n : ℝ) + 1) ≤ dist (X z s) (Y z t) :=
        fun s hs => forall_icc_of_rat continuousOn_const (contOn_dist continuousOn_const (cY z))
            (h s hs)
      have h3 := forall_icc_of_rat (f := fun _ => 1 / ((n : ℝ) + 1)) (g := fun s =>
        dist (X z s) (Y z t)) continuousOn_const (contOn_dist (cX z) continuousOn_const)
          (fun s hs => h2 s hs t ht) s hs
      beta_reduce at h3
      rw [e, dist_self] at h3
      exact absurd h3 (not_le.2 (by positivity))
  rw [h1]
  exact MeasurableSet.iUnion fun n => MeasurableSet.biInter countable_ratTimes fun s hs =>
    MeasurableSet.biInter countable_ratTimes fun t ht =>
      measurableSet_le measurable_const ((hX s hs.1).dist (hY t ht.1))

end MathlibExt.KhesinClosed
