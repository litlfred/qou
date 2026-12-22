import QOU.Transcendental.Nuclear.MichelInvariantCritical.FderivSelfEqZeroOfScaleInvariant
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# `MichelInvariantCritical`, step 5 of 5: `fderiv_eq_zero_of_fixed_scale_only`

Split from `QOU.Transcendental.Nuclear.MichelInvariantCritical` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_eq_zero_of_fixed_scale_only
-/


namespace QOU.Nuclear.Michel

open scoped BigOperators
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]


/-- Michel, linear form: if the fixed directions of `H` are only the scale line through `x`,
`x` is a critical point of every `H`-invariant, scale-invariant differentiable function. -/
theorem fderiv_eq_zero_of_fixed_scale_only [CharZero 𝕜] (f : E → F) (H : Finset (E →L[𝕜] E))
    (hH : H.Nonempty) (x : E) (hx : ∀ h ∈ H, h x = x) (hinv : ∀ h ∈ H, f ∘ h = f)
    (hf : DifferentiableAt 𝕜 f x) (hscale : ∀ᶠ t in nhds (1 : 𝕜), f (t • x) = f x)
    (hsplit : ∀ v : E, ∃ c : 𝕜, ∃ w : E, v = c • x + w ∧ ∑ h ∈ H, h w = 0) :
    fderiv 𝕜 f x = 0 := by
  ext v
  obtain ⟨c, w, rfl, hw⟩ := hsplit v
  rw [map_add, map_smul, fderiv_self_eq_zero_of_scale_invariant f x hf hscale,
    fderiv_eq_zero_of_orbit_sum_zero f H hH x hx hinv hf w hw]
  simp


end QOU.Nuclear.Michel
