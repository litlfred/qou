import QOU.Core.HyperbolicVolume.GaussianHoroballs
import QOU.Transcendental.HyperbolicVolume.Moebius.LiftHSmulH
import QOU.Transcendental.HyperbolicVolume.Moebius.TSmulH

/-!
# The height of a point after a Möbius transformation

Archimedean step: T3 `t_smulH_inv_mul`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Complex QOU.FluidDynamics

/-- **The height of `g⁻¹ y` is the height of `y` divided by the size of `g ∞` at `y`.** -/
theorem t_smulH_inv_mul (g : SL2) (y : H3) :
    (smulH g⁻¹ y).t * sizeAt (e00 (ent g)) (e10 (ent g)) y.z y.t = y.t := by
  obtain ⟨r, hr, h⟩ := liftH_smulH g⁻¹ y
  have h1 := t_smulH g⁻¹ y hr h
  have h2 : (1 : ℝ) = r * (A11 (ent g⁻¹) (liftH y)).re := congrArg (fun X => X.2.2) h
  have h3 : (A11 (ent g⁻¹) (liftH y)).re = sizeAt (e00 (ent g)) (e10 (ent g)) y.z y.t := by
    rw [ent_inv]
    simp only [A11, liftH, sizeAt, adj, normSq_apply, ← Complex.normSq_eq_norm_sq]
    simp only [mul_re, mul_im, add_re, sub_re, sub_im, neg_re, neg_im, conj_re, conj_im, ofReal_re, ofReal_im]
    ring
  rw [h1, ← h3, mul_right_comm, ← h2, one_mul]

end QOU.HyperbolicVolume
