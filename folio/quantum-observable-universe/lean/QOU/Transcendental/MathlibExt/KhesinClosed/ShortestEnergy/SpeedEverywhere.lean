import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ContDerivAt

/-!
# Shortest geodesics have the smallest energy in a chart: `speed_everywhere`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 speed_everywhere
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {c : ℝ → M} {x y : M}
variable [IsManifold I ∞ M] [T2Space M]

/-- The squared speed is continuous. -/
lemma speed_everywhere {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ} (hg : Continuous g) {w v : ℝ → R3}
    {a b K : ℝ} (hab : a < b) (hw : ContinuousOn w (Icc a b)) (hv : ContinuousOn v (Icc a b))
    (h : ∀ᵐ t : ℝ, t ∈ Ioo a b → g (w t) (v t) (v t) = K) :
    ∀ t ∈ Icc a b, g (w t) (v t) (v t) = K := by
  have hF : Continuous fun p : R3 × R3 => g p.1 p.2 p.2 :=
    ((hg.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_snd
  have hc : ContinuousOn (fun t => g (w t) (v t) (v t)) (Icc a b) :=
    hF.comp_continuousOn (hw.prodMk hv)
  have h2 : (fun t => g (w t) (v t) (v t)) =ᵐ[volume.restrict (Icc a b)] fun _ => K := by
    refine (ae_restrict_iff' measurableSet_Icc).2 ?_
    have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    have hb : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [h, ha, hb] with t h3 h5 h6 ht
    exact h3 ⟨lt_of_le_of_ne ht.1 h5.symm, lt_of_le_of_ne ht.2 h6⟩
  exact fun t ht => Measure.eqOn_Icc_of_ae_eq volume hab.ne h2 hc continuousOn_const ht

end

end MathlibExt.KhesinClosed
