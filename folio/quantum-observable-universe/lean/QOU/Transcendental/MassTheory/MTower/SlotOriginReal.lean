import QOU.MassTheory.MTower.SlotOrigin
import QOU.Transcendental.MassTheory.MTower.SlotOriginReal.RpowInj
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# Gap 1: Archimedean `Real.rpow` & `Continuous`/`Real.log` Functional Equation (`ℝ`): the archimedean step

The real-exponent lemma `rpow_inj`-style injectivity formerly in `QOU.Core.SlotOriginReal` was not algebraic (it
rests on `Real.rpow_le_rpow_left_iff`); it is back here, with the rest of the real-power content.

The real place enters through `log_of_mul_add` (kept with it, because their statements or proofs are analytic or use it: `levels_forced_by_stabilisation`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 log_of_mul_add

`rpow_inj` is the link `SlotOriginReal/RpowInj` (one archimedean statement per module,
`qou-lean-rules` §7e).
-/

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

/-- **S3.** Continuous `F` with `F(e^{t+s}) = F(e^t) + F(e^s)` is `c · log` on `(0, ∞)`. -/
theorem log_of_mul_add (F : ℝ → ℝ) (hF : Continuous fun t => F (exp t))
    (hadd : ∀ t s : ℝ, F (exp (t + s)) = F (exp t) + F (exp s)) :
    ∃ c : ℝ, ∀ x : ℝ, 0 < x → F x = c * log x := by
  let G : ℝ →+ ℝ :=
    { toFun := fun t => F (exp t)
      map_zero' := by
        have := hadd 0 0
        simp only [add_zero] at this
        linarith
      map_add' := hadd }
  have hG : Continuous G := hF
  refine ⟨G 1, fun x hx => ?_⟩
  have key : G (log x) = log x * G 1 := by
    have := map_real_smul G hG (log x) 1
    simpa [smul_eq_mul, mul_one] using this
  have : F x = G (log x) := by simp [G, exp_log hx]
  rw [this, key, mul_comm]

end QOU.MTower.SlotOrigin
