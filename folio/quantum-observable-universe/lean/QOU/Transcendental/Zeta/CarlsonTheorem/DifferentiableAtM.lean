import QOU.Transcendental.Zeta.CarlsonTheorem.XReOfReal
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 13 of 15: `differentiableAt_M`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 differentiableAt_M
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem differentiableAt_M (κ : ℝ) {w : ℂ} (hw : -1 < w.re) :
    DifferentiableAt ℂ (fun w => exp (-(κ : ℂ) * X w)) w := by
  have hslit : 1 + w ∈ slitPlane := by
    rw [mem_slitPlane_iff]; left; simp; linarith
  have h1 : DifferentiableAt ℂ (fun w : ℂ => 1 + w) w :=
    (differentiableAt_const _).add differentiableAt_id
  exact ((differentiableAt_const _).mul (h1.mul (h1.clog hslit))).cexp

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
