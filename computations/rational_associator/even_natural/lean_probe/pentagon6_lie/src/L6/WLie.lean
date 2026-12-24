import L6.WChk
open QOU.BraidsAndKnots.RationalAssociator.U4NF QOU.BraidsAndKnots.RationalAssociator QOU.BraidsAndKnots.RationalAssociator.Natural
namespace L6
local notation "F2" => FreeAlgebra ℚ (Fin 2)
/-- The Lie polynomials `Bₖ ∈ ℚ⟨X, Y⟩`. -/
def Bf (l : List (ℤ × BT)) : F2 := evL (FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 1) l

theorem phiDeg2_lie : phiDeg2 = (24 : ℚ)⁻¹ • Bf B2T := by
  rw [phiDeg2, ← evw_wS, evw_eq_of_normS w2_check, evw_wL, Bf]; norm_num

theorem phiDeg4_lie : phiDeg4 = (5760 : ℚ)⁻¹ • (Bf B4T + (5 : ℚ) • (Bf B2T * Bf B2T)) := by
  have h := evw_eq_of_normS w4_check
  rw [evw_append, evw_wscale, evw_wmul, evw_wL, evw_wL, evw_wS] at h
  rw [phiDeg4, h, Bf, Bf, ← Int.cast_smul_eq_zsmul ℚ]; norm_num

theorem phiDeg6_lie : phiDeg6 = (5806080 : ℚ)⁻¹ • (Bf B6T + (21 : ℚ) • (Bf B2T * Bf B4T) +
    (21 : ℚ) • (Bf B4T * Bf B2T) + (70 : ℚ) • (Bf B2T * Bf B2T * Bf B2T)) := by
  have h := evw_eq_of_normS w6_check
  simp only [evw_append, evw_wscale, evw_wmul, evw_wL, evw_wS] at h
  have e : ofInt numDeg6 = (2 : ℚ)⁻¹ • ((2 : ℤ) • ofInt numDeg6) := by
    rw [← Int.cast_smul_eq_zsmul ℚ, smul_smul]; norm_num
  rw [phiDeg6, e, h, smul_smul]
  simp only [← Int.cast_smul_eq_zsmul ℚ, Bf]
  norm_num

end L6
