/-
  The exact endpoint of the Kashaev product: `kashaevProd N (N-1) = N²`.

  WHAT THIS IS FOR — `qou-mlgp` (A).  `QOU.Knot.abs_deviation_le` bounds the
  Riemann-sum deviation of `∑_{j≤k} log(2 sin(jπ/N))` from the Clausen
  primitive, and `tendsto_master_error` sends that bound to `0`.  It is enough
  for the volume conjecture at LEADING order (`tendsto_log_kashaev_vol`), but
  its error is `O(log N / N)` on `(π/N)·∑`, i.e. `O(log N)` on the sum itself,
  and the one-loop correction

      s_k = (N/π)·Λ(kπ/N) − ½·log(2N·sin(kπ/N)) + O(1/N),
      s_k := −∑_{j=1}^k log(2 sin(jπ/N))

  is ITSELF `O(log N)`.  So the existing estimate cannot see it.

  WHY THAT IS STRUCTURAL AND NOT A LOOSE CONSTANT.  `abs_deviation_le` is built
  from `sum_log_sin_le_integral_Icc` / `integral_le_sum_log_sin_Icc`, a
  RECTANGLE-RULE sandwich: on each cell the monotonicity of `log(2 sin)` bounds
  the sample by the integral.  A rectangle rule has `O(h·Var)` error per cell by
  construction, and no sharpening of its constants reaches `O(h²)`.  Getting
  `O(1/N)` needs the TRAPEZOID/Euler–Maclaurin correction `(f(a)+f(b))/2`, a
  structurally different comparison, together with a separate treatment of the
  `j = 0` endpoint where `log(2 sin) → −∞`.  That endpoint is exactly where both
  the `log N` and the `½` in the correction come from.

  WHAT THIS FILE CONTRIBUTES.  The exact value any such refinement must
  reproduce at the far endpoint.  From `MathlibExt.prod_two_sin_pi_div`
  (`∏_{j=1}^{N-1} 2 sin(jπ/N) = N`),

      kashaevProd N (N-1) = N²,        equivalently   s_{N-1} = −log N.

  It is exact for every `N ≥ 1` — no asymptotics — so it is a hard constraint
  on the constant in the refined expansion rather than evidence for it.  Put
  the refined expansion at `k = N-1`: `Λ(π) = 0` and `sin(π(N-1)/N) = sin(π/N)`,
  so it must return `−½log(2N sin(π/N)) + O(1/N) = −log N + O(1/N)` — which is
  the identity below, and fixes the additive constant that would otherwise be
  free.

  -- Ref: [leitner2026] QOU/MathlibExt/RootsOfUnityProduct.lean
  -- Ref: [leitner2026] QOU/Knot/Clausen.lean          (the O(log N) estimate)
  -- Ref: [leitner2026] computations/probes/one_loop_c_sigma_tetrahedral_probe.py

Archimedean step: T2 kashaevProd_endpoint (∏ 2 sin(jπ/N) = N, the far endpoint).
-/
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `kashaev_factor_eq_sin_sq`. The remaining 4 statement(s) of this file are one per module in the `KashaevProdEndpoint/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinReflect` for all of them. -/

open Real

/-- Each Kashaev factor is a squared sine: `2 - 2cos(2πj/N) = (2 sin(πj/N))²`. -/
theorem kashaev_factor_eq_sin_sq (N j : ℕ) :
    2 - 2 * Real.cos (2 * π * j / N) = (2 * Real.sin ((j : ℝ) * π / N)) ^ 2 := by
  have h := Real.sin_sq_eq_half_sub ((j : ℝ) * π / N)
  have harg : 2 * ((j : ℝ) * π / N) = 2 * π * j / N := by ring
  rw [harg] at h
  nlinarith [h]


end QOU.Knot.FigureEightVolume
