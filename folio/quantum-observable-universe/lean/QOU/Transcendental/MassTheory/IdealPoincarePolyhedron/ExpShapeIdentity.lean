import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron.ExpTwoArgMulI

/-!
# `IdealPoincarePolyhedron`: the shape identity on the unit circle

Split from `QOU.Transcendental.MassTheory.IdealPoincarePolyhedron` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The combinatorics of edge cycles and face-crossing holonomies is in
`QOU.Core.IdealGluingCycles`, over any group.

Archimedean step: T2 exp_shape_identity
-/

namespace QOU.Archimedean.IdealPoincare

/-- The shape identity on the unit circle:
`e^{i(2γ + 2α)} − 1 = z (e^{2iγ} − 1)` for `α = arg z`, `γ = arg(1 − 1/z)`, `Im z > 0`. -/
theorem exp_shape_identity {z : ℂ} (hz : 0 < z.im) :
    Complex.exp (((2 * BlochWignerLobachevsky.tetAngle₃ z + 2 * BlochWignerLobachevsky.tetAngle₁ z : ℝ)) * Complex.I) - 1
      = z * (Complex.exp ((2 * BlochWignerLobachevsky.tetAngle₃ z : ℝ) * Complex.I) - 1) := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have hz1 : z - 1 ≠ 0 := fun h => by
    have : (z - 1).im = 0 := by rw [h]; simp
    simp at this; linarith
  set zc := (starRingEnd ℂ) z with hzc
  have hzc0 : zc ≠ 0 := (map_ne_zero _).mpr hz0
  have hzc1 : zc - 1 ≠ 0 := by
    intro h
    have : (zc - 1).im = 0 := by rw [h]; simp
    simp [hzc] at this; linarith
  have hv : (1 - 1 / z) ≠ 0 := by
    rw [one_sub_div hz0]; exact div_ne_zero hz1 hz0
  have e1 := exp_two_arg_mul_I hz0
  have e3 := exp_two_arg_mul_I hv
  unfold BlochWignerLobachevsky.tetAngle₁ BlochWignerLobachevsky.tetAngle₃
  have hadd : (((2 * Complex.arg (1 - 1 / z) + 2 * Complex.arg z : ℝ)) : ℂ) * Complex.I
      = ((2 * Complex.arg (1 - 1 / z) : ℝ) : ℂ) * Complex.I + ((2 * Complex.arg z : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [hadd, Complex.exp_add, e1, e3]
  simp only [map_sub, map_one, map_div₀, ← hzc]
  field_simp
  ring

end QOU.Archimedean.IdealPoincare
