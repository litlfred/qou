import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.MissesOrb

/-!
# Almost all pairs of closed orbits do not meet: `smooth_crv`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 smooth_crv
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

omit [IsFiniteMeasure ν] [BorelSpace M] [CompactSpace M] hI hμ hν in
lemma smooth_crv (A B z : R3) (T : ℝ) (N : ℕ) (i : Fin (N + 1) ⊕ Fin 3) (x : M) :
    PiecewiseC1 I (crv g k ρ A B z T N i x) 1 := by
  rcases i with j | i
  · exact (isPath_cone hk hρ z _).2.2
  · fin_cases i
    · have h1 : ContDiff ℝ 1 fun t : ℝ => T * t := by fun_prop
      exact ⟨∅, fun s t _ _ _ _ => (((isCurve_flow hg x).contMDiff h.smooth h.interior).comp
        h1.contMDiff).contMDiffOn⟩
    · exact (isPath_cone hk hρ z _).2.2
    · exact (isPath_midPath hk hρ A B _ _).2.2

end

end MathlibExt.KhesinClosed
