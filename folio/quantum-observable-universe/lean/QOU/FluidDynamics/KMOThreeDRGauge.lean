import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# The KMO 3-D R is stochastic in no gauge for q ≠ 0 (route B* item (iv), bean `qou-e81b`)

Audit: `docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md` §11 (pre-registration)
and §12 (results). Exact companion: `computations/qns_nu_q_b_star_kmo_probe.py` (T2a–T2c).

Source: Kuniba–Maruyama–Okado, *Multispecies TAZRP II*, eq. (3.7), read from
`library/arxiv-1602.04574v2`. On the conserved block `(i+j, j+k) = (1, 1)`, with basis
`(1,0,1), (0,1,0)`, the 3-D R has the matrix below (column = in, row = out). The probe
checks this against (3.7), together with `R² = 1` and the `q = 0` bijection (5.1).

* `rblock11_sq`: the block squares to `1` (the involution `R = R⁻¹`, eq. (3.10)).
* `gauge_diag`: a diagonal gauge `D M D⁻¹` leaves every diagonal entry unchanged.
* `rblock11_no_stochastic_gauge`: for real `q ≠ 0`, every gauge `c • D R D⁻¹` with `c ≠ 0`
  and an invertible diagonal `D` (any signs) has a negative entry. So no gauge or
  normalisation makes the 3-D R a stochastic matrix.

Nothing here selects a value of `ν_q`; no number is fitted.
-/

namespace QOU.FluidDynamics.KMOThreeDRGauge

open Matrix

/-- The 3-D R on the conserved block `(1, 1)`. -/
def rblock11 (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![q, 1 - q ^ 2; 1, -q]

theorem rblock11_sq (q : ℝ) : rblock11 q * rblock11 q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rblock11, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

theorem gauge_diag {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) (v : Fin n → ℝ)
    (hv : ∀ i, v i ≠ 0) (i : Fin n) :
    (diagonal v * M * diagonal (fun k => (v k)⁻¹)) i i = M i i := by
  simp only [Matrix.mul_diagonal, Matrix.diagonal_mul]
  rw [mul_comm (v i), mul_assoc, mul_inv_cancel₀ (hv i), mul_one]

theorem rblock11_no_stochastic_gauge (q c : ℝ) (hq : q ≠ 0) (hc : c ≠ 0)
    (v : Fin 2 → ℝ) (hv : ∀ i, v i ≠ 0) :
    ∃ i j, (c • (diagonal v * rblock11 q * diagonal (fun k => (v k)⁻¹))) i j < 0 := by
  have e0 : (c • (diagonal v * rblock11 q * diagonal (fun k => (v k)⁻¹))) 0 0 = c * q := by
    rw [Matrix.smul_apply, gauge_diag _ v hv 0]; simp [rblock11]
  have e1 : (c • (diagonal v * rblock11 q * diagonal (fun k => (v k)⁻¹))) 1 1 = -(c * q) := by
    rw [Matrix.smul_apply, gauge_diag _ v hv 1]; simp [rblock11]
  have hcq : c * q ≠ 0 := mul_ne_zero hc hq
  rcases lt_or_gt_of_ne hcq with h | h
  · exact ⟨0, 0, by rw [e0]; exact h⟩
  · exact ⟨1, 1, by rw [e1]; linarith⟩

end QOU.FluidDynamics.KMOThreeDRGauge
