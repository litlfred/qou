import QOU.Transcendental.BringsSurface.CartanJet.PlaneCurveSmooth
import Mathlib.Order.Interval.Set.UnorderedInterval

/-!
# A path in the plane that satisfies the equation of a curve is a path of points of the curve

Archimedean step: T3 exists_path

## References
- [leitner2026] brings-surface/sw-classical-jet-exactness
-/

set_option autoImplicit false

open Set Polynomial MathlibExt.CurveDifferential

namespace QOU.Transcendental.BringsSurface

/-- A differentiable closed path `(x t, z t)` with `P(x, z) = 0` and `∂P/∂x ≠ 0` lifts to a closed
path of points of `PlaneCurve P`, along which every function of the curve is differentiable. -/
-- Ref: [leitner2026] brings-surface/sw-classical-jet-exactness
theorem exists_path (P : ℂ[X][X]) {z x : ℝ → ℂ} (hz : DifferentiableOn ℝ z (Icc 0 1))
    (hx : DifferentiableOn ℝ x (Icc 0 1)) (hz1 : z 0 = z 1) (hx1 : x 0 = x 1)
    (h0 : ∀ t ∈ Icc (0 : ℝ) 1, P.evalEval (z t) (x t) = 0)
    (h1 : ∀ t ∈ Icc (0 : ℝ) 1, (derivative P).evalEval (z t) (x t) ≠ 0) :
    ∃ φ : ℝ → PlaneCurve P →ₐ[ℂ] ℂ,
      (∀ t ∈ Icc (0 : ℝ) 1, φ t (PlaneCurve.z P) = z t ∧ φ t (PlaneCurve.x P) = x t) ∧
      φ 0 = φ 1 ∧ ∀ f, DifferentiableOn ℝ (fun t => φ t f) (Icc 0 1) := by
  classical
  have hev : ∀ (Q : ℂ[X][X]) (a b : ℂ),
      eval₂ (aeval a : ℂ[X] →ₐ[ℂ] ℂ).toRingHom b Q = Q.evalEval a b := fun Q a b => by
    have : (aeval a : ℂ[X] →ₐ[ℂ] ℂ).toRingHom = evalRingHom a := by
      ext <;> simp
    rw [this, eval₂_evalRingHom]
  have hp : ∀ t : Icc (0 : ℝ) 1, ∃ φ : PlaneCurve P →ₐ[ℂ] ℂ,
      φ (PlaneCurve.z P) = z t ∧ φ (PlaneCurve.x P) = x t := fun t =>
    PlaneCurve.exists_point (z t) (x t) (by rw [hev, h0 t t.2])
      (by rw [hev]; exact (h1 t t.2).isUnit)
  choose ψ hψz hψx using hp
  let φ : ℝ → PlaneCurve P →ₐ[ℂ] ℂ := fun t => ψ (projIcc 0 1 zero_le_one t)
  have hφ : ∀ t ∈ Icc (0 : ℝ) 1, φ t (PlaneCurve.z P) = z t ∧ φ t (PlaneCurve.x P) = x t :=
    fun t ht => by
      have h : φ t = ψ ⟨t, ht⟩ := congrArg ψ (projIcc_of_mem zero_le_one ht)
      rw [h]
      exact ⟨hψz ⟨t, ht⟩, hψx ⟨t, ht⟩⟩
  have m0 := hφ 0 (left_mem_Icc.mpr zero_le_one)
  have m1 := hφ 1 (right_mem_Icc.mpr zero_le_one)
  refine ⟨φ, hφ, ?_, differentiableOn_point φ (hz.congr fun t ht => (hφ t ht).1)
    (hx.congr fun t ht => (hφ t ht).2)⟩
  have hzz : φ 0 (PlaneCurve.z P) = φ 1 (PlaneCurve.z P) := by rw [m0.1, m1.1, hz1]
  exact PlaneCurve.hom_ext_base hzz (by rw [m0.2, m1.2, hx1])

end QOU.Transcendental.BringsSurface
