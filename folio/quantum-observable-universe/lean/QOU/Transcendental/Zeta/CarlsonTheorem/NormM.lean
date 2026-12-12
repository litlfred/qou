import QOU.Transcendental.Zeta.CarlsonTheorem.NegXReLe
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 10 of 15: `norm_M`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 norm_M
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem norm_M (κ : ℝ) (w : ℂ) : ‖exp (-(κ : ℂ) * X w)‖ = Real.exp (-(κ * (X w).re)) := by
  rw [norm_exp]; simp [mul_re]

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
