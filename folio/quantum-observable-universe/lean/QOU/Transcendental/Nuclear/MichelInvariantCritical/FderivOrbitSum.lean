import QOU.Transcendental.Nuclear.MichelInvariantCritical
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# `MichelInvariantCritical`, step 2 of 5: `fderiv_orbit_sum`

Split from `QOU.Transcendental.Nuclear.MichelInvariantCritical` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_orbit_sum
-/


namespace QOU.Nuclear.Michel

open scoped BigOperators
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]


theorem fderiv_orbit_sum (f : E → F) (H : Finset (E →L[𝕜] E)) (x : E)
    (hx : ∀ h ∈ H, h x = x) (hinv : ∀ h ∈ H, f ∘ h = f) (hf : DifferentiableAt 𝕜 f x) (v : E) :
    fderiv 𝕜 f x (∑ h ∈ H, h v) = H.card • fderiv 𝕜 f x v := by
  rw [map_sum, Finset.sum_congr rfl fun h hh => fderiv_comp_fixed f h x (hx h hh) (hinv h hh) hf v,
    Finset.sum_const]


end QOU.Nuclear.Michel
