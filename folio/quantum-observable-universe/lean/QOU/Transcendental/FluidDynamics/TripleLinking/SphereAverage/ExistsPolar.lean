import QOU.Core.TripleLinking.InvariantField
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift

/-!
# The average of a function on the 3-sphere along a map of the 3-torus: `exists_polar`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage`.

Archimedean step: T2 `exists_polar`

-- Ref: [dgkmsv2009] §2; standard proof that the integral of a top form over a torus factors through its class.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The polar form of a unit quaternion. -/
lemma exists_polar {q : ℍ[ℝ]} (h : ‖q‖ = 1) : ∃ (a : ℍ[ℝ]) (T : ℝ), IsIm a ∧ a * a = -1 ∧ q = circ (cos T) (sin T) a := by
  have n := normSq_coord q
  rw [h] at n
  let s : ℝ := sin (arccos q.re)
  have c : cos (arccos q.re) = q.re := cos_arccos (by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK])
    (by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK])
  have hs : s ^ 2 = q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 := by
    have := sin_sq_add_cos_sq (arccos q.re)
    rw [c] at this; linear_combination this + n
  rcases eq_or_ne s 0 with h0 | h0
  · rw [h0] at hs
    have h1 : q.imI = 0 := by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
    have h2 : q.imJ = 0 := by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
    have h3 : q.imK = 0 := by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
    refine ⟨⟨0, 1, 0, 0⟩, arccos q.re, rfl, im_sq rfl (by norm_num), ?_⟩
    rw [c, show sin (arccos q.re) = 0 from h0]
    ext <;> simp [circ, h1, h2, h3]
  · refine ⟨⟨0, s⁻¹ * q.imI, s⁻¹ * q.imJ, s⁻¹ * q.imK⟩, arccos q.re, rfl, im_sq rfl ?_, ?_⟩
    · show (s⁻¹ * q.imI) ^ 2 + (s⁻¹ * q.imJ) ^ 2 + (s⁻¹ * q.imK) ^ 2 = 1
      rw [mul_pow, mul_pow, mul_pow, ← mul_add, ← mul_add, ← hs, ← mul_pow, inv_mul_cancel₀ h0, one_pow]
    · rw [c]
      show q = circ q.re s _
      ext <;> simp [circ, mul_inv_cancel_left₀ h0]

end QOU.TripleLinking
