import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-
  Vol(4₁) AS A CUT, ONE LEVEL AT A TIME — the explicit per-level error band of
  the two-tetrahedron (Kashaev) state sum.

  `FigureEightVolumeSqueeze.tendsto_log_kashaev_vol` proves

      (2π/N) · log ⟨4₁⟩_N  →  Vol(4₁) = 2·Cl₂(π/3),

  but its two envelopes live inside the proof of a limit.  This file pulls
  them out as statements about a single level `N`, with every constant
  written down, so each level of the tower gives a left option and a right
  option for `Vol(4₁)`:

      L_N  ≤  Vol(4₁)  ≤  R_N,

      L_N = (2π/N)·log ⟨4₁⟩_N − (2π/N)·log N − 4·E(N),
      R_N = (2π/N)·log ⟨4₁⟩_N + 4·E(N) + (10π/3N)·log 2,

  with `E(N) = masterErr N` the k-uniform Riemann-sum error (explicit, of
  size `O(log N / N)`).  Read as a cut `{L_N | R_N}`, this is the per-level
  error bookkeeping asked for in bean `qou-myts` (errors as cuts, not ε–δ).

  WHERE THE TETRAHEDRA ARE.  `4₁` is two regular ideal tetrahedra.  The
  Kashaev term is a square, `g_k = (∏_{j ≤ k} 2 sin(jπ/N))²`, and each factor of
  the square is one tetrahedron's state sum; `log_kashaevProd` is the
  statement `log g_k = 2·s_k`.  The ratio `g_{k+1}/g_k = (2 sin θ)²` crosses `1`
  exactly at `θ = π/6, 5π/6`, i.e. where the dihedral angle `π/3` of the
  regular ideal tetrahedron sits, and the peak `k* = ⌊5N/6⌋` carries
  `Vol(4₁) = 2·(3Λ(π/3))`, one `3Λ(π/3)` per tetrahedron.

  THE NEW STEP is the lower side.  The squeeze's lower envelope is
  `−2·clausen(x_N)` at the moving grid point `x_N = 2⌊5N/6⌋π/N`, not
  `Vol(4₁)` itself.  The mean value theorem for `clausen`, with
  `Cl₂′(t) = −log(2 sin(t/2))` and `2 sin ≤ 2`, pays for the offset
  `5π/3 − x_N ≤ 5π/(3N)` with `(10π/3N)·log 2`.

  WHAT THIS IS NOT.  The band is `O(log N / N)`.  The true error of
  `(2π/N)·log⟨4₁⟩_N` is dominated by the `(3/2)·log N` term of Andersen–Hansen
  (`⟨4₁⟩_N ~ 3^{−1/4} N^{3/2} e^{N·Vol/2π}`), so the band is the right order for
  this crude normalisation; the sharp `O(1/N)` band after removing that term
  needs `KashaevFullSum` + `KashaevCSigma` and is not packaged here.

  Archimedean (ℝ): `π`, `log`, `sin`, `clausen`.  Lives under
  `QOU/Transcendental/` per the transcendental-boundary rule.

  -- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555
  -- Ref: [kashaev1997] https://doi.org/10.1007/BF01239527

Archimedean step: T2 two_pi_log_kashaev_le_level

The other archimedean statements of this file are one per module in the `KashaevLevelCut/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.AbsTwoPiLogKashaevSubVolLe` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Right side of the level cut (upper envelope).**  For every `N ≥ 6`,
    `(2π/N)·log ⟨4₁⟩_N ≤ Vol(4₁) + (2π/N)·log N + 4·E(N)`. -/
theorem two_pi_log_kashaev_le_level {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (kashaev N)
      ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
          + 4 * masterErr N := by
  have hN1 : 1 ≤ N := by omega
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
  have hE1 := log_kashaev_le_log_add N hN1
  obtain ⟨k₀, hk₀mem, hEq⟩ := Finset.exists_mem_eq_sup'
    (Finset.nonempty_range_iff.mpr (show N ≠ 0 by omega)) (kashaevProd N)
  rw [hEq] at hE1
  have hk₀N : k₀ < N := Finset.mem_range.mp hk₀mem
  have hmulE1 := mul_le_mul_of_nonneg_left hE1 h2πN
  have hEnn := masterErr_nonneg N
  have hclpos := QOU.Knot.Cl_2_pi_div_three_pos
  rcases Nat.eq_zero_or_pos k₀ with hk₀0 | hk₀1
  · rw [hk₀0, kashaevProd_zero, Real.log_one] at hmulE1
    calc (2 * π / (N:ℝ)) * Real.log (kashaev N)
        ≤ (2 * π / N) * (Real.log N + 0) := hmulE1
      _ = (2 * π / N) * Real.log N := by ring
      _ ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
            + 4 * masterErr N := by linarith
  · have hk₀N1 : k₀ ≤ N - 1 := by omega
    have hdev := abs_deviation_le_masterErr (N := N) (k := k₀) hN4 hk₀1 hk₀N1
    rw [abs_le] at hdev
    have hlogP := log_kashaevProd (N := N) (k := k₀) hk₀N
    rw [hlogP] at hmulE1
    have hF := F_le_half_vol (N := N) (k := k₀) hk₀1 hk₀N1
    calc (2 * π / (N:ℝ)) * Real.log (kashaev N)
        ≤ (2 * π / N) * (Real.log N + 2 * (∑ j ∈ Finset.Icc 1 k₀,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := hmulE1
      _ = (2 * π / N) * Real.log N + 4 * ((π / N) * (∑ j ∈ Finset.Icc 1 k₀,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by ring
      _ ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
            + 4 * masterErr N := by linarith [hdev.2, hF]

end QOU.Knot.FigureEightVolume
