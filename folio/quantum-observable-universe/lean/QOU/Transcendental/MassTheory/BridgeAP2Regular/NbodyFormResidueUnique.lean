import QOU.Transcendental.MassTheory.BridgeAP2Regular.NbodyFormCongrOffDiag
import QOU.Transcendental.MassTheory.BridgeAStokesNBody

/-!
# `BridgeAP2Regular`, step 3 of 5: `nbodyForm_residue_unique`

Split from `QOU.Transcendental.MassTheory.BridgeAP2Regular` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 nbodyForm_residue_unique
-/

namespace QOU.Mass.BridgeAP2
open QOU.Mass.BridgeAStokes _root_.KZHolonomy
section Vector
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **The residues of an `n`-body form are determined by the form on `Conf_n`** (symmetric
residues). So "the residues of `Ω`" is well defined, and P3 can be imposed on them. -/
theorem nbodyForm_residue_unique {M N : Fin n → Fin n → A} (hM : ∀ a b, M a b = M b a)
    (hN : ∀ a b, N a b = N b a)
    (h : ∀ z : Fin n → ℂ, Function.Injective z → ∀ u, nbodyForm M z u = nbodyForm N z u) :
    ∀ a b, a ≠ b → M a b = N a b := by
  refine QOU.Mass.LagrangianKZ.arnoldCoeff_injective (K := ℂ) fun z hz m => ?_
  rw [← QOU.Mass.LagrangianKZ.arnoldForm_single, ← QOU.Mass.LagrangianKZ.arnoldForm_single,
    ← nbodyForm_eq_arnoldForm hM, ← nbodyForm_eq_arnoldForm hN]
  exact h z hz _
end Vector
end QOU.Mass.BridgeAP2
