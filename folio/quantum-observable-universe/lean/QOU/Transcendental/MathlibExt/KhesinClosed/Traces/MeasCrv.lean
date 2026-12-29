import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.SmoothCrv

/-!
# Almost all pairs of closed orbits do not meet: `meas_crv`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 meas_crv
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
variable [BorelSpace M] [CompactSpace M] [IsFiniteMeasure ν]
variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
  {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
include hI hμ hν hk hρ h hg

omit [IsFiniteMeasure ν] in
lemma meas_crv (A B z : R3) (T : ℝ) (N : ℕ) (i : Fin (N + 1) ⊕ Fin 3) (t : ℝ)
    (ht : t ∈ Icc (0 : ℝ) 1) : Measurable fun x => crv g k ρ A B z T N i x t := by
  have hgm : ∀ t, Measurable (g t) := fun t => (flow_pres h hν hg t).measurable
  have h1 := (fam_cone_leg hI hμ hν hk hρ z).meas () t ht
  rcases i with j | i
  · exact h1.comp (hgm _)
  · fin_cases i
    · exact hgm _
    · exact h1.comp (hgm _)
    · exact (isPathSystem_midPath hI hk hρ A B).measurable.comp
        (((hgm T).prodMk measurable_id).prodMk measurable_const)

end

end MathlibExt.KhesinClosed
