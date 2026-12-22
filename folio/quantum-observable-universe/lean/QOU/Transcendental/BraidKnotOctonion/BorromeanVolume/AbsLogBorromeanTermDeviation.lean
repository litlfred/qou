import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.LogBorromeanTerm

/-!
# `BorromeanVolume`, step 6 of 17: `abs_log_borromeanTerm_deviation`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Borromean brick B3c — the uniform deviation (sorry-free).** On the
    surviving range with `N ≥ 4`, the scaled term-log deviates from its
    Clausen-primitive continuum value by at most `12·E(N)`:
    `|(π/N)·log borromeanTerm(N,l) − (8F(lπ/N) − 2F((N−1)π/N) −
    2F((2l+1−N)π/N))| ≤ 12·masterErr N`, `F(x) = −clausen(2x)/2` —
    one E5c-4 deviation per `S`-index (`8+2+2` copies of `E(N)`), the
    `2l+1−N = 0` edge exact (`S(0) = F(0) = 0`). (bean qou-jor3) -/
theorem abs_log_borromeanTerm_deviation {N l : ℕ} (hN : 4 ≤ N)
    (hsurv : N ≤ 2 * l + 1) (hl : l ≤ N - 1) :
    |(π / N) * Real.log (borromeanTerm N l)
        - (8 * (-clausen (2 * ((l : ℝ) * (π / N))) / 2)
           - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
           - 2 * (-clausen (2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))) / 2))|
      ≤ 12 * masterErr N := by
  have hN1 : 1 ≤ N := by omega
  have hlN : l < N := by omega
  have hl1 : 1 ≤ l := by omega
  have hlog := log_borromeanTerm hN1 hsurv hlN hl
  have hd1 := abs_deviation_le_masterErr (N := N) (k := l) hN hl1 hl
  have hd2 := abs_deviation_le_masterErr (N := N) (k := N - 1) hN
    (by omega) (by omega)
  rw [abs_le] at hd1 hd2
  rw [hlog]
  rcases Nat.eq_zero_or_pos (2 * l + 1 - N) with hm0 | hm1
  · -- edge 2l+1 = N: the third sum and its Clausen value are both zero
    rw [hm0]
    simp only [Finset.Icc_eq_empty_of_lt (by omega : (0:ℕ) < 1),
      Finset.sum_empty, Nat.cast_zero, zero_mul, mul_zero, clausen_zero]
    rw [abs_le]
    have hEnn := masterErr_nonneg N
    constructor <;> nlinarith [hd1.1, hd1.2, hd2.1, hd2.2]
  · have hd3 := abs_deviation_le_masterErr (N := N) (k := 2 * l + 1 - N) hN
      hm1 (by omega)
    rw [abs_le] at hd3
    rw [abs_le]
    constructor <;> nlinarith [hd1.1, hd1.2, hd2.1, hd2.2, hd3.1, hd3.2]

/-- The Borromean continuum functional
    `G(a) = −4·clausen(2a) + clausen(4a − 2π)` — the limit of the scaled
    term-log `8F(a) − 2F(2a−π)` (the B3c target with the vanishing
    `F((N−1)π/N)` and the one-cell `F`-shift dropped). -/
noncomputable def borromeanFunctional (a : ℝ) : ℝ :=
  -4 * clausen (2 * a) + clausen (4 * a - 2 * π)

end QOU.Knot.FigureEightVolume
