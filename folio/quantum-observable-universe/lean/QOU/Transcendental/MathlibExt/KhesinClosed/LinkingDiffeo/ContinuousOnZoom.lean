import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.ZoomZero

/-!
# Gauss's linking integral under a diffeomorphism: `continuousOn_zoom`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 continuousOn_zoom
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}
variable (hW : Convex ℝ W) (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) (hp : p ∈ W)
include hW hWo hφ hp

lemma continuousOn_zoom {K : Set E3} (hK : IsCompact K) (hKW : K ⊆ W) :
    ContinuousOn (fun q : ℝ × E3 => zoom φ p q.1 q.2) (Icc 0 1 ×ˢ K) := by
  have hc := (zoom_integrand hW hWo hφ hp).mono
    (prod_mono (prod_mono (le_refl (Icc (0 : ℝ) 1)) hKW) (le_refl (Icc (0 : ℝ) 1)))
  obtain ⟨B, hB⟩ := ((isCompact_Icc.prod hK).prod isCompact_Icc).exists_bound_of_continuousOn hc
  intro q hq
  refine intervalIntegral.continuousWithinAt_of_dominated_interval (bound := fun _ => B) ?_ ?_
    intervalIntegrable_const ?_
  · filter_upwards [self_mem_nhdsWithin] with r hr
    rw [uIoc_of_le zero_le_one]
    exact ((hc.comp (f := fun u : ℝ => (r, u)) (by fun_prop) fun u hu => ⟨hr, hu⟩).mono
      Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc
  · filter_upwards [self_mem_nhdsWithin] with r hr
    refine Eventually.of_forall fun u hu => ?_
    rw [uIoc_of_le zero_le_one] at hu
    exact hB (r, u) ⟨hr, Ioc_subset_Icc_self hu⟩
  · refine Eventually.of_forall fun u hu => ?_
    rw [uIoc_of_le zero_le_one] at hu
    exact (hc.comp (f := fun r : ℝ × E3 => (r, u)) (by fun_prop)
      fun r hr => ⟨hr, Ioc_subset_Icc_self hu⟩) q hq

end

end MathlibExt.KhesinClosed
