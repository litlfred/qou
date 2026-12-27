import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.ExistsBoxPres

/-!
# Liouville's theorem on a closed 3-manifold: `exists_uniform_box`

One step towards `continuous_flow_manifold`; see `ManifoldLiouville.lean`.

Archimedean step: T2 exists_uniform_box
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {μ : ThreeForm I M} {ξ : Field I M} {g : ℝ → M → M}
variable [CompactSpace M]

/-- One length of time that is short enough at every point. -/
lemma exists_uniform_box [MeasurableSpace M] [BorelSpace M] {ν : Measure M} (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) :
    ∃ ε > 0, ContinuousOn (fun p : ℝ × M => g p.1 p.2) (Ioo (-ε) ε ×ˢ univ) ∧
      ∀ t, |t| < ε → MeasurePreserving (g t) ν ν := by
  choose V hV hx ε hε hc hp using fun x₀ => exists_box_pres h hν hg x₀
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hV fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  rcases isEmpty_or_nonempty M with hM | ⟨⟨x₁⟩⟩
  · refine ⟨1, one_pos, fun p _ => (hM.false p.2).elim, fun t _ => ?_⟩
    have : ν = 0 := Measure.eq_zero_of_isEmpty ν
    subst this
    exact ⟨measurable_of_empty _, Measure.map_zero _⟩
  have hne : s.Nonempty := by
    obtain ⟨i, hi, -⟩ := mem_iUnion₂.1 (hs (mem_univ x₁))
    exact ⟨i, hi⟩
  obtain ⟨i₀, hi₀, hmin⟩ := s.exists_min_image ε hne
  have hcon : ContinuousOn (fun p : ℝ × M => g p.1 p.2) (Ioo (-ε i₀) (ε i₀) ×ˢ univ) := by
    intro p hp
    obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 (hs (mem_univ p.2))
    have hin : p ∈ Ioo (-ε i) (ε i) ×ˢ V i :=
      ⟨⟨by linarith [hp.1.1, hmin i hi], by linarith [hp.1.2, hmin i hi]⟩, hpi⟩
    exact ((hc i).continuousAt ((isOpen_Ioo.prod (hV i)).mem_nhds hin)).continuousWithinAt
  refine ⟨ε i₀, hε i₀, hcon, fun t ht => ?_⟩
  have hgt : Continuous (g t) := by
    have h1 : ContinuousOn (fun x : M => g t x) univ :=
      hcon.comp (Continuous.prodMk_right t).continuousOn fun x _ => ⟨abs_lt.1 ht, trivial⟩
    exact continuousOn_univ.1 h1
  refine ⟨hgt.measurable, ?_⟩
  have hun : ⋃ i : s, V i = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hs (mem_univ x))
    exact mem_iUnion.2 ⟨⟨i, hi⟩, hxi⟩
  refine (Measure.ext_iff_of_iUnion_eq_univ hun).2 fun i => ?_
  ext A hA
  have hAV : MeasurableSet (A ∩ V i) := hA.inter (hV i).measurableSet
  rw [Measure.restrict_apply hA, Measure.restrict_apply hA, Measure.map_apply hgt.measurable hAV]
  exact hp i t (ht.trans_le (hmin i i.2)) _ inter_subset_right hAV

end

end MathlibExt.KhesinClosed
