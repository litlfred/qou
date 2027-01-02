import QOU.Transcendental.QCalculus.ModularLawObstruction.Defs

/-!
# The absolute value of the nome

Archimedean step: T3 norm_nome
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

theorem norm_nome (τ : ℂ) : ‖nome τ‖ = Real.exp (-(2 * Real.pi * τ.im)) := by
  rw [nome, norm_exp]
  congr 1
  simp [mul_re, mul_im]

end QOU.Transcendental.QCalculus.ModularLaw
