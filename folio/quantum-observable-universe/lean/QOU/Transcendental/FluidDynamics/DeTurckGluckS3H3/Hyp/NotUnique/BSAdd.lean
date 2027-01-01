import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `BS_add`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `BS_add`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma BS_add {V W : H3 → T3} (hV : Continuous V) (hs : HasCompactSupport V) (hW : Continuous W) (hs' : HasCompactSupport W) :
    BS (V + W) = BS V + BS W := by
  have i : ∀ {U : H3 → T3}, Continuous U → HasCompactSupport U → ∀ y, Integrable (fun x => kerL x (U (y * x))) vol := fun hU hc y =>
    integrable_apply locallyIntegrable_kerL (hU.comp (continuous_const.mul continuous_id)) (isCompact_tsupport_mul hc y)
  funext y
  rw [Pi.add_apply, BS_eq, BS_eq, BS_eq]
  beta_reduce
  rw [← smul_add]
  simp only [conv, Pi.add_apply, map_add]
  rw [integral_add (i hV hs y) (i hW hs' y)]

end QOU.FluidDynamics.H3
