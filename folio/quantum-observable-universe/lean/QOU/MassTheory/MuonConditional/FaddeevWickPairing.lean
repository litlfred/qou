/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md
-/
/-
ring identities behind round 2 of the muon conditional
(Faddeev readout, real/unitary pairing), 2026-12-18. Any commutative ring; no ℝ, no division.
Variable `s` stands for u² (the square of the chart variable); the Wick map is `s ↦ -s`.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.MassTheory.MuonConditional.FaddeevWickPairing

variable {R : Type*} [CommRing R]

/-- Inversion lemma at order ħ'² (L2): `Li₀(x) = x/(1 − x)`, stated without division as
`(1 − x)·L = x`. With `x·y = 1` and `(1 − y)·M = y`, the sum `L + M + 1` is killed by `1 − x`;
so where `1 − x` is not a zero divisor, `Li₀(1/x) = −1 − Li₀(x)` and the imaginary parts at
`|x| = 1` are opposite: the inversion-symmetrised readout equals the unpaired one. -/
theorem li_zero_inversion {x y L M : R} (hxy : x * y = 1)
    (hL : (1 - x) * L = x) (hM : (1 - y) * M = y) : (1 - x) * (L + M + 1) = 0 := by
  linear_combination hL - x * hM - (1 + M) * hxy

/-- The Wick pair (`s ↦ −s`) of a truncated readout `1 + a s + b s²`, arithmetic form:
the sum is `2(1 + b s²)`; the `s` (= ħ²) term cancels for every `a`. -/
theorem wick_arith (a b s : R) :
    (1 + a * s + b * s ^ 2) + (1 + a * (-s) + b * (-s) ^ 2) = 2 * (1 + b * s ^ 2) := by
  ring

/-- Geometric form: `S² = f(s)·f(−s) = 1 + (2b − a²)s² + b²s⁴`. The `s²` coefficient of `S`
is `b − a²/2`, so the geometric pair differs from the arithmetic one by `−a²/2` at order ħ⁴. -/
theorem wick_geom (a b s : R) :
    (1 + a * s + b * s ^ 2) * (1 + a * (-s) + b * (-s) ^ 2)
      = 1 + (2 * b - a ^ 2) * s ^ 2 + b ^ 2 * s ^ 4 := by
  ring

/-- Chart dependence: if the Faddeev parameter is `h = u − γu³` (odd chart, to this order),
then `h² = u² − 2γu⁴ + γ²u⁶`. Feeding this into `1 + a h² + b h⁴` moves the surviving `u⁴`
coefficient from `b` to `b − 2aγ`: the order-ħ⁴ value of any Wick pair depends on the chart
through `aγ`, which is of the same size as `b` for the 4₁ readout. -/
theorem chart_square (u γ : R) : (u - γ * u ^ 3) ^ 2 = u ^ 2 - 2 * γ * u ^ 4 + γ ^ 2 * u ^ 6 := by
  ring

theorem chart_shift (a b u γ : R) :
    a * (u - γ * u ^ 3) ^ 2 + b * (u - γ * u ^ 3) ^ 4
      = a * u ^ 2 + (b - 2 * a * γ) * u ^ 4
        + (a * γ ^ 2 - 4 * b * γ) * u ^ 6 + 6 * b * γ ^ 2 * u ^ 8
        - 4 * b * γ ^ 3 * u ^ 10 + b * γ ^ 4 * u ^ 12 := by
  ring

/-- The 4₁ numbers, cleared of `√3/V`: with `a = −1/24`, `b = −7/2880` (units of `√3/V`),
`2880·(b − a·γ·2)` for `γ = 0, 1/24, −1/12` (charts ħ', 2 sinh(ħ'/2), 2 tanh(ħ'/2)) is
`−7, +3, −27`: the corpus Wick chart `z = 2 sinh(ħ'/2)` flips the sign of the arithmetic pair. -/
theorem fortyone_u4_coefficients :
    (-7 : ℤ) - 2 * (-120) * 0 = -7 ∧
    (-7 * 24 : ℤ) - 2 * (-120) * 1 = 3 * 24 ∧
    (-7 * 12 : ℤ) - 2 * (-120) * (-1) = -27 * 12 := by
  norm_num

end QOU.MassTheory.MuonConditional.FaddeevWickPairing
