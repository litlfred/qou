import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import QOU.Transcendental.HyperbolicVolume.Moebius.CoshDistEqBf

/-!
# Linear maps that preserve the Lorentz form act on `H³` and preserve volume: `exists_liftH_eq`

A step of `Lorentz.lean`.

Archimedean step: T3 exists_liftH_eq
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A timelike vector with positive last coordinate is a positive multiple of a lifted point. -/
theorem exists_liftH_eq {X : ℝ × ℂ × ℝ} (hQ : 0 < Q X) (hc : 0 < X.2.2) :
    ∃ p : H3, liftH p = X.2.2⁻¹ • X ∧ p.t = √(Q X) / X.2.2 := by
  refine ⟨⟨X.2.2⁻¹ • X.2.1, √(Q X) / X.2.2, div_pos (Real.sqrt_pos.2 hQ) hc⟩, ?_, rfl⟩
  refine Prod.ext ?_ (Prod.ext rfl ?_)
  · simp only [liftH, Prod.smul_fst, smul_eq_mul]
    rw [norm_smul, mul_pow, div_pow, Real.sq_sqrt hQ.le, Real.norm_of_nonneg (inv_pos.2 hc).le,
      Complex.sq_norm, Q]
    field_simp; ring
  · simp only [liftH, Prod.smul_snd, smul_eq_mul]
    field_simp

end QOU.HyperbolicVolume
