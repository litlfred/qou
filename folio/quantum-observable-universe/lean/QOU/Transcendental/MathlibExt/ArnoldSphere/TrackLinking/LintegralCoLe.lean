import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralOcLe
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 19 of 23: `lintegral_co_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_co_le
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

/-- **Short path against orbit.** -/
lemma lintegral_co_le {M : ℝ≥0∞} (hM : ∀ a b : E3, ∫⁻ ω, Q.seg P a b ω ∂μ ≤ M)
    (S T : ℝ) : ∫⁻ p, (∫⁻ q in Ioc S (S + 1) ×ˢ Ioc 0 T, ‖Q.dens P S T p q‖ₑ) ∂(μ.prod μ) ≤
      M * μ univ * ENNReal.ofReal T := by
  have h2 : ∀ p : Ω × Ω, ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc 0 T, ‖Q.dens P S T p q‖ₑ =
      ∫⁻ q in Ioc 0 T ×ˢ Ioc S (S + 1), ‖Q.dens P T S p.swap q‖ₑ := by
    intro p
    rw [← lintegral_swap_set (Q.measurable_dens_left P T S p.swap) measurableSet_Ioc
      measurableSet_Ioc]
    exact lintegral_congr fun q => by rw [Q.dens_symm P]
  simp only [h2]
  refine le_trans (le_of_eq ?_) (Q.lintegral_oc_le P hM T S)
  exact (Measure.measurePreserving_swap (μ := μ) (ν := μ)).lintegral_comp
    (Q.measurable_part P T S (Ioc 0 T ×ˢ Ioc S (S + 1)))

/-- The double time average. -/
noncomputable def mean (S T : ℝ) : Ω × Ω → ℝ := avg G.fst S (avg G.snd T Q.pair)

end Track

end MathlibExt.ArnoldSphere
