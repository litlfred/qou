import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity

/-!
# The density of a map that is defined up to sign

Archimedean step: T3 density_smul_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The density is a form on the quotient.** -/
theorem density_smul_of_lift {u u' : (Fin 3 → ℝ) → SL2C} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) {β β' : (Fin 3 → ℝ) → SL2C}
    (h : IsLift u p β) (h' : IsLift u' (γ • p) β') (hu : ∀ᶠ q in 𝓝 p, SameFrame (u' (γ • q)) (u q)) :
    ((γ • p) 2 : ℂ) ^ 3 * density β' (γ • p) = (p 2 : ℂ) ^ 3 * density β p := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp
  have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
  have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((γ • p) 2 : ℂ) ^ 3 := by
    have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp) 2
    rw [this]; exact_mod_cast hdet
  have d1 : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun i j => (h.contDiffAt i j).differentiableAt (by norm_num)
  have d2 : ∀ i j, DifferentiableAt ℝ (fun q => β' q i j) (γ • p) := fun i j => (h'.contDiffAt i j).differentiableAt (by norm_num)
  have e : density β p = L.det * density β' (γ • p) := by
    rcases h.smul hp h' hu with h1 | h1
    · exact density_of_comp 1 hφ d2 d1 (h1.mono fun q hq => by rw [hq, one_mul])
    · exact density_of_comp (-1) hφ d2 d1 (h1.mono fun q hq => by rw [hq, neg_mul, one_mul])
  rw [e, ← hdet']; ring

end QOU.HyperbolicVolume.Neumann
