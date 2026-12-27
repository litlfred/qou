import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.ExistsBoxPres

/-!
# One short time for a compact set

The compact-set version of `exists_uniform_box`, with no compactness of `M`. Finitely many flow
boxes cover a compact set `K`; their union `W` is an open neighbourhood of `K`, and one time `ε`
works on all of it: the flow is jointly continuous on `(-ε, ε) × W` and preserves the measure of
every measurable set lying inside a single box (`exists_uniform_box_on`). Applied on the interior
submanifold (`interiorOpens`), this is the flow-box input of the boundary case (bean qou-uw6b).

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

/-- **One length of time that is short enough on a compact set.** -/
lemma exists_uniform_box_on [MeasurableSpace M] [BorelSpace M] {ν : Measure M}
    (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) {K : Set M}
    (hK : IsCompact K) :
    ∃ (s : Finset M) (V : M → Set M), (∀ i, IsOpen (V i)) ∧ K ⊆ ⋃ i ∈ s, V i ∧ ∃ ε > 0,
      ContinuousOn (fun p : ℝ × M => g p.1 p.2) (Ioo (-ε) ε ×ˢ ⋃ i ∈ s, V i) ∧
      ∀ i ∈ s, ∀ t, |t| < ε → ∀ A ⊆ V i, MeasurableSet A → ν (g t ⁻¹' A) = ν A := by
  choose V hV hx ε hε hc hp using fun x₀ => exists_box_pres h hν hg x₀
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover V hV fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  rcases s.eq_empty_or_nonempty with rfl | hne
  · refine ⟨∅, V, hV, by simpa using hs, 1, one_pos, ?_, by simp⟩
    simp
  obtain ⟨i₀, hi₀, hmin⟩ := s.exists_min_image ε hne
  refine ⟨s, V, hV, hs, ε i₀, hε i₀, fun p hp => ?_,
    fun i hi t ht => hp i t (ht.trans_le (hmin i hi))⟩
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 hp.2
  have hin : p ∈ Ioo (-ε i) (ε i) ×ˢ V i :=
    ⟨⟨by linarith [hp.1.1, hmin i hi], by linarith [hp.1.2, hmin i hi]⟩, hpi⟩
  exact ((hc i).continuousAt ((isOpen_Ioo.prod (hV i)).mem_nhds hin)).continuousWithinAt

end

end MathlibExt.KhesinClosed
