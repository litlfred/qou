import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.LogSupLeLogKashaev

/-!
# `FigureEightVolumeSaddle`, step 7 of 10: `log_kashaev_le_log_add`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **Saddle brick E1, upper half (sorry-free).** `log kashaev` exceeds the max
    log-term by at most `log N`: the sum of `N` terms is at most `N · max`.
    Together with the lower half, `(2π/N)·log kashaev` and `(2π/N)·max log-term`
    differ by at most `(2π/N)·log N → 0` — the exact two-sided finite-sum sandwich
    of the saddle squeeze at exponential scale (bean qou-3g69). -/
theorem log_kashaev_le_log_add (N : ℕ) (hN : 1 ≤ N) :
    Real.log (kashaev N)
      ≤ Real.log N + Real.log ((Finset.range N).sup'
          (Finset.nonempty_range_iff.mpr (by omega)) (kashaevProd N)) := by
  have hne : (Finset.range N).Nonempty := Finset.nonempty_range_iff.mpr (by omega)
  have hsup1 := one_le_sup_kashaevProd N hN
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hsum : kashaev N ≤ (N : ℝ) * (Finset.range N).sup' hne (kashaevProd N) := by
    rw [kashaev_eq_sum]
    calc ∑ k ∈ Finset.range N, kashaevProd N k
        ≤ ∑ _k ∈ Finset.range N, (Finset.range N).sup' hne (kashaevProd N) :=
          Finset.sum_le_sum (fun i hi => Finset.le_sup' (kashaevProd N) hi)
      _ = (N : ℝ) * (Finset.range N).sup' hne (kashaevProd N) := by
          rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  calc Real.log (kashaev N)
      ≤ Real.log ((N : ℝ) * (Finset.range N).sup' hne (kashaevProd N)) :=
        Real.log_le_log (kashaev_pos N hN) hsum
    _ = Real.log N + Real.log ((Finset.range N).sup' hne (kashaevProd N)) :=
        Real.log_mul (ne_of_gt hNpos) (by linarith)

end QOU.Knot.FigureEightVolume
