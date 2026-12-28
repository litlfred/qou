import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.MapCoordLe

/-!
# Random points of a chart: `map_edge_le`

One step towards `mean_kap_edge`; see `RandomVertex.lean`.

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] in
/-- The points of a random segment, near its random end. -/
lemma map_edge_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} (hρ : 0 ≤ ρ) {c : ℝ≥0∞} (hc : c ≠ ⊤) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ π : Measure M, Rand ν k ρ c π → ∀ z₁, nrm z₁ ≤ ρ → ∀ t ∈ Icc (0 : ℝ) (1 / 2),
        π.map (fun x => cseg k (coo k ρ x) z₁ t) ≤ C • ν := by
  obtain ⟨C, hC, h⟩ := map_coord_le hI hμ hν hk ρ hc
  obtain ⟨D, hD, h2⟩ := exists_density_ge hI hμ hν hk ρ
  have hcs := hk.smooth_symm.continuous
  refine ⟨C * (ENNReal.ofReal 8 * D), by finiteness, fun π hπ z₁ hz₁ t ht =>
    Measure.le_iff.2 fun A hA => ?_⟩
  have ht1 : 1 / 2 ≤ 1 - t := by linarith [ht.2]
  have hm : Measurable fun x => cseg k (coo k ρ x) z₁ t :=
    hcs.measurable.comp (measurable_coo.add ((measurable_const.sub measurable_coo).const_smul t))
  rw [Measure.map_apply hm hA, Measure.smul_apply, smul_eq_mul]
  let φ : R3 → R3 := fun z => z + t • (z₁ - z)
  have hφ : Continuous φ := by fun_prop
  let Z : Set R3 := φ ⁻¹' (k.symm ⁻¹' A) ∩ {z | nrm z ≤ ρ}
  have hZ : MeasurableSet Z := ((hcs.comp hφ).measurable hA).inter
    (measurableSet_le continuous_nrm.measurable measurable_const)
  calc π ((fun x => cseg k (coo k ρ x) z₁ t) ⁻¹' A)
      ≤ π (coo k ρ ⁻¹' Z) := measure_mono fun x hx => ⟨hx, nrm_coo hρ x⟩
    _ = π.map (coo k ρ) Z := (Measure.map_apply measurable_coo hZ).symm
    _ ≤ C * volume Z := by
        refine (h π hπ ρ le_rfl Z).trans ?_
        rw [Measure.smul_apply, smul_eq_mul]
        exact mul_le_mul_left' (Measure.restrict_apply_le _ _) _
    _ ≤ C * (ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * (D * ν A)) := by
        refine mul_le_mul_left' (le_trans ?_ (mul_le_mul_left' (h2 A hA) _)) _
        rw [← volume_homothety (by linarith) z₁]
        exact measure_mono fun z hz => ⟨hz.1, nrm_segment_le hz.2 hz₁ ⟨ht.1, by linarith [ht.2]⟩⟩
    _ ≤ C * (ENNReal.ofReal 8 * (D * ν A)) := by
        refine mul_le_mul_left' (mul_le_mul_right' (ENNReal.ofReal_le_ofReal ?_) _) _
        rw [show (8 : ℝ) = ((1 / 2 : ℝ) ^ 3)⁻¹ by norm_num]
        exact inv_anti₀ (by positivity) (pow_le_pow_left₀ (by norm_num) ht1 3)
    _ = _ := by ring

end

end MathlibExt.KhesinClosed
