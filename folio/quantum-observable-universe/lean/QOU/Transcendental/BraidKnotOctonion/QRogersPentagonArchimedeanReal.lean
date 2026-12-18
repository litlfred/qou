import BraidKnotOctonion.QRogersPentagonArchimedean
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `ℝ` Logarithm Specializations for `QRogersPentagonArchimedean`

Instantiates `rogersLogCorrectionWith` at `Real.log` for the classical `q = 1`
Rogers–Abel five-term correction `log((1-u)/(1-uv)) · log((1-v)/(1-uv))`.

-- Ref: [rogers1907] On Function Sum Theorems Connected with Σ x^n/n^2
-- Ref: [abel1826] Note sur la fonction…
-- Ref: [lewin1981] Polylogarithms and Associated Functions §1.6

Archimedean step: T2 `rogersLogCorrection_eq_log_sub` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
-/

namespace QOU.BraidKnot

/-- Classical real `log²` Rogers correction term `log((1-u)/(1-uv)) · log((1-v)/(1-uv))`. -/
noncomputable def rogersLogCorrection (u v : ℝ) : ℝ :=
  rogersLogCorrectionWith Real.log u v

/-- Symmetry of `rogersLogCorrection` in `u ↔ v`. -/
theorem rogersLogCorrection_symmetric (u v : ℝ) :
    rogersLogCorrection u v = rogersLogCorrection v u :=
  rogersLogCorrectionWith_symmetric Real.log u v

/-- Additive-log expansion of `rogersLogCorrection` via `Real.log_div`. -/
theorem rogersLogCorrection_eq_log_sub (u v : ℝ)
    (hu : (1 : ℝ) - u ≠ 0) (hv : (1 : ℝ) - v ≠ 0) (huv : (1 : ℝ) - u * v ≠ 0) :
    rogersLogCorrection u v
      = (Real.log (1 - u) - Real.log (1 - u * v))
        * (Real.log (1 - v) - Real.log (1 - u * v)) :=
  rogersLogCorrectionWith_eq_sub Real.log
    (fun _ _ ha hb => by
      rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
      exact Real.log_div ha.ne_zero hb.ne_zero)
    u v hu.isUnit hv.isUnit huv.isUnit

/-- Vanishing of `rogersLogCorrection` at the degenerate vertex `u = v = 0`. -/
theorem rogersLogCorrection_at_zero : rogersLogCorrection 0 0 = 0 :=
  rogersLogCorrectionWith_at_zero Real.log Real.log_one

end QOU.BraidKnot
