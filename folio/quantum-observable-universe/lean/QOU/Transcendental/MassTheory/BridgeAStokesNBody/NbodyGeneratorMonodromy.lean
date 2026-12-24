import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyTransportExists

/-!
# `BridgeAStokesNBody`, step 6 of 15: `nbody_generator_monodromy`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbody_generator_monodromy
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section Monodromy
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) {α β : ℂ}

/-- **Local monodromy of the `n`-body connection.** Whatever transport `U` of the form along
`γ_j` is taken, `ρ(s_j) U(1)` is the KZ holonomy of `σ_j` at `κ = β/2`, `c = −α/β`. -/
theorem nbody_generator_monodromy (hβ : β ≠ 0) (j : Fin m) {U : ℝ → A}
    (hU : IsTransport (nbodyForm (pairResid ρ α β)) (genPath j) (genPath' j) U) :
    genMonodromy ρ U j = (kzBraidRep ρ (β / 2) (-α / β) (σ j) : A) := by
  rw [nbodyForm_eq_kzForm ρ hβ] at hU
  rw [genMonodromy, kzBraidRep_σ]
  congr 1
  exact IsFundSol.eqOn (continuousOn_genCoeff ρ _ _ j) hU (genFund_spec ρ _ _ j)
    ⟨zero_le_one, le_rfl⟩

end Monodromy

end QOU.Mass.BridgeAStokes
