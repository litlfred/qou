import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 2 of 23: `linking_eq`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 linking_eq
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma linking_eq (S T : ℝ) (p : Ω × Ω) :
    Q.linking P S T p = ∫ q in Ioc 0 (S + 1) ×ˢ Ioc 0 (T + 1), Q.dens P S T p q := by
  unfold linking gaussInt
  have h1 : ∀ᵐ q : ℝ × ℝ, q.1 < S + 1 →
      HasDerivAt (Q.loop P S p.1) (Q.loopV P S p.1 q.1) q.1 :=
    Measure.quasiMeasurePreserving_fst.ae (Q.hasDerivAt_loop P S p.1)
  have h2 : ∀ᵐ q : ℝ × ℝ, q.2 < T + 1 →
      HasDerivAt (Q.loop P T p.2) (Q.loopV P T p.2 q.2) q.2 :=
    Measure.quasiMeasurePreserving_snd.ae (Q.hasDerivAt_loop P T p.2)
  have h3 : ∀ᵐ q : ℝ × ℝ, q.1 ≠ S + 1 :=
    Measure.quasiMeasurePreserving_fst.ae (by simp [ae_iff] : ∀ᵐ s : ℝ, s ≠ S + 1)
  have h4 : ∀ᵐ q : ℝ × ℝ, q.2 ≠ T + 1 :=
    Measure.quasiMeasurePreserving_snd.ae (by simp [ae_iff] : ∀ᵐ s : ℝ, s ≠ T + 1)
  refine setIntegral_congr_ae (measurableSet_Ioc.prod measurableSet_Ioc) ?_
  filter_upwards [h1, h2, h3, h4] with q hq1 hq2 hq3 hq4 hq
  rw [(hq1 (lt_of_le_of_ne hq.1.2 hq3)).deriv, (hq2 (lt_of_le_of_ne hq.2.2 hq4)).deriv, dens]

end Track

end MathlibExt.ArnoldSphere
