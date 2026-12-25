import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.SlotFMono
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassDBounds
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds

/-!
# The colour-fidelity tower masses as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `q > 1` the colour weight `w_k = [k+1]/[2]^k` is at most
`(q/(q − q⁻¹))·(q/(q + q⁻¹))^k`, a geometric sequence of ratio below `1`. With slot
values `0 ≤ x_k ≤ 1` each summand of `towerMass`, `towerMassD` and `towerMassS` has
absolute value at most `w_k` (`slotF_nonneg`, `slotF_le_self`, `slotF_mono`), so
`convergesTo_tsum_of_abs_le_geometric` gives the located cuts.

Archimedean step: T2 towerMass_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.TowerMassLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut QOU.MTower.ColourFidelity

/-- **The three tower masses are located cuts for `q > 1` and slot values in `[0, 1]`,
with the geometric rate of ratio `q/(q + q⁻¹)`.** -/
theorem towerMass_convergesTo {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ}
    (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, colourWeight q q⁻¹ k * slotF q (x k))
        (towerMass q x) ∧
      ConvergesTo (fun n => ∑ k ∈ Finset.range n,
          colourWeight q q⁻¹ k * (slotF q 1 - slotF q (x k))) (towerMassD q x) ∧
      ConvergesTo (fun n => ∑ k ∈ Finset.range n,
          colourWeight q q⁻¹ k * (slotF q (x k) - slotF q 1)) (towerMassS q x) := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hb : 0 < q + q⁻¹ := by linarith
  have hh : 0 < q - q⁻¹ := by linarith
  have hr0 : 0 ≤ q / (q + q⁻¹) := by positivity
  have hr1 : q / (q + q⁻¹) < 1 := by rw [div_lt_one hb]; linarith
  -- the weights are geometrically bounded
  have hw : ∀ k : ℕ, colourWeight q q⁻¹ k ≤ q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k := by
    intro k
    have hqk : 0 ≤ q⁻¹ ^ (k + 1) := by positivity
    rw [colourWeight_eq_div]
    calc (q ^ (k + 1) - q⁻¹ ^ (k + 1)) / (q - q⁻¹) / (q + q⁻¹) ^ k
        ≤ q ^ (k + 1) / (q - q⁻¹) / (q + q⁻¹) ^ k := by gcongr; linarith
      _ = q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k := by
        rw [div_pow, pow_succ]; field_simp
  have hw0 : ∀ k : ℕ, 0 ≤ colourWeight q q⁻¹ k := fun k => (colourWeight_pos_real hq k).le
  -- every slot difference lies in `[0, 1]`
  have hs : ∀ k, 0 ≤ slotF q (x k) ∧ slotF q (x k) ≤ 1 := fun k =>
    ⟨slotF_nonneg hq (hx k).1, (slotF_le_self hq (hx k).1).trans (hx k).2⟩
  have hs1 : slotF q 1 ≤ 1 := slotF_le_self hq zero_le_one
  have hd : ∀ k, |slotF q 1 - slotF q (x k)| ≤ 1 := fun k => by
    have hm := slotF_mono hq (hx k).1 (hx k).2
    rw [abs_of_nonneg (by linarith)]
    linarith [(hs k).1]
  have bound : ∀ (c : ℕ → ℝ), (∀ k, |c k| ≤ 1) → ∀ k : ℕ,
      |colourWeight q q⁻¹ k * c k| ≤ q / (q - q⁻¹) * (q / (q + q⁻¹)) ^ k := by
    intro c hc k
    rw [abs_mul, abs_of_nonneg (hw0 k)]
    calc colourWeight q q⁻¹ k * |c k| ≤ colourWeight q q⁻¹ k * 1 :=
          mul_le_mul_of_nonneg_left (hc k) (hw0 k)
      _ ≤ _ := by rw [mul_one]; exact hw k
  refine ⟨?_, ?_, ?_⟩
  · exact convergesTo_tsum_of_abs_le_geometric hr0 hr1
      (bound (fun k => slotF q (x k)) fun k => by rw [abs_of_nonneg (hs k).1]; exact (hs k).2)
  · exact convergesTo_tsum_of_abs_le_geometric hr0 hr1
      (bound (fun k => slotF q 1 - slotF q (x k)) hd)
  · exact convergesTo_tsum_of_abs_le_geometric hr0 hr1
      (bound (fun k => slotF q (x k) - slotF q 1) fun k => by rw [abs_sub_comm]; exact hd k)

end QOU.Transcendental.TowerMassLocatedCut
