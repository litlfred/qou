import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller

/-!
# The Clausen function `Cl₂` as a located cut, with an explicit rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler step of brief S-CV, drained by
`scripts/coev-routing-audit.py`.

`Cl₂ θ = ∑_{k ≥ 0} sin((k+1)θ)/(k+1)²` is defined in
`QOU.Archimedean.Cl_2` as a `tsum`, i.e. a limit whose existence is not
witnessed. Here the limit is replaced by its cut:

* `cl2Partial θ n` is the finite partial sum, a polynomial in `sin`;
* `abs_Cl_2_sub_cl2Partial_le`: `|Cl₂ θ − cl2Partial θ n| ≤ 2/(n+1)` for every
  `θ` and `n`, uniformly in `θ` (each term is at most `1/(k+1)²` and
  `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)` telescopes);
* `Cl_2_convergesTo`: the sequence cut of the partial sums is located and
  contains `Cl₂ θ` (`QOU.Core.CutLimit.ConvergesTo`). The modulus is
  `N > 2/ε`, read off the rate (`convergesTo_of_rate`).

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ClausenLocatedCut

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

/-- The `k`-th term of the Clausen series at `θ`. -/
noncomputable def cl2Term (θ : ℝ) (k : ℕ) : ℝ :=
  Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2

/-- The `n`-term partial sum of the Clausen series. -/
noncomputable def cl2Partial (θ : ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Finset.range n, cl2Term θ k

theorem Cl_2_eq_tsum (θ : ℝ) : QOU.Archimedean.Cl_2 θ = ∑' k, cl2Term θ k := rfl

theorem abs_cl2Term_le (θ : ℝ) (k : ℕ) : |cl2Term θ k| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  unfold cl2Term
  rw [abs_div, abs_of_pos hk]
  gcongr
  exact abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩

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

theorem summable_cl2Term (θ : ℝ) : Summable (cl2Term θ) := by
  refine Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun k => ?_) (hasSum_telescope_from 0).summable)
  rw [Real.norm_eq_abs, Nat.add_zero]
  exact (abs_cl2Term_le θ k).trans (inv_sq_le_telescope _ (by positivity))

/-- **The rate.** `|Cl₂ θ − cl2Partial θ n| ≤ 2/(n+1)`, uniformly in `θ`. -/
theorem abs_Cl_2_sub_cl2Partial_le (θ : ℝ) (n : ℕ) :
    |cl2Partial θ n - QOU.Archimedean.Cl_2 θ| ≤ 2 / ((n : ℝ) + 1) := by
  have hsplit := (summable_cl2Term θ).sum_add_tsum_nat_add n
  have hb : ∀ i : ℕ, ‖cl2Term θ (i + n)‖
      ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    rw [Real.norm_eq_abs]
    exact (abs_cl2Term_le θ (i + n)).trans (inv_sq_le_telescope _ (by positivity))
  have hnorm : Summable (fun i : ℕ => ‖cl2Term θ (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb (hasSum_telescope_from n).summable
  rw [Cl_2_eq_tsum, ← hsplit, cl2Partial, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, cl2Term θ (i + n)|
      = ‖∑' i : ℕ, cl2Term θ (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖cl2Term θ (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)) :=
        Summable.tsum_le_tsum hb hnorm (hasSum_telescope_from n).summable
    _ = 2 / ((n : ℝ) + 1) := (hasSum_telescope_from n).tsum_eq

/-- **`Cl₂ θ` is a located cut, by an explicit rate.** The sequence cut of the
partial sums is located and contains `Cl₂ θ`; the modulus is `N > 2/ε`. No
`[Coev E]`. -/
theorem Cl_2_convergesTo (θ : ℝ) :
    ConvergesTo (cl2Partial θ) (QOU.Archimedean.Cl_2 θ) :=
  convergesTo_of_rate (abs_Cl_2_sub_cl2Partial_le θ)

/-- The cut of `Cl₂ θ` is located (`coev = 0` for this observable, as a
theorem). -/
theorem Cl_2_seqCut_located (θ : ℝ) : (seqCut (cl2Partial θ)).Located :=
  (Cl_2_convergesTo θ).1

end QOU.Transcendental.ClausenLocatedCut
