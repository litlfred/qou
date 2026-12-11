import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume

/-!
# `IdealPoincarePolyhedron`: `exp(2i arg w) = w / w̄`

Split from `QOU.Transcendental.MassTheory.IdealPoincarePolyhedron` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The combinatorics of edge cycles and face-crossing holonomies is in
`QOU.Core.IdealGluingCycles`, over any group.

Archimedean step: T2 exp_two_arg_mul_I
-/

namespace QOU.Archimedean.IdealPoincare

/-- `exp(2i arg w) = w / w̄` for `w ≠ 0`: the exponential evaluated at a point. -/
theorem exp_two_arg_mul_I {w : ℂ} (hw : w ≠ 0) :
    Complex.exp ((2 * Complex.arg w : ℝ) * Complex.I) = w / (starRingEnd ℂ) w := by
  have h := Complex.norm_mul_exp_arg_mul_I w
  have hn : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hw
  have hc : (starRingEnd ℂ) w ≠ 0 := (map_ne_zero _).mpr hw
  have hsq : (‖w‖ : ℂ) ^ 2 = w * (starRingEnd ℂ) w := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; ring
  have he : Complex.exp ((Complex.arg w : ℂ) * Complex.I) = w / ‖w‖ := by
    rw [eq_div_iff hn, mul_comm]; exact h
  have : ((2 * Complex.arg w : ℝ) : ℂ) * Complex.I = (2 : ℕ) * ((Complex.arg w : ℂ) * Complex.I) := by
    push_cast; ring
  rw [this, Complex.exp_nat_mul, he, div_pow, hsq]
  field_simp

end QOU.Archimedean.IdealPoincare
