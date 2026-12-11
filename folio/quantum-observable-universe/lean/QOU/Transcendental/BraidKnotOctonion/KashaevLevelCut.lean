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
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.Vol41MemLevelCut

/-!
# KashaevLevelCut

Archimedean step: T2 abs_two_pi_log_kashaev_sub_vol_le

The earlier statements of this file are a chain of modules under
`KashaevLevelCut/`, one archimedean statement each (`qou-lean-rules` §7e).
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **Per-level error, absolute form.**
    `|(2π/N)·log ⟨4₁⟩_N − Vol(4₁)| ≤ (2π/N)·log N + 4·E(N) + (10π/3N)·log 2`. -/
theorem abs_two_pi_log_kashaev_sub_vol_le {N : ℕ} (hN6 : 6 ≤ N) :
    |(2 * π / (N : ℝ)) * Real.log (kashaev N) - VOL_4_1|
      ≤ (2 * π / N) * Real.log N + 4 * masterErr N
          + 10 * π / (3 * N) * Real.log 2 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hlogN : 0 ≤ Real.log (N : ℝ) := Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ N))
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h1 : 0 ≤ (2 * π / N) * Real.log N := by positivity
  have h2 : 0 ≤ 10 * π / (3 * N) * Real.log 2 := by positivity
  obtain ⟨hl, hu⟩ := vol41_mem_level_cut hN6
  rw [abs_le]
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
