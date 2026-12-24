import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.GenFundMulEq

/-!
# Local monodromy for any residues, step 8: the monodromy relation

`θ(σ₀) H(1) = H(1) · P U(1)`, with `U` the two-point transport for `Ω₀₁`.

Archimedean step: T2 monodromy_relation
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)
variable [CompleteSpace A]

/-- **The monodromy relation** `θ(σ₀) H(1) = H(1) · P U(1)`. -/
theorem monodromy_relation {P : Equiv.Perm (Fin (m + 2)) →* A} (hΩ : General.FourT Ω)
    (hP : General.Equivariant P Ω) (hNR : NonResonant (Mc Ω κ 0)) :
    ((kzBraidRepOf hΩ κ hP (σ (0 : Fin (m + 1))) : Aˣ) : A) * cseries (Hc Ω κ hNR) 1 =
      cseries (Hc Ω κ hNR) 1 * (PmOf P * U2 Ω κ 1) := by
  have h1 := genFundOf_mul_eq Ω κ hΩ hNR ⟨zero_le_one, le_rfl⟩
  simp only at h1
  rw [kzBraidRepOf_σ, mul_assoc, h1, Fsol, eArc_one,
    cseries_Hc_neg Ω κ hΩ.symm hP hNR 1 (by norm_num)]
  have hP2 := PmOf_sq P
  calc P (adjSwap (0 : Fin (m + 1))) * (PmOf P * cseries (Hc Ω κ hNR) 1 * PmOf P * U2 Ω κ 1)
      = (PmOf P * PmOf P) * cseries (Hc Ω κ hNR) 1 * (PmOf P * U2 Ω κ 1) := by
        simp only [mul_assoc]; rfl
    _ = _ := by rw [hP2, one_mul]

end KZHolonomy.LocalMonodromyOf
