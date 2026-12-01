import QOU.MassTheory.ChainTraceFactor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

/-!
# Real-logarithm specialisation of `QOU.MassTheory.ChainTraceFactor`

Specialises the pure ordered-field chain-trace factor algebra of
`QOU.MassTheory.ChainTraceFactor` to `K = ℝ` and `logSym = Real.log` behind the
`QOU/Transcendental/` analytic boundary (`qou-dk7p`), providing `neg_log_prod`,
`L_pp`, `L_nn`, `L_pn`, `L_pp_add_L_nn`, `L_nn_eq`, and `L_strict_mono` for
transcendental downstream consumers (`FreeEnergyReadingIsSigned`,
`IntraOrderingInvariance`).
-/

set_option autoImplicit false

namespace QOU.Mass.ChainTraceFactor

export QOU.MassTheory.ChainTraceFactor (
  qint3 wPlus wMinus markovZ heckeH deltaPN dPN twoStrandTrace
  qint3_eq qint3_add_one wPlus_eq wMinus_eq wPlus_add_wMinus
  twoStrandTrace_eq twoStrandTrace_zero markovZ_sub_heckeH markovZ_mul_mirror
  markovZ_pos mirror_pos heckeH_nonneg deltaPN_nonneg pn_factor_pos
  dPN_eq_convex convex_weights_sum dPN_strict_between factors_strict_mono heckeH_pos
)

open Finset

/-- `-log` of a product of positive factors is the sum of the `-log`s: given the
factorisation of the trace over the chain, the canonical `L` is a sum over interfaces. -/
theorem neg_log_prod {ι : Type*} (s : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ s, 0 < f i) :
    -Real.log (∏ i ∈ s, f i) = ∑ i ∈ s, -Real.log (f i) := by
  rw [Real.log_prod s f (fun i hi => (hf i hi).ne'), Finset.sum_neg_distrib]

/-- The `pp` bond constant as `-log` of its two-strand factor on `ℝ`. -/
noncomputable abbrev L_pp (q : ℝ) : ℝ :=
  QOU.MassTheory.ChainTraceFactor.bondConstantPP Real.log q

/-- The `nn` bond constant as `-log` of its two-strand factor on `ℝ`. -/
noncomputable abbrev L_nn (q : ℝ) : ℝ :=
  QOU.MassTheory.ChainTraceFactor.bondConstantNN Real.log q

/-- The `pn` bond constant as `-log` of its two-strand factor on `ℝ`. -/
noncomputable abbrev L_pn (q : ℝ) : ℝ :=
  QOU.MassTheory.ChainTraceFactor.bondConstantPN Real.log q

/-- `L_pp + L_nn = 2 log(q + q⁻¹) = 2 log [2]_q`. -/
theorem L_pp_add_L_nn {q : ℝ} (hq : 0 < q) : L_pp q + L_nn q = 2 * Real.log (q + q⁻¹) := by
  unfold L_pp L_nn
    QOU.MassTheory.ChainTraceFactor.bondConstantPP
    QOU.MassTheory.ChainTraceFactor.bondConstantNN
  rw [← neg_add, ← Real.log_mul (markovZ_pos hq).ne' (mirror_pos hq).ne',
    markovZ_mul_mirror q hq.ne', one_div, Real.log_inv, Real.log_pow]
  push_cast
  ring

/-- `L_nn = log q + log(q² + 1)`: the `nn` bond constant in closed form. -/
theorem L_nn_eq {q : ℝ} (hq : 0 < q) : L_nn q = Real.log q + Real.log (q ^ 2 + 1) := by
  unfold L_nn QOU.MassTheory.ChainTraceFactor.bondConstantNN
  rw [markovZ_sub_heckeH q hq.ne', one_div, Real.log_inv,
    Real.log_mul hq.ne' (by positivity)]
  ring

/-- Real-logarithm specialisation of `QOU.MassTheory.ChainTraceFactor.L_strict_mono`. -/
theorem L_strict_mono {q : ℝ} (hq : 0 < q) (hh : 0 < heckeH q) (hd0 : 0 < deltaPN q)
    (hd2 : deltaPN q < 2) : L_pp q < L_pn q ∧ L_pn q < L_nn q :=
  QOU.MassTheory.ChainTraceFactor.L_strict_mono (fun hx hxy => Real.log_lt_log hx hxy)
    hq hh hd0 hd2

end QOU.Mass.ChainTraceFactor
