import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements
import QOU.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

/-!
# Inverse-square series as located cuts, with an explicit rate: the archimedean step

The algebraic part of this module lives in `QOU.Core.InvSquareSeriesLocatedCut` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `hasSum_telescope_from` (kept with it, because their statements or proofs are analytic or use it: `convergesTo_of_rate`, `summable_of_abs_le_inv_sq`, `abs_partial_sub_tsum_le`, `convergesTo_tsum_of_abs_le_inv_sq`, `abs_cl2Term_le`, `Cl_2_convergesTo`, `LiTwo_convergesTo`, `catalanG_convergesTo`, `catalanDirichletSeries_convergesTo`, `catalanConstant_convergesTo`, `clausenPiThird_convergesTo`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 hasSum_telescope_from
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

theorem summable_of_abs_le_inv_sq : Summable f := by
  refine Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun k => ?_) (hasSum_telescope_from 0).summable)
  rw [Real.norm_eq_abs, Nat.add_zero]
  exact (hf k).trans (inv_sq_le_telescope _ (by positivity))

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`. -/
theorem abs_partial_sub_tsum_le (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ 2 / ((n : ℝ) + 1) := by
  have hsplit := (summable_of_abs_le_inv_sq hf).sum_add_tsum_nat_add n
  have hb : ∀ i : ℕ, ‖f (i + n)‖
      ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    rw [Real.norm_eq_abs]
    exact (hf (i + n)).trans (inv_sq_le_telescope _ (by positivity))
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb (hasSum_telescope_from n).summable
  rw [← hsplit, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)) :=
        Summable.tsum_le_tsum hb hnorm (hasSum_telescope_from n).summable
    _ = 2 / ((n : ℝ) + 1) := (hasSum_telescope_from n).tsum_eq

/-- **An inverse-square series is a located cut.** The sequence cut of the
partial sums is located and contains the sum; modulus `N > 2/ε`. -/
theorem convergesTo_tsum_of_abs_le_inv_sq :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_rate (abs_partial_sub_tsum_le hf)

end General

theorem abs_cl2Term_le (θ : ℝ) (k : ℕ) :
    |Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk]
  gcongr
  exact abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩

/-- **`Cl₂ θ` is a located cut, by the rate `2/(n+1)`, for every `θ`.** -/
theorem Cl_2_convergesTo (θ : ℝ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2)
      (ClausenFunctionMathlibFiller.Cl_2 θ) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_cl2Term_le θ)

/-- **`Li₂ x` is a located cut on `|x| ≤ 1`, by the rate `2/(n+1)`.** -/
theorem LiTwo_convergesTo {x : ℝ} (hx : |x| ≤ 1) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, x ^ (k + 1) / ((k : ℝ) + 1) ^ 2)
      (QPochhammer.LiTwo x) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_liTwoTerm_le hx)

/-- **Catalan's `G` is a located cut, by the rate `2/(n+1)`.** -/
theorem catalanG_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (2 * k + 1) ^ 2)
      QOU.Knot.WhiteheadVC.catalanG :=
  convergesTo_tsum_of_abs_le_inv_sq abs_catalanTerm_le

/-- **The Wedderburn–Catalan bridge's copy of `G` is the same located cut.**
`catalanDirichletSeries` (`QOU/Transcendental/Confinement/WedderburnCatalanBridge`)
is the same alternating inverse-square series, so the same rate `2/(n+1)`
routes it (coev-routing, route (a)). -/
theorem catalanDirichletSeries_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (2 * (k : ℝ) + 1) ^ 2)
      QOU.Interactions.WedderburnCatalanBridge.catalanDirichletSeries :=
  convergesTo_tsum_of_abs_le_inv_sq abs_catalanTerm_le

/-- The same rate for the copy `catalanConstant` in the volume-irrationality
statements. -/
theorem catalanConstant_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (2 * (k : ℝ) + 1) ^ 2)
      QOU.Transcendental.Volumes.catalanConstant :=
  convergesTo_tsum_of_abs_le_inv_sq abs_catalanTerm_le

/-- **`Cl₂(π/3)` (`clausenPiThird`) is a located cut, by the rate `2/(n+1)`.** -/
theorem clausenPiThird_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        Real.sin (((k : ℝ) + 1) * Real.pi / 3) / ((k : ℝ) + 1) ^ 2)
      QOU.Transcendental.Volumes.clausenPiThird := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  rw [mul_div_assoc]
  exact abs_cl2Term_le (Real.pi / 3) k

end QOU.Transcendental.InvSquareSeriesLocatedCut
