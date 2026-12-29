import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The Borel transform with several towers of singular points: definition

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **`B` is the Borel transform of `L`, and its singular points for `Im ζ > −A` are `a₁` and the points `c j + nωi`.**

* `L(−t)` has the asymptotic series `∑ b n (−t)ⁿ` as `t → 0+`;
* `B(ζ) = ∑ b (n+1) ζⁿ/n!` for `|ζ| < a`;
* for every `N`, up to a function that is holomorphic for `−A < Im ζ < ωN`, `2πi B` is the sum of `κ Φ₀(a₁ − ζ)` and of the
  translates `∓ p j n Φ j (±(ζ − c j − nωi))` with `n < N`, where the sign is `σ j`. -/
structure IsBorelSum {ι : Type*} [Fintype ι] (r A a a₁ ω : ℝ) (κ : ℂ) (L Φ₀ : ℂ → ℂ) (σ : ι → ℤˣ) (p : ι → ℕ → ℂ) (c : ι → ℂ)
    (Φ : ι → ℂ → ℂ) (b : ℕ → ℂ) (B : ℂ → ℂ) : Prop where
  /-- the asymptotic series -/
  asymptotic : ∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2), ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, b n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N
  /-- `B` is holomorphic on the disc -/
  diff : DifferentiableOn ℂ B (Metric.ball 0 a)
  /-- `B` is the Borel transform of the series -/
  hasSum : ∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => b (n + 1) * (ζ ^ n / n.factorial)) (B ζ)
  /-- the singular points -/
  eq_sum : ∀ N : ℕ, ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | -A < ζ.im ∧ ζ.im < ω * N} ∧
    ∀ ζ ∈ Metric.ball (0 : ℂ) a, ζ.im < ω * N →
      B ζ = H ζ + (2 * Real.pi * I)⁻¹ * (κ * Φ₀ (a₁ - ζ) -
        ∑ j, ∑ n ∈ Finset.range N, ((σ j : ℤ) : ℂ) * p j n * Φ j (((σ j : ℤ) : ℂ) * (ζ - (c j + (ω * n : ℝ) * I))))

end Complex.CauchyHeine
