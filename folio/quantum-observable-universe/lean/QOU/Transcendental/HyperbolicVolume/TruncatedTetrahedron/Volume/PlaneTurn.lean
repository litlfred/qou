import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.BfLiftBSome
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.ConjSubMulNu
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.HasDerivAtConj
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuMulConjRe
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuMulConjSelf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuNeZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.TurnEqOfPlane

/-!
# Turning in a moving plane

Let `P` be a unit vector, so that `Bf P · = 0` is a plane of `H³`, and `nu P z` the unit normal of
its boundary circle at the point `z`. When the plane and the points `a`, `b` of its circle move, the
segment from `b` to `a` turns at half the sum of the rates of the normals at `a` and at `b`.

The other steps are in the modules of `PlaneTurn/`, one theorem in each.

Archimedean step: T3 im_div_sub_im_div
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

/-- The angle of two moving planes at a common moving point changes with the angle of the normals. -/
theorem im_div_sub_im_div {f h : ℝ → ℂ} {f' h' : ℂ} {α : ℝ → ℝ} {α' ε t : ℝ} (hf : HasDerivAt f f' t)
    (hh : HasDerivAt h h' t) (hα : HasDerivAt α α' t) (hε : ε ^ 2 = 1)
    (h1 : h t * conj (h t) = 1) (e : ∀ᶠ s in 𝓝 t, f s * conj (h s) =
      -(Real.cos (α s) : ℂ) + Complex.I * (ε * Real.sin (α s) : ℝ)) :
    (h' / h t).im - (f' / f t).im = ε * α' := by
  have hl := hf.mul (hasDerivAt_conj hh)
  have hr := (((Real.hasDerivAt_cos _).comp t hα).ofReal_comp.neg).add
    ((((Real.hasDerivAt_sin _).comp t hα).const_mul ε).ofReal_comp.const_mul Complex.I)
  have h2 := (hl.congr_of_eventuallyEq (EventuallyEq.symm e)).unique hr
  have e0 := e.self_of_nhds
  have hsc := Real.sin_sq_add_cos_sq (α t)
  have hεC : (ε : ℂ) ^ 2 = 1 := by exact_mod_cast hε
  have hscC : (Real.sin (α t) : ℂ) ^ 2 + (Real.cos (α t) : ℂ) ^ 2 = 1 := by exact_mod_cast hsc
  have hh0 : h t ≠ 0 := fun h0 => by rw [h0, zero_mul] at h1; exact zero_ne_one h1
  have hh1 : conj (h t) ≠ 0 := (map_ne_zero _).2 hh0
  have hw : f t * conj (h t) ≠ 0 := by
    rw [e0]; intro h0
    have r := congrArg Complex.re h0
    have i := congrArg Complex.im h0
    simp only [Complex.add_re, Complex.add_im, Complex.neg_re, Complex.neg_im, Complex.I_mul_re,
      Complex.I_mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re,
      Complex.zero_im] at r i
    have r' : Real.cos (α t) = 0 := by linarith
    have i' : ε * Real.sin (α t) = 0 := by linarith
    have : (ε * Real.sin (α t)) ^ 2 = 1 := by
      rw [mul_pow, hε, one_mul]; rw [r'] at hsc; linarith
    rw [i'] at this
    norm_num at this
  have hf0 : f t ≠ 0 := left_ne_zero_of_mul hw
  have key : f' / f t + conj (h' / h t) = Complex.I * ((-(ε * α') : ℝ) : ℂ) := by
    rw [map_div₀, div_add_div _ _ hf0 hh1, div_eq_iff hw, e0]
    have h3 : f' * conj (h t) + f t * conj h' = _ := h2
    rw [h3]
    simp only [Complex.ofReal_mul, Complex.ofReal_neg]
    linear_combination (-(Real.sin (α t) : ℂ) * α') * hεC +
      ((ε : ℂ) ^ 2 * α' * Real.sin (α t)) * Complex.I_sq
  have := congrArg Complex.im key
  rw [Complex.add_im, Complex.conj_im, Complex.I_mul_im, Complex.ofReal_re] at this
  linarith

end QOU.HyperbolicVolume.IdealSchlafli
