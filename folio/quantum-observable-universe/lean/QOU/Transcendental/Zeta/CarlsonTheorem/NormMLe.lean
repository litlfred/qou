import QOU.Transcendental.Zeta.CarlsonTheorem.NormM
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 11 of 15: `norm_M_le`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 norm_M_le
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem norm_M_le {κ : ℝ} (hκ : 0 ≤ κ) {w : ℂ} (hw : 0 ≤ w.re) :
    ‖exp (-(κ : ℂ) * X w)‖ ≤ Real.exp (κ * (Real.pi / 2) * |w.im|) := by
  rw [norm_M]
  apply Real.exp_le_exp.2
  have := neg_X_re_le hw
  nlinarith

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
