import QOU.Transcendental.Nuclear.MichelInvariantCritical.FderivOrbitSum
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# `MichelInvariantCritical`, step 3 of 5: `fderiv_eq_zero_of_orbit_sum_zero`

Split from `QOU.Transcendental.Nuclear.MichelInvariantCritical` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_eq_zero_of_orbit_sum_zero
-/


namespace QOU.Nuclear.Michel

open scoped BigOperators
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]


theorem fderiv_eq_zero_of_orbit_sum_zero [CharZero 𝕜] (f : E → F) (H : Finset (E →L[𝕜] E))
    (hH : H.Nonempty) (x : E) (hx : ∀ h ∈ H, h x = x) (hinv : ∀ h ∈ H, f ∘ h = f)
    (hf : DifferentiableAt 𝕜 f x) (v : E) (hv : ∑ h ∈ H, h v = 0) :
    fderiv 𝕜 f x v = 0 := by
  have h1 := fderiv_orbit_sum f H x hx hinv hf v
  rw [hv, map_zero] at h1
  have hc : (H.card : 𝕜) ≠ 0 := Nat.cast_ne_zero.mpr (Finset.card_ne_zero.mpr hH)
  rw [← Nat.cast_smul_eq_nsmul 𝕜] at h1
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h1.symm).resolve_left hc


end QOU.Nuclear.Michel
