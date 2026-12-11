import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyFormEqKzForm

/-!
# `BridgeAStokesNBody`, step 4 of 15: `nbodyForm_isFlatOn`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbodyForm_isFlatOn
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section NBody
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The `n`-body connection is flat on `Conf_n`, for every `n`. -/
theorem nbodyForm_isFlatOn (ρ : Equiv.Perm (Fin n) →* A) {α β : ℂ} (hβ : β ≠ 0) :
    IsFlatOn (nbodyForm (pairResid ρ α β)) (kzForm' ρ (β / 2) (-α / β)) (confSet n) := by
  rw [nbodyForm_eq_kzForm ρ hβ]
  exact kzForm_isFlatOn ρ _ _

end NBody

end QOU.Mass.BridgeAStokes
