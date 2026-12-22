import QOU.Transcendental.MathlibExt.ImplicitScalar.StraightenApply
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# `ImplicitScalar`, step 2 of 7: `unstraighten_apply`

Split from `QOU.Transcendental.MathlibExt.ImplicitScalar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 unstraighten_apply
-/

namespace MathlibExt
open Filter Topology
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- The inverse: `(a,b) ↦ (a, (b − A·a)/B)`. -/
noncomputable def unstraighten (A B : 𝕜) : (𝕜 × 𝕜) →L[𝕜] (𝕜 × 𝕜) :=
  (ContinuousLinearMap.fst 𝕜 𝕜 𝕜).prod
    (B⁻¹ • (ContinuousLinearMap.snd 𝕜 𝕜 𝕜 - A • ContinuousLinearMap.fst 𝕜 𝕜 𝕜))

@[simp] theorem unstraighten_apply (A B : 𝕜) (v : 𝕜 × 𝕜) :
    unstraighten A B v = (v.1, B⁻¹ * (v.2 - A * v.1)) := by
  simp [unstraighten, smul_eq_mul]
end MathlibExt
