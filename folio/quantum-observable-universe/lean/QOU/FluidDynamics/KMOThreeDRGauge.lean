import Mathlib.Algebra.Order.Field.Basic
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
* `no_stochastic_gauge_of_opposite_diag`: the general `2×2` form of the obstruction.
* `lblock_no_stochastic_gauge`: the same for every conserved block of the 3-D L-operator
  (KMO, *Multispecies TASEP and the tetrahedron equation*, eq. (3.5); `library/arxiv-1509.09018v1`).
* `rblock11_no_stochastic_gauge`: for `q ≠ 0` in an ordered field, every gauge `c • D R D⁻¹` with `c ≠ 0`
  and an invertible diagonal `D` (any signs) has a negative entry. So no gauge or
  normalisation makes the 3-D R a stochastic matrix.

Nothing here selects a value of `ν_q`; no number is fitted.

Base ring (§7c): the blocks and `R² = 1` hold over any field `K`; the sign
statements need an ordered field. No `ℝ`.
-/

namespace QOU.FluidDynamics.KMOThreeDRGauge

open Matrix

variable {K : Type*} [Field K]

/-- The 3-D R on the conserved block `(1, 1)`. -/
def rblock11 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![q, 1 - q ^ 2; 1, -q]

theorem rblock11_sq (q : K) : rblock11 q * rblock11 q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rblock11, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

theorem gauge_diag {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (v : Fin n → K)
    (hv : ∀ i, v i ≠ 0) (i : Fin n) :
    (diagonal v * M * diagonal (fun k => (v k)⁻¹)) i i = M i i := by
  simp only [Matrix.mul_diagonal, Matrix.diagonal_mul]
  rw [mul_comm (v i), mul_assoc, mul_inv_cancel₀ (hv i), mul_one]

/-- The 3-D L-operator of KMO, *Multispecies TASEP and the tetrahedron equation*, eq. (3.5),
on its conserved block with basis `(1,0,s), (0,1,s+1)` (column = in): `q k`, `z a⁺`, `z⁻¹ a⁻`, `k`,
with `k|m⟩ = (−q)^m|m⟩` and `a⁻|m⟩ = (1 − q^{2m})|m−1⟩`. -/
noncomputable def lblock (q z : K) (s : ℕ) : Matrix (Fin 2) (Fin 2) K :=
  !![q * (-q) ^ s, z⁻¹ * (1 - q ^ (2 * (s + 1))); z, (-q) ^ (s + 1)]

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem rblock11_no_stochastic_gauge (q c : K) (hq : q ≠ 0) (hc : c ≠ 0)
    (v : Fin 2 → K) (hv : ∀ i, v i ≠ 0) :
    ∃ i j, (c • (diagonal v * rblock11 q * diagonal (fun k => (v k)⁻¹))) i j < 0 := by
  have e0 : (c • (diagonal v * rblock11 q * diagonal (fun k => (v k)⁻¹))) 0 0 = c * q := by
    rw [Matrix.smul_apply, gauge_diag _ v hv 0]; simp [rblock11]
  have e1 : (c • (diagonal v * rblock11 q * diagonal (fun k => (v k)⁻¹))) 1 1 = -(c * q) := by
    rw [Matrix.smul_apply, gauge_diag _ v hv 1]; simp [rblock11]
  have hcq : c * q ≠ 0 := mul_ne_zero hc hq
  rcases lt_or_gt_of_ne hcq with h | h
  · exact ⟨0, 0, by rw [e0]; exact h⟩
  · exact ⟨1, 1, by rw [e1]; linarith⟩

/-- General form: a `2×2` matrix whose diagonal entries are `d` and `−d` with `d ≠ 0` has a
negative entry in every gauge `c • D M D⁻¹` (`c ≠ 0`, `D` invertible diagonal, any signs). -/
theorem no_stochastic_gauge_of_opposite_diag (M : Matrix (Fin 2) (Fin 2) K)
    (hopp : M 1 1 = -M 0 0) (hd : M 0 0 ≠ 0) (c : K) (hc : c ≠ 0)
    (v : Fin 2 → K) (hv : ∀ i, v i ≠ 0) :
    ∃ i j, (c • (diagonal v * M * diagonal (fun k => (v k)⁻¹))) i j < 0 := by
  have e0 : (c • (diagonal v * M * diagonal (fun k => (v k)⁻¹))) 0 0 = c * M 0 0 := by
    rw [Matrix.smul_apply, gauge_diag _ v hv 0]; rfl
  have e1 : (c • (diagonal v * M * diagonal (fun k => (v k)⁻¹))) 1 1 = -(c * M 0 0) := by
    rw [Matrix.smul_apply, gauge_diag _ v hv 1, hopp]; simp
  have hcd : c * M 0 0 ≠ 0 := mul_ne_zero hc hd
  rcases lt_or_gt_of_ne hcd with h | h
  · exact ⟨0, 0, by rw [e0]; exact h⟩
  · exact ⟨1, 1, by rw [e1]; linarith⟩

theorem lblock_no_stochastic_gauge (q z c : K) (s : ℕ) (hq : q ≠ 0) (hc : c ≠ 0)
    (v : Fin 2 → K) (hv : ∀ i, v i ≠ 0) :
    ∃ i j, (c • (diagonal v * lblock q z s * diagonal (fun k => (v k)⁻¹))) i j < 0 := by
  apply no_stochastic_gauge_of_opposite_diag _ _ _ c hc v hv
  · simp [lblock, pow_succ]; ring
  · simp [lblock]
    exact ⟨hq, fun h => absurd h hq⟩

end Ordered

end QOU.FluidDynamics.KMOThreeDRGauge
