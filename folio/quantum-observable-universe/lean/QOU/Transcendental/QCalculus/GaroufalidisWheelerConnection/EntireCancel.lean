import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 93 of 109: `entire_cancel`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 entire_cancel
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- cancellation of an entire factor that is not identically zero -/
theorem entire_cancel {D F : ℂ → ℂ} (hD : Differentiable ℂ D) (hF : Continuous F)
    {v : ℂ} (hv : D v ≠ 0) (h : ∀ u, D u ≠ 0 → F u = 0) : ∀ u, F u = 0 := by
  have hd : Dense {u | D u ≠ 0} := by
    intro a
    by_contra hc
    rw [mem_closure_iff_nhds] at hc
    push_neg at hc
    obtain ⟨U, hU, hU2⟩ := hc
    have hA : AnalyticOnNhd ℂ D Set.univ := fun u _ => hD.analyticAt u
    have := hA.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_univ (Set.mem_univ a) (by
      filter_upwards [hU] with u hu
      by_contra h0
      exact (Set.eq_empty_iff_forall_notMem.1 hU2 u) ⟨hu, h0⟩)
    exact hv (this (Set.mem_univ v))
  have := hF.ext_on hd continuous_const (g := fun _ => (0 : ℂ)) (fun u hu => h u hu)
  exact fun u => congrFun this u

end QOU.QCalculus.GaroufalidisWheelerConnection
