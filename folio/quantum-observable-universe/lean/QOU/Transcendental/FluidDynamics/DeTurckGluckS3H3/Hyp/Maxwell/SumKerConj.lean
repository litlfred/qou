import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `sum_ker_conj`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `sum_ker_conj`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma sum_ker_conj (x : H3) (d : Fin 3 → ℝ) :
    ∑ a, ((fr a x) 0 • d 0 + (fr a x) 1 • d 1 + (fr a x) 2 • d 2) • ker x (row a x) = ker x (∑ a, d a • bas a) := by
  have h2 := t_mul x
  have lin : ∀ (r₀ r₁ r₂ : ℝ) (u₀ u₁ u₂ : T3), r₀ • ker x u₀ + r₁ • ker x u₁ + r₂ • ker x u₂ = ker x (r₀ • u₀ + r₁ • u₁ + r₂ • u₂) :=
    fun r₀ r₁ r₂ u₀ u₁ u₂ => by simp only [← kerL_apply, map_add, map_smul]
  rw [Fin.sum_univ_three, lin]
  congr 1
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, fr, row, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.H3
