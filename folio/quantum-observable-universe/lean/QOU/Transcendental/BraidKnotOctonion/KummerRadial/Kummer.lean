import QOU.Transcendental.BraidKnotOctonion.KummerRadial.HasDerivAtDefectZero
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 14 of 14: `kummer`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kummer
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-- **KUMMER'S IDENTITY, general `z`.**

For every `z` with `Im z > 0`,

    `BlochWigner_lob z = Im cLiTwoExt z + log‖z‖ · arg(1 − z)`

— the corpus's angle-built Bloch–Wigner function **is** the dilogarithm one.

Proof: along the ray through `z`, the defect has vanishing derivative
(`hasDerivAt_defect_zero`, which is the law of sines in disguise), so it is
constant; at `r = 1` it vanishes by `KummerDilogHalf.kummer_unit_circle`. -/
theorem kummer {z : ℂ} (hz : 0 < z.im) :
    BlochWigner_lob z
      = (QOU.MathlibExt.cLiTwoExt z).im + Real.log ‖z‖ * Complex.arg (1 - z) := by
  have hz0 : z ≠ 0 := QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom hz
  have harg := arg_mem_Ioo_of_im_pos z hz
  set φ := Complex.arg z with hφ
  have hn : (0 : ℝ) < ‖z‖ := norm_pos_iff.mpr hz0
  have hray : ray φ ‖z‖ = z := by
    unfold ray; exact Complex.norm_mul_exp_arg_mul_I z
  have hconst := eq_of_hasDerivAt_zero_Ioi
    (fun s hs => hasDerivAt_defect_zero harg.1 harg.2 hs)
    (x := ‖z‖) (y := 1) (Set.mem_Ioi.mpr hn) (Set.mem_Ioi.mpr one_pos)
  -- at `r = 1` the defect vanishes: this is the unit-circle case
  have hr1 : ray φ 1 = Complex.exp ((φ : ℂ) * Complex.I) := by
    unfold ray; simp
  have huc := QOU.Knot.Kummer.kummer_unit_circle harg.1 harg.2
  rw [show ‖Complex.exp ((φ : ℂ) * Complex.I)‖ = 1 by simp [Complex.norm_exp],
    Real.log_one, zero_mul, add_zero] at huc
  rw [hr1, Real.log_one, zero_mul, add_zero, huc] at hconst
  rw [hray] at hconst
  linarith [hconst]


end QOU.Knot.KummerRadial
