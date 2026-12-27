import QOU.Transcendental.MathlibExt.KhesinClosed.FirstVariation
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# Curves of smallest energy satisfy the geodesic equation: `evals_apply`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 evals_apply
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

/-- The geodesic equation for the position `x`, the velocity `p` and the acceleration `a`. -/
def GeoEq (g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ) (x p a : R3) : Prop :=
  ∀ z, g x a z = (1 / 2) * fderiv ℝ g x z p p - fderiv ℝ g x p p z

/-- The values of a covector on the standard basis. -/
noncomputable def evals : (R3 →L[ℝ] ℝ) →L[ℝ] R3 :=
  ContinuousLinearMap.pi fun i => ContinuousLinearMap.apply ℝ ℝ (Pi.single i (1 : ℝ) : R3)

lemma evals_apply (f : R3 →L[ℝ] ℝ) (i : Fin 3) : evals f i = f (Pi.single i 1) := rfl

end MathlibExt.KhesinClosed
