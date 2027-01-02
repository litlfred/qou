import QOU.Transcendental.QCalculus.ModularLawObstruction.NormNome

/-!
# The upper half-plane maps to the disc

Archimedean step: T3 norm_nome_lt_one_iff
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- `|q| < 1` exactly on the upper half-plane.  So a real `q > 1` has `Im τ < 0`. -/
theorem norm_nome_lt_one_iff {τ : ℂ} : ‖nome τ‖ < 1 ↔ 0 < τ.im := by
  rw [norm_nome, Real.exp_lt_one_iff, neg_lt_zero]
  exact mul_pos_iff_of_pos_left (mul_pos two_pos Real.pi_pos)

end QOU.Transcendental.QCalculus.ModularLaw
