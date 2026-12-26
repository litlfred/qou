import QOU.Transcendental.SolovayKitaev.TangentExp.ExistsExpEqOfDetEqOne

/-!
# abs le two mul norm

An angle in `[-π, π]` is at most twice the length of the chord.

One step of `TangentExp.lean`.

Archimedean step: T3 `abs_le_two_mul_norm`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- An angle in `[-π, π]` is at most twice the length of the chord. -/
theorem abs_le_two_mul_norm {η : ℝ} (h : |η| ≤ Real.pi) :
    |η| ≤ 2 * ‖Complex.exp (Complex.I * η) - 1‖ := by
  have hπ := Real.pi_pos
  have h1 : ‖Complex.exp (Complex.I * η) - 1‖ ^ 2 = 2 - 2 * Real.cos η := by
    rw [mul_comm, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
      Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Complex.one_re, Complex.one_im]
    linear_combination Real.sin_sq_add_cos_sq η
  have h2 : Real.cos η = 1 - 2 * Real.sin (|η| / 2) ^ 2 := by
    rw [← Real.cos_abs, show |η| = 2 * (|η| / 2) by ring, Real.cos_two_mul, Real.cos_sq']
    ring_nf
  have h3 := Real.mul_le_sin (x := |η| / 2) (by positivity) (by linarith)
  have h4 : |η| / 4 ≤ Real.sin (|η| / 2) := by
    refine le_trans ?_ h3
    have : (1 : ℝ) / 2 ≤ 2 / Real.pi := by
      rw [div_le_div_iff₀ two_pos hπ]; linarith [Real.pi_le_four]
    nlinarith [abs_nonneg η]
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow, h1, h2]
  have : (|η| / 4) ^ 2 ≤ Real.sin (|η| / 2) ^ 2 := by gcongr
  nlinarith

end Operators

end QOU.InformationTheory
