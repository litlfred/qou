import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron.ExpTwoArgMulI

/-!
# `IdealPoincarePolyhedron`: `e^{2iγ} ≠ 1`

Split from `QOU.Transcendental.MassTheory.IdealPoincarePolyhedron` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The combinatorics of edge cycles and face-crossing holonomies is in
`QOU.Core.IdealGluingCycles`, over any group.

Archimedean step: T2 exp_two_tetAngle₃_ne_one
-/

namespace QOU.Archimedean.IdealPoincare

/-- `e^{2iγ} ≠ 1` for `γ = arg(1 − 1/z)`, `Im z > 0`. -/
theorem exp_two_tetAngle₃_ne_one {z : ℂ} (hz : 0 < z.im) :
    Complex.exp ((2 * BlochWignerLobachevsky.tetAngle₃ z : ℝ) * Complex.I) ≠ 1 := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have hpos := (BlochWignerLobachevsky.tet_im_pos z hz).2
  have hv : (1 - 1 / z) ≠ 0 := fun h => by rw [h] at hpos; simp at hpos
  unfold BlochWignerLobachevsky.tetAngle₃
  rw [exp_two_arg_mul_I hv]
  intro h
  have hc : (starRingEnd ℂ) (1 - 1 / z) ≠ 0 := (map_ne_zero _).mpr hv
  rw [div_eq_one_iff_eq hc] at h
  have := congrArg Complex.im h
  rw [Complex.conj_im] at this
  linarith

end QOU.Archimedean.IdealPoincare
