import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassDVacuum
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# `ColourFidelityReal`, step 9 of 12: `towerMassD_bounds`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 towerMassD_bounds
-/

set_option autoImplicit false


namespace QOU.MTower.ColourFidelity


theorem towerMassD_bounds {q : ℝ} (hq : 1 < q) {x : ℕ → ℝ} (hx : ∀ k, 0 ≤ x k ∧ x k ≤ 1) :
    0 ≤ towerMassD q x ∧ towerMassD q x ≤ slotF q 1 * (q + q⁻¹) ^ 2 := by
  have hw := colourWeight_hasSum hq
  have hterm : ∀ k, 0 ≤ slotF q 1 - slotF q (x k) ∧ slotF q 1 - slotF q (x k) ≤ slotF q 1 :=
    fun k => ⟨by linarith [slotF_mono hq (hx k).1 (hx k).2],
      by linarith [slotF_nonneg hq (hx k).1]⟩
  have hs : Summable (fun k => colourWeight q q⁻¹ k * (slotF q 1 - slotF q (x k))) :=
    Summable.of_nonneg_of_le (fun k => mul_nonneg (colourWeight_pos_real hq k).le (hterm k).1)
      (fun k => mul_le_mul_of_nonneg_left (hterm k).2 (colourWeight_pos_real hq k).le)
      (hw.summable.mul_right _)
  refine ⟨tsum_nonneg fun k => mul_nonneg (colourWeight_pos_real hq k).le (hterm k).1, ?_⟩
  unfold towerMassD
  calc ∑' k, colourWeight q q⁻¹ k * (slotF q 1 - slotF q (x k))
      ≤ ∑' k, colourWeight q q⁻¹ k * slotF q 1 :=
        Summable.tsum_le_tsum (fun k => mul_le_mul_of_nonneg_left (hterm k).2
          (colourWeight_pos_real hq k).le) hs (hw.summable.mul_right _)
    _ = slotF q 1 * (q + q⁻¹) ^ 2 := by rw [(hw.mul_right _).tsum_eq, mul_comm]

/-- **`def:mass-tower-colour-fidelity` (`S`-form, owner ruling 2026-12-01):**
`S = Σ_k w_k (f(x_k) − f(1)) ≤ 0`. -/
noncomputable def towerMassS (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  ∑' k : ℕ, colourWeight q q⁻¹ k * (slotF q (x k) - slotF q 1)


end QOU.MTower.ColourFidelity
