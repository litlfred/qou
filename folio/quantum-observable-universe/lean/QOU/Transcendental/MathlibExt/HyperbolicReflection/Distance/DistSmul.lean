import MathlibExt.HyperbolicReflection.Wall
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.CoshDistRefl

/-!
# Reflections in geodesics and the distance of the upper half-plane

Archimedean step: T3 `dist_smul`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane
open scoped MatrixGroups

/-- Matrices of determinant `1` or `-1` act by isometries. -/
theorem dist_smul (g : GL (Fin 2) ℝ) (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1) (z z' : ℍ) :
    dist (g • z) (g • z') = dist z z' := by
  have h1 := re_im_smul g hg z
  have h2 := re_im_smul g hg z'
  have hN := normSq_pos g z
  have hN' := normSq_pos g z'
  have h3 : (g 0 0 * g 1 1 - g 0 1 * g 1 0) ^ 2 = 1 := by rw [← sq_abs, hg, one_pow]
  have hy := z.im_pos
  have hy' := z'.im_pos
  have : Real.cosh (dist (g • z) (g • z')) = Real.cosh (dist z z') := by
    rw [cosh_dist_eq, cosh_dist_eq, sq_smul g hg, sq_smul g hg, h1.1, h1.2, h2.1, h2.2]
    set N := (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 with e1
    set N' := (g 1 0 * z'.re + g 1 1) ^ 2 + (g 1 0 * z'.im) ^ 2 with e2
    rw [div_eq_div_iff (by positivity) (by positivity)]
    have hz := hN.ne'
    have hz' := hN'.ne'
    rw [show ∀ a b c d e f k : ℝ, (a / N + b / N' - 2 * (c / N) * (d / N')) * (2 * e * f) =
      (a * N' + b * N - 2 * c * d) * (2 * e * f) / (N * N') by intros; field_simp,
      show ∀ a : ℝ, a * (2 * (z.im / N) * (z'.im / N')) = a * (2 * z.im * z'.im) / (N * N') by
        intros; field_simp]
    · congr 2
      rw [e1, e2]
      linear_combination (z.re ^ 2 + z.im ^ 2 + (z'.re ^ 2 + z'.im ^ 2) - 2 * z.re * z'.re) * h3
    · exact 0
  have key := fun a b : ℝ => Real.cosh_le_cosh (x := a) (y := b)
  refine le_antisymm ?_ ?_
  · have := (key _ _).1 this.le
    rwa [abs_of_nonneg dist_nonneg, abs_of_nonneg dist_nonneg] at this
  · have := (key _ _).1 this.ge
    rwa [abs_of_nonneg dist_nonneg, abs_of_nonneg dist_nonneg] at this

end MathlibExt.UpperHalfPlaneWall
