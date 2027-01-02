import QOU.Transcendental.MathlibExt.KhesinClosed.FiniteCrossings.IsolatedOfDet

/-!
# Transversal crossings are finite in number

If a curve on a compact interval crosses a disc only transversally, and not at the boundary, then
there are finitely many crossings (`exists_mcross`): each crossing is isolated, because the
difference of the two maps has an invertible derivative there, and the set of crossings is compact.

Archimedean step: T2 exists_mcross compact set of isolated points is finite
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]

/-- **Transversal crossings are finite in number.** -/
theorem exists_mcross (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {G : ℂ → M} (hG : ContinuousOn G (Metric.closedBall 0 1))
    (hG1 : ∀ w ∈ Metric.ball (0 : ℂ) 1, MDifferentiableAt 𝓘(ℝ, ℂ) I G w) {e : ℝ → M} {L : ℝ}
    (he : ContinuousOn e (Icc 0 L))
    (hc : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc 0 L, G w = e t →
      w ∈ Metric.ball (0 : ℂ) 1 ∧ t ∈ Ioo 0 L ∧ MDifferentiableAt 𝓘(ℝ, ℝ) I e t ∧
        edgeSign μ G e w t ≠ 0) :
    ∃ X, MCross μ G e L X := by
  let K : Set (ℂ × ℝ) := {p ∈ Metric.closedBall (0 : ℂ) 1 ×ˢ Icc 0 L | G p.1 = e p.2}
  have hK : IsCompact K := by
    have h1 : IsCompact (Metric.closedBall (0 : ℂ) 1 ×ˢ Icc 0 L) :=
      (isCompact_closedBall 0 1).prod isCompact_Icc
    refine h1.of_isClosed_subset ?_ (sep_subset _ _)
    have h2 : ContinuousOn (fun p : ℂ × ℝ => (G p.1, e p.2))
        (Metric.closedBall (0 : ℂ) 1 ×ˢ Icc 0 L) :=
      (hG.comp continuousOn_fst fun p hp => hp.1).prodMk
        (he.comp continuousOn_snd fun p hp => hp.2)
    exact h2.preimage_isClosed_of_isClosed h1.isClosed isClosed_diagonal
  have hiso : ∀ p ∈ K, ∀ᶠ q in 𝓝 p, q ∈ K → q = p := by
    rintro ⟨w, t⟩ ⟨⟨hw, ht⟩, h⟩
    obtain ⟨h1, h2, h3, h4⟩ := hc w hw t ht h
    obtain ⟨k, hk, hx, -⟩ := exists_smoothChart (hI (G w)) univ_mem
    obtain ⟨σ, -, hσ⟩ := exists_chart_sign hk hμ
    rw [edgeSign_eq hk hσ (hG1 w h1) h3 h hx] at h4
    have hx' : e t ∈ k.source := (show G w = e t from h) ▸ hx
    have h5 : DifferentiableAt ℝ (fun z => k (G z)) w :=
      mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hx).comp w (hG1 w h1))
    have h6 : DifferentiableAt ℝ (fun s => k (e s)) t :=
      mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hx').comp t h3)
    filter_upwards [isolated_of_det h5 h6 (congrArg k h) fun h7 => h4 (by
      rw [chartSign, h7, sign_zero, zero_mul])] with q hq hqK
    exact hq (congrArg k hqK.2)
  have hfin : K.Finite := by
    refine hK.finite ?_
    refine isDiscrete_iff_discreteTopology.2 <| discreteTopology_subtype_iff.2 fun p hp => ?_
    rw [← disjoint_iff, disjoint_principal_right, mem_nhdsWithin_iff_eventually]
    filter_upwards [hiso p hp] with q hq hne hqK using hne (hq hqK)
  refine ⟨hfin.toFinset, ⟨fun w hw t ht => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩⟩
  · rw [hfin.mem_toFinset]
    exact ⟨fun h => ⟨⟨hw, ht⟩, h⟩, fun h => h.2⟩
  all_goals
    rw [hfin.mem_toFinset] at hp
    obtain ⟨h1, h2, h3, h4⟩ := hc p.1 hp.1.1 p.2 hp.1.2 hp.2
  · exact ⟨h1, h2⟩
  · exact h3
  · exact h4

end MathlibExt.KhesinClosed
