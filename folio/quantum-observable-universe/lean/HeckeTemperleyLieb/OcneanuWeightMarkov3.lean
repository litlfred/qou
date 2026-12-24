import HeckeTemperleyLieb.OcneanuWeight
import HeckeTemperleyLieb.OcneanuWeightBranching
import HeckeTemperleyLieb.HeckeMarkov3

/-!
# QOU.SchurWeyl.OcneanuWeightMarkov3 — the general-`n` weight reproduces the proved `n = 3` weights

`OcneanuWeight` defines the closed form `ocneanuWeight q z μ` over a generic `[Field R]`.  This file
evaluates it on the three Young diagrams of size `3` and checks it against `HeckeMarkov3`'s
`markovWeight0/1/2` — the weights that file *proves* satisfy the normalisation and both Markov
relations.  It also records the normalisation `Σ_λ d_λ w_λ = 1` at `n = 3` and at `n = 4`.

This is the derive-then-check step for the general-`n` formula: a wrong closed form fails here.
It is **not** a proof of the Markov property at general `n` — see `OcneanuWeight`'s docstring for
what is and is not claimed, and `computations/schurweyl/ocneanu_weight_general_n.py` for the
exact-arithmetic derivation and its out-of-sample validation through `n = 6`.

## Base ring (§7c)

Stated at `ℝ`, and deliberately separated from the generic definition: `ocneanuWeight` lives over a
field, and the denominator non-vanishing facts (`q² + 1 ≠ 0`, `q⁴ + q² + 1 ≠ 0`,
`q⁴ + 1 ≠ 0`) are discharged by `positivity`, which needs the ordering.  Over a general field those
would have to become hypotheses; nothing else here would change.

LaTeX label: `thm:ocneanu-weight-markov3`
-/

namespace QOU.SchurWeyl

open YoungDiagram

/-- Hook lengths of the one-cell diagram. -/
private theorem hook_one : hookLength (ofRowLens [1] (by decide)) (0, 0) = 1 := by decide

/-- Hook lengths of the row `(3)`: `3, 2, 1`. -/
private theorem hook_three :
    hookLength (ofRowLens [3] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [3] (by decide)) (0, 1) = 2 ∧
      hookLength (ofRowLens [3] (by decide)) (0, 2) = 1 := by decide

/-- Hook lengths of the hook `(2,1)`: `3, 1, 1`. -/
private theorem hook_twoOne :
    hookLength (ofRowLens [2, 1] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [2, 1] (by decide)) (0, 1) = 1 ∧
      hookLength (ofRowLens [2, 1] (by decide)) (1, 0) = 1 := by decide

/-- Hook lengths of the column `(1³)`: `3, 2, 1`. -/
private theorem hook_oneCubed :
    hookLength (ofRowLens [1, 1, 1] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [1, 1, 1] (by decide)) (1, 0) = 2 ∧
      hookLength (ofRowLens [1, 1, 1] (by decide)) (2, 0) = 1 := by decide

/-- `q² − 1 ≠ 0`, `q⁴ − 1 ≠ 0`, `q⁶ − 1 ≠ 0` — the hook denominators occurring at `n ≤ 3`. -/
private theorem hook_dens {q : ℝ} (hq2 : q ^ 2 ≠ 1) :
    q ^ 2 - 1 ≠ 0 ∧ q ^ 4 - 1 ≠ 0 ∧ q ^ 6 - 1 ≠ 0 ∧ q ^ 8 - 1 ≠ 0 := by
  have h2 : q ^ 2 - 1 ≠ 0 := sub_ne_zero_of_ne hq2
  have hp : (0:ℝ) < q ^ 2 + 1 := by positivity
  have hp' : (0:ℝ) < q ^ 4 + q ^ 2 + 1 := by positivity
  have hp'' : (0:ℝ) < q ^ 4 + 1 := by positivity
  have h4 : q ^ 4 - 1 ≠ 0 := by
    have h : q ^ 4 - 1 = (q ^ 2 - 1) * (q ^ 2 + 1) := by ring
    rw [h]; exact mul_ne_zero h2 (ne_of_gt hp)
  refine ⟨h2, h4, ?_, ?_⟩
  · have h : q ^ 6 - 1 = (q ^ 2 - 1) * (q ^ 4 + q ^ 2 + 1) := by ring
    rw [h]; exact mul_ne_zero h2 (ne_of_gt hp')
  · have h : q ^ 8 - 1 = (q ^ 4 - 1) * (q ^ 4 + 1) := by ring
    rw [h]; exact mul_ne_zero h4 (ne_of_gt hp'')

/-- The one-cell diagram: `w_{(1)} = 1`, the `n = 1` normalisation. -/
theorem ocneanuWeight_rowLens_one (q z : ℝ) (hq2 : q ^ 2 ≠ 1) :
    ocneanuWeight q z (ofRowLens [1] (by decide)) = 1 := by
  obtain ⟨h2, -, -, -⟩ := hook_dens hq2
  rw [ocneanuWeight,
    show (ofRowLens [1] (by decide : _)).cells = {(0, 0)} from by decide]
  norm_num [hook_one]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (1) * (mul_inv_cancel₀ h2)

/-- **`n = 3`, trivial block.**  The general-`n` closed form reproduces the proved
`markovWeight0`. -/
theorem ocneanuWeight_rowLens_three (q z : ℝ) (hq2 : q ^ 2 ≠ 1) :
    ocneanuWeight q z (ofRowLens [3] (by decide)) = markovWeight0 q z := by
  obtain ⟨h2, h4, h6, h8⟩ := hook_dens hq2
  obtain ⟨k0, k1, k2⟩ := hook_three
  have hp : (q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  have hp' : (q ^ 4 + q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  rw [ocneanuWeight, markovWeight0,
    show (ofRowLens [3] (by decide : _)).cells = {(0, 0), (0, 1), (0, 2)} from by decide]
  simp only [Ring.inverse_eq_inv']
  norm_num [k0, k1, k2]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((q*z + 1)*(q^3*z + q*z
      + 1)*(q^12*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^10*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^8*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹*(q ^ 4
      - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + (q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ + (q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹)) * (mul_inv_cancel₀ h2) + ((q ^ 2 - 1)⁻¹*(q - 1)*(q + 1)*(q*z + 1)*(q^3*z + q*z
      + 1)*(q^12*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^10*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^8*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹*(q ^ 4
      - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + (q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ + (q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹)) * (mul_inv_cancel₀ h4) + ((q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q - 1)^2*(q + 1)^2*(q^2
      + 1)*(q*z + 1)*(q^3*z + q*z + 1)*(q^12*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^10*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^8*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹*(q ^ 4
      - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + (q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ + (q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹)) * (mul_inv_cancel₀ h6)
      + (-(q ^ 2 - 1)⁻¹^2*(q ^ 4 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹^2*(q - 1)^6*(q + 1)^6*(q^2 + 1)*(q*z
      + 1)*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*z + q*z + 1)) * (mul_inv_cancel₀ hp)
      + (-(q ^ 2 - 1)⁻¹^2*(q ^ 4 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹^2*(q ^ 2 + 1)⁻¹*(q - 1)^6*(q + 1)^6*(q^2
      + 1)^2*(q*z + 1)*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*z + q*z + 1)) * (mul_inv_cancel₀ hp')

/-- **`n = 3`, two-dimensional block.**  The general-`n` closed form reproduces the proved
`markovWeight2`. -/
theorem ocneanuWeight_rowLens_twoOne (q z : ℝ) (hq2 : q ^ 2 ≠ 1) :
    ocneanuWeight q z (ofRowLens [2, 1] (by decide)) = markovWeight2 q z := by
  obtain ⟨h2, h4, h6, h8⟩ := hook_dens hq2
  obtain ⟨k0, k1, k2⟩ := hook_twoOne
  have hp' : (q ^ 4 + q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  rw [ocneanuWeight, markovWeight2,
    show (ofRowLens [2, 1] (by decide : _)).cells = {(0, 0), (0, 1), (1, 0)} from by decide]
  simp only [Ring.inverse_eq_inv']
  norm_num [k0, k1, k2]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q*(q - z)*(q*z + 1)*(q^2*(q ^ 2 - 1)⁻¹ - (q ^ 2 - 1)⁻¹
      + 1)*(q^10*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 2*q^8*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + q^6*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹ - q^4*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4
      + q ^ 2 + 1)⁻¹ + 3*q^4*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹
      + 2*q^2*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ + (q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹ + (q ^ 4 + q ^ 2 + 1)⁻¹)) * (mul_inv_cancel₀ h2)
      + (q*(q ^ 2 - 1)⁻¹^2*(q - 1)^2*(q + 1)^2*(q - z)*(q*z
      + 1)*(q^10*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 2*q^8*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + q^6*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹ - q^4*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4
      + q ^ 2 + 1)⁻¹ + 3*q^4*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹
      + 2*q^2*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ + (q ^ 2 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹ + (q ^ 4 + q ^ 2 + 1)⁻¹)) * (mul_inv_cancel₀ h6)
      + (-q*(q ^ 2 - 1)⁻¹^4*(q ^ 6 - 1)⁻¹^2*(q - 1)^6*(q + 1)^6*(q - z)*(q*z + 1)*(q^2 - q
      + 1)*(q^2 + q + 1)) * (mul_inv_cancel₀ hp')

/-- **`n = 3`, sign block.**  The general-`n` closed form reproduces the proved `markovWeight1`. -/
theorem ocneanuWeight_rowLens_oneCubed (q z : ℝ) (hq2 : q ^ 2 ≠ 1) :
    ocneanuWeight q z (ofRowLens [1, 1, 1] (by decide)) = markovWeight1 q z := by
  obtain ⟨h2, h4, h6, h8⟩ := hook_dens hq2
  obtain ⟨k0, k1, k2⟩ := hook_oneCubed
  have hp : (q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  have hp' : (q ^ 4 + q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  rw [ocneanuWeight, markovWeight1,
    show (ofRowLens [1, 1, 1] (by decide : _)).cells = {(0, 0), (1, 0), (2, 0)} from by decide]
  simp only [Ring.inverse_eq_inv']
  norm_num [k0, k1, k2]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^2*(q - z)*(q^3 - q^2*z - z)*(q^12*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6
      - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^10*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^8*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹*(q ^ 4
      - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + (q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ + (q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹)) * (mul_inv_cancel₀ h2) + (q^2*(q ^ 2 - 1)⁻¹*(q - 1)*(q
      + 1)*(q - z)*(q^3 - q^2*z - z)*(q^12*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^10*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^8*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹*(q ^ 4
      - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + (q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ + (q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹)) * (mul_inv_cancel₀ h4) + (q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q - 1)^2*(q
      + 1)^2*(q - z)*(q^2
      + 1)*(q^3 - q^2*z - z)*(q^12*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4
      + q ^ 2 + 1)⁻¹ - q^10*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4
      + q ^ 2 + 1)⁻¹ - q^8*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^6*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^4*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹
      + q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 3*q^2*(q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ - (q ^ 2 - 1)⁻¹*(q ^ 4
      - 1)⁻¹*(q ^ 6 - 1)⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + (q ^ 2 - 1)⁻¹*(q ^ 4 - 1)⁻¹*(q ^ 6 - 1)⁻¹ + (q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹)) * (mul_inv_cancel₀ h6)
      + (-q^2*(q ^ 2 - 1)⁻¹^2*(q ^ 4 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹^2*(q - 1)^6*(q + 1)^6*(q - z)*(q^2
      + 1)*(q^2 - q + 1)*(q^2 + q + 1)*(q^3 - q^2*z - z)) * (mul_inv_cancel₀ hp)
      + (-q^2*(q ^ 2 - 1)⁻¹^2*(q ^ 4 - 1)⁻¹^2*(q ^ 6 - 1)⁻¹^2*(q ^ 2 + 1)⁻¹*(q - 1)^6*(q
      + 1)^6*(q - z)*(q^2 + 1)^2*(q^2 - q + 1)*(q^2 + q
      + 1)*(q^3 - q^2*z - z)) * (mul_inv_cancel₀ hp')

/-! ### Normalisation `Σ_λ d_λ w_λ = 1`

The identity `tr_M(1) = 1`, since the identity's character in block `λ` is `d_λ`.  At `n = 3` this
is `markovWeights_one` transported along the three theorems above; at `n = 4` it is an
**out-of-sample** check on the closed form — the `n = 4` data pinned the framing monomial by a
different route (the branching identity plus the `q`-Jucys–Murphy Markov relations), and no `n = 4`
weight is asserted anywhere in this repository's Lean. -/

/-- **Normalisation at `n = 3`:** `w_{(3)} + 2 w_{(2,1)} + w_{(1³)} = 1`. -/
theorem ocneanuWeight_normalisation_three (q z : ℝ) (hq2 : q ^ 2 ≠ 1) :
    ocneanuWeight q z (ofRowLens [3] (by decide))
        + 2 * ocneanuWeight q z (ofRowLens [2, 1] (by decide))
        + ocneanuWeight q z (ofRowLens [1, 1, 1] (by decide)) = 1 := by
  rw [ocneanuWeight_rowLens_three q z hq2, ocneanuWeight_rowLens_twoOne q z hq2,
    ocneanuWeight_rowLens_oneCubed q z hq2, markovWeight0, markovWeight1, markovWeight2]
  simp only [Ring.inverse_eq_inv']
  have hp : (q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  have hp' : (q ^ 4 + q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-2*q^3*z*(q ^ 4 + q ^ 2 + 1)⁻¹ + 2*q^2*z^2*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 2*q^2*(q ^ 4 + q ^ 2 + 1)⁻¹ + 2*q*z*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 1) * (mul_inv_cancel₀ hp) + ((q ^ 2 + 1)⁻¹*(q^2 + 1)) * (mul_inv_cancel₀ hp')

/-- Hook lengths of the five partitions of `4`. -/
private theorem hook_four :
    hookLength (ofRowLens [4] (by decide)) (0, 0) = 4 ∧
      hookLength (ofRowLens [4] (by decide)) (0, 1) = 3 ∧
      hookLength (ofRowLens [4] (by decide)) (0, 2) = 2 ∧
      hookLength (ofRowLens [4] (by decide)) (0, 3) = 1 := by decide

private theorem hook_threeOne :
    hookLength (ofRowLens [3, 1] (by decide)) (0, 0) = 4 ∧
      hookLength (ofRowLens [3, 1] (by decide)) (0, 1) = 2 ∧
      hookLength (ofRowLens [3, 1] (by decide)) (0, 2) = 1 ∧
      hookLength (ofRowLens [3, 1] (by decide)) (1, 0) = 1 := by decide

private theorem hook_twoTwo :
    hookLength (ofRowLens [2, 2] (by decide)) (0, 0) = 3 ∧
      hookLength (ofRowLens [2, 2] (by decide)) (0, 1) = 2 ∧
      hookLength (ofRowLens [2, 2] (by decide)) (1, 0) = 2 ∧
      hookLength (ofRowLens [2, 2] (by decide)) (1, 1) = 1 := by decide

private theorem hook_twoOneOne :
    hookLength (ofRowLens [2, 1, 1] (by decide)) (0, 0) = 4 ∧
      hookLength (ofRowLens [2, 1, 1] (by decide)) (0, 1) = 1 ∧
      hookLength (ofRowLens [2, 1, 1] (by decide)) (1, 0) = 2 ∧
      hookLength (ofRowLens [2, 1, 1] (by decide)) (2, 0) = 1 := by decide

private theorem hook_oneFour :
    hookLength (ofRowLens [1, 1, 1, 1] (by decide)) (0, 0) = 4 ∧
      hookLength (ofRowLens [1, 1, 1, 1] (by decide)) (1, 0) = 3 ∧
      hookLength (ofRowLens [1, 1, 1, 1] (by decide)) (2, 0) = 2 ∧
      hookLength (ofRowLens [1, 1, 1, 1] (by decide)) (3, 0) = 1 := by decide

/-- **Normalisation at `n = 4`** (out of sample):
`w_{(4)} + 3 w_{(3,1)} + 2 w_{(2,2)} + 3 w_{(2,1,1)} + w_{(1⁴)} = 1`,
the coefficients being the standard-tableau dimensions `1, 3, 2, 3, 1`. -/
theorem ocneanuWeight_normalisation_four (q z : ℝ) (hq2 : q ^ 2 ≠ 1) :
    ocneanuWeight q z (ofRowLens [4] (by decide))
        + 3 * ocneanuWeight q z (ofRowLens [3, 1] (by decide))
        + 2 * ocneanuWeight q z (ofRowLens [2, 2] (by decide))
        + 3 * ocneanuWeight q z (ofRowLens [2, 1, 1] (by decide))
        + ocneanuWeight q z (ofRowLens [1, 1, 1, 1] (by decide)) = 1 := by
  obtain ⟨h2, h4, h6, h8⟩ := hook_dens hq2
  obtain ⟨a0, a1, a2, a3⟩ := hook_four
  obtain ⟨b0, b1, b2, b3⟩ := hook_threeOne
  obtain ⟨c0, c1, c2, c3⟩ := hook_twoTwo
  obtain ⟨d0, d1, d2, d3⟩ := hook_twoOneOne
  obtain ⟨e0, e1, e2, e3⟩ := hook_oneFour
  rw [ocneanuWeight, ocneanuWeight, ocneanuWeight, ocneanuWeight, ocneanuWeight,
    show (ofRowLens [4] (by decide : _)).cells = {(0, 0), (0, 1), (0, 2), (0, 3)} from by decide,
    show (ofRowLens [3, 1] (by decide : _)).cells = {(0, 0), (0, 1), (0, 2), (1, 0)} from by decide,
    show (ofRowLens [2, 2] (by decide : _)).cells = {(0, 0), (0, 1), (1, 0), (1, 1)} from by decide,
    show (ofRowLens [2, 1, 1] (by decide : _)).cells = {(0, 0), (0, 1), (1, 0), (2, 0)} from by decide,
    show (ofRowLens [1, 1, 1, 1] (by decide : _)).cells = {(0, 0), (1, 0), (2, 0), (3, 0)}
      from by decide]
  norm_num [a0, a1, a2, a3, b0, b1, b2, b3, c0, c1, c2, c3, d0, d1, d2, d3, e0, e1, e2, e3]
  have ea : (q ^ 2 - 1) * (q ^ 2 - 1)⁻¹ = 1 := mul_inv_cancel₀ h2
  have eb : (q ^ 4 - 1) * (q ^ 4 - 1)⁻¹ = 1 := mul_inv_cancel₀ h4
  have ec : (q ^ 6 - 1) * (q ^ 6 - 1)⁻¹ = 1 := mul_inv_cancel₀ h6
  have ed : (q ^ 8 - 1) * (q ^ 8 - 1)⁻¹ = 1 := mul_inv_cancel₀ h8
  generalize (q ^ 2 - 1)⁻¹ = a at ea ⊢
  generalize (q ^ 4 - 1)⁻¹ = b at eb ⊢
  generalize (q ^ 6 - 1)⁻¹ = c at ec ⊢
  generalize (q ^ 8 - 1)⁻¹ = d at ed ⊢
  linear_combination (3*a*b^2*c*d*q^23*z - 3*a*b^2*c*d*q^22*z^2 + 3*a*b^2*c*d*q^22 - 12*a*b^2*c*d*q^21*z + 9*a*b^2*c*d*q^20*z^2 - 9*a*b^2*c*d*q^20 + 18*a*b^2*c*d*q^19*z - 9*a*b^2*c*d*q^18*z^2 + 9*a*b^2*c*d*q^18 - 15*a*b^2*c*d*q^17*z + 6*a*b^2*c*d*q^16*z^2 - 6*a*b^2*c*d*q^16 + 12*a*b^2*c*d*q^15*z - 6*a*b^2*c*d*q^14*z^2 + 6*a*b^2*c*d*q^14 - 6*a*b^2*c*d*q^13*z - 6*a*b^2*c*d*q^11*z + 6*a*b^2*c*d*q^10*z^2 - 6*a*b^2*c*d*q^10 + 12*a*b^2*c*d*q^9*z - 6*a*b^2*c*d*q^8*z^2 + 6*a*b^2*c*d*q^8 - 15*a*b^2*c*d*q^7*z + 9*a*b^2*c*d*q^6*z^2 - 9*a*b^2*c*d*q^6 + 18*a*b^2*c*d*q^5*z - 9*a*b^2*c*d*q^4*z^2 + 9*a*b^2*c*d*q^4 - 12*a*b^2*c*d*q^3*z + 3*a*b^2*c*d*q^2*z^2 - 3*a*b^2*c*d*q^2 + 3*a*b^2*c*d*q*z + b^2*c*d*q^22 - 2*b^2*c*d*q^18 - b^2*c*d*q^16 + 2*b^2*c*d*q^12 + 2*b^2*c*d*q^10 - b^2*c*d*q^6 - 2*b^2*c*d*q^4 + b^2*c*d) * ea
    + (-3*a^2*b*c*d*q^21*z + 3*a^2*b*c*d*q^20*z^2 - 3*a^2*b*c*d*q^20 + 15*a^2*b*c*d*q^19*z - 12*a^2*b*c*d*q^18*z^2 + 12*a^2*b*c*d*q^18 - 33*a^2*b*c*d*q^17*z + 21*a^2*b*c*d*q^16*z^2 - 21*a^2*b*c*d*q^16 + 48*a^2*b*c*d*q^15*z - 27*a^2*b*c*d*q^14*z^2 + 27*a^2*b*c*d*q^14 - 60*a^2*b*c*d*q^13*z + 33*a^2*b*c*d*q^12*z^2 - 33*a^2*b*c*d*q^12 + 66*a^2*b*c*d*q^11*z - 33*a^2*b*c*d*q^10*z^2 + 33*a^2*b*c*d*q^10 - 60*a^2*b*c*d*q^9*z + 27*a^2*b*c*d*q^8*z^2 - 27*a^2*b*c*d*q^8 + 48*a^2*b*c*d*q^7*z - 21*a^2*b*c*d*q^6*z^2 + 21*a^2*b*c*d*q^6 - 33*a^2*b*c*d*q^5*z + 12*a^2*b*c*d*q^4*z^2 - 12*a^2*b*c*d*q^4 + 15*a^2*b*c*d*q^3*z - 3*a^2*b*c*d*q^2*z^2 + 3*a^2*b*c*d*q^2 - 3*a^2*b*c*d*q*z - a*b*c*d*q^20 + 3*a*b*c*d*q^19*z - 3*a*b*c*d*q^18*z^2 + 4*a*b*c*d*q^18 - 10*a*b*c*d*q^17*z + 7*a*b*c*d*q^16*z^2 - 6*a*b*c*d*q^16 + 11*a*b*c*d*q^15*z - 4*a*b*c*d*q^14*z^2 + 4*a*b*c*d*q^14 - 5*a*b*c*d*q^13*z + a*b*c*d*q^12*z^2 - a*b*c*d*q^12 + 3*a*b*c*d*q^11*z - 2*a*b*c*d*q^10*z^2 - 3*a*b*c*d*q^9*z + a*b*c*d*q^8*z^2 - a*b*c*d*q^8 + 5*a*b*c*d*q^7*z - 4*a*b*c*d*q^6*z^2 + 4*a*b*c*d*q^6 - 11*a*b*c*d*q^5*z + 7*a*b*c*d*q^4*z^2 - 6*a*b*c*d*q^4 + 10*a*b*c*d*q^3*z - 3*a*b*c*d*q^2*z^2 + 4*a*b*c*d*q^2 - 3*a*b*c*d*q*z - a*b*c*d + b*c*d*q^18 - b*c*d*q^14 - b*c*d*q^12 - b*c*d*q^10 + b*c*d*q^8 + b*c*d*q^6 + b*c*d*q^4 - b*c*d + c*d*q^14 - c*d*q^8 - c*d*q^6 + c*d) * eb
    + (-3*a^2*b*d*q^15*z + 3*a^2*b*d*q^14*z^2 - 3*a^2*b*d*q^14 + 15*a^2*b*d*q^13*z - 12*a^2*b*d*q^12*z^2 + 12*a^2*b*d*q^12 - 33*a^2*b*d*q^11*z + 21*a^2*b*d*q^10*z^2 - 21*a^2*b*d*q^10 + 45*a^2*b*d*q^9*z - 24*a^2*b*d*q^8*z^2 + 24*a^2*b*d*q^8 - 45*a^2*b*d*q^7*z + 21*a^2*b*d*q^6*z^2 - 21*a^2*b*d*q^6 + 33*a^2*b*d*q^5*z - 12*a^2*b*d*q^4*z^2 + 12*a^2*b*d*q^4 - 15*a^2*b*d*q^3*z + 3*a^2*b*d*q^2*z^2 - 3*a^2*b*d*q^2 + 3*a^2*b*d*q*z + d*q^8 - d) * ec
    + (-2*a*b^2*c*q^13*z + 2*a*b^2*c*q^12*z^2 - 2*a*b^2*c*q^12 + 10*a*b^2*c*q^11*z - 8*a*b^2*c*q^10*z^2 + 8*a*b^2*c*q^10 - 20*a*b^2*c*q^9*z + 12*a*b^2*c*q^8*z^2 - 12*a*b^2*c*q^8 + 20*a*b^2*c*q^7*z - 8*a*b^2*c*q^6*z^2 + 8*a*b^2*c*q^6 - 10*a*b^2*c*q^5*z + 2*a*b^2*c*q^4*z^2 - 2*a*b^2*c*q^4 + 2*a*b^2*c*q^3*z + 1) * ed

/-! ### Cross-check: the general two-row formula against the proved `n = 3` weight

`OcneanuWeightBranching.schurPrincipal_twoRow` gives the two-row weight at every `(m,k)` by a
telescoping of the hook-content product.  At `(m,k) = (2,1)` that general formula must reproduce
`markovWeight2`, which was proved independently against the Markov relations.  The chain below runs
through both — `markovWeight2 = ocneanuWeight (ofRowLens [2,1])` (the `n = 3` theorem), then the
bridge, then the general two-row closed form — so an off-by-one anywhere in the telescoping would
fail here. -/
theorem markovWeight2_conventionD (q : ℝ) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1) :
    markovWeight2 q (q ^ 3 / (q ^ 2 + 1)) = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  have hq21 : (q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  have hdiag : twoRow 2 1 (by omega) = ofRowLens [2, 1] (by decide) := rfl
  rw [← ocneanuWeight_rowLens_twoOne q (q ^ 3 / (q ^ 2 + 1)) hq2, ← hdiag,
    ocneanuWeight_conventionD_eq_schurPrincipal q hq hq21,
    schurPrincipal_twoRow (q ^ 2) hgen (by omega), card_twoRow]
  norm_num [Finset.sum_range_succ]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^2*(q ^ 2 + 1)⁻¹^2) * (mul_inv_cancel₀ hq21)


/-- **Direct `n = 3` Markov weight sum identity, Plancherel `(1, 0)` values, and `(1, 1/3)` values (`qou-bsec`).**
For every `q, z : ℝ`, `markovWeight0 q z + 2 * markovWeight2 q z + markovWeight1 q z = 1`,
at `(q, z) = (1, 0)` the weights equal `(1/6, 1/6, 1/3)`, and at `(q, z) = (1, 1/3)` they equal `(10/27, 1/27, 8/27)`. -/
theorem markovWeights_three_sum_and_classical_values (q z : ℝ) :
    markovWeight0 q z + 2 * markovWeight2 q z + markovWeight1 q z = 1 ∧
      markovWeight0 (1 : ℝ) 0 = 1 / 6 ∧
      markovWeight1 (1 : ℝ) 0 = 1 / 6 ∧
      markovWeight2 (1 : ℝ) 0 = 1 / 3 ∧
      markovWeight0 (1 : ℝ) (1 / 3) = 10 / 27 ∧
      markovWeight1 (1 : ℝ) (1 / 3) = 1 / 27 ∧
      markovWeight2 (1 : ℝ) (1 / 3) = 8 / 27 := by
  refine ⟨?_,
    by rw [markovWeight0]; norm_num [Ring.inverse_eq_inv'],
    by rw [markovWeight1]; norm_num [Ring.inverse_eq_inv'],
    by rw [markovWeight2]; norm_num [Ring.inverse_eq_inv'],
    by rw [markovWeight0]; norm_num [Ring.inverse_eq_inv'],
    by rw [markovWeight1]; norm_num [Ring.inverse_eq_inv'],
    by rw [markovWeight2]; norm_num [Ring.inverse_eq_inv']⟩
  rw [markovWeight0, markovWeight1, markovWeight2]
  simp only [Ring.inverse_eq_inv']
  have hp : (q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  have hp' : (q ^ 4 + q ^ 2 + 1 : ℝ) ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-2*q^3*z*(q ^ 4 + q ^ 2 + 1)⁻¹ + 2*q^2*z^2*(q ^ 4 + q ^ 2
      + 1)⁻¹ - 2*q^2*(q ^ 4 + q ^ 2 + 1)⁻¹ + 2*q*z*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 1) * (mul_inv_cancel₀ hp) + ((q ^ 2 + 1)⁻¹*(q^2 + 1)) * (mul_inv_cancel₀ hp')

end QOU.SchurWeyl
