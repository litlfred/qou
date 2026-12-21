import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# `ImplicitScalar`, step 1 of 7: `straighten_apply`

Split from `QOU.Transcendental.MathlibExt.ImplicitScalar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 straighten_apply
-/

namespace MathlibExt

open Filter Topology

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-! ### The straightening map's derivative -/

/-- `L A B (a,b) = (a, A·a + B·b)` — the derivative of `(x,y) ↦ (x, f x y)`. -/
noncomputable def straighten (A B : 𝕜) : (𝕜 × 𝕜) →L[𝕜] (𝕜 × 𝕜) :=
  (ContinuousLinearMap.fst 𝕜 𝕜 𝕜).prod
    (A • ContinuousLinearMap.fst 𝕜 𝕜 𝕜 + B • ContinuousLinearMap.snd 𝕜 𝕜 𝕜)

@[simp] theorem straighten_apply (A B : 𝕜) (v : 𝕜 × 𝕜) :
    straighten A B v = (v.1, A * v.1 + B * v.2) := by
  simp [straighten, smul_eq_mul]
end MathlibExt
