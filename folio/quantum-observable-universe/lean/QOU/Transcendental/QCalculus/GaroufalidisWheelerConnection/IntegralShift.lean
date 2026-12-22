import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 3 of 109: `integral_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 integral_shift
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

/-- The mean over a period of a 1-periodic entire function does not depend on the horizontal line. -/
theorem integral_shift {g : ℂ → ℂ} (hg : Differentiable ℂ g) (hp : ∀ u, g (u + 1) = g u) (w : ℂ) :
    ∫ x in (0:ℝ)..1, g (x + w) = ∫ x in (0:ℝ)..1, g x := by
  obtain ⟨G, hG⟩ : ∃ G : ℂ → ℂ, ∀ u, HasDerivAt G (g u) u := by
    refine ⟨fun z => Complex.wedgeIntegral 0 z g, fun u => ?_⟩
    have hu : u ∈ Metric.ball (0:ℂ) (‖u‖ + 1) := by simp
    exact ((hg.differentiableOn (s := Metric.ball (0:ℂ) (‖u‖ + 1))).isConservativeOn).hasDerivAt_wedgeIntegral
      hg.continuous.continuousOn hu
  have h : ∀ w : ℂ, ∫ x in (0:ℝ)..1, g (x + w) = G (1 + w) - G w := by
    intro w
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0:ℝ)) (b := 1)
      (f := fun x : ℝ => G (x + w)) (f' := fun x : ℝ => g (x + w))
      (fun x _ => ((hG (x + w)).comp_add_const (x:ℂ) w).comp_ofReal)
      ((hg.continuous.comp (by fun_prop)).intervalIntegrable _ _)
    simpa using this
  have hc : ∀ w, G (1 + w) - G w = G (1 + 0) - G 0 := by
    intro w
    refine is_const_of_deriv_eq_zero (f := fun w => G (1 + w) - G w) (𝕜 := ℂ) ?_ ?_ w 0
    · intro u; exact (((hG (1 + u)).comp_const_add 1 u).sub (hG u)).differentiableAt
    · intro u
      refine (((hG (1 + u)).comp_const_add 1 u).sub (hG u)).deriv.trans ?_
      rw [add_comm, hp, sub_self]
  have h0 := h 0
  simp only [add_zero] at h0
  rw [h w, hc w, h0, add_zero]

end QOU.QCalculus.GaroufalidisWheelerConnection
