import QOU.Transcendental.Zeta.CarlsonTheorem.NormSinSq

/-!
# `CarlsonTheorem`, step 2 of 9: `abs_sinh_im_le`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T3 abs_sinh_im_le
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem abs_sinh_im_le (z : ℂ) : |Real.sinh z.im| ≤ ‖sin z‖ := by
  refine (sq_le_sq₀ (abs_nonneg _) (norm_nonneg _)).1 ?_
  rw [sq_abs, norm_sin_sq]
  nlinarith [sq_nonneg (Real.sin z.re)]

end QOU.Transcendental.Zeta.CarlsonTheorem
