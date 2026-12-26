import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffMixedField

/-!
# The logarithmic derivative of a map that is defined up to sign

Archimedean step: T3 logDeriv_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm
open QOU.Core.SlTwoEntries

/-- **The logarithmic derivative does not depend on the sign of the lift.** -/
theorem logDeriv_of_lift (p : Fin 3 → ℝ) (β β' : (Fin 3 → ℝ) → SL2C) (h : (∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q) :
    logDeriv β' p = logDeriv β p := by
  rcases h with h | h
  · have e : ∀ k, partialDeriv β' p k = partialDeriv β p k := fun k => funext fun i => funext fun j => by
      have h1 : (fun q => β' q i j) =ᶠ[𝓝 p] fun q => β q i j := h.mono fun q hq => by simp only [hq]
      simp only [partialDeriv, h1.fderiv_eq]
    funext k
    simp only [logDeriv, e, h.self_of_nhds]
  · have e : ∀ k i j, partialDeriv β' p k i j = -partialDeriv β p k i j := fun k i j => by
      have h1 : (fun q => β' q i j) =ᶠ[𝓝 p] fun q => -(β q i j) := h.mono fun q hq => by simp only [hq]; rfl
      simp only [partialDeriv, h1.fderiv_eq, fderiv_fun_neg]; rfl
    have e2 : ∀ i j, β' p i j = -(β p i j) := fun i j => by rw [h.self_of_nhds]; rfl
    funext k
    simp only [logDeriv, formH, formE, formF, e, e2, neg_mul_neg]

end QOU.HyperbolicVolume.Neumann
