import QOU.Transcendental.BraidKnotOctonion.Clausen.AbsDeviationSucc
import Mathlib.Analysis.SpecialFunctions.Integrability.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.Log
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 46 of 50: `abs_deviation_le`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_deviation_le
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E5c-4 — the `π/2`-stitch: all-`k` uniform deviation
    (sorry-free).** For `N ≥ 4` and every `1 ≤ k ≤ N − 1`, the scaled Kashaev
    log-sum deviates from the Clausen primitive `F(kπ/N) = −clausen(2kπ/N)/2`
    by at most the k-INDEPENDENT master error
    `E(N) = |F(π/N)| + (π/N)|f(π/N)| + 7c`, `c = (π/N)(|f(π/N)| + log 2)`:
    the rising range `k + 1 ≤ ⌊N/2⌋` by E5c-1 (cost `E₁ = |F| + h|f| + c`),
    the two mid indices `k = ⌊N/2⌋, ⌊N/2⌋+1` straddling `π/2` by one E5c-4a
    step each (`+2c` per step), and the falling range `k ≥ ⌊N/2⌋+2` by gluing
    the prefix at `⌊N/2⌋+1` to E5c-3 (`+2c`). Every summand of `E(N)` tends
    to `0` as `N → ∞` — the E5c-5 brick. (bean qou-xqae) -/
theorem abs_deviation_le {N k : ℕ} (hN : 4 ≤ N) (hk : 1 ≤ k) (hkN : k ≤ N - 1) :
    |(π / N) * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)|
      ≤ |(-clausen (2 * (π / N)) / 2)|
        + (π / N) * |Real.log (2 * Real.sin (π / N))|
        + 7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 1 ≤ N)
  have hh : (0 : ℝ) < π / N := by positivity
  have hfield : (N : ℝ) * (π / N) = π := by field_simp
  have hc0 : 0 ≤ (π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2) :=
    mul_nonneg (le_of_lt hh)
      (add_nonneg (abs_nonneg _) (Real.log_nonneg (by norm_num)))
  -- the ℕ midpoint m₀ = ⌊N/2⌋: last index with m₀·π/N ≤ π/2
  set m₀ := N / 2 with hm₀def
  have hm₀2 : 2 ≤ m₀ := by omega
  have h2m₀N : 2 * m₀ ≤ N := by omega
  have hhalf_of : ∀ j : ℕ, 2 * j ≤ N → (j : ℝ) * (π / N) ≤ π / 2 := by
    intro j hj
    have hj' : ((2 * j : ℕ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hj
    push_cast at hj'
    nlinarith [mul_le_mul_of_nonneg_right hj' (le_of_lt hh), hfield]
  -- deviation at m₀: one E5c-4a step from the rising bound at m₀ − 1
  have hdev_m₀ : |(π / N) * (∑ j ∈ Finset.Icc 1 m₀,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      - (-clausen (2 * ((m₀ : ℝ) * (π / N))) / 2)|
      ≤ |(-clausen (2 * (π / N)) / 2)|
        + (π / N) * |Real.log (2 * Real.sin (π / N))|
        + 3 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)) := by
    have hcast : ((m₀ - 1 : ℕ) : ℝ) + 1 = (m₀ : ℝ) := by
      rw [Nat.cast_sub (by omega : 1 ≤ m₀), Nat.cast_one]
      ring
    have hhalf : (((m₀ - 1 : ℕ) : ℝ) + 1) * (π / N) ≤ π / 2 := by
      rw [hcast]
      exact hhalf_of m₀ h2m₀N
    have hrise := abs_rising_deviation_le (N := N) (k := m₀ - 1)
      (by omega : 1 ≤ N) (by omega : 1 ≤ m₀ - 1) hhalf
    have hstep := abs_deviation_succ (N := N) (k := m₀ - 1)
      (by omega : 1 ≤ m₀ - 1) (by omega : (m₀ - 1) + 1 ≤ N - 1) hrise
    have hidx : m₀ - 1 + 1 = m₀ := by omega
    rw [hidx, hcast] at hstep
    linarith [hstep]
  -- deviation at m₀ + 1: a second E5c-4a step
  have hdev_m₀1 : |(π / N) * (∑ j ∈ Finset.Icc 1 (m₀ + 1),
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      - (-clausen (2 * (((m₀ : ℝ) + 1) * (π / N))) / 2)|
      ≤ |(-clausen (2 * (π / N)) / 2)|
        + (π / N) * |Real.log (2 * Real.sin (π / N))|
        + 5 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)) := by
    have hstep := abs_deviation_succ (N := N) (k := m₀)
      (by omega : 1 ≤ m₀) (by omega : m₀ + 1 ≤ N - 1) hdev_m₀
    linarith [hstep]
  rcases le_or_gt (k + 1) m₀ with hA | hA
  · -- rising range: E5c-1 directly
    have hhalf : ((k : ℝ) + 1) * (π / N) ≤ π / 2 := by
      have h := hhalf_of (k + 1) (by omega)
      push_cast at h
      linarith [h]
    have hb := abs_rising_deviation_le (by omega : 1 ≤ N) hk hhalf
    linarith [hb, hc0]
  · have hm₀k : m₀ ≤ k := by omega
    rcases eq_or_lt_of_le hm₀k with heq | hgt
    · -- k = m₀
      rw [← heq]
      linarith [hdev_m₀, hc0]
    · have hm₀1k : m₀ + 1 ≤ k := by omega
      rcases eq_or_lt_of_le hm₀1k with heq1 | hgt2
      · -- k = m₀ + 1
        rw [← heq1]
        push_cast
        linarith [hdev_m₀1, hc0]
      · -- k ≥ m₀ + 2: glue the prefix at m₀ + 1 to the falling tail (E5c-3)
        have hlo : π / 2 ≤ ((m₀ + 1 : ℕ) : ℝ) * (π / N) := by
          have hNle : (N : ℝ) ≤ 2 * ((m₀ + 1 : ℕ) : ℝ) := by
            exact_mod_cast (by omega : N ≤ 2 * (m₀ + 1))
          nlinarith [mul_le_mul_of_nonneg_right hNle (le_of_lt hh), hfield]
        have hfall := abs_falling_deviation_le (N := N) (m := m₀ + 1) (k := k)
          (by omega : 1 ≤ N) (by omega : m₀ + 1 ≤ k) hlo hkN
        have hcast : ((m₀ + 1 : ℕ) : ℝ) = (m₀ : ℝ) + 1 := by push_cast; ring
        rw [hcast] at hfall
        have hsplit : (∑ j ∈ Finset.Icc 1 k,
              Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
            = (∑ j ∈ Finset.Icc 1 (m₀ + 1),
                Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
              + ∑ j ∈ Finset.Icc (m₀ + 1 + 1) k,
                  Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
          rw [← Finset.Ico_add_one_right_eq_Icc 1 k, ← Finset.Ico_add_one_right_eq_Icc 1 (m₀ + 1),
            ← Finset.Ico_add_one_right_eq_Icc (m₀ + 1 + 1) k]
          exact (Finset.sum_Ico_consecutive _
            (by omega : 1 ≤ m₀ + 1 + 1) (by omega : m₀ + 1 + 1 ≤ k + 1)).symm
        rw [hsplit, mul_add]
        set S₁ := ∑ j ∈ Finset.Icc 1 (m₀ + 1),
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))) with hS₁
        set S₂ := ∑ j ∈ Finset.Icc (m₀ + 1 + 1) k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))) with hS₂
        set F₁ := -clausen (2 * (((m₀ : ℝ) + 1) * (π / N))) / 2 with hF₁
        set Fk := -clausen (2 * ((k : ℝ) * (π / N))) / 2 with hFk
        calc |(π / N) * S₁ + (π / N) * S₂ - Fk|
            = |((π / N) * S₁ - F₁) + ((π / N) * S₂ - (Fk - F₁))| := by
              congr 1
              ring
          _ ≤ |(π / N) * S₁ - F₁| + |(π / N) * S₂ - (Fk - F₁)| := abs_add_le _ _
          _ ≤ _ := add_le_add hdev_m₀1 hfall
          _ ≤ _ := by linarith [hc0]


end QOU.Knot
