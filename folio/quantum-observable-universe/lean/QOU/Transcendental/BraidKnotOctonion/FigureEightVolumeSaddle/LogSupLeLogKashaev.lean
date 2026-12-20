import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.OneLeSupKashaevProd

/-!
# `FigureEightVolumeSaddle`, step 6 of 10: `log_sup_le_log_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **Saddle brick E1, lower half (sorry-free).** The max log-term bounds
    `log kashaev` below: a single nonneg term is at most the sum. -/
theorem log_sup_le_log_kashaev (N : ℕ) (hN : 1 ≤ N) :
    Real.log ((Finset.range N).sup'
        (Finset.nonempty_range_iff.mpr (by omega)) (kashaevProd N))
      ≤ Real.log (kashaev N) := by
  have hne : (Finset.range N).Nonempty := Finset.nonempty_range_iff.mpr (by omega)
  have hsup1 := one_le_sup_kashaevProd N hN
  obtain ⟨k, hk, hEq⟩ := Finset.exists_mem_eq_sup' hne (kashaevProd N)
  have hle : (Finset.range N).sup' hne (kashaevProd N) ≤ kashaev N := by
    rw [hEq]
    rw [kashaev_eq_sum]
    exact Finset.single_le_sum (fun i _ => kashaevProd_nonneg N i) hk
  exact Real.log_le_log (by linarith) hle

end QOU.Knot.FigureEightVolume
