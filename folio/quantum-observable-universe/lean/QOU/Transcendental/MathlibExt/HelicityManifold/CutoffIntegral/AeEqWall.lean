import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.IntegrableOnCut

/-!
# Cutoffs near the wall of a half space: `ae_eq_wall`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `ae_eq_wall`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma ae_eq_wall (O : Set (EuclideanSpace ℝ (Fin 3))) : (O ∩ {u : V3 | 0 ≤ u 0} : Set V3) =ᵐ[volume]
    (O ∩ {u | 0 < u 0} : Set V3) := by
  have h0 : volume {u : V3 | u 0 = 0} = 0 := by
    have h1 := Measure.addHaar_submodule (volume : Measure V3)
      (LinearMap.ker (EuclideanSpace.proj (0 : Fin 3) : V3 →L[ℝ] ℝ).toLinearMap) fun h => by
        have h2 : (EuclideanSpace.single 0 1 : V3) ∈
            LinearMap.ker (EuclideanSpace.proj (0 : Fin 3) : V3 →L[ℝ] ℝ).toLinearMap := by
          rw [h]; trivial
        rw [LinearMap.mem_ker] at h2
        simp at h2
    exact h1
  refine Filter.EventuallyEq.inter (ae_eq_refl _) ?_
  refine eventuallyLE_antisymm_iff.2 ⟨?_, ?_⟩
  · filter_upwards [compl_mem_ae_iff.2 h0] with u hu h
    exact lt_of_le_of_ne h (Ne.symm hu)
  · exact Eventually.of_forall fun u (h : 0 < u 0) => h.le

end MathlibExt.HelicityManifold
