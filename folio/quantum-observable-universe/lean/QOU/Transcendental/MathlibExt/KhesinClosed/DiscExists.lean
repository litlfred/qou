import QOU.Transcendental.MathlibExt.KhesinClosed.DiscExists.ExistsSmoothDisc

/-!
# Every closed curve bounds a disc

A closed curve in a compact simply connected manifold, differentiable off a countable set, is the
boundary curve of a disc that is `C¹` inside (`exists_isDisc`). A contraction of the curve gives a
continuous disc (`exists_disc_map`), and the disc is made smooth with an error that vanishes at the
boundary.

Archimedean step: T1 exists_isDisc continuous bijection from a compact space is a homeomorphism
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **Every closed curve bounds a disc.** -/
theorem exists_isDisc [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {a : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) (hac : a 1 = a 0) {C : Set ℝ} (hC : C.Countable)
    (had : ∀ s ∈ Icc (0 : ℝ) 1 \ C, MDifferentiableAt 𝓘(ℝ, ℝ) I a s) :
    ∃ G : ℂ → M, IsDisc I G ∧ ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s := by
  obtain ⟨G₀, h0, h1⟩ := exists_disc_map ha hac
  obtain ⟨G, h2, h3, h4⟩ := exists_smooth_disc hI h0
  have h5 : ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s := fun s hs => by
    rw [h4 _ fun h => ?_, h1 s hs]
    have h6 := norm_ring_sub (z := 0) zero_le_one s
    rw [sub_zero] at h6
    exact (mem_ball_zero_iff.1 h).ne h6
  refine ⟨G, ⟨h2, h3, C ∪ {0, 1}, hC.union ((countable_singleton 1).insert 0), fun s hs => ?_⟩, h5⟩
  have hs' := hs.2
  rw [mem_union, not_or] at hs'
  have h6 : s ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne hs.1.1 fun h => hs'.2 (Or.inl h.symm),
    lt_of_le_of_ne hs.1.2 fun h => hs'.2 (Or.inr h)⟩
  refine (had s ⟨hs.1, hs'.1⟩).congr_of_eventuallyEq ?_
  filter_upwards [isOpen_Ioo.mem_nhds h6] with t ht using h5 t (Ioo_subset_Icc_self ht)

end MathlibExt.KhesinClosed
