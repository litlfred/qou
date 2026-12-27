import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSphereField
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldComp
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic

/-!
# `sl_inv_neg`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- **The field that compares two frame fields.** -/
noncomputable def poleField (ψ : ℝ → ℝ) (k : SL2C) (β σ : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (i : Fin 3) : ℂ :=
  mixedField β (fun q => (σ q)⁻¹ * β q) p i + 4 * sphereField ψ (fun q => quat (k * ((σ q)⁻¹ * β q))) p i

theorem sl_inv_neg (g : SL2C) : (-g)⁻¹ = -g⁻¹ := inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])

end QOU.HyperbolicVolume.Neumann
