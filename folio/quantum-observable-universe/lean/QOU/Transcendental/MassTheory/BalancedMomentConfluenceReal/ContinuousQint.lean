import QOU.MassTheory.BalancedMomentConfluence
import QOU.Transcendental.MassTheory.BalancedKernelConfluence
import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `BalancedMomentConfluenceReal`, step 1 of 6: `continuous_qint`

Split from `QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedMomentConfluenceReal.lean`.

Archimedean step: T1 continuous_qint
-/

set_option autoImplicit false
namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- The real balanced normalizer in the substrate variable `q`:
`N^bal_q(n) = balancedNormalizer (√q) n`. For `q > 0` this is
`q^{−(n−1)(n−2)/4}·[n−1]_q!`, the quarter-powers of `q` being integer powers
of `√q`. -/
noncomputable def balancedNormalizerR (q : ℝ) (n : ℕ) : ℝ :=
  balancedNormalizer (Real.sqrt q) n

/-- Continuity of `v ↦ [k]_v` on `ℝ`. -/
theorem continuous_qint (k : ℕ) : Continuous fun v : ℝ => qint v k := by
  simp only [qint]
  exact continuous_finset_sum _ fun i _ => continuous_pow i

end QOU.Archimedean.BalancedMomentConfluence
