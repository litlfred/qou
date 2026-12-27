import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.EvalsApply

/-!
# Curves of smallest energy satisfy the geodesic equation: `covector_ext`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 covector_ext
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

lemma covector_ext {f f' : R3 →L[ℝ] ℝ} (h : ∀ i, f (Pi.single i 1) = f' (Pi.single i 1)) :
    f = f' := by
  refine ContinuousLinearMap.coe_injective ((Pi.basisFun ℝ (Fin 3)).ext fun i => ?_)
  simpa using h i

end MathlibExt.KhesinClosed
