import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# E₀ from conservation at the β vertex (pass 9C): what is derived and what is not

Pure algebra over a generic commutative ring. `qi` is the inverse of `q` (`q * qi = 1`),
`h = q − qi`, `hb = 1 − qi` (ℏ_q), `P = q + qi − 2` (the fusion pressure). No measured value,
no `Q_β` value, no `q₀`.

Preregistration: `computations/probes/neutron_e0_9c/PREREGISTRATION.md` (written first).
Probe and numbers (comparison only): `computations/probes/neutron_e0_9c/{probe.py,result.json}`.

## (i) The vertex `V = σ₀σ₁⁻¹` on the 2-dim Hecke representation

* `sigma0_quadratic`, `sigma1_quadratic`, `braid`: the explicit 2×2 matrices satisfy
  `σ² = hσ + 1` and the braid relation; `sigma1_mul_inv`, `sigma1_inv_eq` give `σ₁⁻¹ = σ₁ − h`.
* `vertex_eq`, `trace_vertex`, `det_vertex`: `V = σ₀σ₁⁻¹` has `tr V = −1 − h²`, `det V = 1`;
  `vertex_cayley_hamilton`: `V² + (1 + h²)V + 1 = 0`. So `2cos θ = −1 − h²` and `θ → 2π/3` at `q = 1`.
* `over_rotation_deficit`: `2 − tr V³ = h⁴(3 + h²)`; this is `4 sin²(δ/2)` for the over-rotation
  `δ = 3θ − 2π`. `three_eq`: `3 + h² = [3]`, so the deficit is the word correction `h⁴[3]` already
  in `tr_W(V³) = 3 − h⁴[3]` (`FlavourSplitWordShare`). `deficit_pressure`: in the pressure it is
  `P²(P + 4)²[3]`, of order 4 at `q = 1`. The over-rotation therefore enters `Q_β` as the −0.194 %
  word term; it is not the scale `E₀`, which has a pole at `q = 1`.
* `elliptic_disc`: `(1 + h²)² − 4 = (h² − 1)(h² + 3)`: `V` is elliptic while `h² ≤ 1`.

## (ii) Conservation with the per-strand pressure excess

* `needed_unit`: if `q(q − 1)E = 1` (the order-zero `E₀/m_e`) and `2E = 3P·w` (three strands,
  excess `P/2` each, unit `w`), then `3(q − 1)³·w = 2`. The unit would need a pole of order 3 at
  `q = 1`; every Dirac weight (`qi²`, `2qi·hb`, `hb²`) is a polynomial in `qi`. So the release
  reading cannot produce `E₀`: the pressure sits in the denominator, `E₀·P = m_e·qi·hb`
  (`e0_times_pressure`).

## (iii) The tower factor

* `vertex_trivial_rep`, `vertex_sign_rep`: `V` acts as `1` on both 1-dim representations of `H₃`,
  and with `det V = 1` it is elliptic on the 2-dim one: no geometric ratio comes from `V` itself.
* `tower_down_weights`: `1 − hb² = qi² + 2·qi·hb`, the 𝒟² down weights (X² plus mixed).
* `tower_renewal_partial`: `(qi² + 2·qi·hb)·Σ_{n<N} hb^{2n} = 1 − hb^{2N}`: the tower factor is the
  mean occupancy of a chain that stays up with the Y² weight `hb²`. This derives the series GIVEN
  that each cycle carries the 𝒟² weights; that a V-cycle is a 𝒟² step is not derived.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.Nuclear.NeutronE0Conservation

open Matrix Finset

variable {R : Type*} [CommRing R]

/-- `σ₀` on the 2-dim Hecke representation. -/
def sigma0 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -qi]
/-- `σ₁` on the 2-dim Hecke representation. -/
def sigma1 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; 1, q]
/-- `σ₁⁻¹`. -/
def sigma1Inv (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-q, 0; 1, qi]
/-- The γγ vertex `V = σ₀σ₁⁻¹`. -/
def vertex (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![1 - q ^ 2, qi; -qi, -qi ^ 2]

section Hecke
variable (q qi : R) (hqi : q * qi = 1)
include hqi

theorem sigma0_quadratic :
    sigma0 q qi * sigma0 q qi = (q - qi) • sigma0 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;>
    first | ring1 | linear_combination hqi | linear_combination (-1 : R) * hqi

theorem sigma1_quadratic :
    sigma1 q qi * sigma1 q qi = (q - qi) • sigma1 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;>
    first | ring1 | linear_combination hqi | linear_combination (-1 : R) * hqi

theorem braid :
    sigma0 q qi * sigma1 q qi * sigma0 q qi = sigma1 q qi * sigma0 q qi * sigma1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, sigma1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-q - qi) * hqi
  · linear_combination (-1 : R) * hqi
  · linear_combination hqi
  · linear_combination (q + qi) * hqi

theorem sigma1_mul_inv : sigma1 q qi * sigma1Inv q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, sigma1Inv, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;>
    first | ring1 | linear_combination hqi | linear_combination (-1 : R) * hqi

omit hqi in
theorem sigma1_inv_eq : sigma1Inv q qi = sigma1 q qi - (q - qi) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, sigma1Inv, Matrix.one_apply] <;> ring

omit hqi in
theorem vertex_eq : sigma0 q qi * sigma1Inv q qi = vertex q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, sigma1Inv, vertex, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

omit hqi in
theorem trace_vertex : (vertex q qi).trace = -1 - (q - qi) ^ 2 - 2 * (q * qi - 1) := by
  simp [vertex, Matrix.trace_fin_two]; ring

theorem trace_vertex' : (vertex q qi).trace = -1 - (q - qi) ^ 2 := by
  rw [trace_vertex, hqi]; ring

theorem det_vertex : (vertex q qi).det = 1 := by
  simp [vertex, Matrix.det_fin_two]; linear_combination (q * qi + 1) * hqi

theorem vertex_cayley_hamilton :
    vertex q qi * vertex q qi + (1 + (q - qi) ^ 2) • vertex q qi + 1 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [vertex, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]
  · linear_combination (2 * q ^ 2 - q * qi - 3) * hqi
  · linear_combination (-2 * qi) * hqi
  · linear_combination (2 * qi) * hqi
  · linear_combination (-q * qi + 2 * qi ^ 2 - 1) * hqi

/-- The over-rotation deficit `2 − tr V³ = 4 sin²(δ/2) = h⁴(3 + h²)`. -/
theorem over_rotation_deficit :
    2 - (vertex q qi * vertex q qi * vertex q qi).trace = (q - qi) ^ 4 * (3 + (q - qi) ^ 2) := by
  simp [vertex, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  linear_combination (6 * q ^ 4 - 15 * q ^ 3 * qi + 20 * q ^ 2 * qi ^ 2 - 3 * q ^ 2
    - 15 * q * qi ^ 3 - q * qi + 6 * qi ^ 4 - 3 * qi ^ 2 - 1) * hqi

/-- `[3] = q² + 1 + qi² = 3 + h²`. -/
theorem three_eq : q ^ 2 + 1 + qi ^ 2 = 3 + (q - qi) ^ 2 := by
  linear_combination 2 * hqi

/-- `h² = P(P + 4)`. -/
theorem h_sq_pressure : (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4) := by
  linear_combination (-4 : R) * hqi

/-- The deficit in the pressure: `h⁴[3] = P²(P + 4)²[3]`. -/
theorem deficit_pressure :
    (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)
      = (q + qi - 2) ^ 2 * (q + qi - 2 + 4) ^ 2 * (q ^ 2 + 1 + qi ^ 2) := by
  have h2 := h_sq_pressure q qi hqi
  have : (q - qi) ^ 4 = ((q - qi) ^ 2) ^ 2 := by ring
  rw [this, h2]; ring

/-- `V` acts as `1` on the trivial representation `σ ↦ q`. -/
theorem vertex_trivial_rep : q * qi = 1 := hqi

/-- `V` acts as `1` on the sign representation `σ ↦ −qi`. -/
theorem vertex_sign_rep : (-qi) * (-q) = 1 := by linear_combination hqi

end Hecke

/-- Elliptic discriminant: `(1 + h²)² − 4 = (h² − 1)(h² + 3)`. -/
theorem elliptic_disc (h : R) : (1 + h ^ 2) ^ 2 - 4 = (h ^ 2 - 1) * (h ^ 2 + 3) := by ring

/-- The order-zero `E₀/m_e` times the pressure is the Dirac half-mixed weight `qi·hb`. -/
theorem e0_times_pressure (q qi E : R) (hqi : q * qi = 1) (hE : q * (q - 1) * E = 1) :
    E * (q + qi - 2) = qi * (1 - qi) := by
  linear_combination (q - 1) * qi ^ 2 * hE
    + (-E * q ^ 2 * qi + 2 * E * q * qi - E * q - E * qi + 2 * E + qi) * hqi

/-- **Conservation needs a triple pole.** With `q(q − 1)E = 1` and `2E = 3P·w`, the unit is
forced to satisfy `3(q − 1)³·w = 2`. -/
theorem needed_unit (q qi E w : R) (hqi : q * qi = 1) (hE : q * (q - 1) * E = 1)
    (hrel : 2 * E = 3 * (q + qi - 2) * w) : 3 * (q - 1) ^ 3 * w = 2 := by
  linear_combination (2 : R) * hE - q * (q - 1) * hrel + (-3 * w * (q - 1)) * hqi

/-- `1 − ℏ² = qi² + 2·qi·ℏ`: the 𝒟² down weights. -/
theorem tower_down_weights (qi : R) : 1 - (1 - qi) ^ 2 = qi ^ 2 + 2 * qi * (1 - qi) := by ring

/-- Renewal form of the tower: every finite truncation is exact. -/
theorem tower_renewal_partial (qi : R) (N : ℕ) :
    (qi ^ 2 + 2 * qi * (1 - qi)) * ∑ n ∈ range N, ((1 - qi) ^ 2) ^ n = 1 - ((1 - qi) ^ 2) ^ N := by
  rw [← tower_down_weights]; exact mul_neg_geom_sum _ N

end QOU.Nuclear.NeutronE0Conservation
