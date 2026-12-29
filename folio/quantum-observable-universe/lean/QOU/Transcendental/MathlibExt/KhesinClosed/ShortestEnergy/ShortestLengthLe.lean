import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ShortestFinite

/-!
# Shortest geodesics have the smallest energy in a chart: `Shortest.length_le`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 Shortest.length_le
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

/-- The length on an interval, for a curve that agrees with the shortest one outside. -/
lemma Shortest.length_le (h : Shortest G c x y) {c' : ℝ → M} (h' : IsPath I c' x y) {a b : ℝ}
    (h0 : 0 ≤ a) (h1 : b ≤ 1) (he : ∀ t ∉ Ioo a b, c' t = c t) :
    curveLength G c * volume (Ioc a b) ≤ ∫⁻ t in Ioc a b,
        ENNReal.ofReal (len G (c' t) (vel c' t)) := by
  let f : (ℝ → M) → ℝ → ℝ≥0∞ := fun c t => ENNReal.ofReal (len G (c t) (vel c t))
  have hsub : Ioc a b ⊆ Icc 0 1 := fun t ht => ⟨h0.trans ht.1.le, ht.2.trans h1⟩
  have sp : ∀ c, curveLength G c = (∫⁻ t in Ioc a b, f c t) + ∫⁻ t in Icc 0 1 \ Ioc a b, f c t :=
    fun c => by
      change ∫⁻ t in Icc 0 1, f c t = _
      rw [← lintegral_inter_add_diff (f c) (Icc 0 1) measurableSet_Ioc,
        inter_eq_right.2 hsub]
  have e1 : ∫⁻ t in Icc 0 1 \ Ioc a b, f c' t = ∫⁻ t in Icc 0 1 \ Ioc a b, f c t := by
    refine lintegral_congr_ae ((ae_restrict_iff' (measurableSet_Icc.diff measurableSet_Ioc)).2 ?_)
    have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    filter_upwards [ha] with t ht hm
    have h2 : (Icc a b)ᶜ ∈ 𝓝 t := isClosed_Icc.isOpen_compl.mem_nhds fun h3 =>
      hm.2 ⟨lt_of_le_of_ne h3.1 ht.symm, h3.2⟩
    refine congrArg ENNReal.ofReal (gauge_vel_congr (len G) ?_)
    filter_upwards [h2] with r hr using he r fun h3 => hr (Ioo_subset_Icc_self h3)
  have e2 : ∫⁻ t in Ioc a b, f c t = curveLength G c * volume (Ioc a b) := by
    rw [← setLIntegral_const]
    exact lintegral_congr_ae ((ae_restrict_iff' measurableSet_Ioc).2
      (h.speed.mono fun t ht hm => ht (hsub hm)))
  have h3 := h.shortest c' h'
  have hfin : ∫⁻ t in Icc 0 1 \ Ioc a b, f c t ≠ ⊤ := ne_top_of_le_ne_top h.finite (by
    conv_rhs => rw [sp c]
    exact le_add_self)
  conv_lhs at h3 => rw [sp c]
  rw [sp c', e1, e2] at h3
  exact (ENNReal.add_le_add_iff_right hfin).1 h3

end

end MathlibExt.KhesinClosed
