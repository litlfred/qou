import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyFormEqArnoldForm

/-!
# `BridgeAStokesNBody`, step 3 of 15: `nbodyForm_eq_kzForm`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbodyForm_eq_kzForm
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section NBody
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **The `n`-body connection of `𝒟_∇` is the KZ connection.** For `β ≠ 0` the Arnold form
with residues `α + β·ρ(s_ab)` equals `kzForm ρ (β/2) (−α/β)`. The coupling and the shift are
read off the residue; nothing is chosen. -/
theorem nbodyForm_eq_kzForm (ρ : Equiv.Perm (Fin n) →* A) {α β : ℂ} (hβ : β ≠ 0) :
    nbodyForm (pairResid ρ α β) = kzForm ρ (β / 2) (-α / β) := by
  funext z
  apply ContinuousLinearMap.coe_injective
  -- both sides are bundled Arnold sums (`coe_arnoldSum`); compare their terms in Core
  refine (coe_arnoldSum _ (fun _ _ => rfl) (fun a b => (2 : ℂ)⁻¹ * (z a - z b)⁻¹)
    (pairResid ρ α β)).trans (Eq.trans ?_ (coe_arnoldSum _ (fun _ _ => rfl)
      (fun a b => β / 2 * (z a - z b)⁻¹) (resid ρ (-α / β))).symm)
  refine QOU.Core.ArnoldFormLinear.form_congr fun a b => ?_
  rw [pairResid, resid, QOU.Core.ArnoldFormLinear.pairResid_rescale (mul_inv_cancel₀ hβ),
    div_eq_mul_inv, neg_div, div_eq_mul_inv]

end NBody
end QOU.Mass.BridgeAStokes
