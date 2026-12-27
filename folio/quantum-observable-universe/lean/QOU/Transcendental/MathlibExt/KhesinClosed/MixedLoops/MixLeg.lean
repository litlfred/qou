import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.GeodesicBounded

/-!
# The loops of an orbit that is closed by a shortest geodesic: `mix_leg`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z : Type*} [MeasurableSpace Z] {P : Measure Z} {ν : Measure M} {S : Type*} {G : Metric2 I M}
  {D : ℝ} {a c : S → Z → ℝ → M}
variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {c' : M → M → ℝ → M}
variable {π : Measure M} [IsProbabilityMeasure π] {C : ℝ≥0∞} [IsFiniteMeasure ν]
  (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
  (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π)
include hk hρ hμ hν h hg hC hπ

/-- **The unit loops.** -/
theorem mix_leg (hD : 0 ≤ D) : Mix G D (ν.prod π) ν
    (fun (p : Icc (0 : ℝ) 1) (w : M × M) => legLoop g (cone k ρ (coo k 1 w.2)) p w.1)
    (fun (p : Icc (0 : ℝ) 1) (w : M × M) => legLoop g (cone k ρ (coo k 1 w.2)) p w.1)
    fun p w _ => legLoop g (cone k ρ (coo k 1 w.2)) p w.1 0 :=
  Mix.of_scatter (scatter_leg hk hρ h.interior hμ hν h hg hC hπ) (fun _ _ =>
    legLoop_closed hg.zero (fun x => (isPath_cone hk hρ _ x).1) _ _) hD

end

end MathlibExt.KhesinClosed
