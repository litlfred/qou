import QOU.Transcendental.MassTheory.IdealTetEqChimney.Face2

/-!
# `IdealTetEqChimney`, step 3 of 5: `sareaP1P3`

Split from `QOU.Transcendental.MassTheory.IdealTetEqChimney` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetEqChimney.lean`.

Archimedean step: T1 sareaP1P3
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **The chord `P₁P₃` in chord-3 form.**  Its subtended half-angle `γ + α = π − β`
exceeds `π/2`, so `sarea_circlePoint_unit` produces the perpendicular-bisector
direction `t + γ + α`, which is `θ₃ − π` for the chord-3 direction `θ₃ = t+2γ+2α+β`.
Rewriting with `α + β + γ = π` gives `sarea P₁P₃ w = 2 sin β · (w·nθ₃ − cos β)` —
the same functional chord 3 tests, up to the sign carried by the `− π` shift. -/
theorem sareaP1P3 {t α β γ : ℝ} (hsum : α + β + γ = π) (w : ℝ × ℝ) :
    sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ + 2 * α)) w
      = 2 * Real.sin β * ((w.1 * Real.cos (t + 2 * γ + 2 * α + β)
          + w.2 * Real.sin (t + 2 * γ + 2 * α + β)) - Real.cos β) := by
  have h := sarea_circlePoint_unit t (γ + α) w
  rw [show t + 2 * (γ + α) = t + 2 * γ + 2 * α by ring] at h
  rw [h]
  have hgα : γ + α = π - β := by linarith
  have hsg : Real.sin (γ + α) = Real.sin β := by rw [hgα, Real.sin_pi_sub]
  have hcg : Real.cos (γ + α) = - Real.cos β := by rw [hgα, Real.cos_pi_sub]
  have hdir : t + (γ + α) = (t + 2 * γ + 2 * α + β) - π := by linarith
  have hcd : Real.cos (t + (γ + α)) = - Real.cos (t + 2 * γ + 2 * α + β) := by
    rw [hdir, Real.cos_sub, Real.cos_pi, Real.sin_pi]; ring
  have hsd : Real.sin (t + (γ + α)) = - Real.sin (t + 2 * γ + 2 * α + β) := by
    rw [hdir, Real.sin_sub, Real.cos_pi, Real.sin_pi]; ring
  rw [hsg, hcg, hcd, hsd]; ring

end QOU.Archimedean
