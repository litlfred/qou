import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic

/-!
# The structure equation of the form of a map to the frames

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.structure_equation`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology

variable {N 𝔞 W : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞] [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- **The structure equation.** If `Dq(a) = E(q a) ∘ Θ(a)`, then
`dΘ(h, k) = -c(Θ h, Θ k)` with the structure function `c` of `E` at `q a`. -/
theorem structure_equation {E : N → 𝔞 →L[ℝ] N} {q : W → N} {Θ : W → W →L[ℝ] 𝔞} {a : W}
    (hq : ∀ᶠ b in 𝓝 a, HasFDerivAt q ((E (q b)).comp (Θ b)) b) (hE : DifferentiableAt ℝ E (q a))
    (hΘ : DifferentiableAt ℝ Θ a) (inv : (E (q a)).IsInvertible) (h k : W) :
    fderiv ℝ Θ a h k - fderiv ℝ Θ a k h = -structureFn E (q a) (Θ a h) (Θ a k) := by
  have h0 := hq.self_of_nhds
  have h1 := (hE.hasFDerivAt.comp a h0).clm_comp hΘ.hasFDerivAt
  have key := second_derivative_symmetric_of_eventually hq h1 h k
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.compL_apply, ContinuousLinearMap.flip_apply, Function.comp_apply] at key
  obtain ⟨e, he⟩ := inv
  have e1 (v : 𝔞) : (E (q a)).inverse (E (q a) v) = v := by
    rw [← he, ContinuousLinearMap.inverse_equiv]; exact e.symm_apply_apply v
  have h2 := congrArg (E (q a)).inverse key
  simp only [map_add, e1] at h2
  rw [structureFn, map_sub]
  linear_combination (norm := module) h2

end MathlibExt.InvariantFrames
