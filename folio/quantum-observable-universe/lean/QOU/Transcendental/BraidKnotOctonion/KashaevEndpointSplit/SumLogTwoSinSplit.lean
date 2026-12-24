import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit.LogSincNeg
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid

/-!
# `KashaevEndpointSplit`, step 3 of 3: `sum_log_two_sin_split`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_log_two_sin_split
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The endpoint split.**

    ∑_{j=1}^{k} log(2 sin(jπ/N)) = k·log(2π/N) + log(k!) + ∑_{j=1}^{k} logSinc(jπ/N)

exact, for every `N ≠ 0` and every `k < N`.  Each term is
`log(2 sin x) = log(2π/N) + log j + logSinc x` at `x = jπ/N`; summing the
`log j` gives `log(k!)`.

This is the step that removes the `j = 0` singularity from (A): the left side is
singular termwise as `j/N → 0`, the right side is a closed form plus a factorial
plus a sum of a function continuous at `0`. -/
theorem sum_log_two_sin_split {N k : ℕ} (hN : N ≠ 0) (hk : k < N) :
    ∑ j ∈ Finset.Ico 1 (k + 1), Real.log (2 * Real.sin ((j : ℝ) * π / N))
      = (k : ℝ) * Real.log (2 * π / N) + Real.log (Nat.factorial k)
        + ∑ j ∈ Finset.Ico 1 (k + 1), logSinc ((j : ℝ) * π / N) := by
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hpi : (0 : ℝ) < π := Real.pi_pos
  -- `∑_{j=1}^{m} log j = log (m!)`
  have hfact : ∀ m : ℕ, ∑ j ∈ Finset.Ico 1 (m + 1), Real.log (j : ℝ)
      = Real.log (Nat.factorial m) := by
    intro m
    induction m with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_Ico_succ_top (by omega : 1 ≤ n + 1), ih, Nat.factorial_succ]
      have hne : ((Nat.factorial n : ℕ) : ℝ) ≠ 0 := by
        exact_mod_cast Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
      push_cast
      rw [Real.log_mul (by positivity) hne]
      ring
  -- the termwise identity
  have hterm : ∀ j ∈ Finset.Ico 1 (k + 1),
      Real.log (2 * Real.sin ((j : ℝ) * π / N))
        = Real.log (2 * π / N) + Real.log (j : ℝ) + logSinc ((j : ℝ) * π / N) := by
    intro j hj
    rw [Finset.mem_Ico] at hj
    have hjR : (0 : ℝ) < (j : ℝ) := by exact_mod_cast hj.1
    have hx : (0 : ℝ) < (j : ℝ) * π / N := by positivity
    have hjlt : (j : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : j < N)
    have hxlt : (j : ℝ) * π / N < π := by
      rw [div_lt_iff₀ hNR]; nlinarith
    have hsin : 0 < Real.sin ((j : ℝ) * π / N) :=
      Real.sin_pos_of_pos_of_lt_pi hx hxlt
    have h1 : Real.log ((j : ℝ) * π / N) = Real.log (j : ℝ) + Real.log (π / N) := by
      rw [show (j : ℝ) * π / N = (j : ℝ) * (π / N) by ring]
      exact Real.log_mul (ne_of_gt hjR) (by positivity)
    have h2 : Real.log (2 * π / N) = Real.log 2 + Real.log (π / N) := by
      rw [show (2 : ℝ) * π / N = 2 * (π / N) by ring]
      exact Real.log_mul (by norm_num) (by positivity)
    simp only [logSinc]
    rw [Real.log_mul (by norm_num) (ne_of_gt hsin), h1, h2]
    ring
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_const, hfact k, Nat.card_Ico]
  simp only [Nat.add_sub_cancel, nsmul_eq_mul]


end QOU.Knot.FigureEightVolume
