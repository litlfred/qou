/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Weighted traces of `T₃²` and `Q²` on one generation: when the ratio stays `3/8`

Pre-fibre `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `ℝ`). Every proof is
`ring` or `linear_combination`; `q⁻¹` is a ring element `qi` with `q * qi = 1`.

## Setting

The generation is `16 = Λ⁰5 ⊕ Λ²5 ⊕ Λ⁴5 = 1 ⊕ 10 ⊕ 5̄`, with the charges of
`QOU.EightfoldWay.NeutralLeptonFixesCharges` at `α = 1/6`. All charges are cleared by `36`, so
`36 T₃²` and `36 Q²` are integers on every state:

| SM multiplet | states | `36 T₃²` | `36 Q²` |
|---|---|---|---|
| `Q_L = (3,2)` | `u` ×3, `d` ×3 | `9`, `9` | `16`, `4` |
| `L = (1,2)` | `ν`, `e` | `9`, `9` | `0`, `36` |
| `u^c = (3̄,1)` | ×3 | `0` | `16` |
| `d^c = (3̄,1)` | ×3 | `0` | `4` |
| `e^c`, `ν^c` | | `0`, `0` | `36`, `0` |

A weighted trace gives each state a weight in a commutative ring `R`. Here the weights are:

* `a` on the upper member (`T₃ = +1/2`) of every weak doublet and `b` on the lower member;
* `s` on every weak singlet;
* each colour triplet gets total colour weight `γ`, spread over its three colours in any way.
  This is enough because the charges do not depend on colour. Classically `γ = 3`.

The classical trace is `a = b = s = 1`, `γ = 3`, giving `8·72 = 3·192`, i.e. `3/8`.

## What is proved

* `gut_class_three_eighths`: any weight that is constant on each `SU(5)` summand
  (`1`, `10`, `5̄`) keeps the ratio at `3/8`. That covers per-level Markov normalisation,
  Jucys–Murphy content products, ribbon twists, and everything of the form `tr(A·z)` with `z` in the
  Hecke-side commutant.
* `deviation_eq`: the general deviation `8·Tr_w(36T₃²) − 3·Tr_w(36Q²)`, as a polynomial.
* `normalised_states_three_eighths`: when colour is normalised (`γ = 3`), the deviation is
  `144·(a + b − 2s)`. So the **isospin asymmetry `a − b` drops out**. This is the
  `SU(2)²·U(1)_Y` anomaly cancellation `3·(1/6) + 1·(−1/2) = 0`. Any state that is normalised per
  doublet (`a + b = 2s`) gives `3/8` for every `q`. That covers the Haar/KMS state of `O_q(SU(2))`
  (`a = 2q⁻¹/[2]_q`, `b = 2q/[2]_q`) and of `O_q(SU(3))`.
* `isospin_blind_deviation`: when `a = b = s`, the deviation is `24·(γ − 3)·s`. So a categorical
  colour weight `γ = [3]_q ≠ 3` is exactly what moves the ratio.
* `qdim_reweighting_deviation`: for the quantum-dimension reweighting (`γ = [3]_q`,
  `a = b = [2]_q`, `s = 2`, with `q·q⁻¹ = 1`), `q³ · deviation = 12 (q−1)² (7q⁴+4q³+18q²+4q+7)`.
  This is nonzero for `q ≠ 1` in an ordered field, so this trace is a genuine `q`-deformation.

No measured value enters.

-- Ref: [georgi-glashow1974] Phys. Rev. Lett. 32 (1974) 438–441
-/

namespace QOU.StandardModel.WeinbergQTraceNoGo

variable {R : Type*} [CommRing R]

/-- `Tr_w(36 T₃²)` on the 16, with colour-triplet total weight `γ`, upper/lower doublet weights
`a`, `b`. Terms: `Q_L` (coloured doublet), `L` (colourless doublet). Singlets carry `T₃ = 0`. -/
def trT3sq36 (γ a b : R) : R :=
  γ * (9 * a + 9 * b) + (9 * a + 9 * b)

/-- `Tr_w(36 Q²)` on the 16. Terms in order: `Q_L` (`u`: 16, `d`: 4), `L` (`ν`: 0, `e`: 36),
`u^c` (16), `d^c` (4), `e^c` (36), `ν^c` (0). -/
def trQsq36 (γ a b s : R) : R :=
  γ * (16 * a + 4 * b) + (0 * a + 36 * b) + γ * (16 * s) + γ * (4 * s) + 36 * s + 0 * s

/-- **SU(5)-class weights keep `3/8`.** Weights `w₁, w₁₀, w₅̄` on the three `SU(5)` summands:
`Tr(36T₃²) = 54 w₁₀ + 18 w₅̄` and `Tr(36Q²) = 144 w₁₀ + 48 w₅̄`. The singlet `1` has
`T₃ = Q = 0`. -/
theorem gut_class_three_eighths (w₁ w₁₀ w₅ : R) :
    8 * (0 * w₁ + 54 * w₁₀ + 18 * w₅) = 3 * (0 * w₁ + 144 * w₁₀ + 48 * w₅) := by
  ring

/-- **General deviation.** `8·Tr_w(36T₃²) − 3·Tr_w(36Q²)`. -/
theorem deviation_eq (γ a b s : R) :
    8 * trT3sq36 γ a b - 3 * trQsq36 γ a b s =
      12 * ((2 * γ + 6) * a + (5 * γ - 3) * b - (5 * γ + 9) * s) := by
  unfold trT3sq36 trQsq36; ring

/-- **Anomaly cancellation kills the isospin asymmetry.** With colour normalised (`γ = 3`), the
deviation depends only on `a + b − 2s`. -/
theorem colour_normalised_deviation (a b s : R) :
    8 * trT3sq36 3 a b - 3 * trQsq36 3 a b s = 144 * (a + b - 2 * s) := by
  unfold trT3sq36 trQsq36; ring

/-- **Normalised states give `3/8` for every `q`** (Haar/KMS of `O_q(SU(2))`, `O_q(SU(3))`). -/
theorem normalised_states_three_eighths (a b s : R) (h : a + b = 2 * s) :
    8 * trT3sq36 3 a b = 3 * trQsq36 3 a b s := by
  unfold trT3sq36 trQsq36; linear_combination 144 * h

/-- **Colour weight is the only lever when isospin is blind.** With `a = b = s`, the deviation is
`24 (γ − 3) s`. -/
theorem isospin_blind_deviation (γ s : R) :
    8 * trT3sq36 γ s s - 3 * trQsq36 γ s s s = 24 * (γ - 3) * s := by
  unfold trT3sq36 trQsq36; ring

/-- **Quantum-dimension reweighting is `q`-dependent.** Take `γ = [3]_q = q² + 1 + q⁻²`,
`a = b = [2]_q = q + q⁻¹` and `s = 2`. These are the `U_q(sl₃) × U_q(sl₂)` categorical dimensions,
with the overall factor 2 cleared. Then `q³ ·` deviation `= 12 (q − 1)² (7q⁴ + 4q³ + 18q² + 4q + 7)`.
-/
theorem qdim_reweighting_deviation (q qi : R) (h : q * qi = 1) :
    q ^ 3 * (8 * trT3sq36 (q ^ 2 + 1 + qi ^ 2) (q + qi) (q + qi)
        - 3 * trQsq36 (q ^ 2 + 1 + qi ^ 2) (q + qi) (q + qi) 2) =
      12 * (q - 1) ^ 2 * (7 * q ^ 4 + 4 * q ^ 3 + 18 * q ^ 2 + 4 * q + 7) := by
  unfold trT3sq36 trQsq36
  linear_combination
    (84 * q ^ 4 + 84 * q ^ 3 * qi + 84 * q ^ 2 * qi ^ 2 - 120 * q ^ 2 * qi + 204 * q ^ 2
      + 84 * q * qi - 120 * q + 84) * h

end QOU.StandardModel.WeinbergQTraceNoGo
