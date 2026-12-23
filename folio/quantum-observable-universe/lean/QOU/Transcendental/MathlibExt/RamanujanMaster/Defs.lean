/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Deriv
import Mathlib.Tactic

/-!
# Ramanujan's master theorem: hypotheses and notation

The hypotheses (`Admissible`), the integrand with its poles written out (`R`), and the constants of the
estimates.

Archimedean step: T3 `Admissible.basic`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open Set

/-- The hypotheses of Ramanujan's master theorem: `φ` is holomorphic on `Re z > -δ` and
`‖φ(z)‖ ≤ C e^{P Re z + A |Im z|}` there, with `A < π/2`. -/
structure Admissible (φ : ℂ → ℂ) (A P C δ : ℝ) : Prop where
  lt : A < Real.pi / 2
  pos : 0 < δ
  diff : DifferentiableOn ℂ φ {z | -δ < z.re}
  bound : ∀ z : ℂ, -δ < z.re → ‖φ z‖ ≤ C * Real.exp (P * z.re + A * |z.im|)

/-- An angle between `max A 0` and `π/2`. -/
noncomputable def angle (A : ℝ) : ℝ := (max A 0 + Real.pi / 2) / 2

/-- `Γ(s) φ(-s) x^{-s}` with poles written out: `Γ(s+m)/(s(s+1)⋯(s+k-1)) φ(-s) x^{-s}`. For `m = k` this is
`Γ(s) φ(-s) x^{-s}`; for `m = k + 1` it is that function times `s + k`, without the pole at `-k`. -/
noncomputable def R (φ : ℂ → ℂ) (x : ℝ) (m k : ℕ) (s : ℂ) : ℂ :=
  Gamma (s + m) / (∏ j ∈ Finset.range k, (s + j)) * (φ (-s) * (x : ℂ) ^ (-s))

/-- The decay constant of `Γ` at real part `σ`. -/
noncomputable def cG (A σ : ℝ) : ℝ := Real.cos (angle A) ^ (-σ) * Real.Gamma σ

/-- The bound for `R φ x n n` on the line `Re s = σ`. -/
noncomputable def M (A P C σ : ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  (cG A (σ + n) * (C * Real.exp (-(P * σ))) * x ^ (-σ)) / (∏ j ∈ Finset.range n, |σ + j|)

/-- The elementary facts used in every estimate. -/
theorem Admissible.basic {φ : ℂ → ℂ} {A P C δ : ℝ} (H : Admissible φ A P C δ) :
    0 ≤ C ∧ 0 ≤ angle A ∧ angle A < Real.pi / 2 ∧ 0 < angle A - A ∧ 0 < Real.cos (angle A) := by
  have hpi := Real.pi_pos
  have h1 : 0 ≤ angle A := by
    unfold angle; have := le_max_right A 0; positivity
  have h2 : angle A < Real.pi / 2 := by
    unfold angle; have := max_lt H.lt (by positivity : (0 : ℝ) < Real.pi / 2); linarith
  refine ⟨?_, h1, h2, ?_, Real.cos_pos_of_mem_Ioo ⟨by linarith, h2⟩⟩
  · have := (norm_nonneg _).trans (H.bound 0 (by simpa using H.pos))
    simpa using this
  · unfold angle; have := le_max_left A 0; have := H.lt; linarith

end Complex.RamanujanMaster
