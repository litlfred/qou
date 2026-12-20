import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum.SumKashaevProdLeOfLogBound
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevWindowSum`, step 4 of 5: `le_sum_kashaevProd_of_log_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 le_sum_kashaevProd_of_log_bound
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The window sum from below**, the mirror. -/
theorem le_sum_kashaevProd_of_log_bound {N k : ℕ} (hkN : k < N) (s : Finset ℕ)
    {T : ℕ → ℝ} {B : ℝ} (hs : ∀ k' ∈ s, k' < N)
    (h : ∀ k' ∈ s,
      |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k)) - T k'| ≤ B) :
    kashaevProd N k * Real.exp (-B) * ∑ k' ∈ s, Real.exp (T k')
      ≤ ∑ k' ∈ s, kashaevProd N k' := by
  have hpos := kashaevProd_pos hkN
  have hterm : ∀ k' ∈ s, kashaevProd N k * Real.exp (-B) * Real.exp (T k')
      ≤ kashaevProd N k' := by
    intro k' hk'
    have hb := (kashaevProd_bounds_of_log_bound hkN (hs k' hk') (h k' hk')).1
    calc kashaevProd N k * Real.exp (-B) * Real.exp (T k')
        = kashaevProd N k * Real.exp (T k' - B) := by
          rw [mul_assoc, ← Real.exp_add, show -B + T k' = T k' - B from by ring]
      _ ≤ kashaevProd N k' := hb
  calc kashaevProd N k * Real.exp (-B) * ∑ k' ∈ s, Real.exp (T k')
      = ∑ k' ∈ s, kashaevProd N k * Real.exp (-B) * Real.exp (T k') :=
        Finset.mul_sum _ _ _
    _ ≤ ∑ k' ∈ s, kashaevProd N k' := Finset.sum_le_sum hterm


end QOU.Knot.FigureEightVolume
