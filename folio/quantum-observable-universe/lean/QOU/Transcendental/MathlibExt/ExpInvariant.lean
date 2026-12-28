import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# Invariants of a one-parameter group

A function whose derivative at `A` in the direction `a * A` is zero for each `A` has the same value
at `1` and at `exp a`. For a multilinear form on a module this says that an infinitesimal symmetry
gives a symmetry.

Archimedean step: T3 `MathlibExt.exp_invariant`
-/

namespace MathlibExt

open NormedSpace

/-- **Invariants of a one-parameter group.** -/
theorem exp_invariant {𝔸 W : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [CompleteSpace 𝔸]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {F : 𝔸 → W} {F' : 𝔸 → 𝔸 →L[ℝ] W}
    (hF : ∀ A, HasFDerivAt F (F' A) A) {a : 𝔸} (ha : ∀ A, F' A (a * A) = 0) :
    F (exp ℝ a) = F 1 := by
  have h (t : ℝ) : HasDerivAt (fun t : ℝ => F (exp ℝ (t • a))) 0 t := by
    have := (hF (exp ℝ (t • a))).comp_hasDerivAt t (hasDerivAt_exp_smul_const' a t)
    rwa [ha] at this
  have := is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) 1 0
  simpa only [one_smul, zero_smul, exp_zero] using this

end MathlibExt
