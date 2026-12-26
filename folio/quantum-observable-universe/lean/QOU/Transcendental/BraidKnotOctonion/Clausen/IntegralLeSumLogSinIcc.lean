import QOU.Transcendental.BraidKnotOctonion.Clausen.SumLogSinLeIntegralIcc
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 35 of 50: `integral_le_sum_log_sin_Icc`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_le_sum_log_sin_Icc
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4e-i, lower (sorry-free).** The Kashaev-indexed rising-half
    lower bound: `∫_{π/N}^{kπ/N} + (π/N)·log(2sin(π/N)) ≤ (π/N)·Σ_{j∈Icc 1 k}` —
    E4c-lower plus the split-off first grid term (whose scaled value vanishes
    by E4d-2). (bean qou-x5mg) -/
theorem integral_le_sum_log_sin_Icc {N k : ℕ} (hN : 1 ≤ N) (hk : 1 ≤ k)
    (hhalf : (k : ℝ) * (π / N) ≤ π / 2) :
    (∫ u in ((π : ℝ) / N)..((k : ℝ) * (π / N)), Real.log (2 * Real.sin u))
        + (π / N) * Real.log (2 * Real.sin (π / N))
      ≤ (π / N) * ∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
  have h := integral_le_sum_log_sin hN hk hhalf
  have hsplit : (∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      = Real.log (2 * Real.sin (π / N))
        + ∑ i ∈ Finset.Ico 1 k, Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N))) := by
    have h1 : Finset.Icc 1 k = insert 1 (Finset.Icc 2 k) := by
      ext x
      simp only [Finset.mem_Icc, Finset.mem_insert]
      omega
    rw [h1, Finset.sum_insert (by simp [Finset.mem_Icc])]
    congr 1
    · norm_num
    · rw [← Nat.Ico_succ_right,
        show Finset.Ico 2 (k + 1)
          = Finset.map ⟨fun i => i + 1, fun a b h => by simpa using h⟩ (Finset.Ico 1 k) from ?_,
        Finset.sum_map]
      · refine Finset.sum_congr rfl (fun i _ => ?_)
        simp only [Function.Embedding.coeFn_mk]
        push_cast
        ring_nf
      · ext x
        simp only [Finset.mem_Ico, Finset.mem_map, Function.Embedding.coeFn_mk]
        constructor
        · intro hx
          exact ⟨x - 1, by omega, by omega⟩
        · rintro ⟨y, hy, rfl⟩
          omega
  rw [hsplit, mul_add]
  linarith


end QOU.Knot
