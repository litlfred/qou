import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.DensOc
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 16 of 23: `lintegral_oc_eq`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_oc_eq
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

/-- The part of the density with `x` on its orbit and `y` on its short path. -/
lemma lintegral_oc_eq (S T : ℝ) (x y : Ω) :
    ∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens P S T (x, y) q‖ₑ =
      ∫⁻ s in Ioc 0 S, Q.seg P (Q.X (G.g T y)) (Q.X y) (G.g s x) := by
  have h0 : ∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens P S T (x, y) q‖ₑ =
      ∫⁻ s in Ioc 0 S, ∫⁻ t in Ioc T (T + 1), ‖Q.dens P S T (x, y) (s, t)‖ₑ := by
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict]
    exact lintegral_prod _ (Q.measurable_dens_left P S T (x, y)).aemeasurable
  rw [h0]
  refine setLIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
  have h1 : ∀ t ∈ Ioc T (T + 1), ‖Q.dens P S T (x, y) (s, t)‖ₑ =
      ‖gauss (Q.X (G.g s x)) (P.c (Q.X (G.g T y)) (Q.X y) (t - T)) (Q.v (G.g s x))
        (P.w (Q.X (G.g T y)) (Q.X y) (t - T))‖ₑ := fun t ht => by rw [Q.dens_oc P x y hs.2 ht.1]
  refine (setLIntegral_congr_fun measurableSet_Ioc h1).trans ?_
  have hφ := (Q.measurable_seg_aux P (Q.X (G.g T y)) (Q.X y)).comp
    (measurable_prodMk_left (x := G.g s x))
  exact lintegral_shift hφ T

end Track

end MathlibExt.ArnoldSphere
