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
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField.PoleFieldOfComp

/-!
# The exact 2-form that compares two frame fields

For two maps `β, σ` to `SL(2, ℂ)` and `v = σ⁻¹ β`, `poleField ψ k β σ` is the vector field of the 2-form `tr(β⁻¹dβ ∧ v⁻¹dv)` plus four times
the radial 2-form of `k v`.

Archimedean step: T3 contDiffAt_poleField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

theorem contDiffAt_poleField {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (k : SL2C) {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hβ : IsLift s p β) (hσ : IsLift s' p σ) (i : Fin 3) : ContDiffAt ℝ 1 (fun q => poleField ψ k β σ q i) p :=
  (contDiffAt_mixedField hβ.contDiffAt (hβ.inv_mul hσ).contDiffAt i).add
    (contDiffAt_const.mul (contDiffAt_sphereField hψ (contDiffAt_quat ((hβ.inv_mul hσ).mul_left k).contDiffAt) i))

end QOU.HyperbolicVolume.Neumann
