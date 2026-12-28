import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.Linear

/-!
# Extension from a strip by a recurrence of order `n`, definitions

A function `F(ζ, b)`, analytic for `l(b) < Re ζ < u(b)`, with
`F(ζ + nβ) = ∑_{k < n} a_k(ζ) F(ζ + kβ)` wherever all points lie in the strip. `MathlibExt.StripRecursion` is the case
of order two with a symmetric strip.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.StripRecursionN

noncomputable section

/-- One widening of the strip `l < Re ζ < u` to the right. -/
def widen (n : ℕ) (β : ℂ → ℂ) (a : ℕ → ℂ → ℂ → ℂ) (u : ℂ → ℝ) (F : ℂ → ℂ → ℂ) (ζ b : ℂ) : ℂ :=
  if ζ.re < u b then F ζ b
  else ∑ k ∈ Finset.range n, a k (ζ - n * β b) b * F (ζ - n * β b + k * β b) b

/-- The data of the recurrence on the strip `l < Re ζ < u`. -/
structure Good (n : ℕ) (B : Set ℂ) (β : ℂ → ℂ) (a : ℕ → ℂ → ℂ → ℂ) (l u : ℂ → ℝ) (F : ℂ → ℂ → ℂ) : Prop where
  contl : ∀ b ∈ B, ContinuousAt l b
  contu : ∀ b ∈ B, ContinuousAt u b
  wide : ∀ b ∈ B, l b + n * (β b).re < u b
  an : ∀ ζ, ∀ b ∈ B, l b < ζ.re → ζ.re < u b → AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2) (ζ, b)
  step : ∀ ζ, ∀ b ∈ B, l b < ζ.re → ζ.re + n * (β b).re < u b →
    F (ζ + n * β b) b = ∑ k ∈ Finset.range n, a k ζ b * F (ζ + k * β b) b

/-- The function after `m` widenings. -/
def iter (n : ℕ) (β : ℂ → ℂ) (a : ℕ → ℂ → ℂ → ℂ) (u : ℂ → ℝ) (F : ℂ → ℂ → ℂ) : ℕ → ℂ → ℂ → ℂ
  | 0 => F
  | m + 1 => widen n β a (fun b => u b + m * (β b).re) (iter n β a u F m)

end

end Complex.StripRecursionN
