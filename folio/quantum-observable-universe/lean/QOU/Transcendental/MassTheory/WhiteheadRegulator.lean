import QOU.MassTheory.WhiteheadBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan
import QOU.Core.WhiteheadRegulator

/-!
# The regulator of the Whitehead class is `4G = Vol(L5a1)`: the archimedean step

The algebraic part of this module lives in `QOU.Core.WhiteheadRegulator` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `I_eq_exp` (kept with it, because their statements or proofs are analytic or use it: `regulator_whiteheadClass`, `regulator_whiteheadClass_eq_vol`, `regulator_whiteheadClass_pos`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 I_eq_exp
-/

namespace QOU.Archimedean.WhiteheadRegulator

open Complex QOU.Archimedean QOU.Archimedean.NahmRegulator QOU.Archimedean.WhiteheadBloch
open QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

theorem I_eq_exp : I = exp ((Real.pi / 2 : ℝ) * I) := by
  rw [Complex.ofReal_div, Complex.ofReal_ofNat, Complex.exp_pi_div_two_mul_I]

/-- **The Whitehead regulator.** `D(4[i]) = 4·Cl₂(π/2)`. -/
theorem regulator_whiteheadClass :
    regulator (whiteheadClass I) = 4 * Cl_2 (Real.pi / 2) := by
  have h1 : I ≠ 1 := by
    intro h; have := congrArg Complex.im h; simp at this
  rw [whiteheadClass, map_nsmul, regulator_mk_gen Complex.I_ne_zero h1]
  conv_lhs => rw [I_eq_exp]
  rw [QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp]
  simp [nsmul_eq_mul]

/-- **`D(4[i]) = 4G = Vol(L5a1)`.** -/
theorem regulator_whiteheadClass_eq_vol :
    regulator (whiteheadClass I) = WhiteheadVolume.vol_L5a1 := by
  rw [regulator_whiteheadClass, WhiteheadVolume.vol_L5a1, catalan_G_eq_Cl_2_pi_div_two]

theorem regulator_whiteheadClass_pos : 0 < regulator (whiteheadClass I) := by
  rw [regulator_whiteheadClass_eq_vol]; exact WhiteheadVolume.vol_L5a1_pos

end

end QOU.Archimedean.WhiteheadRegulator
