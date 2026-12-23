import QOU.Transcendental.MathlibExt.CompactParameterIntegral.ContDiffOnIntegralAux

/-!
# Smoothness of integrals over a compact set of parameters

Let `P` be a normed space with a measure that is finite on compact sets, let `K` be a compact subset
of `P`, and let `f(x, p)` be of class `Cⁿ` on an open set `W` that contains `U × K`, where `U` is an
open subset of any real normed space.  Then `x ↦ ∫_K f(x, p) dp` is of class `Cⁿ` on `U`, and it can
be differentiated under the integral sign.

* `CompactParameter.hasFDerivAt_integral`: differentiation under the integral sign.
* `CompactParameter.contDiffOn_integral`: smoothness.

Archimedean step: T3 `CompactParameter.contDiffOn_integral`
-/

namespace MathlibExt.CompactParameter

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff

universe u v w

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] {P : Type w}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P] {μ : Measure P}
  [IsFiniteMeasureOnCompacts μ] {K : Set P}

/-- An integral over a compact set of a `Cⁿ` function of `(x, p)` is a `Cⁿ` function of `x`. -/
theorem contDiffOn_integral {V : Type v} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hK : IsCompact K) {W : Set (E × P)} (hW : IsOpen W) {U : Set E} (hU : IsOpen U)
    (hUW : ∀ x ∈ U, ∀ p ∈ K, (x, p) ∈ W) {n : ℕ∞} {f : E × P → V} (hf : ContDiffOn ℝ n f W) :
    ContDiffOn ℝ n (fun x => ∫ p in K, f (x, p) ∂μ) U := by
  refine contDiffOn_iff_forall_nat_le.2 fun m hm => ?_
  let e : ULift.{u} V ≃L[ℝ] V := ContinuousLinearEquiv.ulift
  have h := contDiffOn_integral_aux.{u, v, w} (μ := μ) hK hW hU hUW m (f := fun p => e.symm (f p))
    (e.symm.contDiff.comp_contDiffOn (hf.of_le (by exact_mod_cast hm)))
  refine (e.contDiff.comp_contDiffOn h).congr fun x _ => ?_
  simp only [Function.comp_apply]
  rw [e.symm.integral_comp_comm, e.apply_symm_apply]

end MathlibExt.CompactParameter
