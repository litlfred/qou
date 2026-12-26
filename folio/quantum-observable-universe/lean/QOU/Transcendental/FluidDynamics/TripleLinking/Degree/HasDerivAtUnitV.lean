import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `hasDerivAt_unitV`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `hasDerivAt_unitV`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma hasDerivAt_unitV {f : ℝ → E3} {f' : E3} {s : ℝ} (h : HasDerivAt f f' s) (h0 : f s ≠ 0) :
    ∃ c₁ : ℝ, HasDerivAt (fun s => unitV (f s)) (c₁ • f s + (nrm (f s))⁻¹ • f') s := by
  have h1 := HasFDerivAt.comp_hasDerivAt (l := nrm) s (hasFDerivAt_nrm h0) h
  have h2 := (h1.inv (nrm_ne h0)).smul h
  exact ⟨_, h2.congr_deriv (add_comm _ _)⟩

end QOU.TripleLinking
