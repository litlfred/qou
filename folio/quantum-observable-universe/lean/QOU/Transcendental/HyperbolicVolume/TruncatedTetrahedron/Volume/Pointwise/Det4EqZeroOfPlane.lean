import QOU.Core.HyperbolicVolume.TruncatedChain
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry

/-!
# The truncated tetrahedron as a sum of signed cones: `det4_eq_zero_of_plane`

A step of `Pointwise.lean`.

Archimedean step: T3 det4_eq_zero_of_plane
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- Four vectors in a hyperplane `d4 A B C = 0` have determinant zero. -/
theorem det4_eq_zero_of_plane {A B C D : ℝ × ℂ × ℝ} (h : d4 A B C D ≠ 0)
    {X : Fin 4 → ℝ × ℂ × ℝ} (hX : ∀ i, d4 A B C (X i) = 0) : det4 X = 0 := by
  by_contra hne
  obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero hne D
  refine h ?_
  have e : ∀ Y, d4 A B C Y = lin ![d4 A B C (1, 0, 0), d4 A B C (0, 1, 0),
      d4 A B C (0, Complex.I, 0), d4 A B C (0, 0, 1)] Y := by
    intro Y
    simp only [lin, d4, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im]
    ring
  rw [← hc, e, lin_sum]
  exact Finset.sum_eq_zero fun i _ => by rw [← e, hX, mul_zero]

end QOU.HyperbolicVolume.TruncatedTetrahedron
