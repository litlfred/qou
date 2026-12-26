import QOU.Transcendental.MathlibExt.IteratedDerivIntegral.ContDiffOnIteratedFDerivFst

/-!
# Higher derivatives of an integral that depends on a parameter, step 2 of 3: `iteratedFDeriv_integral_unitInterval`

The overview is in `QOU.Transcendental.MathlibExt.IteratedDerivIntegral`.

Archimedean step: T3 `iteratedFDeriv_integral_unitInterval`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V]

/-- Iterated differentiation under the integral sign over `[0, 1]`. -/
theorem iteratedFDeriv_integral_unitInterval {W : Set (E × ℝ)} (hW : IsOpen W) {U : Set E}
    (hU : IsOpen U) (hUW : ∀ x ∈ U, ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ ∞ f W) (j : ℕ) {x : E} (hx : x ∈ U) :
    iteratedFDeriv ℝ j (fun y => ∫ t in (0 : ℝ)..1, f (y, t)) x =
      ∫ t in (0 : ℝ)..1, iteratedFDeriv ℝ j (fun y => f (y, t)) x := by
  induction j generalizing x with
  | zero =>
    simp only [iteratedFDeriv_zero_eq_comp, Function.comp_apply,
      intervalIntegral.integral_of_le zero_le_one]
    exact ((continuousMultilinearCurryFin0 ℝ E V).symm.toContinuousLinearEquiv.integral_comp_comm
      (μ := volume.restrict (Ioc 0 1)) (fun t => f (x, t))).symm
  | succ j ih =>
    have h := contDiffOn_iteratedFDerivFst hW hf j
    have he : iteratedFDeriv ℝ j (fun y => ∫ t in (0 : ℝ)..1, f (y, t)) =ᶠ[𝓝 x]
        fun y => ∫ t in (0 : ℝ)..1, iteratedFDerivFst j f (y, t) :=
      Filter.eventually_of_mem (hU.mem_nhds hx) fun y hy => ih hy
    rw [iteratedFDeriv_succ_eq_comp_left, Function.comp_apply, he.fderiv_eq,
      (hasFDerivAt_integral_unitInterval hW (h.1.of_le (by simp)) (hUW x hx)).fderiv]
    simp only [intervalIntegral.integral_of_le zero_le_one]
    refine ((continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (j + 1) => E)
      V).symm.toContinuousLinearEquiv.integral_comp_comm (μ := volume.restrict (Ioc 0 1))
      (fun t => fderivFst (iteratedFDerivFst j f) (x, t))).symm.trans ?_
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    exact (h.2 (x, t) (hUW x hx t ⟨ht.1.le, ht.2⟩)).symm

end MathlibExt
