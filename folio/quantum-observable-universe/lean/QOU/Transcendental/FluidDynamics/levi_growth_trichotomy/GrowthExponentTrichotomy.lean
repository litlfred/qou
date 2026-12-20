import QOU.Core.GrowthExponentTrichotomy
import Mathlib.Data.Real.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Order.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-!
# `levi_growth_trichotomy`, step 1 of 3: `growthExponent_trichotomy`

Split from `QOU.Transcendental.FluidDynamics.levi_growth_trichotomy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `levi_growth_trichotomy.lean`.

Archimedean step: T3 growthExponent_trichotomy
-/

namespace QOU.FluidDynamics

/-! ### The elementary facts

Every exponent in `[0, 1]` is `0`, in the open window, or `1`. This is
ordered-field trichotomy, unconditional, stated on a bare real. -/

/-! ### The growth-exponent carrier

Not a conjecture: `GrowthExponent a` is the data of a positive real sequence
together with its exponent `limsup_κ log a_κ / log κ`, assumed to lie in
`[0, 1]`. It carries no Levi or blow-up content. -/

/-- A positive real sequence `seq` with growth exponent
    `beta = limsup_κ log seq(κ) / log κ ∈ [0, 1]`, the `limsup` written out
    without `Filter` as `beta_upper` / `beta_lower`.

    Formerly `LeviGrowthTrichotomy`, with `seq` read as the Levi condition
    number and two branch fields; both readings and both fields are withdrawn
    (file docstring). -/
structure GrowthExponent where
  /-- The sequence `a_κ`. -/
  seq : ℕ → ℝ
  /-- Positivity — without it `log a_κ` is meaningless. -/
  seq_pos : ∀ κ : ℕ, 0 < seq κ
  /-- Growth exponent `β = limsup_κ log a_κ / log κ`. -/
  beta : ℝ
  /-- **Bounded-rate regime:** `0 ≤ β ≤ 1`. -/
  beta_mem : 0 ≤ beta ∧ beta ≤ 1
  /-- **`beta` is an upper exponent:** for every `ε > 0`, `a_κ ≤ κ^(β+ε)` for
      all large `κ`. -/
  beta_upper : ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ κ : ℕ, N ≤ κ →
    seq κ ≤ (κ : ℝ) ^ (beta + ε)
  /-- **…and it is attained:** for every `ε > 0`, `κ^(β-ε) ≤ a_κ` for
      infinitely many `κ`. Upper and lower together say exactly
      `limsup_κ log a_κ / log κ = β`. -/
  beta_lower : ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ κ : ℕ, N ≤ κ ∧
    (κ : ℝ) ^ (beta - ε) ≤ seq κ

/-- Structure-level form of `beta_trichotomy`. -/
theorem growthExponent_trichotomy (T : GrowthExponent) :
    T.beta = 0 ∨ (0 < T.beta ∧ T.beta < 1) ∨ T.beta = 1 :=
  beta_trichotomy T.beta_mem.1 T.beta_mem.2

end QOU.FluidDynamics
