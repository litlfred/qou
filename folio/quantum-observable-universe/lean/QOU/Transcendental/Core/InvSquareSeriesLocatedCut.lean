import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT

/-!
# Inverse-square series as located cuts, with an explicit rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler step of brief S-CV, drained by
`scripts/coev-routing-audit.py`.

A `tsum` is a limit whose existence is not witnessed. For a series dominated by
`1/(k+1)²` the limit is replaced by its cut, with a rate:

* `abs_partial_sub_tsum_le`: `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`, from
  `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)` telescoping;
* `convergesTo_tsum_of_abs_le_inv_sq`: the sequence cut of the partial sums is
  located and contains the sum (`QOU.Core.CutLimit.ConvergesTo`); the modulus is
  `N > 2/ε` (`convergesTo_of_rate`).

Applied to three transcendental quantities of the corpus:

* the Clausen function `Cl₂ θ` (`QOU.Archimedean.Cl_2`), for every `θ`; Catalan's
  `G = Cl₂(π/2)` and `Cl₂(π/3)` inherit the rate;
* the dilogarithm `Li₂ x` (`QOU.QPochhammer.LiTwo`) on its closed disc `|x| ≤ 1`;
* Catalan's constant `G = ∑ (−1)ⁿ/(2n+1)²` (`QOU.Knot.WhiteheadVC.catalanG`,
  and its copy `QOU.Transcendental.Volumes.catalanConstant`);
* `Cl₂(π/3)` as `QOU.Transcendental.Volumes.clausenPiThird`.

No `[Coev E]`, no `axiom`, no empirical value.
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

/-- `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`: the telescoping majorant. -/
theorem inv_sq_le_telescope (k : ℝ) (hk : 0 ≤ k) :
    1 / (k + 1) ^ 2 ≤ 2 / (k + 1) - 2 / (k + 2) := by
  have h1 : 0 < k + 1 := by linarith
  have h2 : 0 < k + 2 := by linarith
  rw [div_sub_div _ _ h1.ne' h2.ne', div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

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

/-! ### The Clausen function `Cl₂` -/

theorem abs_cl2Term_le (θ : ℝ) (k : ℕ) :
    |Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk]
  gcongr
  exact abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩

/-- **`Cl₂ θ` is a located cut, by the rate `2/(n+1)`, for every `θ`.** -/
theorem Cl_2_convergesTo (θ : ℝ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2)
      (QOU.Archimedean.Cl_2 θ) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_cl2Term_le θ)

/-! ### The dilogarithm `Li₂` on its closed disc -/

theorem abs_liTwoTerm_le {x : ℝ} (hx : |x| ≤ 1) (k : ℕ) :
    |x ^ (k + 1) / ((k : ℝ) + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk, abs_pow]
  gcongr
  exact pow_le_one₀ (abs_nonneg x) hx

/-- **`Li₂ x` is a located cut on `|x| ≤ 1`, by the rate `2/(n+1)`.** -/
theorem LiTwo_convergesTo {x : ℝ} (hx : |x| ≤ 1) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, x ^ (k + 1) / ((k : ℝ) + 1) ^ 2)
      (QOU.QPochhammer.LiTwo x) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_liTwoTerm_le hx)

/-! ### Catalan's constant `G = ∑ (−1)ⁿ/(2n+1)²` -/

theorem abs_catalanTerm_le (k : ℕ) :
    |(-1 : ℝ) ^ k / (2 * k + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < (2 * (k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk, abs_pow, abs_neg, abs_one, one_pow]
  gcongr
  linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]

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

/-! ### The figure-8 volume constants (`FigureEightVolumeCDT`) -/

theorem abs_lChiMinus3Term_le (k : ℕ) :
    |1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2)| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have h1 : 1 / ((3 * (k : ℝ) + 2) ^ 2) ≤ 1 / ((3 * (k : ℝ) + 1) ^ 2) := by
    gcongr; linarith
  have h2 : 1 / ((3 * (k : ℝ) + 1) ^ 2) ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
    gcongr; linarith
  have h3 : 0 ≤ 1 / ((3 * (k : ℝ) + 2) ^ 2) := by positivity
  rw [abs_of_nonneg (by linarith)]
  linarith

/-- **`L(χ₋₃, 2)` (`dirichletLChiMinus3Two`) is a located cut, by the rate `2/(n+1)`.** -/
theorem dirichletLChiMinus3Two_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        (1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2)))
      QOU.Transcendental.Volumes.dirichletLChiMinus3Two :=
  convergesTo_tsum_of_abs_le_inv_sq abs_lChiMinus3Term_le

theorem abs_sixTailTerm_le (b k : ℕ) :
    |1 / ((6 * (k : ℝ) + b) ^ 2)| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  rw [abs_of_nonneg (by positivity)]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · rcases Nat.eq_zero_or_pos b with rfl | hb
    · simp
    · have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast hb
      simp only [Nat.cast_zero, mul_zero, zero_add]
      gcongr
  · have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
    apply one_div_le_one_div_of_le (by positivity)
    exact pow_le_pow_left₀ (by positivity) (by linarith) 2

/-- **Every six-tail sum `∑ 1/(6m+b)²` (`sixTail b`) is a located cut, by the rate
`2/(n+1)`.** -/
theorem sixTail_convergesTo (b : ℕ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, 1 / ((6 * (k : ℝ) + b) ^ 2))
      (QOU.Transcendental.Volumes.sixTail b) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_sixTailTerm_le b)

end QOU.Transcendental.InvSquareSeriesLocatedCut
