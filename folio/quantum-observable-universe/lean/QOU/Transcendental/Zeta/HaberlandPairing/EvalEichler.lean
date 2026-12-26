import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.PairingEichler
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The value of the Eichler integral at `x`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 eval_eichler
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {k w : ℕ} {f g : ℂ → ℂ}

/-- The value of the Eichler integral at `x`. -/
theorem eval_eichler (hw : Even w) (hf : IsLevelOneCuspForm k f) (x : ℂ) {z : ℂ}
    (hz : 0 < z.im) : (eichler w f z).eval x = prim (fun τ => f τ * (τ - x) ^ w) z := by
  have hd : ((X - C x) ^ w : ℂ[X]).natDegree ≤ w := by
    rw [natDegree_pow, natDegree_X_sub_C, mul_one]
  rw [← pairing_X_sub_C_pow (natDegree_eichler_le w f z) x, pairing_symm, hw.neg_one_pow, one_mul,
    pairing_eichler hf hd hz]
  simp

end QOU.Transcendental.Zeta.Haberland
