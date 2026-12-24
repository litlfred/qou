import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.HasDerivAtDComp

/-!
# `TwistFillingNZ`, step 2 of 17: `norm_exp_sub_one_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 norm_exp_sub_one_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## `s = sech` and `ℓ = log((1 + i eʸ)/(1 − i eʸ))` near `0` -/

/-- `s(y) = 2eʸ/(1 + e²ʸ)`, i.e. `sech y`. -/
noncomputable def sch (y : ℂ) : ℂ := 2 * exp y / (1 + exp (2 * y))

/-- `g(y) = (1 + i eʸ)/(1 − i eʸ)`. -/
noncomputable def gq (y : ℂ) : ℂ := (1 + I * exp y) / (1 - I * exp y)

/-- `ℓ(y) = log g(y)`. -/
noncomputable def ell (y : ℂ) : ℂ := Complex.log (gq y)

theorem norm_exp_sub_one_le {y : ℂ} (hy : ‖y‖ ≤ 1) : ‖exp y - 1‖ ≤ 2 * ‖y‖ := by
  have h := Complex.norm_exp_sub_one_sub_id_le hy
  have : ‖exp y - 1‖ ≤ ‖exp y - 1 - y‖ + ‖y‖ := by
    have := norm_add_le (exp y - 1 - y) y
    simpa using this
  nlinarith [norm_nonneg y]

end QOU.Transcendental.TwistFillingNZ
