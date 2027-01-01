import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralOoLt
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 21 of 23: `oo_eq`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 oo_eq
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

lemma oo_eq {S T : ℝ} (hS : 0 < S) (hT : 0 < T) {p : Ω × Ω}
    (hi : IntegrableOn (Q.dens P S T p) (Ioc 0 S ×ˢ Ioc 0 T)) :
    ∫ q in Ioc 0 S ×ˢ Ioc 0 T, Q.dens P S T p q = S * T * Q.mean S T p := by
  rw [Measure.volume_eq_prod, setIntegral_prod _ hi]
  have h1 : ∀ s ∈ Ioc 0 S, ∫ t in Ioc 0 T, Q.dens P S T p (s, t) =
      T * avg G.snd T Q.pair (G.fst.g s p) := by
    intro s hs
    rw [avg, ← mul_assoc, mul_inv_cancel₀ hT.ne', one_mul, intervalIntegral.integral_of_le hT.le]
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    simp only [dens, loop, loopV, if_pos hs.2, if_pos ht.2]
    rfl
  rw [setIntegral_congr_fun measurableSet_Ioc h1, integral_const_mul, mean, avg,
    intervalIntegral.integral_of_le hS.le]
  field_simp

end Track

end MathlibExt.ArnoldSphere
