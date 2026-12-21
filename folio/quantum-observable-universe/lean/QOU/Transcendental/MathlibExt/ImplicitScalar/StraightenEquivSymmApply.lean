import QOU.Transcendental.MathlibExt.ImplicitScalar.StraightenEquivApply
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# `ImplicitScalar`, step 4 of 7: `straightenEquiv_symm_apply`

Split from `QOU.Transcendental.MathlibExt.ImplicitScalar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 straightenEquiv_symm_apply
-/

namespace MathlibExt
open Filter Topology
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

@[simp] theorem straightenEquiv_symm_apply (A : 𝕜) {B : 𝕜} (hB : B ≠ 0) (v : 𝕜 × 𝕜) :
    (straightenEquiv A hB).symm v = (v.1, B⁻¹ * (v.2 - A * v.1)) :=
  unstraighten_apply A B v
end MathlibExt
