import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtBlochD
import QOU.Core.HyperbolicVolume.TruncatedSchlafli

/-!
# Schläfli's formula for ideal polyhedra: the term of one face

The volume of an ideal polyhedron is a sum over the triangles of its boundary: each contributes the
signed volume `blochD ((c - a) / (b - a))` of the ideal tetrahedron with vertices `∞, a, b, c`. When
the vertices move, the derivative of this term is `-faceTerm`, which depends only on the logarithms
`l` of the side lengths of the triangle and on the rates `θ` at which its sides turn.

Collected edge by edge over a closed surface, `θ` enters only through the change of the dihedral
angle, which gives `d Vol = -∑ₑ lₑ dαₑ`.

Archimedean step: T3 hasDerivAt_blochD_triangle

-- Ref: [milnor1994] J. Milnor, The Schläfli differential equality.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.IdealSchlafli

open QOU.Archimedean.FiveTermProof TruncatedChain

/-- The logarithm of the distance of two points. -/
noncomputable def logDist (z w : ℂ) : ℝ := Real.log ‖z - w‖

/-- The rate of turning of the segment from `w` to `z`, when these points move with the velocities
`z'` and `w'`. -/
noncomputable def turn (z w z' w' : ℂ) : ℝ := ((z' - w') / (z - w)).im

/-- **The derivative of the signed volume over a triangle.** -/
theorem hasDerivAt_blochD_triangle {a b c : ℝ → ℂ} {a' b' c' : ℂ} {t : ℝ}
    (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t) (hc : HasDerivAt c c' t)
    (hab : a t ≠ b t) (hbc : b t ≠ c t) (hca : c t ≠ a t) :
    HasDerivAt (fun s => blochD ((c s - a s) / (b s - a s)))
      (-faceTerm (logDist (a t) (b t)) (logDist (b t) (c t)) (logDist (c t) (a t))
        (turn (a t) (b t) a' b') (turn (b t) (c t) b' c') (turn (c t) (a t) c' a')) t := by
  have hba0 : b t - a t ≠ 0 := sub_ne_zero.2 hab.symm
  have hbc0 : b t - c t ≠ 0 := sub_ne_zero.2 hbc
  have hca0 : c t - a t ≠ 0 := sub_ne_zero.2 hca
  set w : ℂ := (c t - a t) / (b t - a t) with hw
  have h1w : 1 - w = (b t - c t) / (b t - a t) := by rw [hw]; field_simp; ring
  have hw0 : w ≠ 0 := div_ne_zero hca0 hba0
  have h1w0 : 1 - w ≠ 0 := by rw [h1w]; exact div_ne_zero hbc0 hba0
  have hd := (hc.sub ha).div (hb.sub ha) hba0
  have hF := (hasFDerivAt_blochD hw0 fun e => h1w0 (by rw [e, sub_self])).comp_hasDerivAt t hd
  refine hF.congr_deriv ?_
  set d : ℂ := ((c' - a') * (b t - a t) - (c t - a t) * (b' - a')) / (b t - a t) ^ 2 with hd'
  have e1 : d / w = (c' - a') / (c t - a t) - (a' - b') / (a t - b t) := by
    rw [hw, hd', ← neg_sub b' a', ← neg_sub (b t) (a t), neg_div_neg_eq]; field_simp
  have e2 : d / (1 - w) = (a' - b') / (a t - b t) - (b' - c') / (b t - c t) := by
    rw [h1w, hd', ← neg_sub b' a', ← neg_sub (b t) (a t), neg_div_neg_eq]; field_simp; ring
  have l1 : Real.log ‖w‖ = logDist (c t) (a t) - logDist (a t) (b t) := by
    rw [hw, norm_div, Real.log_div (norm_ne_zero_iff.2 hca0) (norm_ne_zero_iff.2 hba0), logDist, logDist,
      norm_sub_rev (a t)]
  have l2 : Real.log ‖1 - w‖ = logDist (b t) (c t) - logDist (a t) (b t) := by
    rw [h1w, norm_div, Real.log_div (norm_ne_zero_iff.2 hbc0) (norm_ne_zero_iff.2 hba0), logDist, logDist,
      norm_sub_rev (a t)]
  have key : cD w * d = -((Real.log ‖w‖ : ℝ) : ℂ) * (d / (1 - w)) -
      ((Real.log ‖1 - w‖ : ℝ) : ℂ) * (d / w) := by
    unfold cD; ring
  change (cD w * d).im = _
  rw [key, e1, e2, l1, l2, ← Complex.ofReal_neg, Complex.sub_im, Complex.im_ofReal_mul,
    Complex.im_ofReal_mul, Complex.sub_im, Complex.sub_im]
  simp only [faceTerm, turn]
  ring

end QOU.HyperbolicVolume.IdealSchlafli
