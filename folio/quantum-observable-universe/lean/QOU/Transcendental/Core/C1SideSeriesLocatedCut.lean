import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ZeroSideSeriesZero
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ConnChiC1ConnMatrixEqClosedForm

/-!
# The C1 connection's `0`-side and `∞`-side power series as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).

* **`0`-side.** For `t ≠ 0` and `1 < ‖p‖` the coefficients are uniformly bounded,
  `‖g_k(t)‖ ≤ M` (`exists_norm_zeroSideCoeff_le`). So on `‖z‖ < 1` the series
  `G_t(z) = Σ g_k z^k` has the geometric majorant `M‖z‖^k`.
* **`∞`-side.** For `1 < ‖p‖` and `p² ≠ 1` the series `H_T(u) = Σ h_k u^k` is entire
  (`summable_infSideCoeff`). Put `U = 2‖u‖ + 1`. Its terms at `U` tend to `0`, so they are
  bounded by some `B`, which gives `‖h_k u^k‖ ≤ B·(1/2)^k`.

In both cases `ComplexGeometricMajorantLocatedCut` makes the real and imaginary parts of
the partial sums located cuts.

Archimedean step: T2 c1SideSeries_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.C1SideSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.ComplexGeometricMajorantLocatedCut
  QOU.QBeta.C1Analytic QOU.QBeta.C1Series Filter

/-- **The `0`-side series on the unit disc and the entire `∞`-side series are located cuts**:
the real and imaginary parts of their partial sums converge with a geometric rate. -/
theorem c1SideSeries_convergesTo {p q t z T u : ℂ} (ht : t ≠ 0) (hp : 1 < ‖p‖)
    (hp2 : p ^ 2 ≠ 1) (hz : ‖z‖ < 1) :
    (ConvergesTo (fun n => (∑ k ∈ Finset.range n, zeroSideCoeff p q t k * z ^ k).re)
        (zeroSideSeries p q t z).re ∧
      ConvergesTo (fun n => (∑ k ∈ Finset.range n, zeroSideCoeff p q t k * z ^ k).im)
        (zeroSideSeries p q t z).im) ∧
    (ConvergesTo (fun n => (∑ k ∈ Finset.range n, infSideCoeff p T k * u ^ k).re)
        (infSideSeries p T u).re ∧
      ConvergesTo (fun n => (∑ k ∈ Finset.range n, infSideCoeff p T k * u ^ k).im)
        (infSideSeries p T u).im) := by
  constructor
  · obtain ⟨M, hM⟩ := exists_norm_zeroSideCoeff_le p q t ht hp
    have h := convergesTo_re_im_tsum_of_geometric_majorant (f := fun k =>
      zeroSideCoeff p q t k * z ^ k) (C := M) (norm_nonneg z) hz fun k => by
        rw [norm_mul, norm_pow]
        exact mul_le_mul_of_nonneg_right (hM k) (pow_nonneg (norm_nonneg _) _)
    exact ⟨h.1, h.2.1⟩
  · set U : ℝ := 2 * ‖u‖ + 1 with hU
    have hU0 : 0 < U := by positivity
    have hs := summable_infSideCoeff p T hp hp2 (U : ℂ)
    have hlim : Tendsto (fun k => ‖infSideCoeff p T k * (U : ℂ) ^ k‖) atTop (nhds 0) := by
      simpa using hs.tendsto_atTop_zero.norm
    obtain ⟨B, hB⟩ := hlim.bddAbove_range
    have hBk : ∀ k, ‖infSideCoeff p T k‖ * U ^ k ≤ B := fun k => by
      have := hB ⟨k, rfl⟩
      simpa [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hU0] using this
    have h := convergesTo_re_im_tsum_of_geometric_majorant (f := fun k =>
      infSideCoeff p T k * u ^ k) (C := B) (b := 1 / 2) (by norm_num) (by norm_num) fun k => by
        rw [norm_mul, norm_pow]
        have hu : ‖u‖ ≤ U * (1 / 2) := by rw [hU]; linarith [norm_nonneg u]
        calc ‖infSideCoeff p T k‖ * ‖u‖ ^ k ≤ ‖infSideCoeff p T k‖ * (U * (1 / 2)) ^ k := by
              gcongr
          _ = (‖infSideCoeff p T k‖ * U ^ k) * (1 / 2) ^ k := by rw [mul_pow]; ring
          _ ≤ B * (1 / 2) ^ k := by gcongr; exact hBk k
    exact ⟨h.1, h.2.1⟩

end QOU.Transcendental.C1SideSeriesLocatedCut
