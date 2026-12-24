import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.ContDiffOnIntegralAux

/-!
# Smoothness of integrals over a compact interval that depend on a parameter

Let `f(x, t)` be of class `C^n` on an open set `W` that contains `U × [0, 1]`, where `U` is an open
subset of any real normed space, with values in any real normed space.  Then `x ↦ ∫₀¹ f(x, t) dt`
is of class `C^n` on `U`, and its derivative is the integral of the derivative in `x`.

Archimedean step: T3 `contDiffOn_integral_unitInterval`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- An integral over `[0, 1]` of a `C^n` function of `(x, t)` is a `C^n` function of `x`. -/
theorem contDiffOn_integral_unitInterval {V : Type v} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {W : Set (E × ℝ)} (hW : IsOpen W) {U : Set E} (hU : IsOpen U)
    (hUW : ∀ x ∈ U, ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) {n : ℕ∞} {f : E × ℝ → V}
    (hf : ContDiffOn ℝ n f W) :
    ContDiffOn ℝ n (fun x => ∫ t in (0 : ℝ)..1, f (x, t)) U := by
  refine contDiffOn_iff_forall_nat_le.2 fun m hm => ?_
  let e : ULift.{u} V ≃L[ℝ] V := ContinuousLinearEquiv.ulift
  have h := contDiffOn_integral_aux.{u, v} hW hU hUW m (f := fun p => e.symm (f p))
    (e.symm.contDiff.comp_contDiffOn (hf.of_le (by exact_mod_cast hm)))
  refine (e.contDiff.comp_contDiffOn h).congr fun x _ => ?_
  simp only [Function.comp_apply, intervalIntegral.integral_of_le zero_le_one]
  rw [e.symm.integral_comp_comm, e.apply_symm_apply]

end MathlibExt
