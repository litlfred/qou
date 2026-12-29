import QOU.Core.SlTwoEntries
import QOU.Core.SlTwoForm
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.BraidsAndKnots.NeumannFrames.DensityTri
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivComp
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply

/-!
# The Chern–Simons density under a change of coordinates and a left translation

`density β` is the coefficient of the pullback of `h ∧ e ∧ f` by `β`, a map from `ℝ³` to `SL(2, ℂ)`. The form is invariant under left
translations, and the pullback by a differentiable map multiplies the coefficient by the Jacobian determinant.

Archimedean step: T3 density_of_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- **The density of `β'` if `β' ∘ φ = ± γ β` near `p`**, with a constant `γ`. -/
theorem density_of_comp {β β' : (Fin 3 → ℝ) → SL2C} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)} {p : Fin 3 → ℝ}
    (γ : SL2C) (hφ : HasFDerivAt φ L p) (hβ' : ∀ i j, DifferentiableAt ℝ (fun q => β' q i j) (φ p))
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) (h : ∀ᶠ q in 𝓝 p, β' (φ q) = γ * β q) :
    density β p = L.det * density β' (φ p) := by
  have e2 := logDeriv_of_comp γ hφ hβ' hβ h
  rw [density_eq_tri, density_eq_tri, e2 0, e2 1, e2 2, tri_comb (R := ℂ) _ _ _ (fun m => (L (Pi.single 0 1) m : ℂ))
    (fun m => (L (Pi.single 1 1) m : ℂ)) (fun m => (L (Pi.single 2 1) m : ℂ)), det_fin_three_apply L]
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann
