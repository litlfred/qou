import QOU.Transcendental.Zeta.CarlsonTheorem.ExpDivFourLeSinh

/-!
# `CarlsonTheorem`, step 6 of 9: `S_im`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T1 S_im
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

/-- `sinPi w = sin (π w)`. -/
noncomputable abbrev sinPi (w : ℂ) : ℂ := sin (↑Real.pi * w)

/-- `S w = sin (π w)`. -/
noncomputable abbrev S (w : ℂ) : ℂ := sin (↑Real.pi * w)

theorem S_im (w : ℂ) : (↑Real.pi * w).im = Real.pi * w.im := by simp

end QOU.Transcendental.Zeta.CarlsonTheorem
