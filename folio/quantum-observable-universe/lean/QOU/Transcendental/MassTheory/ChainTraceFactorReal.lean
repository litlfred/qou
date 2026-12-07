import QOU.MassTheory.ChainTraceFactor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import QOU.Core.ChainTraceFactorRealAlgebra

/-!
# Real-logarithm specialisation of `QOU.MassTheory.ChainTraceFactor`

Specialises the pure ordered-field chain-trace factor algebra of
`QOU.MassTheory.ChainTraceFactor` to `K = ℝ` and `logSym = Real.log` behind the
`QOU/Transcendental/` analytic boundary (`qou-dk7p`), providing `neg_log_prod`,
`L_pp`, `L_nn`, `L_pn` and `L_strict_mono` for transcendental downstream consumers
(`FreeEnergyReadingIsSigned`, `IntraOrderingInvariance`).

The identities `L_nn = log q + log (q² + 1)` and `L_pp + L_nn = 2 log (q + q⁻¹)` are stated on
cuts in `QOU/Core/ChainTraceFactorLogCuts.lean` (`bondNN_logCut`, `bondPPNN_logCut`); their
`ℝ` forms were retired to fsh-guts by the per-theorem strangler (shard S2, 2026-12-05).
-/

set_option autoImplicit false

namespace QOU.Mass.ChainTraceFactor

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

/-- Real-logarithm specialisation of `QOU.MassTheory.ChainTraceFactor.L_strict_mono`. -/
theorem L_strict_mono {q : ℝ} (hq : 0 < q) (hh : 0 < heckeH q) (hd0 : 0 < deltaPN q)
    (hd2 : deltaPN q < 2) : L_pp q < L_pn q ∧ L_pn q < L_nn q :=
  QOU.MassTheory.ChainTraceFactor.L_strict_mono (fun hx hxy => Real.log_lt_log hx hxy)
    hq hh hd0 hd2

end QOU.Mass.ChainTraceFactor
