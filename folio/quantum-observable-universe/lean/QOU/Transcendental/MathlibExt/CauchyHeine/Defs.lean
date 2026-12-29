import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# `CauchyHeine`: definitions

The overview is in `CauchyHeine.lean`.

A disc of radius `r` is cut into the left half disc and the two right quarter discs, and a function is
given on each. The boundary integral has six pieces: the three arcs, and the rays `iℝ₊`, `−iℝ₊`, `ℝ₊`,
on which the weight is the difference of the two functions.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set

noncomputable section

/-- **Three sectorial functions with exponentially small differences.** `L` lives on the left half
disc, `U` and `D` on the upper and the lower right quarter discs, all without `0`. -/
structure Sectors (r A a : ℝ) (L U D : ℂ → ℂ) : Prop where
  /-- the radius is positive -/
  r_pos : 0 < r
  /-- the rates are positive -/
  A_pos : 0 < A
  /-- the rates are positive -/
  a_pos : 0 < a
  /-- `L` is holomorphic on the closed left half disc -/
  diffL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ
  /-- `U` is holomorphic on the closed upper right quarter disc -/
  diffU : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → 0 ≤ τ.im → DifferentiableAt ℂ U τ
  /-- `D` is holomorphic on the closed lower right quarter disc -/
  diffD : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → τ.im ≤ 0 → DifferentiableAt ℂ D τ
  /-- all three have at most a power growth at `0` -/
  tempered : ∃ (K : ℕ) (C : ℝ), ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r →
    (τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C) ∧ (0 ≤ τ.re → 0 ≤ τ.im → ‖τ ^ K * U τ‖ ≤ C) ∧
      (0 ≤ τ.re → τ.im ≤ 0 → ‖τ ^ K * D τ‖ ≤ C)
  /-- `L` is bounded on the negative axis -/
  bounded : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖L (-(t : ℂ))‖ ≤ C
  /-- the jump on `iℝ₊` -/
  jumpI : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖L (t * I) - U (t * I)‖ ≤ C * Real.exp (-(A / t))
  /-- the jump on `−iℝ₊` -/
  jumpNegI : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖D (-(t * I)) - L (-(t * I))‖ ≤ C * Real.exp (-(A / t))
  /-- the jump on `ℝ₊` -/
  jumpPos : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖U t - D t‖ ≤ C * Real.exp (-(a / t))

/-- The parameter intervals of the six pieces. -/
def dom (r : ℝ) : Fin 6 → Set ℝ :=
  ![Ioc (Real.pi / 2) (3 * Real.pi / 2), Ioc 0 (Real.pi / 2), Ioc (-(Real.pi / 2)) 0,
    Ioc 0 r, Ioc 0 r, Ioc 0 r]

/-- The points of the six pieces. -/
def node (r : ℝ) : Fin 6 → ℝ → ℂ :=
  ![fun θ => r * exp (θ * I), fun θ => r * exp (θ * I), fun θ => r * exp (θ * I),
    fun t => t * I, fun t => -(t * I), fun t => t]

/-- The weights of the six pieces. -/
def wt (r : ℝ) (L U D : ℂ → ℂ) : Fin 6 → ℝ → ℂ :=
  ![fun θ => L (r * exp (θ * I)) * (r * exp (θ * I) * I),
    fun θ => U (r * exp (θ * I)) * (r * exp (θ * I) * I),
    fun θ => D (r * exp (θ * I)) * (r * exp (θ * I) * I),
    fun t => (L (t * I) - U (t * I)) * I, fun t => (D (-(t * I)) - L (-(t * I))) * -I,
    fun t => U t - D t]

/-- The rate of decay of the weight on each piece. -/
def rate (A a : ℝ) : Fin 6 → ℝ := ![A, A, A, A, A, a]

/-- The integral over the boundary of the sector `α ≤ θ ≤ β`. -/
def sectorBdry (r α β : ℝ) (h : ℂ → ℂ) : ℂ :=
  (∫ ρ in (0 : ℝ)..r, h (ρ * exp (α * I)) * exp (α * I)) +
      (∫ θ in α..β, h (r * exp (θ * I)) * (r * exp (θ * I) * I)) -
      ∫ ρ in (0 : ℝ)..r, h (ρ * exp (β * I)) * exp (β * I)

/-- The boundary integral of `ψ` against the six weights. -/
def bdry (r : ℝ) (L U D ψ : ℂ → ℂ) : ℂ :=
  ∑ i, ∫ x in dom r i, wt r L U D i x * ψ (node r i x)

end

end Complex.CauchyHeine
