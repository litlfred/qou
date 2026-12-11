import QOU.Transcendental.Zeta.CarlsonTheorem.SIm

/-!
# `CarlsonTheorem`, step 7 of 9: `S_re`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T1 S_re
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
theorem S_re (w : ℂ) : (↑Real.pi * w).re = Real.pi * w.re := by simp

end QOU.Transcendental.Zeta.CarlsonTheorem
