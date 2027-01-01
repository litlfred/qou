import QOU.Transcendental.MathlibExt.PerronSum.IntegralLineEq
import Mathlib.Analysis.SpecialFunctions.JapaneseBracket
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Integrals along rays, in logarithmic coordinates: `strip_shift`

A step of `Strip`.

Archimedean step: T2 strip_shift
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- Moving a horizontal line of integration through a strip. -/
theorem strip_shift {Ψ : ℂ → ℂ} {a b C : ℝ} (hab : a ≤ b)
    (hd : ∀ ζ : ℂ, a ≤ ζ.im → ζ.im ≤ b → DifferentiableAt ℂ Ψ ζ)
    (hb : ∀ ζ : ℂ, a ≤ ζ.im → ζ.im ≤ b → ‖Ψ ζ‖ ≤ C * (1 + |ζ.re|) ^ (-2 : ℝ)) :
    ∫ x : ℝ, Ψ (x + a * I) = ∫ x : ℝ, Ψ (x + b * I) := by
  have key : ∀ c : ℝ, ∫ t : ℝ, Ψ (I * (c + t * I)) = ∫ x : ℝ, Ψ (x + c * I) := fun c => by
    rw [← integral_neg_eq_self]
    refine integral_congr_ae (.of_forall fun t => ?_)
    change Ψ _ = Ψ _
    congr 1
    push_cast
    linear_combination (-(t : ℂ)) * I_sq
  have h := PerronSum.integral_line_eq (H := fun s => Ψ (I * s)) (p := 2) (C := C) hab one_lt_two
    (fun s hs => by
      refine DifferentiableAt.differentiableWithinAt ?_
      exact (hd (I * s) (by simpa using hs.1) (by simpa using hs.2)).comp s
        (differentiableAt_id.const_mul I))
    (fun s h1 h2 => by simpa using hb (I * s) (by simpa using h1) (by simpa using h2))
  rw [← key a, ← key b]
  exact h

end MathlibExt.MedianSum
