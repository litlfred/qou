import HeckeTemperleyLieb.OcneanuWeight
import HeckeTemperleyLieb.OcneanuWeightBranching
import HeckeTemperleyLieb.OcneanuWeightNormalisationThreeField
import HeckeTemperleyLieb.HeckeMarkov3

/-!
# QOU.SchurWeyl.OcneanuWeightMarkov3: the general-`n` weight reproduces the proved `n = 3` weights

`OcneanuWeight` defines the closed form `ocneanuWeight q z μ` over a commutative ring.  This file
evaluates it on the three Young diagrams of size `3` and checks it against `HeckeMarkov3`'s
`markovWeight0/1/2` — the weights that file *proves* satisfy the normalisation and both Markov
relations.  It also records the normalisation `Σ_λ d_λ w_λ = 1` at `n = 3` and at `n = 4`.

This is the derive-then-check step for the general-`n` formula: a wrong closed form fails here.
It is **not** a proof of the Markov property at general `n` — see `OcneanuWeight`'s docstring for
what is and is not claimed, and `computations/schurweyl/ocneanu_weight_general_n.py` for the
exact-arithmetic derivation and its out-of-sample validation through `n = 6`.

## The mechanism

Every numerator factor of the closed form is a multiple of `q² − 1`: with `X = q z`, the cell in
row `0`, column `j` gives `(q² − 1)(1 + X (1 + q² + ⋯ + q^{2(j−1)}))`, and the cell in row `i`,
column `0` gives `(q² − 1)(q^{2i} − X (1 + q² + ⋯ + q^{2(i−1)}))`.  Every hook factor
`q^{2h} − 1` is a multiple of `q² − 1` too.  There is one of each per cell, so all powers of
`q² − 1` cancel and only the cyclotomic factors `q² + 1`, `q⁴ + q² + 1`, `q⁴ + 1` stay below.

## Base ring (§7c)

A commutative ring in which `q² − 1` and those cyclotomic factors are units. Over `ℝ` they are
units as soon as `q² ≠ 1` (`hook_units_real`).

LaTeX label: `thm:ocneanu-weight-markov3`
-/

namespace QOU.SchurWeyl

open YoungDiagram

variable {R : Type*} [CommRing R]

/-- Hook lengths of the one-cell diagram. -/
private theorem hook_one : hookLength (ofRowLens [1] (by decide)) (0, 0) = 1 := by decide

/-- A common unit factor cancels from a quotient written with `Ring.inverse`. -/
theorem mul_inverse_common_unit {v x y x' y' : R} (hv : IsUnit v) (hx : x = v * x') (hy : y = v * y') :
    x * Ring.inverse y = x' * Ring.inverse y' := by
  rw [hx, hy, Ring.mul_inverse_rev]
  linear_combination x' * Ring.inverse y' * Ring.mul_inverse_cancel v hv

/-- Over `ℝ` the hook denominators occurring at `n ≤ 4` are units as soon as `q² ≠ 1`. -/
theorem hook_units_real {q : ℝ} (hq2 : q ^ 2 ≠ 1) :
    IsUnit (q ^ 2 - 1) ∧ IsUnit (q ^ 2 + 1) ∧ IsUnit (q ^ 4 + q ^ 2 + 1) ∧ IsUnit (q ^ 4 + 1) :=
  ⟨(sub_ne_zero_of_ne hq2).isUnit, (by positivity : q ^ 2 + 1 ≠ 0).isUnit,
    (by positivity : q ^ 4 + q ^ 2 + 1 ≠ 0).isUnit, (by positivity : q ^ 4 + 1 ≠ 0).isUnit⟩

/-- The one-cell diagram: `w_{(1)} = 1`, the `n = 1` normalisation. -/
theorem ocneanuWeight_rowLens_one (q z : R) (h2 : IsUnit (q ^ 2 - 1)) :
    ocneanuWeight q z (ofRowLens [1] (by decide)) = 1 := by
  rw [ocneanuWeight,
    show (ofRowLens [1] (by decide : _)).cells = {(0, 0)} from by decide]
  simp [hook_one, Ring.mul_inverse_cancel _ h2]

/-- **`n = 3`, trivial block.**  The general-`n` closed form reproduces the proved
`markovWeight0`. -/
theorem ocneanuWeight_rowLens_three (q z : R) (h2 : IsUnit (q ^ 2 - 1)) :
    ocneanuWeight q z (ofRowLens [3] (by decide)) = markovWeight0 q z := by
  rw [NormalisationThreeField.ocneanuWeight_three, markovWeight0, ← Ring.mul_inverse_rev]
  exact mul_inverse_common_unit (h2.pow 3) (by ring) (by ring)

/-- **`n = 3`, two-dimensional block.**  The general-`n` closed form reproduces the proved
`markovWeight2`. -/
theorem ocneanuWeight_rowLens_twoOne (q z : R) (h2 : IsUnit (q ^ 2 - 1)) :
    ocneanuWeight q z (ofRowLens [2, 1] (by decide)) = markovWeight2 q z := by
  rw [NormalisationThreeField.ocneanuWeight_twoOne, markovWeight2]
  exact mul_inverse_common_unit (h2.pow 3) (by ring) (by ring)

/-- **`n = 3`, sign block.**  The general-`n` closed form reproduces the proved `markovWeight1`. -/
theorem ocneanuWeight_rowLens_oneCubed (q z : R) (h2 : IsUnit (q ^ 2 - 1)) :
    ocneanuWeight q z (ofRowLens [1, 1, 1] (by decide)) = markovWeight1 q z := by
  rw [NormalisationThreeField.ocneanuWeight_oneCubed, markovWeight1, ← Ring.mul_inverse_rev]
  exact mul_inverse_common_unit (h2.pow 3) (by ring) (by ring)

/-! ### Normalisation `Σ_λ d_λ w_λ = 1`

The identity `tr_M(1) = 1`, since the identity's character in block `λ` is `d_λ`.  At `n = 3` it is
an identity between the proved weights, transported along the three theorems above; at `n = 4` it is
an **out-of-sample** check on the closed form — the `n = 4` data pinned the framing monomial by a
different route (the branching identity plus the `q`-Jucys–Murphy Markov relations), and no `n = 4`
weight is asserted anywhere in this repository's Lean. -/

/-- The proved `n = 3` weights sum to one with multiplicities `1, 2, 1`. -/
theorem markovWeights_three_sum (q z : R) (h : IsUnit (q ^ 2 + 1))
    (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    markovWeight0 q z + 2 * markovWeight2 q z + markovWeight1 q z = 1 := by
  rw [markovWeight0, markovWeight1, markovWeight2]
  have e := Ring.mul_inverse_cancel _ h
  have e' := Ring.mul_inverse_cancel _ h'
  generalize Ring.inverse (q ^ 2 + 1) = a at e ⊢
  generalize Ring.inverse (q ^ 4 + q ^ 2 + 1) = b at e' ⊢
  linear_combination (1 + 2 * q * (z - q) * (q * z + 1) * b) * e + a * (q ^ 2 + 1) * e'

/-- **Normalisation at `n = 3`:** `w_{(3)} + 2 w_{(2,1)} + w_{(1³)} = 1`. -/
theorem ocneanuWeight_normalisation_three (q z : R) (h2 : IsUnit (q ^ 2 - 1))
    (h : IsUnit (q ^ 2 + 1)) (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    ocneanuWeight q z (ofRowLens [3] (by decide))
        + 2 * ocneanuWeight q z (ofRowLens [2, 1] (by decide))
        + ocneanuWeight q z (ofRowLens [1, 1, 1] (by decide)) = 1 := by
  rw [ocneanuWeight_rowLens_three q z h2, ocneanuWeight_rowLens_twoOne q z h2,
    ocneanuWeight_rowLens_oneCubed q z h2, markovWeights_three_sum q z h h']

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

/-- A weight at `n = 4` over the denominator `E`, once `(q² − 1)⁴` is cancelled: `v` is the unit
that completes the hook product to `(q² − 1)⁴ E`. -/
private theorem weight_over (q z : R) (h2 : IsUnit (q ^ 2 - 1)) (mu : YoungDiagram) (v M E : R)
    (hv : IsUnit v)
    (hM : v * ∏ c ∈ mu.cells, (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z)
      = (q ^ 2 - 1) ^ 4 * M)
    (hE : v * ∏ c ∈ mu.cells, (q ^ (2 * hookLength mu c) - 1) = (q ^ 2 - 1) ^ 4 * E) :
    ocneanuWeight q z mu = M * Ring.inverse E := by
  rw [← mul_inverse_common_unit (h2.pow 4) hM hE]
  exact (mul_inverse_common_unit hv rfl rfl).symm

/-- **Normalisation at `n = 4`** (out of sample):
`w_{(4)} + 3 w_{(3,1)} + 2 w_{(2,2)} + 3 w_{(2,1,1)} + w_{(1⁴)} = 1`,
the coefficients being the standard-tableau dimensions `1, 3, 2, 3, 1`.  All five weights have
common denominator `(q² + 1)² (q⁴ + q² + 1) (q⁴ + 1)`; over it the claim is one polynomial
identity in `q` and `z`. -/
theorem ocneanuWeight_normalisation_four (q z : R) (h2 : IsUnit (q ^ 2 - 1))
    (h : IsUnit (q ^ 2 + 1)) (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) (h'' : IsUnit (q ^ 4 + 1)) :
    ocneanuWeight q z (ofRowLens [4] (by decide))
        + 3 * ocneanuWeight q z (ofRowLens [3, 1] (by decide))
        + 2 * ocneanuWeight q z (ofRowLens [2, 2] (by decide))
        + 3 * ocneanuWeight q z (ofRowLens [2, 1, 1] (by decide))
        + ocneanuWeight q z (ofRowLens [1, 1, 1, 1] (by decide)) = 1 := by
  obtain ⟨a0, a1, a2, a3⟩ := hook_four
  obtain ⟨b0, b1, b2, b3⟩ := hook_threeOne
  obtain ⟨c0, c1, c2, c3⟩ := hook_twoTwo
  obtain ⟨d0, d1, d2, d3⟩ := hook_twoOneOne
  obtain ⟨e0, e1, e2, e3⟩ := hook_oneFour
  have s4 : (ofRowLens [4] (by decide)).cells = {(0, 0), (0, 1), (0, 2), (0, 3)} := by decide
  have s31 : (ofRowLens [3, 1] (by decide)).cells = {(0, 0), (0, 1), (0, 2), (1, 0)} := by decide
  have s22 : (ofRowLens [2, 2] (by decide)).cells = {(0, 0), (0, 1), (1, 0), (1, 1)} := by decide
  have s211 : (ofRowLens [2, 1, 1] (by decide)).cells = {(0, 0), (0, 1), (1, 0), (2, 0)} := by
    decide
  have s1111 : (ofRowLens [1, 1, 1, 1] (by decide)).cells = {(0, 0), (1, 0), (2, 0), (3, 0)} := by
    decide
  have hE := Ring.mul_inverse_cancel _ (((h.pow 2).mul h').mul h'')
  rw [weight_over q z h2 _ 1
      ((1 + q * z) * (1 + q * z * (q ^ 2 + 1)) * (1 + q * z * (q ^ 4 + q ^ 2 + 1)))
      ((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1)) isUnit_one
      (by simp [s4]; ring) (by simp [s4, a0, a1, a2, a3]; ring),
    weight_over q z h2 _ (q ^ 4 + q ^ 2 + 1)
      ((1 + q * z) * (1 + q * z * (q ^ 2 + 1)) * (q ^ 2 - q * z) * (q ^ 4 + q ^ 2 + 1))
      ((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1)) h'
      (by simp [s31]; ring) (by simp [s31, b0, b1, b2, b3]; ring),
    weight_over q z h2 _ (q ^ 4 + 1)
      ((1 + q * z) * (q ^ 2 - q * z) * q ^ 2 * (q ^ 4 + 1))
      ((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1)) h''
      (by simp [s22]; ring) (by simp [s22, c0, c1, c2, c3]; ring),
    weight_over q z h2 _ (q ^ 4 + q ^ 2 + 1)
      ((1 + q * z) * (q ^ 2 - q * z) * (q ^ 4 - q * z * (q ^ 2 + 1)) * (q ^ 4 + q ^ 2 + 1))
      ((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1)) h'
      (by simp [s211]; ring) (by simp [s211, d0, d1, d2, d3]; ring),
    weight_over q z h2 _ 1
      ((q ^ 2 - q * z) * (q ^ 4 - q * z * (q ^ 2 + 1)) * (q ^ 6 - q * z * (q ^ 4 + q ^ 2 + 1)))
      ((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1)) isUnit_one
      (by simp [s1111]; ring) (by simp [s1111, e0, e1, e2, e3]; ring)]
  linear_combination hE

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
  have hbr := ocneanuWeight_conventionD_eq_schurPrincipal q hq.isUnit hq21.isUnit (twoRow 2 1 (by omega))
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hbr
  rw [← ocneanuWeight_rowLens_twoOne q (q ^ 3 / (q ^ 2 + 1)) (hook_units_real hq2).1, ← hdiag,
    hbr,
    schurPrincipal_twoRow (q ^ 2) (fun i hi => (sub_ne_zero.mpr (hgen i hi).symm).isUnit) (by omega),
    card_twoRow]
  norm_num [Finset.sum_range_succ]
  simp only [div_eq_mul_inv, ← inv_pow]
  · linear_combination (q^2*(q ^ 2 + 1)⁻¹^2) * (mul_inv_cancel₀ hq21)

/-- **Classical values of the `n = 3` weights (`qou-bsec`)**, in any commutative ring in which `2`
and `3` are units.  At `(q, z) = (1, 0)` the weights are `1/6, 1/6, 1/3`, and at `(1, 1/3)` they
are `10/27, 1/27, 8/27`; both are written without division.  They add up to one with multiplicities
`1, 2, 1` by `markovWeights_three_sum`. -/
theorem markovWeights_three_classical_values (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    6 * markovWeight0 (1 : R) 0 = 1 ∧
      6 * markovWeight1 (1 : R) 0 = 1 ∧
      3 * markovWeight2 (1 : R) 0 = 1 ∧
      27 * markovWeight0 (1 : R) (Ring.inverse 3) = 10 ∧
      27 * markovWeight1 (1 : R) (Ring.inverse 3) = 1 ∧
      27 * markovWeight2 (1 : R) (Ring.inverse 3) = 8 := by
  have a2 : (1 : R) ^ 2 + 1 = 2 := by norm_num
  have a3 : (1 : R) ^ 4 + 1 ^ 2 + 1 = 3 := by norm_num
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  simp only [markovWeight0, markovWeight1, markovWeight2, a2, a3]
  generalize Ring.inverse (2 : R) = a at e2 ⊢
  generalize Ring.inverse (3 : R) = b at e3 ⊢
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

end QOU.SchurWeyl
