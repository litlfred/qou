import QOU.Transcendental.Core.PSeriesLocatedCut
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo

/-!
# Multiple zeta values `ζ(s₁, …, s_k)` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For an admissible word `s :: l` (`s ≥ 2`, all letters `≥ 1`) the `n`-th increment of the
truncated sums is `(n+1)^{−s} ζ_n(l) ≤ A·(n+1)^{−3/2}` with `A = C(δ)^{|l|}`,
`δ = 1/(2(|l|+1))` (`zetaTrunc_le_rpow`). So the tail of `ζ_N(s :: l)` is at most `A` times
the tail of the `3/2`-series, whose located cut has the rate `2/√n`
(`compConst_convergesTo`). The multiple zeta value, defined as a supremum, is the sum
of the increments.

Archimedean step: T2 mzv_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.MzvLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.PSeriesLocatedCut MZV Real

/-- **Every admissible multiple zeta value is a located cut of its truncations.** -/
theorem mzv_convergesTo {l : List ℕ} (h : Admissible l) :
    ConvergesTo (zetaTrunc l) (mzv l) := by
  rcases l with _ | ⟨s, l⟩
  · refine convergesTo_of_tendstoEps fun ε hε => ⟨0, fun n _ => ?_⟩
    simp [hε]
  obtain ⟨hpos, hhead⟩ := h
  have hs : 2 ≤ s := hhead s (by simp)
  set k := l.length
  set δ : ℝ := 1 / (2 * ((k : ℝ) + 1)) with hδdef
  have hδ : 0 < δ := by positivity
  have hδk : δ * k ≤ 1 / 2 := by
    rw [hδdef, div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)]; linarith
  have ih := zetaTrunc_le_rpow hδ l (fun t ht => hpos t (by simp [ht]))
  set A := compConst δ ^ k with hA
  have hA0 : 0 ≤ A := by have := compConst_nonneg δ; positivity
  set a : ℕ → ℝ := fun n => (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n with ha
  set p : ℕ → ℝ := fun n => ((n : ℝ) + 1) ^ (-(1 + 1 / 2 : ℝ)) with hp
  have ha0 : ∀ n, 0 ≤ a n := fun n => mul_nonneg (by positivity) (zetaTrunc_nonneg l n)
  have hab : ∀ n, a n ≤ A * p n := by
    intro n
    have hp0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have h1 : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg (α := ℝ)]
    have hx : 1 / ((n : ℝ) + 1) ^ s ≤ ((n : ℝ) + 1) ^ (-(2 : ℝ)) := by
      rw [rpow_neg hp0.le, ← one_div]
      apply one_div_le_one_div_of_le (by positivity)
      rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]
      exact pow_le_pow_right₀ h1 hs
    have hy : (n : ℝ) ^ (δ * k) ≤ ((n : ℝ) + 1) ^ (1 / 2 : ℝ) :=
      (rpow_le_rpow (by positivity) (by linarith) (by positivity)).trans
        (rpow_le_rpow_of_exponent_le h1 hδk)
    calc a n ≤ ((n : ℝ) + 1) ^ (-(2 : ℝ)) * (A * ((n : ℝ) + 1) ^ (1 / 2 : ℝ)) :=
          mul_le_mul hx ((ih n).trans (mul_le_mul_of_nonneg_left hy hA0))
            (zetaTrunc_nonneg l n) (by positivity)
      _ = A * p n := by
          simp only [hp]; rw [mul_left_comm, ← rpow_add hp0]; norm_num
  have hpS : Summable p := summable_succ_rpow_neg (by norm_num)
  have haS : Summable a :=
    Summable.of_nonneg_of_le ha0 hab (hpS.mul_left A)
  have hZ : ∀ N, zetaTrunc (s :: l) N = ∑ n ∈ Finset.range N, a n := fun N => rfl
  have hmzv : mzv (s :: l) = ∑' n, a n := by
    refine tendsto_nhds_unique (tendsto_zetaTrunc ⟨hpos, hhead⟩) ?_
    simpa [hZ] using haS.hasSum.tendsto_sum_nat
  -- the tail of `a` is at most `A` times the tail of `p`
  have htail : ∀ n, |zetaTrunc (s :: l) n - mzv (s :: l)| ≤
      A * |(∑ m ∈ Finset.range n, p m) - compConst (1 / 2)| := by
    intro n
    have hsa := haS.sum_add_tsum_nat_add n
    have hsp := hpS.sum_add_tsum_nat_add n
    have hC : compConst (1 / 2) = ∑' m, p m := rfl
    rw [hZ, hmzv, hC, ← hsa, ← hsp, sub_add_cancel_left, sub_add_cancel_left, abs_neg, abs_neg,
      abs_of_nonneg (tsum_nonneg fun i => ha0 _),
      abs_of_nonneg (tsum_nonneg fun i => by simp only [hp]; positivity), ← tsum_mul_left]
    exact ((summable_nat_add_iff n).mpr haS).tsum_le_tsum (fun i => hab _)
      ((summable_nat_add_iff n).mpr (hpS.mul_left A))
  have hP := tendstoEps_of_convergesTo (compConst_convergesTo (by norm_num : (0 : ℝ) < 1 / 2)).2
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := hP (ε / (A + 1)) (by positivity)
  refine ⟨N, fun n hn => lt_of_le_of_lt (htail n) ?_⟩
  have h1 := hN n hn
  calc A * |(∑ m ∈ Finset.range n, p m) - compConst (1 / 2)| ≤
        (A + 1) * |(∑ m ∈ Finset.range n, p m) - compConst (1 / 2)| := by
        gcongr; linarith
    _ < (A + 1) * (ε / (A + 1)) := by gcongr
    _ = ε := by field_simp

end QOU.Transcendental.MzvLocatedCut
