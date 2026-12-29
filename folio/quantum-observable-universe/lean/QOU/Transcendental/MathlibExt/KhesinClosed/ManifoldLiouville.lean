import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.FlowPres

/-!
# Liouville's theorem on a closed 3-manifold

`ξ` is a field with a potential on a compact `3`-manifold without boundary points, `g` its flow, and
`ν` the measure of the volume form. Then `g` is jointly continuous (`continuous_flow_manifold`) and
each `g_t` preserves `ν` (`flow_pres`).

Archimedean step: T2 continuous_flow_manifold finite cover by flow boxes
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

/-- **The flow is jointly continuous.** -/
theorem continuous_flow_manifold [MeasurableSpace M] [BorelSpace M] {ν : Measure M}
    (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) :
    Continuous fun p : ℝ × M => g p.1 p.2 := by
  obtain ⟨ε, hε, hc, -⟩ := exists_uniform_box h hν hg
  have hc0 : ∀ t, |t| < ε → Continuous (g t) := fun t ht =>
    continuousOn_univ.1 (hc.comp (Continuous.prodMk_right t).continuousOn fun x _ =>
      ⟨abs_lt.1 ht, trivial⟩)
  have hct : ∀ t, Continuous (g t) := fun t => by
    obtain ⟨n, hn, hs⟩ := exists_short t hε
    have := (hc0 _ hs).iterate n
    rwa [← flow_iterate h hg, mul_div_cancel₀ t (Nat.cast_ne_zero.2 hn.ne')] at this
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  have e : (fun p : ℝ × M => g p.1 p.2) = fun p => g (p.1 - t) (g t p.2) := funext fun p => by
    rw [← flow_add_manifold h hg, sub_add_cancel]
  rw [e]
  have h1 : ContinuousAt (fun p : ℝ × M => (p.1 - t, g t p.2)) (t, x) :=
    ((continuous_fst.sub continuous_const).prodMk ((hct t).comp continuous_snd)).continuousAt
  refine ContinuousAt.comp (f := fun p : ℝ × M => (p.1 - t, g t p.2))
    (g := fun p : ℝ × M => g p.1 p.2) (hc.continuousAt ?_) h1
  simp only [sub_self]
  exact (isOpen_Ioo.prod isOpen_univ).mem_nhds ⟨⟨by linarith, hε⟩, trivial⟩

end

end MathlibExt.KhesinClosed
