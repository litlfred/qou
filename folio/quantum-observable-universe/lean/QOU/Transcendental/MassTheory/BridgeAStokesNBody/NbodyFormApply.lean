import QOU.Transcendental.MassTheory.BridgeADeligneKZ
import QOU.MassTheory.LagrangianKZIdentification
import QOU.BraidsAndKnots.ColourFlavourMirror
import QOU.Core.BridgeAStokesNBody

/-!
# `BridgeAStokesNBody`, step 1 of 15: `nbodyForm_apply`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbodyForm_apply
-/

namespace QOU.Mass.BridgeAStokes

open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set

/-! ## The `n`-body connection form (P1–P3) -/

section NBody

variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- P2: the Arnold-class form with constant residues `M`,
`ω_M(z)(u) = ½ Σ_{a,b} (u_a − u_b)/(z_a − z_b) · M_ab`, as a real-linear map of `u`. -/
noncomputable def nbodyForm (M : Fin n → Fin n → A) (z : Fin n → ℂ) : (Fin n → ℂ) →L[ℝ] A :=
  ∑ a, ∑ b, ((2 : ℂ)⁻¹ * (z a - z b)⁻¹) • (pairDiff a b).smulRight (M a b)

theorem nbodyForm_apply (M : Fin n → Fin n → A) (z u : Fin n → ℂ) :
    nbodyForm M z u = ∑ a, ∑ b, ((2 : ℂ)⁻¹ * (z a - z b)⁻¹ * (u a - u b)) • M a b :=
  -- the `ArnoldSumBridge` bridge, then the Core evaluation formula
  (LinearMap.congr_fun
    (coe_arnoldSum _ (fun _ _ => rfl) (fun a b => (2 : ℂ)⁻¹ * (z a - z b)⁻¹) M) u).trans
    (QOU.Core.ArnoldFormLinear.form_apply _ _ u)

end NBody
end QOU.Mass.BridgeAStokes
