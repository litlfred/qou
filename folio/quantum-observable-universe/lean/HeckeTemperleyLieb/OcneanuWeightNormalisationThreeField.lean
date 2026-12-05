/-
# Weighted normalisation `Σ_λ d_λ w_λ = 1` at `n = 3`, over a generic field

`JonesMarkovSumCounterexample` proves that the **unweighted** sum `Σ_λ y_λ = 1` is false, and
its docstring names the weighted form `Σ_λ y_λ · d_λ` as the real normalisation while leaving
it unproved there. `OcneanuWeightMarkov3.ocneanuWeight_normalisation_three` proves the weighted
form at `n = 3`, but over `ℝ` (with `q² ≠ 1`), because it routes through the `ℝ`-valued
`markovWeight0/1/2`.

This module proves the same identity directly from the closed form `ocneanuWeight`, over a
generic `[Field R]` (AGENTS §7c), with the three hook denominators as the only hypotheses:

`w_{(3)}(q,z) + 2·w_{(2,1)}(q,z) + w_{(1³)}(q,z) = 1`

for every `z`. The coefficients `1, 2, 1` are the dimensions `d_λ` of the three irreducibles of
`H₃(q)` (the number of standard tableaux of each shape); they are written as literals, as in the
`ℝ` theorem. Equivalently `tr_M(1) = 1` on `H₃(q)`. The general-`n` statement is proved
elsewhere (`OcneanuMarkovTraceEveryZ`); this file is the `n = 3` instance with no ordering.

What is NOT claimed: nothing here says which `z` is canonical; the identity holds for all `z`.

References: Jones (1987) `[jones1987]`, Wenzl (1988) `[wenzl1988]` Lemma 3.2.
-/
import HeckeTemperleyLieb.OcneanuWeight

set_option autoImplicit false

namespace QOU.SchurWeyl.NormalisationThreeField

open QOU.SchurWeyl YoungDiagram

private theorem hook_three :
    hookLength (ofRowLens [3] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [3] (by decide)) (0, 1) = 2 ∧
      hookLength (ofRowLens [3] (by decide)) (0, 2) = 1 := by decide

private theorem hook_twoOne :
    hookLength (ofRowLens [2, 1] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [2, 1] (by decide)) (0, 1) = 1 ∧
      hookLength (ofRowLens [2, 1] (by decide)) (1, 0) = 1 := by decide

private theorem hook_oneCubed :
    hookLength (ofRowLens [1, 1, 1] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [1, 1, 1] (by decide)) (1, 0) = 2 ∧
      hookLength (ofRowLens [1, 1, 1] (by decide)) (2, 0) = 1 := by decide

variable {R : Type*} [Field R]

/-- Closed form of `w_{(3)}`. -/
theorem ocneanuWeight_three (q z : R) :
    ocneanuWeight q z (ofRowLens [3] (by decide))
      = ((q ^ 2 - 1 - q * z + q * z) * (q ^ 2 - 1 - q * z + q ^ 3 * z)
          * (q ^ 2 - 1 - q * z + q ^ 5 * z))
        / ((q ^ 6 - 1) * (q ^ 4 - 1) * (q ^ 2 - 1)) := by
  obtain ⟨k0, k1, k2⟩ := hook_three
  rw [ocneanuWeight,
    show (ofRowLens [3] (by decide : _)).cells = {(0, 0), (0, 1), (0, 2)} from by decide]
  simp [Finset.prod_insert, k0, k1, k2, mul_assoc]

/-- Closed form of `w_{(2,1)}`. -/
theorem ocneanuWeight_twoOne (q z : R) :
    ocneanuWeight q z (ofRowLens [2, 1] (by decide))
      = ((q ^ 2 - 1 - q * z + q * z) * (q ^ 2 - 1 - q * z + q ^ 3 * z)
          * (q ^ 2 * (q ^ 2 - 1 - q * z) + q * z))
        / ((q ^ 6 - 1) * (q ^ 2 - 1) * (q ^ 2 - 1)) := by
  obtain ⟨k0, k1, k2⟩ := hook_twoOne
  rw [ocneanuWeight,
    show (ofRowLens [2, 1] (by decide : _)).cells = {(0, 0), (0, 1), (1, 0)} from by decide]
  simp [Finset.prod_insert, k0, k1, k2, mul_assoc]

/-- Closed form of `w_{(1³)}`. -/
theorem ocneanuWeight_oneCubed (q z : R) :
    ocneanuWeight q z (ofRowLens [1, 1, 1] (by decide))
      = ((q ^ 2 - 1 - q * z + q * z) * (q ^ 2 * (q ^ 2 - 1 - q * z) + q * z)
          * (q ^ 4 * (q ^ 2 - 1 - q * z) + q * z))
        / ((q ^ 6 - 1) * (q ^ 4 - 1) * (q ^ 2 - 1)) := by
  obtain ⟨k0, k1, k2⟩ := hook_oneCubed
  rw [ocneanuWeight,
    show (ofRowLens [1, 1, 1] (by decide : _)).cells = {(0, 0), (1, 0), (2, 0)} from by decide]
  simp [Finset.prod_insert, k0, k1, k2, mul_assoc]

/-- **Weighted normalisation at `n = 3`, generic field.** For every `z`,
`w_{(3)} + 2·w_{(2,1)} + w_{(1³)} = 1`, provided the hook denominators `q² − 1`, `q⁴ − 1`,
`q⁶ − 1` are nonzero. -/
theorem ocneanuWeight_normalisation_three_field (q z : R)
    (h2 : q ^ 2 - 1 ≠ 0) (h4 : q ^ 4 - 1 ≠ 0) (h6 : q ^ 6 - 1 ≠ 0) :
    ocneanuWeight q z (ofRowLens [3] (by decide))
        + 2 * ocneanuWeight q z (ofRowLens [2, 1] (by decide))
        + ocneanuWeight q z (ofRowLens [1, 1, 1] (by decide)) = 1 := by
  rw [ocneanuWeight_three, ocneanuWeight_twoOne, ocneanuWeight_oneCubed]
  field_simp
  ring

end QOU.SchurWeyl.NormalisationThreeField
