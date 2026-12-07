import QOU.InformationTheory.ComputationalHorizon
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum

/-!
# Archimedean Instantiation of `QOU.ComputationalHorizon`

Supplies the real-analytic `Real.log 3` and `(3 : ℝ) ^ ((c : ℝ) - c₀)` specialization of
`QOU.ComputationalHorizon`.
-/

set_option autoImplicit false

namespace QOU

/-- Construct a `ComputationalHorizon` at the concrete archimedean ternary scales
`logThree = Real.log 3` and `powScale = (3 : ℝ) ^ (((3 * N : ℕ) : ℝ) - c0)`. -/
noncomputable def ComputationalHorizon.ofRealScale
    (N : ℕ) (bandwidth : ℝ) (hbw : 0 < bandwidth) (c0 : ℝ) :
    ComputationalHorizon where
  N := N
  c := 3 * N
  c_eq := rfl
  numLeaves := 3 ^ (3 * N)
  numLeaves_eq := rfl
  bandwidth := bandwidth
  bandwidth_pos := hbw
  c0 := c0
  logThree := Real.log 3
  logThree_nonneg := Real.log_nonneg (by norm_num)
  powScale := (3 : ℝ) ^ (((3 * N : ℕ) : ℝ) - c0)
  powScale_pos := Real.rpow_pos_of_pos (by norm_num) _
  minTime := (((3 * N : ℕ) : ℝ) * Real.log 3 / bandwidth) *
    (3 : ℝ) ^ (((3 * N : ℕ) : ℝ) - c0)
  minTime_eq := rfl

theorem ComputationalHorizon.ofRealScale_minTime_nonneg
    (N : ℕ) (bandwidth : ℝ) (hbw : 0 < bandwidth) (c0 : ℝ) :
    0 ≤ (ComputationalHorizon.ofRealScale N bandwidth hbw c0).minTime :=
  minTime_nonneg _

end QOU
