import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyFormApply

/-!
# `BridgeAStokesNBody`, step 2 of 15: `nbodyForm_eq_arnoldForm`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbodyForm_eq_arnoldForm
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section NBody
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- For symmetric residues the form is the Arnold form `Σ_m u_m Σ_j (z_m − z_j)⁻¹ M_mj` of
`LagrangianKZ`, so P2 is exactly the Arnold class used there. -/
theorem nbodyForm_eq_arnoldForm {M : Fin n → Fin n → A} (hM : ∀ i j, M i j = M j i)
    (z u : Fin n → ℂ) : nbodyForm M z u = QOU.Mass.LagrangianKZ.arnoldForm M z u := by
  rw [QOU.Mass.LagrangianKZ.arnoldForm_eq_half_dlog (K := ℂ) two_ne_zero hM, nbodyForm_apply,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [smul_smul, div_eq_mul_inv]
  congr 1
  ring

end NBody
end QOU.Mass.BridgeAStokes
