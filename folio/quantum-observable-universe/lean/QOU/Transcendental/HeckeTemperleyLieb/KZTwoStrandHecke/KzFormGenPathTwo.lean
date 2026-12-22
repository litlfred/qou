import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.DlogTwo

/-!
# `KZTwoStrandHecke`, step 6 of 9: `kzForm_genPath_two`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 kzForm_genPath_two
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable (ρ : Equiv.Perm (Fin 2) →* A) (κ c : ℂ)

/-- **The two-strand KZ coefficient is constant** along the half-turn:
`ω(γ₀(t))(γ₀'(t)) = θ (ρ(s₀) − c)` with `θ = 2πiκ`. -/
theorem kzForm_genPath_two (t : ℝ) :
    kzForm ρ κ c (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t) =
      (2 * κ * (Real.pi * I)) • (ρ (adjSwap (0 : Fin 1)) - algebraMap ℂ A c) := by
  rw [kzForm_apply]
  have hs : Equiv.swap (1 : Fin 2) 0 = Equiv.swap 0 1 := Equiv.swap_comm _ _
  have hadj : adjSwap (0 : Fin 1) = Equiv.swap (0 : Fin 2) 1 := rfl
  have hd01 : dlogPair (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t) 0 1 = Real.pi * I := by
    simp only [dlogPair, genPath, genPath']
    simpa using dlog_two t
  have hd10 : dlogPair (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t) 1 0 = Real.pi * I := by
    rw [dlogPair_comm, hd01]
  simp only [kzOp, Fin.sum_univ_two, dlogPair_self, zero_smul, zero_add, add_zero, hd01, hd10,
    hs, hadj]
  module

end QOU.Mass.KZTwoStrandHecke
