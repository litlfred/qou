import QOU.Transcendental.Zeta.CarlsonTheorem.OneLeNormSinOfIm

/-!
# `CarlsonTheorem`, step 5 of 9: `exp_div_four_le_sinh`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T3 exp_div_four_le_sinh
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem exp_div_four_le_sinh {t : ℝ} (ht : 1 ≤ t) : Real.exp t / 4 ≤ Real.sinh t := by
  rw [Real.sinh_eq]
  have h1 : 2 ≤ Real.exp t := by linarith [Real.add_one_le_exp t]
  have h2 : Real.exp (-t) * Real.exp t = 1 := by rw [← Real.exp_add]; simp
  nlinarith [Real.exp_pos (-t)]

end QOU.Transcendental.Zeta.CarlsonTheorem
