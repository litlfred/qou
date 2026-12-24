import QOU.Transcendental.Zeta.CarlsonTheorem.AbsSinhImLe

/-!
# `CarlsonTheorem`, step 3 of 9: `one_le_norm_sin_of_re`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T3 one_le_norm_sin_of_re
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem one_le_norm_sin_of_re {z : ℂ} (h : Real.sin z.re ^ 2 = 1) : 1 ≤ ‖sin z‖ := by
  refine (sq_le_sq₀ zero_le_one (norm_nonneg _)).1 ?_
  rw [norm_sin_sq, h, one_pow]
  nlinarith [sq_nonneg (Real.sinh z.im)]

end QOU.Transcendental.Zeta.CarlsonTheorem
