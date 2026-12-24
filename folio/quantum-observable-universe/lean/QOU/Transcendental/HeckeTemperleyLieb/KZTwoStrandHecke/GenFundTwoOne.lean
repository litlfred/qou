import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.KzFormGenPathTwo

/-!
# `KZTwoStrandHecke`, step 7 of 9: `genFund_two_one`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 genFund_two_one
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable (ρ : Equiv.Perm (Fin 2) →* A) (κ c : ℂ)
variable [CompleteSpace A]

/-- **The two-strand KZ transport in closed form** (at time `1`). -/
theorem genFund_two_one :
    genFund ρ κ c (0 : Fin 1) 1 = Usol (ρ (adjSwap (0 : Fin 1))) (2 * κ * (Real.pi * I)) c 1 := by
  have hspec := genFund_spec ρ κ c (0 : Fin 1)
  unfold IsTransport at hspec
  have hfun : (fun t => kzForm ρ κ c (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t)) =
      fun _ => (2 * κ * (Real.pi * I)) • (ρ (adjSwap (0 : Fin 1)) - algebraMap ℂ A c) :=
    funext (kzForm_genPath_two ρ κ c)
  rw [hfun] at hspec
  exact hspec.eqOn continuousOn_const (usol_isFundSol _ _ (rho_adjSwap_sq ρ))
    ⟨zero_le_one, le_rfl⟩

end QOU.Mass.KZTwoStrandHecke
