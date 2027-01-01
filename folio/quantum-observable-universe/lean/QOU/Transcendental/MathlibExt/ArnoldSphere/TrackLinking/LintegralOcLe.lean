import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralSwapSet
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 18 of 23: `lintegral_oc_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_oc_le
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

/-- **Orbit against short path.** -/
lemma lintegral_oc_le {M : ℝ≥0∞} (hM : ∀ a b : E3, ∫⁻ ω, Q.seg P a b ω ∂μ ≤ M)
    (S T : ℝ) : ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens P S T p q‖ₑ) ∂(μ.prod μ) ≤
      M * μ univ * ENNReal.ofReal S := by
  rw [lintegral_prod_symm' (fun p => ∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens P S T p q‖ₑ)
    (Q.measurable_part P S T _)]
  have h1 : ∀ y, ∫⁻ x, (∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens P S T (x, y) q‖ₑ) ∂μ ≤
      M * ENNReal.ofReal S := by
    intro y
    simp only [Q.lintegral_oc_eq P]
    have hk := Q.measurable_seg P (Q.X (G.g T y)) (Q.X y)
    have hb := hM (Q.X (G.g T y)) (Q.X y)
    generalize Q.seg P (Q.X (G.g T y)) (Q.X y) = k at hk hb
    rw [lintegral_lintegral_swap (f := fun x s => k (G.g s x))
      (hk.comp measurable_flow).aemeasurable]
    calc ∫⁻ s in Ioc 0 S, ∫⁻ x, k (G.g s x) ∂μ = ∫⁻ _ in Ioc 0 S, ∫⁻ x, k x ∂μ :=
          lintegral_congr fun s => (G.pres s).lintegral_comp hk
      _ ≤ ∫⁻ _ in Ioc 0 S, M := lintegral_mono fun _ => hb
      _ = _ := by rw [setLIntegral_const, Real.volume_Ioc, sub_zero]
  refine (lintegral_mono h1).trans (le_of_eq ?_)
  rw [lintegral_const]; ring

end Track

end MathlibExt.ArnoldSphere
