import QOU.Transcendental.Zeta.CarlsonTheorem.SRe

/-!
# `CarlsonTheorem`, step 8 of 9: `norm_S_ge`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T3 norm_S_ge
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem norm_S_ge {w : ℂ} (h : 1 ≤ |w.im|) : Real.exp (Real.pi * |w.im|) / 4 ≤ ‖S w‖ := by
  refine le_trans ?_ (abs_sinh_im_le _)
  rw [S_im, Real.abs_sinh, abs_mul, abs_of_pos Real.pi_pos]
  apply exp_div_four_le_sinh
  nlinarith [Real.two_le_pi]

end QOU.Transcendental.Zeta.CarlsonTheorem
