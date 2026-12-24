import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Volume forms are continuous

Archimedean step: T3 continuous_alternatingMap

An alternating form on a finite-dimensional real vector space is a continuous function of all its
arguments together.

**Why.** In a basis it is a polynomial in the coordinates of the arguments.
-/

set_option autoImplicit false

namespace MathlibExt.VolumeFormContinuous

open Module

/-- **Alternating forms on a finite-dimensional space are continuous.** -/
theorem continuous_alternatingMap {ι : Type*} [Fintype ι] [DecidableEq ι] {V : Type*}
    [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V] (ω : V [⋀^ι]→ₗ[ℝ] ℝ) : Continuous ω := by
  let b := finBasis ℝ V
  have h : ∀ X : ι → V, ω X = ∑ r : ι → Fin (finrank ℝ V),
      (∏ i, b.equivFun (X i) (r i)) * ω fun i => b (r i) := fun X => by
    conv_lhs => rw [show X = fun i => ∑ j, b.equivFun (X i) j • b j from
      funext fun i => (b.sum_equivFun (X i)).symm]
    refine (ω.toMultilinearMap.map_sum fun i j => b.equivFun (X i) j • b j).trans
      (Finset.sum_congr rfl fun r _ => ?_)
    exact ω.toMultilinearMap.map_smul_univ _ _
  rw [show (ω : (ι → V) → ℝ) = _ from funext h]
  have hb : Continuous b.equivFun := LinearMap.continuous_of_finiteDimensional b.equivFun.toLinearMap
  exact continuous_finset_sum _ fun r _ => (continuous_finset_prod _ fun i _ =>
    (continuous_apply (r i)).comp (hb.comp (continuous_apply i))).mul continuous_const

end MathlibExt.VolumeFormContinuous
