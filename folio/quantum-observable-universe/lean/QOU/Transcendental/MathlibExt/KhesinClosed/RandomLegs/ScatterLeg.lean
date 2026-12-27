import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs.ScatterConeOrbit

/-!
# The unit loops through a random point: `scatter_leg`

One step towards `scatter_end`; see `RandomLegs.lean`.

Archimedean step: T2 a homothety multiplies volumes by a constant
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {S : Type*}
variable [IsManifold I ∞ M] [CompactSpace M] [BorelSpace M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
variable {π : Measure M} [IsProbabilityMeasure π] {c : ℝ≥0∞} (hk : SmoothChart I k)
  (hρ : Legs I ν k ρ) (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
include hk hρ hI hμ hν
variable {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
include h hg

/-- **The unit loops through a random point are spread out.** -/
theorem scatter_leg [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (p : Icc (0 : ℝ) 1) (w : M × M) =>
      legLoop g (cone k ρ (coo k 1 w.2)) p w.1 := by
  have h1 : Scatter I (ν.prod π) ν fun (p : Icc (0 : ℝ) 1) (w : M × M) => orb g p w.1 :=
    ((fam_orbit h hν hg (k.symm 0)).scatter ⟨1, by simp, fun p t _ A hA => by
      rw [one_mul]
      exact ((flow_pres h hν hg _).measure_preimage hA.nullMeasurableSet).le⟩).comp
      (fun p => p) (φ := fun _ => Prod.fst) fun _ => measurePreserving_fst
  have h2 := scatter_cone_orbit hk hρ hI hμ hν h hg hc hπ
  have hcn := isPath_cone hk hρ
  refine h1.jn ((h2.comp (fun p : Icc (0 : ℝ) 1 => (p : ℝ)) (φ := fun _ => id)
    fun _ => MeasurePreserving.id _).jn ((scatter_cone hk hρ hI hμ hν hc hπ).comp
      (fun _ : Icc (0 : ℝ) 1 => ()) (φ := fun _ => id) fun _ => MeasurePreserving.id _).rev
        fun p w => ?_) fun p w => ?_
  · simp only [id]
    rw [(hcn _ _).2.1, rev, sub_zero, (hcn _ _).2.1]
  · rw [jn_left _ _ (by norm_num), mul_zero, (hcn _ _).1, orb, mul_one]

end

end MathlibExt.KhesinClosed
