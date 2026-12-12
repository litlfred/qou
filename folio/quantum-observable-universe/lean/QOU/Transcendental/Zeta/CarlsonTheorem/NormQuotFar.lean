import QOU.Transcendental.Zeta.CarlsonTheorem.QuotEqOfNe
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 5 of 15: `norm_quot_far`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 norm_quot_far
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Bounds
variable {f : ℂ → ℂ} {C τ : ℝ}

theorem norm_quot_far (hb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C * Real.exp (τ * ‖w‖)) (hC : 0 ≤ C)
    {w : ℂ} (hre : -1 ≤ w.re) (him : 1 ≤ |w.im|) :
    ‖quot f w‖ ≤ 4 * C * Real.exp (τ * ‖w‖) * Real.exp (-(Real.pi * |w.im|)) := by
  have hS := norm_S_ge him
  have hpos : 0 < ‖S w‖ := lt_of_lt_of_le (by positivity) hS
  rw [quot_eq_of_ne (norm_pos_iff.1 hpos), norm_div, div_le_iff₀ hpos]
  calc ‖f w‖ ≤ C * Real.exp (τ * ‖w‖) := hb w hre
    _ = 4 * C * Real.exp (τ * ‖w‖) * Real.exp (-(Real.pi * |w.im|)) *
          (Real.exp (Real.pi * |w.im|) / 4) := by
        rw [Real.exp_neg]; field_simp
    _ ≤ _ := by gcongr

end Bounds
end QOU.Transcendental.Zeta.CarlsonTheorem
