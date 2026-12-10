import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyFormIsFlatOn

/-!
# `BridgeAStokesNBody`, step 5 of 15: `nbody_transport_exists`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbody_transport_exists
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set

/-! ## Local monodromy of the `n`-body connection -/

section Monodromy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) {α β : ℂ}

/-- The generator monodromy read off a transport `U` along `γ_j`: `ρ(s_j) U(1)`. -/
noncomputable def genMonodromy (U : ℝ → A) (j : Fin m) : A := ρ (adjSwap j) * U 1

/-- The `n`-body connection has a transport along every generator half-turn. -/
theorem nbody_transport_exists (hβ : β ≠ 0) (j : Fin m) :
    ∃ U : ℝ → A, IsTransport (nbodyForm (pairResid ρ α β)) (genPath j) (genPath' j) U := by
  refine ⟨genFund ρ (β / 2) (-α / β) j, ?_⟩
  rw [nbodyForm_eq_kzForm ρ hβ]
  exact genFund_spec ρ _ _ j

end Monodromy
end QOU.Mass.BridgeAStokes
