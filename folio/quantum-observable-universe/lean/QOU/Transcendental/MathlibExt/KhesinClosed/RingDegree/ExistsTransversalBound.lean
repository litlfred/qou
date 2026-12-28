import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing
import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity
import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A step towards the next modules: `exists_transversal_bound`

One step towards `gaussInt_ring`; see `RingDegree.lean`.

Archimedean step: T2 exists_transversal_bound
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The distance of a point of a plane to a line that crosses it. -/
lemma exists_transversal_bound {p q v : E3} (h : det3 p q v ≠ 0) :
    ∃ c > 0, ∀ x y τ : ℝ, c * (‖(⟨x, y⟩ : ℂ)‖ + |τ|) ≤ ‖x • p + y • q - τ • v‖ := by
  let l : ℂ × ℝ →ₗ[ℝ] E3 :=
    { toFun := fun w => w.1.re • p + w.1.im • q - w.2 • v
      map_add' := fun a b => by
        simp only [Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; module
      map_smul' := fun a b => by
        simp only [Prod.smul_fst, Prod.smul_snd, Complex.real_smul, Complex.mul_re,
          Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero,
          smul_eq_mul, RingHom.id_apply]
        module }
  have hl : LinearMap.ker l = ⊥ := by
    refine LinearMap.ker_eq_bot'.2 fun w hw => ?_
    have h1 : ∀ i, w.1.re * p i + w.1.im * q i - w.2 * v i = 0 := fun i => by
      simpa using congrFun (show w.1.re • p + w.1.im • q - w.2 • v = 0 from hw) i
    rw [det3_expand] at h
    have e1 : w.1.re = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_right h
      linear_combination (q 1 * v 2 - q 2 * v 1) * h1 0 + (q 2 * v 0 - q 0 * v 2) * h1 1 +
        (q 0 * v 1 - q 1 * v 0) * h1 2
    have e2 : w.1.im = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_right h
      linear_combination (v 1 * p 2 - v 2 * p 1) * h1 0 + (v 2 * p 0 - v 0 * p 2) * h1 1 +
        (v 0 * p 1 - v 1 * p 0) * h1 2
    have e3 : w.2 = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_right h
      linear_combination -(p 1 * q 2 - p 2 * q 1) * h1 0 - (p 2 * q 0 - p 0 * q 2) * h1 1 -
        (p 0 * q 1 - p 1 * q 0) * h1 2
    exact Prod.ext (Complex.ext e1 e2) e3
  obtain ⟨K, hK, hlK⟩ := l.exists_antilipschitzWith hl
  have hK' : (0 : ℝ) < K := hK
  refine ⟨(2 * K)⁻¹, by positivity, fun x y τ => ?_⟩
  have h1 := hlK.le_mul_dist (⟨x, y⟩, τ) 0
  rw [dist_zero_right, map_zero, dist_zero_right, Prod.norm_def] at h1
  have h2 := (le_max_left _ _).trans h1
  have h3 := (le_max_right _ _).trans h1
  rw [Real.norm_eq_abs] at h3
  rw [inv_mul_le_iff₀ (by positivity)]
  change ‖(⟨x, y⟩ : ℂ)‖ + |τ| ≤ 2 * K * ‖l (⟨x, y⟩, τ)‖
  linarith

end MathlibExt.KhesinClosed
