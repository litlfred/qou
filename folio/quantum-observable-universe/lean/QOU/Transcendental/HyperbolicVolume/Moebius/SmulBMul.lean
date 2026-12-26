import QOU.Transcendental.HyperbolicVolume.Moebius.EqOfLiftBRay

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulB_mul`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulB_mul`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulB_mul (g h : SL2) (b : Option ℂ) : smulB (g * h) b = smulB g (smulB h b) := by
  obtain ⟨r1, hr1, h1⟩ := liftB_smulB (g * h) b
  obtain ⟨r2, hr2, h2⟩ := liftB_smulB g (smulB h b)
  obtain ⟨r3, hr3, h3⟩ := liftB_smulB h b
  rw [ent_mul, hermAct_mul] at h1
  have h3' : hermAct (ent h) (liftB b) = r3⁻¹ • liftB (smulB h b) := by
    rw [h3, smul_smul, inv_mul_cancel₀ hr3.ne', one_smul]
  rw [h3', hermAct_smul, smul_smul] at h1
  have h2' : hermAct (ent g) (liftB (smulB h b)) = r2⁻¹ • liftB (smulB g (smulB h b)) := by
    rw [h2, smul_smul, inv_mul_cancel₀ hr2.ne', one_smul]
  rw [h2', smul_smul] at h1
  exact eq_of_liftB_ray (mul_pos (mul_pos hr1 (inv_pos.2 hr3)) (inv_pos.2 hr2)) one_pos h1
    (one_smul ℝ _).symm

end QOU.HyperbolicVolume
