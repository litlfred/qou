import QOU.Transcendental.QCalculus.HabiroTailAction.HasDerivAtLogSinhPrimitive
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ContinuousOnCLiTwoExtOfRealIcc

/-!
# The primitive of `ln(2 sinh s)` is continuous at `0`

Continuity of the dilogarithm on `[0, 1]`, composed with `e^{-2s}`.

Archimedean step: T3 continuousOn_logSinhPrimitive
-/

namespace QOU.QBeta.HabiroTailAction

open Real QOU.MathlibExt

/-- The primitive is continuous up to `s = 0`, where `Li₂(e^{-2s})` reaches `Li₂(1) = π²/6`. -/
theorem continuousOn_logSinhPrimitive (b : ℝ) : ContinuousOn logSinhPrimitive (Set.Icc 0 b) := by
  have hm : Set.MapsTo (fun s : ℝ => Real.exp (-2 * s)) (Set.Icc 0 b) (Set.Icc 0 1) :=
    fun s hs => ⟨(Real.exp_pos _).le, Real.exp_le_one_iff.2 (by linarith [hs.1])⟩
  exact (by fun_prop : ContinuousOn (fun s : ℝ => s ^ 2 / 2) _).add
    ((Complex.continuous_re.comp_continuousOn
      (continuousOn_cLiTwoExt_ofReal_Icc.comp (by fun_prop) hm)).div_const 2)

end QOU.QBeta.HabiroTailAction
