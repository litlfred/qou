import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.TendstoLogQIntSub
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 4 of 11: `tendsto_zero_of_two_step_contraction`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_zero_of_two_step_contraction
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

/-- **Two-step contraction with vanishing forcing.** If `0 ≤ x`,
`x_{m+2} ≤ ε_m + ρ x_m` with `0 ≤ ρ < 1` and `ε → 0`, then `x → 0`. -/
theorem tendsto_zero_of_two_step_contraction {x ε : ℕ → ℝ} {ρ : ℝ}
    (hx0 : ∀ m, 0 ≤ x m) (hε : Tendsto ε atTop (𝓝 0)) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1)
    (h : ∀ m, x (m + 2) ≤ ε m + ρ * x m) : Tendsto x atTop (𝓝 0) := by
  set w : ℕ → ℝ := fun j => max (x (2 * j)) (x (2 * j + 1)) with hw
  set ε' : ℕ → ℝ := fun j => max (ε (2 * j)) (ε (2 * j + 1)) with hε'
  have hε2 : Tendsto ε' atTop (𝓝 0) := by
    have ha : Tendsto (fun j : ℕ => ε (2 * j)) atTop (𝓝 0) :=
      hε.comp (tendsto_atTop_atTop.2 fun c => ⟨c, fun j hj => by omega⟩)
    have hb : Tendsto (fun j : ℕ => ε (2 * j + 1)) atTop (𝓝 0) :=
      hε.comp (tendsto_atTop_atTop.2 fun c => ⟨c, fun j hj => by omega⟩)
    simpa using ha.max hb
  have hw0 : ∀ j, 0 ≤ w j := fun j => le_max_of_le_left (hx0 _)
  have hwstep : ∀ j, w (j + 1) ≤ ε' j + ρ * w j := by
    intro j
    have e1 : 2 * (j + 1) = 2 * j + 2 := by ring
    simp only [hw, hε']
    rw [e1, show 2 * j + 2 + 1 = (2 * j + 1) + 2 by ring]
    apply max_le
    · calc x (2 * j + 2) ≤ ε (2 * j) + ρ * x (2 * j) := h _
        _ ≤ max (ε (2 * j)) (ε (2 * j + 1)) + ρ * max (x (2 * j)) (x (2 * j + 1)) := by
          gcongr
          · exact le_max_left _ _
          · exact le_max_left _ _
    · calc x (2 * j + 1 + 2) ≤ ε (2 * j + 1) + ρ * x (2 * j + 1) := h _
        _ ≤ max (ε (2 * j)) (ε (2 * j + 1)) + ρ * max (x (2 * j)) (x (2 * j + 1)) := by
          gcongr
          · exact le_max_right _ _
          · exact le_max_right _ _
  have hwt : Tendsto w atTop (𝓝 0) :=
    tendsto_zero_of_contraction hw0 hε2 hρ0 hρ1 hwstep
  have hwt2 : Tendsto (fun m : ℕ => w (m / 2)) atTop (𝓝 0) :=
    hwt.comp (Nat.tendsto_div_const_atTop (by norm_num))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hwt2 hx0 ?_
  intro m
  simp only [hw]
  rcases Nat.even_or_odd' m with ⟨j, rfl | rfl⟩
  · rw [show 2 * j / 2 = j by omega]; exact le_max_left _ _
  · rw [show (2 * j + 1) / 2 = j by omega]; exact le_max_right _ _

end C1GevreyLinearCoeff
