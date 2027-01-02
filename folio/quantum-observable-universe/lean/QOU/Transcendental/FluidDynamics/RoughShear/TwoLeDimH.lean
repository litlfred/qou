/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Topology.MetricSpace.HausdorffDimension
import QOU.Transcendental.FluidDynamics.RoughShear.Jump

/-!
# The singular set of the jump flow has Hausdorff dimension at least two

Archimedean step: T3 `two_le_dimH` (Hausdorff dimension of a plane)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.RoughShear

/-- **The singular set of the jump flow has dimension at least `2`.** -/
theorem two_le_dimH : 2 ≤ dimH {x : Fin 3 → ℝ | ¬ ContinuousAt jump x} := by
  let f : (Fin 2 → ℝ) → (Fin 3 → ℝ) := fun p => ![p 0, 0, p 1]
  let g : (Fin 3 → ℝ) → (Fin 2 → ℝ) := fun x => ![x 0, x 2]
  have hg : LipschitzWith 1 g := LipschitzWith.of_dist_le_mul fun x y => by
    rw [NNReal.coe_one, one_mul, dist_pi_le_iff dist_nonneg]
    intro i
    fin_cases i
    · exact dist_le_pi_dist x y 0
    · exact dist_le_pi_dist x y 2
  have hgf : ∀ p, g (f p) = p := fun p => by ext i; fin_cases i <;> rfl
  have himg : g '' (Set.range f) = Set.univ := by
    rw [← Set.range_comp]; exact Set.range_eq_univ.2 fun p => ⟨p, hgf p⟩
  have h2 : dimH (Set.univ : Set (Fin 2 → ℝ)) = 2 := by
    simpa using Real.dimH_univ_pi_fin 2
  calc (2 : ENNReal) = dimH (g '' Set.range f) := by rw [himg, h2]
    _ ≤ dimH (Set.range f) := hg.dimH_image_le _
    _ ≤ _ := dimH_mono (by rintro _ ⟨p, rfl⟩; exact not_continuousAt_jump rfl)

end QOU.FluidDynamics.RoughShear
