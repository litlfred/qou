import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.IsUnitHcOne

/-!
# Local monodromy for any residues, step 11: `θ(σ₀)` is conjugate to `P U(1)`

For non-resonant `M₀ = 2κ Ω₀₁`, the image of the first Artin generator on `m + 2` strands is
conjugate, by the unit `H(1)`, to the two-point monodromy `P(s₀₁) U(1)`, where `U` is the
transport of `U' = 2πiκ Ω₀₁ U`. The spectator strands change nothing up to conjugacy.

Archimedean step: T2 kzBraidRepOf_sigma_zero_conj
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

/-- **Local monodromy.** `θ(σ₀) = H(1) · P U(1) · H(1)⁻¹`. -/
theorem kzBraidRepOf_sigma_zero_conj {P : Equiv.Perm (Fin (m + 2)) →* A} (hΩ : General.FourT Ω)
    (hP : General.Equivariant P Ω) (hNR : NonResonant (Mc Ω κ 0)) :
    ∃ u : Aˣ, ((kzBraidRepOf hΩ κ hP (σ (0 : Fin (m + 1))) : Aˣ) : A) =
      (u : A) * (PmOf P * U2 Ω κ 1) * (u⁻¹ : Aˣ) := by
  obtain ⟨u, hu⟩ := isUnit_Hc_one Ω κ hNR
  refine ⟨u, ?_⟩
  have h := monodromy_relation Ω κ hΩ hP hNR
  rw [← hu] at h
  rw [← h, mul_assoc, Units.mul_inv, mul_one]

end KZHolonomy.LocalMonodromyOf
