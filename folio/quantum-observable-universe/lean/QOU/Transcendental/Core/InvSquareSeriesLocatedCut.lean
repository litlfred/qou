import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanAndAlphaBindErrorBounds
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements
import QOU.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

/-!
# Inverse-square series as located cuts, with an explicit rate: the archimedean step

The algebraic part of this module lives in `QOU.Core.InvSquareSeriesLocatedCut` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `hasSum_telescope_from` (kept with it, because their statements or proofs are analytic or use it: `convergesTo_of_rate`, `summable_of_abs_le_inv_sq`, `abs_partial_sub_tsum_le`, `convergesTo_tsum_of_abs_le_inv_sq`, `abs_cl2Term_le`, `Cl_2_convergesTo`, `LiTwo_convergesTo`, `catalanG_convergesTo`, `catalanDirichletSeries_convergesTo`, `catalanConstant_convergesTo`, `clausenPiThird_convergesTo`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 hasSum_telescope_from

Archimedean step: T3 `hasSum_telescope_from`. The remaining 10 statement(s) of this file are one per module in the `InvSquareSeriesLocatedCut/` chain; import `QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo` for all of them.
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

section Rate

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **An explicit rate gives the located cut** (route (a) of the owner ruling
2026-11-30). Over an Archimedean ordered field, a sequence within `C/(n+1)` of
`L` at every stage converges to `L` as a located cut; the modulus is
`N > C/ε`. -/
theorem convergesTo_of_rate [Archimedean K] {a : ℕ → K} {L C : K}
    (h : ∀ n : ℕ, |a n - L| ≤ C / ((n : K) + 1)) : ConvergesTo a L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_gt (C / ε)
  refine ⟨N, fun n hn => lt_of_le_of_lt (h n) ?_⟩
  have hn1 : (0 : K) < (n : K) + 1 := by positivity
  have hNn : (N : K) ≤ n := by exact_mod_cast hn
  rw [div_lt_iff₀ hn1]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

end Rate

/-- The telescoping majorant sums to `2/(n+1)` from index `n` on. -/
theorem hasSum_telescope_from (n : ℕ) :
    HasSum (fun i : ℕ => 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ))
      (2 / ((n : ℝ) + 1)) := by
  have hpos : ∀ i : ℕ, 0 ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    have : 2 / ((i + n : ℕ) + 2 : ℝ) ≤ 2 / ((i + n : ℕ) + 1 : ℝ) := by
      gcongr
      linarith
    linarith
  refine (hasSum_iff_tendsto_nat_of_nonneg hpos _).mpr ?_
  have htel : ∀ m : ℕ, (∑ i ∈ Finset.range m,
      (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)))
        = 2 / ((n : ℝ) + 1) - 2 / ((m + n : ℕ) + 1 : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      push_cast
      ring
  simp_rw [htel]
  have h0 : Filter.Tendsto (fun m : ℕ => 2 / ((m + n : ℕ) + 1 : ℝ)) Filter.atTop (nhds 0) := by
    have : Filter.Tendsto (fun m : ℕ => ((m + n : ℕ) : ℝ) + 1) Filter.atTop Filter.atTop := by
      refine Filter.tendsto_atTop_add_const_right _ _ ?_
      exact tendsto_natCast_atTop_atTop.comp (Filter.tendsto_add_atTop_nat n)
    exact this.const_div_atTop 2
  simpa using (tendsto_const_nhds (x := 2 / ((n : ℝ) + 1))).sub h0

section General

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)
include hf

end General

end QOU.Transcendental.InvSquareSeriesLocatedCut
