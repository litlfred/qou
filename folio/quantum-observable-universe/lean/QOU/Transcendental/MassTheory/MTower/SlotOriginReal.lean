import QOU.MassTheory.MTower.SlotOrigin
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# Gap 1: Archimedean `Real.rpow` & `Continuous`/`Real.log` Functional Equation (`ℝ`): the archimedean step

The real-exponent lemma `rpow_inj`-style injectivity formerly in `QOU.Core.SlotOriginReal` was not algebraic (it
rests on `Real.rpow_le_rpow_left_iff`); it is back here, with the rest of the real-power content.

The real place enters through `log_of_mul_add` (kept with it, because their statements or proofs are analytic or use it: `levels_forced_by_stabilisation`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 rpow_inj (the marker formerly named `log_of_mul_add`, now in the chain)

The other archimedean statements of this file are one per module in the `SlotOriginReal/` chain; import `QOU.Transcendental.MassTheory.MTower.SlotOriginReal.LogOfMulAdd` for all of them.
-/

set_option autoImplicit false
namespace QOU.MTower.SlotOrigin

theorem rpow_inj {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

end QOU.MTower.SlotOrigin

set_option autoImplicit false
namespace QOU.MTower.SlotOrigin
open Real

/-- **S1.** Stabilisation at `z_D` forces `a = −1`, `b = −2` and the levels `q^{−(2m+1)}`. -/
theorem levels_forced_by_stabilisation {q a b : ℝ} (hq : 1 < q)
    (hpos : (1 + q ^ 2) * q ^ (a + b) * (q ^ 3 / (q ^ 2 + 1)) = 1)
    (hneg : (1 + q ^ 2) * q ^ (a - b) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = 1) :
    a = -1 ∧ b = -2 ∧ ∀ m : ℕ, q ^ (a + b * m) = q ^ (-(2 * (m : ℝ) + 1)) := by
  have hq0 : 0 < q := by linarith
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hd1 : (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 3 := by field_simp; ring
  have hd2 : (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ := by field_simp; ring
  have e1 : q ^ (a + b) * q ^ (3 : ℝ) = 1 := by
    rw [show (q ^ (3 : ℝ)) = q ^ (3 : ℕ) by norm_cast, ← hd1]; linear_combination hpos
  have e2 : q ^ (a - b) * q ^ (-1 : ℝ) = 1 := by
    rw [Real.rpow_neg_one, ← hd2]; linear_combination hneg
  have f1 : q ^ (a + b + 3) = q ^ (0 : ℝ) := by rw [Real.rpow_add hq0, e1, Real.rpow_zero]
  have f2 : q ^ (a - b - 1) = q ^ (0 : ℝ) := by
    rw [sub_eq_add_neg (a - b), Real.rpow_add hq0, e2, Real.rpow_zero]
  have g1 := rpow_inj hq f1
  have g2 := rpow_inj hq f2
  have ha : a = -1 := by linarith
  have hb : b = -2 := by linarith
  refine ⟨ha, hb, fun m => ?_⟩
  rw [ha, hb]; congr 1; ring

end QOU.MTower.SlotOrigin
