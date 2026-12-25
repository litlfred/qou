import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.MassTheory.MTower.SuqHaarReal
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal

/-!
# The mass-tower slot function `(q − q⁻¹) ∑ log(1 + x q^{−(2m+1)})` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `q > 1` and `x ≥ 0` each term satisfies `0 ≤ log(1 + u) ≤ u` with
`u = x q^{−(2m+1)} = (x/q)·(q^{−2})^m`, so the series is dominated by a geometric
series of ratio `q^{−2} < 1` (`convergesTo_tsum_of_abs_le_geometric`). This routes
both copies of the slot function: `QOU.MTower.ColourFidelity.slotF` and
`QOU.MTowerF10.towerSum`.

Archimedean step: T2 slotLogSeries_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.SlotLogSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut

/-- **Both slot-function series are located cuts for `q > 1`, `x ≥ 0`, with the
geometric rate of ratio `q^{−2}`.** -/
theorem slotLogSeries_convergesTo {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    ConvergesTo (fun n => ∑ m ∈ Finset.range n,
        (q - q⁻¹) * Real.log (1 + x * (q ^ (2 * m + 1))⁻¹))
      (QOU.MTower.ColourFidelity.slotF q x) ∧
    ConvergesTo (fun n => ∑ m ∈ Finset.range n,
        (q - q⁻¹) * Real.log (1 + x * q⁻¹ ^ (2 * m + 1)))
      (QOU.MTowerF10.towerSum q x) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hqi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hc : 0 ≤ q - q⁻¹ := by linarith
  have hr0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hr1 : q⁻¹ ^ 2 < 1 := pow_lt_one₀ hqi0.le hqi1 (by norm_num)
  have hpow : ∀ m : ℕ, q⁻¹ ^ (2 * m + 1) = q⁻¹ * (q⁻¹ ^ 2) ^ m := fun m => by
    rw [← pow_mul, pow_succ]; ring
  have hterm : ∀ m : ℕ, |(q - q⁻¹) * Real.log (1 + x * q⁻¹ ^ (2 * m + 1))| ≤
      ((q - q⁻¹) * (x * q⁻¹)) * (q⁻¹ ^ 2) ^ m := fun m => by
    have hu : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
    have hl0 : 0 ≤ Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) := Real.log_nonneg (by linarith)
    have hl1 : Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) ≤ x * q⁻¹ ^ (2 * m + 1) := by
      have := Real.log_le_sub_one_of_pos (show 0 < 1 + x * q⁻¹ ^ (2 * m + 1) by linarith)
      linarith
    rw [abs_of_nonneg (mul_nonneg hc hl0), mul_assoc, mul_assoc x, ← hpow]
    exact mul_le_mul_of_nonneg_left hl1 hc
  have hT := convergesTo_tsum_of_abs_le_geometric hr0 hr1 hterm
  rw [tsum_mul_left] at hT
  refine ⟨?_, ?_⟩
  · have heq : ∀ m : ℕ, (q ^ (2 * m + 1))⁻¹ = q⁻¹ ^ (2 * m + 1) := fun m => (inv_pow q _).symm
    simp only [heq]
    unfold QOU.MTower.ColourFidelity.slotF
    simp only [heq]
    exact hT
  · unfold QOU.MTowerF10.towerSum
    exact hT

end QOU.Transcendental.SlotLogSeriesLocatedCut
