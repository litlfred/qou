import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.GenFundTwoOne

/-!
# `KZTwoStrandHecke`, step 8 of 9: `kzBraidRep_two_σ`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 kzBraidRep_two_σ
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable (ρ : Equiv.Perm (Fin 2) →* A) (κ c : ℂ)
variable [CompleteSpace A]

/-- **The image of the Artin generator in closed form.** With `P = ρ(s₀)`, `θ = 2πiκ`:
`θ(σ₀) = e^{θ(1−c)} e₊ − e^{−θ(1+c)} e₋`. -/
theorem kzBraidRep_two_σ :
    ((kzBraidRep ρ κ c (σ (0 : Fin 1)) : Aˣ) : A) =
      Complex.exp (2 * κ * (Real.pi * I) * (1 - c)) • eP ℂ (ρ (adjSwap (0 : Fin 1))) -
        Complex.exp (-(2 * κ * (Real.pi * I) * (1 + c))) • eM ℂ (ρ (adjSwap (0 : Fin 1))) := by
  have hP := rho_adjSwap_sq ρ
  rw [kzBraidRep_σ, genFund_two_one, Usol, mul_add, mul_smul_comm, mul_smul_comm, P_mul_eP hP,
    P_mul_eM hP, smul_neg, ← sub_eq_add_neg]
  simp only [ofReal_one, one_mul]

end QOU.Mass.KZTwoStrandHecke
