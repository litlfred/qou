/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ZeroSet

/-!
# The points where the elliptic coordinates are not regular

Archimedean step: T3 `BringSetup.exists_excluded`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open BringEllipticQuotients

namespace RiemannSurfaceField

/-- Near each point of the curve, the coordinates `x₄`, `b` and `y` are nonzero, except perhaps at
the point. -/
theorem BringSetup.exists_excluded {X : CompactRiemannSurface} (B : BringSetup X) :
    ∃ S : Set X.X, (∀ p, ∀ᶠ x in 𝓝[≠] p, x ∉ S) ∧
      ∀ x ∉ S, B.F x x 4 ≠ 0 ∧ cb (B.F x x) ≠ 0 ∧ cy (B.F x x) ≠ 0 := by
  refine ⟨{x | B.F x x 4 = 0 ∨ cb (B.F x x) = 0 ∨ cy (B.F x x) = 0}, fun p => ?_, fun x hx => ?_⟩
  · have h0 : (1 : ℂ) ≠ 0 := one_ne_zero
    filter_upwards [B.eventually_lin_ne (a := ![0, 0, 0, 0, 1]) (fun h => h0 (h 4 0)) p,
      B.eventually_lin_ne (a := ![1, 1, -1, -1, 0]) (fun h => h0 (h 0 4)) p,
      B.eventually_lin_ne (a := ![1, -1, 0, 0, 0]) (fun h => h0 (h 0 4)) p,
      B.eventually_lin_ne (a := ![0, 0, 1, -1, 0]) (fun h => h0 (h 2 4)) p] with x h1 h2 h3 h4
    simp only [Fin.sum_univ_five, Matrix.cons_val, zero_mul, one_mul, zero_add, add_zero, neg_mul,
      ← sub_eq_add_neg] at h1 h2 h3 h4
    rintro (h | h | h)
    · exact h1 h
    · exact h2 h
    · exact mul_ne_zero h3 h4 h
  · exact ⟨fun h => hx (Or.inl h), fun h => hx (Or.inr (Or.inl h)), fun h => hx (Or.inr (Or.inr h))⟩

end RiemannSurfaceField
