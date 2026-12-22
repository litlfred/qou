import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum.KashaevProdBoundsOfLogBound
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevWindowSum`, step 3 of 5: `sum_kashaevProd_le_of_log_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_kashaevProd_le_of_log_bound
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The window sum from above.**  `e^{B}` factors out of every term, so the
whole window is `e^{B}` times the model sum. -/
theorem sum_kashaevProd_le_of_log_bound {N k : ℕ} (hkN : k < N) (s : Finset ℕ)
    {T : ℕ → ℝ} {B : ℝ} (hs : ∀ k' ∈ s, k' < N)
    (h : ∀ k' ∈ s,
      |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k)) - T k'| ≤ B) :
    ∑ k' ∈ s, kashaevProd N k'
      ≤ kashaevProd N k * Real.exp B * ∑ k' ∈ s, Real.exp (T k') := by
  have hpos := kashaevProd_pos hkN
  have hterm : ∀ k' ∈ s, kashaevProd N k'
      ≤ kashaevProd N k * Real.exp B * Real.exp (T k') := by
    intro k' hk'
    have hb := (kashaevProd_bounds_of_log_bound hkN (hs k' hk') (h k' hk')).2
    calc kashaevProd N k' ≤ kashaevProd N k * Real.exp (T k' + B) := hb
      _ = kashaevProd N k * Real.exp B * Real.exp (T k') := by
          rw [Real.exp_add]; ring
  calc ∑ k' ∈ s, kashaevProd N k'
      ≤ ∑ k' ∈ s, kashaevProd N k * Real.exp B * Real.exp (T k') :=
        Finset.sum_le_sum hterm
    _ = kashaevProd N k * Real.exp B * ∑ k' ∈ s, Real.exp (T k') :=
        (Finset.mul_sum _ _ _).symm


end QOU.Knot.FigureEightVolume
