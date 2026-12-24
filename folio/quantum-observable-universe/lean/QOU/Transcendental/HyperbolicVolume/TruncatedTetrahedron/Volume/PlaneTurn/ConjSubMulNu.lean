import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.BfLiftBSome
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuMulConjSelf

/-!
# Turning in a moving plane: `conj_sub_mul_nu`

A step of `PlaneTurn.lean`.

Archimedean step: T3 conj_sub_mul_nu
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

/-- **The direction of a chord** is given by the normals at its ends. -/
theorem conj_sub_mul_nu {P : ℝ × ℂ × ℝ} (h1 : Bf P P = -1) {a b : ℂ}
    (ha : Bf P (liftB (some a)) = 0) (hb : Bf P (liftB (some b)) = 0) :
    conj (a - b) * (nu P a * nu P b) = -(a - b) := by
  have na := nu_mul_conj_self h1 ha
  have nb := nu_mul_conj_self h1 hb
  by_cases hA : P.2.2 = 0
  · have ha' := Bf_liftB_some P a
    have hb' := Bf_liftB_some P b
    rw [ha, hA] at ha'
    rw [hb, hA] at hb'
    have e : ∀ z, nu P z = -P.2.1 := fun z => by simp [nu, hA]
    rw [e] at na
    rw [e, e]
    have h3 : conj (a - b) * P.2.1 = -((a - b) * conj P.2.1) := by
      apply Complex.ext
      · simp only [Complex.mul_re, Complex.neg_re, Complex.conj_re, Complex.conj_im,
          Complex.sub_re, Complex.sub_im]
        linarith
      · simp only [Complex.mul_im, Complex.neg_im, Complex.conj_re, Complex.conj_im,
          Complex.sub_re, Complex.sub_im]
        ring
    rw [map_neg] at na
    linear_combination P.2.1 * h3 - (a - b) * na
  · have hA' : (P.2.2 : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hA
    have e1 : (P.2.2 : ℂ) * (a - b) = nu P a - nu P b := by simp only [nu]; ring
    have e2 : (P.2.2 : ℂ) * conj (a - b) = conj (nu P a) - conj (nu P b) := by
      rw [← map_sub, ← e1, map_mul, Complex.conj_ofReal]
    refine mul_left_cancel₀ hA' ?_
    linear_combination nu P a * nu P b * e2 + nu P b * na - nu P a * nb + e1

end QOU.HyperbolicVolume.IdealSchlafli
