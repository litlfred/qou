import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.MixLeg

/-!
# The loops of an orbit that is closed by a shortest geodesic

The unit loops and the end loops of the orbits, for a system of shortest geodesics and a random
point of a chart, consist of shortest geodesics of bounded length and of curves that are spread out
over the manifold (`mix_leg`, `mix_err`).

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

/-- **The end loops.** -/
theorem mix_err (hG : IsMetric G) (hc : IsGeodesicSystem G c')
    (hD : ∀ x y, (curveLength G (c' x y)).toReal ≤ D) : Mix G D (ν.prod π) ν
    (fun (T : ℝ) (w : M × M) => errLoop c' (cone k ρ (coo k 1 w.2)) (g T w.1) w.1)
    (fun (T : ℝ) (w : M × M) => jn (cone k ρ (coo k 1 w.2) w.1)
      (rev 1 (cone k ρ (coo k 1 w.2) (g T w.1))))
    fun T w => c' (g T w.1) w.1 := by
  have hcn := isPath_cone hk hρ
  have gm : ∀ T, Measurable (g T) := fun T => (flow_pres h hν hg T).measurable
  refine Mix.of_jn h.interior hG (scatter_end hk hρ h.interior hμ hν h hg hC hπ)
    (fun T w => ⟨_, _, geodesic_shortest hc _ _⟩) (fun T w => hD _ _) (fun T t _ => ?_)
      (fun T w => ?_) fun T w => ?_
  · exact hc.measurable.comp ((((gm T).comp measurable_fst).prodMk measurable_fst).prodMk
      measurable_const)
  · rw [(hc.path _ _).2.1, jn_left _ _ (by norm_num), mul_zero, (hcn _ _).1]
  · rw [(hc.path _ _).1, jn_right _ (by norm_num), rev]
    · norm_num [(hcn _ _).1]
    · rw [(hcn _ _).2.1, rev, sub_zero, (hcn _ _).2.1]

end

end MathlibExt.KhesinClosed
