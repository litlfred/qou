/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Normed.Module.RCLike.Real
import MathlibExt.OnePointInversion

/-!
# Inversion of the Riemann sphere

The Riemann sphere `Sphere` is `ℂ` with one point `∞` added. Inversion `z ↦ 1/z`, with `0 ↦ ∞` and
`∞ ↦ 0`, is continuous (`continuous_inv`).

Archimedean step: T1 continuous_inv
-/

set_option autoImplicit false

namespace MathlibExt.RiemannSphere

open Set Topology Filter OnePoint

/-- The Riemann sphere. -/
def Sphere : Type := OnePoint ℂ

instance : TopologicalSpace Sphere := inferInstanceAs (TopologicalSpace (OnePoint ℂ))
instance : T2Space Sphere := inferInstanceAs (T2Space (OnePoint ℂ))
instance : CompactSpace Sphere := inferInstanceAs (CompactSpace (OnePoint ℂ))
instance : ConnectedSpace Sphere := inferInstanceAs (ConnectedSpace (OnePoint ℂ))

/-- The point at infinity. -/
def infinity : Sphere := (∞ : OnePoint ℂ)

/-- The inclusion of the plane. -/
def ofPlane (z : ℂ) : Sphere := (z : OnePoint ℂ)

theorem continuous_inv : Continuous (inversion (K := ℂ)) := by
  refine continuous_iff_continuousAt.2 fun z => ?_
  induction z using OnePoint.rec with
  | infty =>
    rw [continuousAt_infty', coclosedCompact_eq_cocompact, ← Metric.cobounded_eq_cocompact]
    refine ((OnePoint.continuous_coe.tendsto (0 : ℂ)).comp
      (tendsto_inv₀_cobounded (α := ℂ))).congr' ?_
    filter_upwards [Bornology.isBounded_singleton (x := (0 : ℂ))] with w hw
    exact (inversion_coe hw).symm
  | coe w =>
    rw [continuousAt_coe]
    rcases eq_or_ne w 0 with rfl | hw
    · rw [continuousAt_iff_punctured_nhds]
      have h1 : (inversion ∘ ((↑) : ℂ → OnePoint ℂ)) 0 = ∞ := inversion_zero
      rw [h1]
      have h2 := tendsto_coe_infty (X := ℂ)
      rw [coclosedCompact_eq_cocompact, ← Metric.cobounded_eq_cocompact] at h2
      refine (h2.comp (tendsto_inv₀_nhdsWithin_ne_zero (α := ℂ))).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with v hv
      exact (inversion_coe hv).symm
    · refine (OnePoint.continuous_coe.continuousAt.comp (continuousAt_inv₀ hw)).congr ?_
      filter_upwards [isOpen_ne.mem_nhds hw] with v hv
      exact (inversion_coe hv).symm

end MathlibExt.RiemannSphere
