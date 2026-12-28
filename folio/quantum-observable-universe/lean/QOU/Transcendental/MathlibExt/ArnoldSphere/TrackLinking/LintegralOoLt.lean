import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralCoLe
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 20 of 23: `lintegral_oo_lt`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_oo_lt
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)
variable [IsFiniteMeasure μ]

/-- Orbit against orbit. -/
lemma lintegral_oo_lt (hF : Integrable Q.pair (μ.prod μ)) (S T : ℝ) :
    ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖Q.dens P S T p q‖ₑ) ∂(μ.prod μ) < ⊤ := by
  have hpm := Q.measurable_pair.enorm
  have hgm : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (G.g r.2.1 r.1.1, G.g r.2.2 r.1.2) :=
    (G.meas.comp (by fun_prop : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.2.1, r.1.1))).prodMk
      (G.meas.comp (by fun_prop : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.2.2, r.1.2)))
  calc ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖Q.dens P S T p q‖ₑ) ∂(μ.prod μ)
      = ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖Q.pair (G.g q.1 p.1, G.g q.2 p.2)‖ₑ) ∂(μ.prod μ) := by
        refine lintegral_congr fun p => ?_
        refine setLIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun q hq => ?_
        rw [dens, loop, loop, loopV, loopV, if_pos hq.1.2, if_pos hq.2.2, if_pos hq.1.2,
          if_pos hq.2.2]
        rfl
    _ = ∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ∫⁻ p, ‖Q.pair (G.g q.1 p.1, G.g q.2 p.2)‖ₑ ∂(μ.prod μ) :=
        lintegral_lintegral_swap (hpm.comp hgm).aemeasurable
    _ = ∫⁻ _ in Ioc 0 S ×ˢ Ioc 0 T, ∫⁻ p, ‖Q.pair p‖ₑ ∂(μ.prod μ) :=
        lintegral_congr fun q => ((G.pres q.1).prod (G.pres q.2)).lintegral_comp hpm
    _ < ⊤ := by
        rw [setLIntegral_const, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ioc,
          Real.volume_Ioc]
        exact ENNReal.mul_lt_top hF.2 (ENNReal.mul_lt_top ENNReal.ofReal_lt_top
          ENNReal.ofReal_lt_top)

end Track

end MathlibExt.ArnoldSphere
