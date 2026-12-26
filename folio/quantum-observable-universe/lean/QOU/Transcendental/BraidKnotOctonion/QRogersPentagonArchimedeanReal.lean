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

Archimedean step: T3 `rogersLogCorrection_symmetric`. The remaining 2 statement(s) of this file are one per module in the `QRogersPentagonArchimedeanReal/` chain; import `QOU.Transcendental.BraidKnotOctonion.QRogersPentagonArchimedeanReal.RogersLogCorrectionAtZero` for all of them.

-/

namespace QOU.BraidKnot

/-- Classical real `log²` Rogers correction term `log((1-u)/(1-uv)) · log((1-v)/(1-uv))`. -/
noncomputable def rogersLogCorrection (u v : ℝ) : ℝ :=
  rogersLogCorrectionWith Real.log u v

/-- Symmetry of `rogersLogCorrection` in `u ↔ v`. -/
theorem rogersLogCorrection_symmetric (u v : ℝ) :
    rogersLogCorrection u v = rogersLogCorrection v u :=
  rogersLogCorrectionWith_symmetric Real.log u v


end QOU.BraidKnot
