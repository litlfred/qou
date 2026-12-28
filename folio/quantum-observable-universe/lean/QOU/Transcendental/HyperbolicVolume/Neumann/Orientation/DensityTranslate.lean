import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp

/-!
# The density of the translate of a frame field

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 density_translate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The density of `h ∧ e ∧ f` for the translate of a frame field** at the translate of a point, times the ratio of the cubes of the heights,
is the density at the point. -/
theorem density_translate (g : SL2C) {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (h' : ∀ i j, DifferentiableAt ℝ (fun q => (g⁻¹ * β (g⁻¹⁻¹ • q)) i j) (g⁻¹ • p)) (h : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) :
    density (fun q => g⁻¹ * β (g⁻¹⁻¹ • q)) (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3 = density β p := by
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt g⁻¹ p hp
  have hφ : HasFDerivAt (fun q => g⁻¹ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
  have e := density_of_comp (β := β) (β' := fun q => g⁻¹ * β (g⁻¹⁻¹ • q)) g⁻¹ hφ h' h (.of_forall fun q => by
    show g⁻¹ * β (g⁻¹⁻¹ • g⁻¹ • q) = _
    rw [inv_inv, smul_inv_smul])
  have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((g⁻¹ • p) 2 : ℂ) ^ 3 := by
    have : (g⁻¹ • p) 2 = _ := congrFun (mobiusSMul_of_mem (g := g⁻¹) hp) 2
    rw [this]; exact_mod_cast hdet
  have h0 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast (show 0 < p 2 from hp).ne'
  rw [e, ← hdet', ← mul_assoc, mul_div_assoc, div_self (pow_ne_zero 3 h0), mul_one, mul_comm]

end QOU.HyperbolicVolume.Neumann
