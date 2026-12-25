import QOU.Transcendental.MassTheory.BridgeAP2Regular.NbodyOfComponents
import QOU.Transcendental.MassTheory.BridgeAStokesNBody

/-!
# `BridgeAP2Regular`, step 2 of 5: `nbodyForm_congr_offDiag`

Split from `QOU.Transcendental.MassTheory.BridgeAP2Regular` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 nbodyForm_congr_offDiag
-/

namespace QOU.Mass.BridgeAP2
open QOU.Mass.BridgeAStokes _root_.KZHolonomy
section Vector
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The diagonal residues of an `n`-body form do not matter: `(z_a − z_a)⁻¹ = 0`. -/
theorem nbodyForm_congr_offDiag {M N : Fin n → Fin n → A} (h : ∀ a b, a ≠ b → M a b = N a b)
    (z u : Fin n → ℂ) : nbodyForm M z u = nbodyForm N z u := by
  rw [nbodyForm_apply, nbodyForm_apply]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  by_cases hab : a = b
  · subst hab; simp
  · rw [h a b hab]
end Vector
end QOU.Mass.BridgeAP2
