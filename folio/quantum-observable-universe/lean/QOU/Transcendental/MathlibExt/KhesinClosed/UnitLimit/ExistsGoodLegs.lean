import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit.IsFiniteMeasureVolume

/-!
# The mean linking number of long orbits: `exists_good_legs`

One step towards `exists_unit_limit`; see `UnitLimit.lean`.

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- **Legs into a small chart.** The end of the leg of a random point has a density. -/
theorem exists_good_legs [SimplyConnectedSpace M] [IsFiniteMeasure ν]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) : ∃ (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M),
      SmoothChart I k ∧ Legs I ν k ρ ∧
        ∀ N : Set R3, volume N = 0 → ν {x | tip k ρ x ∈ N} = 0 := by
  obtain ⟨m⟩ : Nonempty M := inferInstance
  obtain ⟨k, hk, hm, -, hx⟩ := exists_inChart (hI m) (univ_mem (α := M))
  let W : Set M := k.source ∩ k ⁻¹' {z | nrm z < 1}
  have hW : IsOpen W := k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  have hne : W.Nonempty := ⟨k.symm 0, hk.symm_mem 0, by
    change nrm (k (k.symm 0)) < 1
    rw [hk.right_inv]
    exact lt_of_pow_lt_pow_left₀ 2 zero_le_one (by rw [nrm_sq]; simp)⟩
  obtain ⟨ρ, h0, h1, hcut, ⟨C, hC, hsp⟩, hf⟩ := exists_legs (P := Unit) hI hμ hν hW hne
  refine ⟨k, ρ, hk, ⟨h0, fun x => ⟨(h1 x).1, le_of_lt (h1 x).2⟩, hcut, ⟨C, hC, hsp⟩, hf⟩,
    fun N hN => ?_⟩
  have h2 := smallChart_null hν hk hx hN
  have h3 := hsp 1 ⟨zero_le_one, le_rfl⟩ _ (measurableSet_toMeasurable ν (k.source ∩ k ⁻¹' N))
  rw [measure_toMeasurable, h2, mul_zero] at h3
  refine measure_mono_null (fun x hx => ?_) (le_antisymm h3 bot_le)
  exact subset_toMeasurable _ _ ⟨(h1 x).1, hx⟩

end

end MathlibExt.KhesinClosed
