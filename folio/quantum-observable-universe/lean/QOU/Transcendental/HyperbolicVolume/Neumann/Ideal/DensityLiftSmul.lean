import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift

/-!
# The density of an equivariant frame is invariant

Archimedean step: T1 density_smul_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Invariance of the density**, relative to the hyperbolic volume, for a frame that is equivariant near a point. -/
theorem density_smul_of_lift {u : (Fin 3 → ℝ) → SL2C} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) {β β' : (Fin 3 → ℝ) → SL2C}
    (h : IsLift u p β) (h' : IsLift u (γ • p) β') (hu : ∀ᶠ q in 𝓝 p, SameFrame (u (γ • q)) (γ * u q)) :
    density β' (γ • p) * ((γ • p) 2 : ℂ) ^ 3 = density β p * (p 2 : ℂ) ^ 3 := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp
  have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
  have h2 : IsLift (fun q => γ * u q) p fun q => γ * β q := ⟨fun i j => by
    have e : (fun q => (γ * β q) i j) = fun q => γ i 0 * β q 0 j + γ i 1 * β q 1 j := funext fun q => mul_entry _ _ _ _
    rw [e]
    exact (contDiffAt_const.mul (h.contDiffAt 0 j)).add (contDiffAt_const.mul (h.contDiffAt 1 j)), h.same.mono fun q hq => hq.mul_left γ⟩
  have d1 : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun i j => (h.contDiffAt i j).differentiableAt (by norm_num)
  have d2 : ∀ i j, DifferentiableAt ℝ (fun q => β' q i j) (γ • p) := fun i j => (h'.contDiffAt i j).differentiableAt (by norm_num)
  have hdens : density β p = L.det * density β' (γ • p) := by
    rcases h2.smul hp h' hu with e | e
    · exact density_of_comp γ hφ d2 d1 e
    · exact density_of_comp (-γ) hφ d2 d1 (e.mono fun q hq => by rw [hq, neg_mul])
  have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((γ • p) 2 : ℂ) ^ 3 := by
    have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp) 2
    rw [this]; exact_mod_cast hdet
  rw [hdens, ← hdet']
  ring

end QOU.HyperbolicVolume.Neumann
