import QOU.Transcendental.Zeta.CarlsonTheorem.NormQuotNear
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 8 of 15: `X_re`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 X_re
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem X_re (w : ℂ) :
    (X w).re = (1 + w.re) * Real.log ‖1 + w‖ - w.im * arg (1 + w) := by
  simp [X, mul_re, log_re, log_im]

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
