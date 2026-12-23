import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.HasDerivWithinAtFsol

/-!
# Local monodromy for any residues, step 7: `T₀(t) H(1) = F(t)`

Archimedean step: T2 genFundOf_mul_eq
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

lemma genFundOf_mul_eq (hΩ : General.FourT Ω) (hNR : NonResonant (Mc Ω κ 0)) :
    EqOn (fun t => genFundOf hΩ κ (0 : Fin (m + 1)) t * cseries (Hc Ω κ hNR) 1)
      (Fsol Ω κ hNR) (Icc 0 1) := by
  have hspec := genFundOf_spec hΩ κ (0 : Fin (m + 1))
  refine linear_eqOn_of_hasDerivWithinAt (continuousOn_genCoeffOf hΩ κ 0)
    (fun t ht => ?_) (hasDerivWithinAt_Fsol Ω κ hΩ.symm hNR) ?_
  · simpa only [mul_assoc] using (hspec.2 t ht).mul_const (cseries (Hc Ω κ hNR) 1)
  · simp only [Fsol, hspec.1, one_mul, eArc_zero, (U2_spec Ω κ).1, mul_one]

end KZHolonomy.LocalMonodromyOf
