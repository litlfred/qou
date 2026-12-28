import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul
import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Local lifts of a map that is defined up to sign

A frame field is a map to `SL(2, ℂ)` up to sign. Near a point it has a lift that is twice continuously differentiable. Two lifts at the
same point agree up to one sign.

Archimedean step: T3 IsLift.smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

/-- `β` is a lift of `u` near `p`. -/
structure IsLift (u : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (β : (Fin 3 → ℝ) → SL2C) : Prop where
  contDiffAt : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p
  same : ∀ᶠ q in 𝓝 p, SameFrame (u q) (β q)

/-- **Lifts under an invariance.** If `u' ∘ γ = u` up to sign near `p`, then the lifts agree up to one sign. -/
theorem IsLift.smul {u u' : (Fin 3 → ℝ) → SL2C} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) {β β' : (Fin 3 → ℝ) → SL2C}
    (h : IsLift u p β) (h' : IsLift u' (γ • p) β') (hu : ∀ᶠ q in 𝓝 p, SameFrame (u' (γ • q)) (u q)) :
    (∀ᶠ q in 𝓝 p, β' (γ • q) = β q) ∨ ∀ᶠ q in 𝓝 p, β' (γ • q) = -β q := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hc : ContinuousAt (fun q => γ • q) p := by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt γ p hp
    refine hM.continuousAt.congr ?_
    filter_upwards [hopen.mem_nhds hp] with r hr using (mobiusSMul_of_mem hr).symm
  refine eventually_eq_or_neg (fun i j => ContinuousAt.comp (f := fun q => γ • q) (g := fun q => β' q i j)
    (h'.contDiffAt i j).continuousAt hc) (fun i j => (h.contDiffAt i j).continuousAt) ?_
  filter_upwards [hu, h.same, hc.eventually h'.same] with q h1 h2 h3 using (h3.symm.trans h1).trans h2

end QOU.HyperbolicVolume.Neumann
