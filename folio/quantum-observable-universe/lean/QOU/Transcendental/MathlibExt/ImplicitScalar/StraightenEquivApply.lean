import QOU.Transcendental.MathlibExt.ImplicitScalar.StraightenApply
import QOU.Transcendental.MathlibExt.ImplicitScalar.UnstraightenApply
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# `ImplicitScalar`, step 3 of 7: `straightenEquiv_apply`

Split from `QOU.Transcendental.MathlibExt.ImplicitScalar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 straightenEquiv_apply
-/

namespace MathlibExt
open Filter Topology
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- **The straightening map is a linear equivalence exactly when `∂f/∂y ≠ 0`.** -/
noncomputable def straightenEquiv (A : 𝕜) {B : 𝕜} (hB : B ≠ 0) : (𝕜 × 𝕜) ≃L[𝕜] (𝕜 × 𝕜) :=
  ContinuousLinearEquiv.equivOfInverse (straighten A B) (unstraighten A B)
    (fun v => by
      simp only [straighten_apply, unstraighten_apply]
      ext <;> (field_simp; try ring))
    (fun v => by
      simp only [straighten_apply, unstraighten_apply]
      ext <;> (field_simp; try ring))

@[simp] theorem straightenEquiv_apply (A : 𝕜) {B : 𝕜} (hB : B ≠ 0) (v : 𝕜 × 𝕜) :
    straightenEquiv A hB v = (v.1, A * v.1 + B * v.2) := straighten_apply A B v
end MathlibExt
