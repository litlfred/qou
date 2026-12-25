/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.TranscendentalQuot

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `curve_functions`

Archimedean step: T3 `curve_functions`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section curve

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface)

variable {X}

variable (X)

/-- **The meromorphic functions on the Riemann surface of a projective curve.** Let `X` be the Riemann surface of a smooth connected
projective curve with the equations `I`. There are homogeneous coordinates `z` in the field of meromorphic functions on `X` that
satisfy the equations `I`, whose quotients generate the field over `ℂ`, and one of whose quotients is transcendental. The points of `X`
are the normalised discrete valuations of the field that are trivial on `ℂ`, by the order at a point. -/
theorem curve_functions {n : ℕ} {I : Set (MvPolynomial (Fin (n + 1)) ℂ)} (h : IsCurve X I) :
    ∃ z : Fin (n + 1) → MeroFun X.X, (∀ P ∈ I, aeval z P = 0) ∧
      IntermediateField.adjoin ℂ (Set.range fun p : Fin (n + 1) × Fin (n + 1) => z p.1 / z p.2) = ⊤ ∧
      (∃ i j, Transcendental ℂ (z i / z j)) ∧
      Function.Injective (fun p : X.X => MeroFun.ordAt p) ∧
      Set.range (fun p : X.X => MeroFun.ordAt p) = curvePoints ℂ (MeroFun X.X) := by
  obtain ⟨F, hF, hI⟩ := isEmbedding_of_isCurve X h
  obtain ⟨p⟩ := (inferInstance : Nonempty X.X)
  obtain ⟨i, l, hl, -, h1⟩ := hF.exists_order_one p
  obtain ⟨h2, h3, h4⟩ := hF.field_and_points
  refine ⟨fun i => hF.quot i l, aeval_eq_zero hF hI hl, ?_, ⟨i, l, ?_⟩, h3, h4⟩
  · simp only [hF.quot_div hl]
    exact h2
  · rw [hF.quot_div hl]
    exact transcendental_quot hF h1

end curve

end RiemannSurfaceField
