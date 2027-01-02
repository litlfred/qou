/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Flat sections of the line bundle of Kirk and Klassen

Archimedean step: T3 `isFlatSection_shift`
-/

set_option autoImplicit false

open Complex

namespace MathlibExt.MurakamiYokota

/-- **The variation formula of Kirk and Klassen.** The representations of the fundamental group of a
torus in `SL(2; ℂ)` with the eigenvalues `exp (2πiα)` and `exp (2πiβ)` have a line bundle, with
classes `[α, β; z]`. The Chern–Simons invariant of a path of representations of a manifold with a
torus as boundary is a section over the path, with `z'/z = 8πi (β α' - α β')`. -/
def IsFlatSection (α β z : ℂ → ℂ) (u : ℂ) : Prop :=
  DifferentiableAt ℂ α u ∧ DifferentiableAt ℂ β u ∧
    HasDerivAt z (8 * Real.pi * I * (β u * deriv α u - α u * deriv β u) * z u) u

/-- The variation formula is compatible with the identifications which define the line bundle:
`[α, β; z] = [α + m/2, β + n/2; z exp (4πi (nα - mβ))]` and `[α, β; z] = [-α, -β; z]`. -/
theorem isFlatSection_shift {α β z : ℂ → ℂ} {u : ℂ} (h : IsFlatSection α β z u) (m n : ℤ) :
    IsFlatSection (fun t => α t + m / 2) (fun t => β t + n / 2)
      (fun t => z t * exp (4 * Real.pi * I * (n * α t - m * β t))) u ∧
    IsFlatSection (fun t => -α t) (fun t => -β t) z u := by
  obtain ⟨ha, hb, hz⟩ := h
  refine ⟨⟨ha.add_const _, hb.add_const _, ?_⟩, ha.neg, hb.neg, ?_⟩
  · rw [deriv_add_const, deriv_add_const]
    refine (hz.mul (((ha.hasDerivAt.const_mul (n : ℂ)).sub
      (hb.hasDerivAt.const_mul (m : ℂ))).const_mul (4 * (Real.pi : ℂ) * I)).cexp).congr_deriv ?_
    simp only [Pi.sub_apply]
    ring
  · refine hz.congr_deriv ?_
    rw [deriv.fun_neg, deriv.fun_neg]
    ring

end MathlibExt.MurakamiYokota
