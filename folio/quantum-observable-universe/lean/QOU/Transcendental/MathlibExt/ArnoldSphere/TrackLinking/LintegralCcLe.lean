import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurablePaths
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 9 of 23: `lintegral_cc_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_cc_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

/-- **Short path against short path.** -/
lemma lintegral_cc_le (S T : ℝ) (p : Ω × Ω) :
    ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc T (T + 1), ‖Q.dens P S T p q‖ₑ ≤ P.B := by
  have hs : MeasurePreserving (fun q : ℝ × ℝ => (q.1 - S, q.2 - T)) volume volume :=
    (measurePreserving_sub_right volume S).prod (measurePreserving_sub_right volume T)
  have h1 := hs.setLIntegral_comp_preimage
    ((measurableSet_Ioc (a := (0 : ℝ)) (b := 1)).prod (measurableSet_Ioc (a := (0 : ℝ)) (b := 1)))
    (measurable_paths P (Q.X (G.g S p.1)) (Q.X p.1) (Q.X (G.g T p.2)) (Q.X p.2))
  have hpre : (fun q : ℝ × ℝ => (q.1 - S, q.2 - T)) ⁻¹' (Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1) =
      Ioc S (S + 1) ×ˢ Ioc T (T + 1) := by
    ext q
    simp only [mem_preimage, mem_prod, mem_Ioc]
    constructor <;> rintro ⟨⟨h1, h2⟩, h3, h4⟩ <;> refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
  rw [hpre] at h1
  refine le_trans (le_of_eq ?_) (P.bound (Q.X (G.g S p.1)) (Q.X p.1) (Q.X (G.g T p.2)) (Q.X p.2))
  rw [← h1]
  refine setLIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun q hq => ?_
  rw [dens, loop, loop, loopV, loopV, if_neg (not_le.2 hq.1.1), if_neg (not_le.2 hq.2.1),
    if_neg (not_le.2 hq.1.1), if_neg (not_le.2 hq.2.1)]

end Track

end MathlibExt.ArnoldSphere
