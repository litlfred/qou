import QOU.Transcendental.Zeta.CarlsonTheorem.DifferentiableAtQuot
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 4 of 15: `quot_eq_of_ne`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 quot_eq_of_ne
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Bounds
variable {f : ℂ → ℂ} {C τ : ℝ}

theorem quot_eq_of_ne {w : ℂ} (h : S w ≠ 0) : quot f w = f w / S w := by simp [quot, h]

end Bounds
end QOU.Transcendental.Zeta.CarlsonTheorem
