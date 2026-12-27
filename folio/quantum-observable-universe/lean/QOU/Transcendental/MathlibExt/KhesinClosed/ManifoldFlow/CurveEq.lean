import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsFieldOnExistsChartFlow

/-!
# The flow of a field near a point of a 3-manifold: `curve_eq`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 curve_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
variable {μ : ThreeForm I M} {ξ : Field I M}

/-- **Integral curves are unique.** -/
theorem curve_eq [T2Space M] (h : IsFieldOn I μ ξ) {c d : ℝ → M} (hc : IsCurve ξ c)
    (hd : IsCurve ξ d) {t₀ : ℝ} (h0 : c t₀ = d t₀) : c = d := by
  have hcl : IsClosed {t | c t = d t} := isClosed_eq hc.continuous hd.continuous
  have ho : IsOpen {t | c t = d t} := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨r, Y, K, Ξ, G, w, F⟩ := h.exists_chartFlow (c t)
    have hs := mem_extChartAt_source (I := I) (c t)
    have hf : ∀ s, HasDerivAt (fun s => G (s - t) (extChartAt I (c t) (c t)))
        (Y (G (s - t) (extChartAt I (c t) (c t)))) s := fun s =>
      (F.flow.deriv _ (s - t)).comp_sub_const s t
    have h1 := F.eventually_eq hc hs (Metric.mem_ball_self F.pos) hf (by simp [F.flow.zero])
    have ht' : d t = c t := (show c t = d t from ht).symm
    have h2 := F.eventually_eq hd (by rw [ht']; exact hs)
      (by rw [ht']; exact Metric.mem_ball_self F.pos) hf (by simp [F.flow.zero, ht'])
    filter_upwards [h1, h2] with s a b
    exact (extChartAt I (c t)).injOn a.1 b.1 (a.2.trans b.2.symm)
  have := IsClopen.eq_univ ⟨hcl, ho⟩ ⟨t₀, h0⟩
  funext t
  exact (this ▸ mem_univ t : t ∈ {t | c t = d t})

end

end MathlibExt.KhesinClosed
