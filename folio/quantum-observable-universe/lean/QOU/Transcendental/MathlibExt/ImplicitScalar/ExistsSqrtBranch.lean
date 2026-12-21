import QOU.Transcendental.MathlibExt.ImplicitScalar.ExistsHasDerivAtImplicit
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# `ImplicitScalar`, step 6 of 7: `exists_sqrt_branch`

Split from `QOU.Transcendental.MathlibExt.ImplicitScalar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_sqrt_branch
-/

namespace MathlibExt
open Filter Topology
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-! ### Non-vacuity: the hypotheses are satisfiable and the formula is right -/

/-- **Usability check.** An existence theorem whose hypotheses nothing satisfies
is worthless, so here it is instantiated end to end on `f (x,y) = y² − x` at
`(1,1)`: `∂f/∂y = 2 ≠ 0`, `∂f/∂x = −1`, and the theorem returns a branch of
`√x` through `1` with `g′(1) = −(−1)/2 = 1/2` — the derivative of `√x` at `1`,
as it must be. -/
theorem exists_sqrt_branch :
    ∃ g : ℂ → ℂ, g 1 = 1 ∧ (∀ᶠ x in 𝓝 (1 : ℂ), (g x) ^ 2 - x = 0) ∧
      HasDerivAt g (1 / 2) 1 := by
  set F' : (ℂ × ℂ) →L[ℂ] ℂ :=
    (2 : ℂ) • ContinuousLinearMap.snd ℂ ℂ ℂ - ContinuousLinearMap.fst ℂ ℂ ℂ with hF'
  have hf : HasStrictFDerivAt (fun q : ℂ × ℂ => q.2 ^ 2 - q.1) F' ((1 : ℂ), (1 : ℂ)) := by
    have h2 : HasStrictFDerivAt (fun q : ℂ × ℂ => q.2 ^ 2)
        ((2 : ℂ) • ContinuousLinearMap.snd ℂ ℂ ℂ) ((1 : ℂ), (1 : ℂ)) := by
      simpa using (hasStrictFDerivAt_snd (𝕜 := ℂ) (p := ((1 : ℂ), (1 : ℂ)))).pow 2
    simpa [hF'] using h2.sub hasStrictFDerivAt_fst
  have hB : F' (0, 1) ≠ 0 := by simp [hF']
  obtain ⟨g, hg0, hgeq, hgd⟩ :=
    exists_hasDerivAt_implicit hf (by norm_num) hB
  refine ⟨g, hg0, hgeq, ?_⟩
  have : -(F' (1, 0)) / F' (0, 1) = 1 / 2 := by simp [hF']
  rwa [this] at hgd

end MathlibExt
