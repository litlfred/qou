import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The exponential of an infinitesimal symmetry of a trilinear form

Let an algebra act on a space `V`. If `a` is an infinitesimal symmetry of a trilinear form, then
`exp a` is a symmetry.

Archimedean step: T3 `MathlibExt.exp_trilinear`
-/

namespace MathlibExt

open NormedSpace

/-- **The exponential of an infinitesimal symmetry of a trilinear form is a symmetry.** The form is
`C (B x y) z` for two bilinear maps `B` and `C`. -/
theorem exp_trilinear {𝔸 V W Z : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [CompleteSpace 𝔸]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] (ρ : 𝔸 →L[ℝ] V →L[ℝ] V) (ρ1 : ∀ x, ρ 1 x = x)
    (ρm : ∀ a b x, ρ (a * b) x = ρ a (ρ b x)) (B : V →L[ℝ] V →L[ℝ] Z) (C : Z →L[ℝ] V →L[ℝ] W)
    {a : 𝔸} (ha : ∀ x y z, C (B (ρ a x) y) z + C (B x (ρ a y)) z + C (B x y) (ρ a z) = 0)
    (x y z : V) :
    C (B (ρ (exp ℝ a) x) (ρ (exp ℝ a) y)) (ρ (exp ℝ a) z) = C (B x y) z := by
  let u (x : V) (t : ℝ) : V := ρ (exp ℝ (t • a)) x
  have du (x : V) (t : ℝ) : HasDerivAt (u x) (ρ a (u x t)) t := by
    have h0 : HasDerivAt (fun t : ℝ => exp ℝ (t • a)) (a * exp ℝ (t • a)) t :=
      hasDerivAt_exp_smul_const' a t
    have h1 : HasDerivAt (fun t : ℝ => ρ.flip x (exp ℝ (t • a))) (ρ.flip x (a * exp ℝ (t • a))) t :=
      (ρ.flip x).hasFDerivAt.comp_hasDerivAt t h0
    rw [← ρm]
    exact h1
  have h (t : ℝ) : HasDerivAt (fun t => C (B (u x t) (u y t)) (u z t)) 0 t := by
    have h1 : HasDerivAt (fun t => B (u x t)) (B (ρ a (u x t))) t :=
      B.hasFDerivAt.comp_hasDerivAt t (du x t)
    have h2 := h1.clm_apply (du y t)
    have h3 : HasDerivAt (fun t => C (B (u x t) (u y t))) _ t :=
      C.hasFDerivAt.comp_hasDerivAt t h2
    refine (h3.clm_apply (du z t)).congr_deriv ?_
    rw [map_add, ContinuousLinearMap.add_apply]
    exact ha _ _ _
  have := is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) 1 0
  simpa only [u, one_smul, zero_smul, exp_zero, ρ1] using this

end MathlibExt
