import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.BringsSurface.CartanJet.PlaneCurveSmooth
import QOU.Transcendental.BringsSurface.CartanJet.CurveVelocity

/-!
# The periods of the classical jets over cycles on a plane curve

A cycle is given by finitely many paths of points of the curve `P(X, z) = 0`, away from the branch
points `∂P/∂X = 0`, whose endpoints and starting points agree with multiplicity. The integral of
`f⁽ⁿ⁺¹⁾ dz` over it, with `f⁽ⁿ⁾ = dⁿf/dzⁿ`, is the sum of the increments of `f⁽ⁿ⁾`, which is zero.

Archimedean step: T3 sum_integral_jet_eq_zero

## References
- [leitner2026] brings-surface/sw-classical-jet-exactness
-/

set_option autoImplicit false

open Set Polynomial MathlibExt.CurveDifferential

namespace QOU.Transcendental.BringsSurface

/-- **The positive jets have no periods.** -/
-- Ref: [leitner2026] brings-surface/sw-classical-jet-exactness
theorem sum_integral_jet_eq_zero {P : ℂ[X][X]}
    (δ : Derivation ℂ (PlaneCurve P) (PlaneCurve P)) (hδ : δ (PlaneCurve.z P) = 1)
    {ι : Type*} [Fintype ι] (φ : ι → ℝ → PlaneCurve P →ₐ[ℂ] ℂ) (z' : ι → ℝ → ℂ)
    (hz : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt (fun s => φ i s (PlaneCurve.z P)) (z' i t) (Icc 0 1) t)
    (hc : ∀ i, ContinuousOn (z' i) (Icc 0 1))
    (hx : ∀ i, DifferentiableOn ℝ (fun s => φ i s (PlaneCurve.x P)) (Icc 0 1))
    (hcyc : Finset.univ.val.map (fun i => φ i 1) = Finset.univ.val.map (fun i => φ i 0))
    (f : PlaneCurve P) (n : ℕ) :
    ∑ i, ∫ t in (0 : ℝ)..1, φ i t (δ^[n + 1] f) * z' i t = 0 := by
  have hd : ∀ i (g : PlaneCurve P), DifferentiableOn ℝ (fun t => φ i t g) (Icc 0 1) := fun i g =>
    differentiableOn_point (φ i) (fun t ht => (hz i t ht).differentiableWithinAt) (hx i) g
  have hint : ∀ i, ∫ t in (0 : ℝ)..1, φ i t (δ^[n + 1] f) * z' i t
      = φ i 1 (δ^[n] f) - φ i 0 (δ^[n] f) := fun i => by
    refine intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le zero_le_one
      (hd i _).continuousOn (fun t ht => ?_) ?_
    · have h := hasDerivWithinAt_point (PlaneCurve.span_D_z P) δ hδ (φ i)
        (uniqueDiffOn_Icc zero_lt_one t (Ioo_subset_Icc_self ht))
        (fun g => hd i g t (Ioo_subset_Icc_self ht)) (hz i t (Ioo_subset_Icc_self ht)) (δ^[n] f)
      rw [Function.iterate_succ_apply']
      exact (h.hasDerivAt (Icc_mem_nhds ht.1 ht.2)).hasDerivWithinAt
    · refine ContinuousOn.intervalIntegrable ?_
      rw [uIcc_of_le zero_le_one]
      exact (hd i _).continuousOn.mul (hc i)
  have h := congrArg (fun m => (m.map fun ψ : PlaneCurve P →ₐ[ℂ] ℂ => ψ (δ^[n] f)).sum) hcyc
  simp only [Multiset.map_map, Function.comp_def] at h
  rw [Finset.sum_congr rfl fun i _ => hint i, Finset.sum_sub_distrib, sub_eq_zero]
  exact h

end QOU.Transcendental.BringsSurface
