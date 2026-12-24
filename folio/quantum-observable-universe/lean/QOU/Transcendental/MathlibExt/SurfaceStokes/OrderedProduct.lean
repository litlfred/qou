import QOU.Transcendental.MathlibExt.SurfaceStokes.OppositeTransport
import QOU.Transcendental.MathlibExt.SurfaceStokes.OrderedProdEq

/-!
# Parallel transport is the limit of ordered products

So `U 1` is the multiplicative integral of `X`.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 IsTransport.tendsto_orderedProd
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology MeasureTheory

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open MulOpposite KZHolonomy QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

variable [CompleteSpace A]

/-- The ordered products of a continuous `X` converge to the end value of the transport. -/
theorem IsTransport.tendsto_orderedProd [NormOneClass A] {X U : ℝ → A} (hX : ContinuousOn X I)
    (h : IsTransport X U) : Tendsto (orderedProd X) atTop (𝓝 (U 1)) := by
  have hop : NormOneClass Aᵐᵒᵖ := inferInstance
  have h' : IsLinearFundSol (fun t => op (X t)) (fun t => op (U t)) := isTransport_iff.1 h
  have := tendsto_eulerOrderedProd_isFundSol (continuous_op.comp_continuousOn hX) h'
  have h2 := (continuous_unop.tendsto _).comp this
  refine h2.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn using unop_eulerOrderedProd hX hn

end SurfaceStokes
