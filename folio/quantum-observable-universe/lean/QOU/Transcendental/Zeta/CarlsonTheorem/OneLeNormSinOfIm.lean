import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import QOU.Transcendental.Zeta.CarlsonTheorem.OneLeNormSinOfRe

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CarlsonTheorem`, step 4 of 9: `one_le_norm_sin_of_im`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T3 one_le_norm_sin_of_im
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem one_le_norm_sin_of_im {z : ℂ} (h : 1 ≤ |z.im|) : 1 ≤ ‖sin z‖ := by
  refine le_trans ?_ (abs_sinh_im_le z)
  rw [Real.abs_sinh]
  have := Real.self_le_sinh_iff.2 (abs_nonneg z.im)
  linarith

end QOU.Transcendental.Zeta.CarlsonTheorem
