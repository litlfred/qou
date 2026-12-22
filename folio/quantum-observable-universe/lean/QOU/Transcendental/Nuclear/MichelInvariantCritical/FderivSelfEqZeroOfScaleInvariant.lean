import QOU.Transcendental.Nuclear.MichelInvariantCritical.FderivEqZeroOfOrbitSumZero
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# `MichelInvariantCritical`, step 4 of 5: `fderiv_self_eq_zero_of_scale_invariant`

Split from `QOU.Transcendental.Nuclear.MichelInvariantCritical` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_self_eq_zero_of_scale_invariant
-/


namespace QOU.Nuclear.Michel

open scoped BigOperators
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]


/-- Scale invariance near `t = 1` kills the derivative along `x` itself. -/
theorem fderiv_self_eq_zero_of_scale_invariant (f : E → F) (x : E)
    (hf : DifferentiableAt 𝕜 f x) (hscale : ∀ᶠ t in nhds (1 : 𝕜), f (t • x) = f x) :
    fderiv 𝕜 f x x = 0 := by
  have hline : HasDerivAt (fun t : 𝕜 => t • x) x 1 := by
    simpa using (hasDerivAt_id (1 : 𝕜)).smul_const x
  have hf1 : HasFDerivAt f (fderiv 𝕜 f x) ((1 : 𝕜) • x) := by rw [one_smul]; exact hf.hasFDerivAt
  have hcomp : HasDerivAt (fun t : 𝕜 => f (t • x)) (fderiv 𝕜 f x x) 1 :=
    hf1.comp_hasDerivAt 1 hline
  have hconst : HasDerivAt (fun t : 𝕜 => f (t • x)) 0 1 :=
    (hasDerivAt_const (1 : 𝕜) (f x)).congr_of_eventuallyEq hscale
  exact hcomp.unique hconst


end QOU.Nuclear.Michel
