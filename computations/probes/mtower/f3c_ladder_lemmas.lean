import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# M_tower front F3c — the colour ladder, its pivots, and passivity

Probe-side Lean for `computations/probes/mtower/f3c_ladder_logdet_probe.py` (R3) and
`computations/probes/mtower/f3c_passivity_probe.py` (P2, P3); epic `qou-mfx2`. Not a content block.

* `r3_pivots_ne_spectrum` (R3, exact instance at `K = 2`): on the unknot colour ladder
  `T = [[2], 1; 1, [2]]` with pivots `[2]`, `[3]/[2]`, the first-order coefficients of
  `det(1 + c D⁻¹)` and `det(1 + c T⁻¹)` differ: `tr D⁻¹ − tr T⁻¹ = −1/([2][3]) ≠ 0`, using
  `[2]² − 1 = [3]`. So the pivot (tensor) log-det and the spectral (circuit) log-det are different
  functions; `Σ_k f(1/r_k) ≠ Σ_λ f(1/λ)`.
* `sign_gauge_entry`, `sign_gauge_diag`, `sign_gauge_abs` (P2): a sign gauge `ε` (`ε i ^ 2 = 1`)
  leaves the diagonal and `|off-diagonal|`, hence the Kirchhoff shunts, unchanged.
* `symmetric_similarity_forces_sign` (P2): a diagonal similarity that keeps a nonzero symmetric
  pair symmetric has `s_i² = s_j²`.
* `congruence_det` (P3): `det(S S + x • S J S) = det S ^ 2 * det(1 + x • J)`.
* `congruence_row_sums` (P3): the row sums of `diag v · J · diag v` are `v_i (J v)_i`.

No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

open Matrix

/-- `[2]² − 1 = [3]` for the symmetric q-integers. -/
theorem br2_sq_sub_one (q : ℝ) (hq : q ≠ 0) :
    (q + q⁻¹) ^ 2 - 1 = q ^ 2 + 1 + q⁻¹ ^ 2 := by
  field_simp
  ring

/-- **R3 at `K = 2`.** Pivot trace minus spectral trace of the unknot colour ladder. -/
theorem r3_pivots_ne_spectrum (q : ℝ) (hq : 0 < q) :
    (1 / (q + q⁻¹) + (q + q⁻¹) / (q ^ 2 + 1 + q⁻¹ ^ 2)) - 2 * (q + q⁻¹) / ((q + q⁻¹) ^ 2 - 1)
      = -1 / ((q + q⁻¹) * (q ^ 2 + 1 + q⁻¹ ^ 2)) := by
  have hq0 : q ≠ 0 := hq.ne'
  have hb2 : q + q⁻¹ ≠ 0 := by positivity
  have hb3 : q ^ 2 + 1 + q⁻¹ ^ 2 ≠ 0 := by positivity
  rw [br2_sq_sub_one q hq0]
  field_simp
  ring

theorem r3_ne_zero (q : ℝ) (hq : 0 < q) :
    (1 / (q + q⁻¹) + (q + q⁻¹) / (q ^ 2 + 1 + q⁻¹ ^ 2)) - 2 * (q + q⁻¹) / ((q + q⁻¹) ^ 2 - 1)
      ≠ 0 := by
  rw [r3_pivots_ne_spectrum q hq]
  have : 0 < (q + q⁻¹) * (q ^ 2 + 1 + q⁻¹ ^ 2) := by positivity
  exact div_ne_zero (by norm_num) this.ne'

/-- The spectral side: the trace of the inverse of the `2 × 2` ladder `[[a, 1], [1, a]]`. -/
theorem trace_inv_ladder2 (a : ℝ) (ha : a ^ 2 - 1 ≠ 0) :
    trace (!![a, 1; 1, a])⁻¹ = 2 * a / (a ^ 2 - 1) := by
  have hdet : det !![a, (1 : ℝ); 1, a] = a ^ 2 - 1 := by
    rw [det_fin_two_of]; ring
  rw [inv_def, hdet, adjugate_fin_two_of]
  simp [trace_fin_two]
  field_simp
  ring

section gauge

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem sign_gauge_entry (ε : n → ℝ) (T : Matrix n n ℝ) (i j : n) :
    (diagonal ε * T * diagonal ε) i j = ε i * T i j * ε j := by
  simp [diagonal_mul, mul_diagonal]

theorem sign_gauge_diag (ε : n → ℝ) (hε : ∀ i, ε i ^ 2 = 1) (T : Matrix n n ℝ) (i : n) :
    (diagonal ε * T * diagonal ε) i i = T i i := by
  rw [sign_gauge_entry]
  linear_combination T i i * hε i

theorem sign_gauge_abs (ε : n → ℝ) (hε : ∀ i, ε i ^ 2 = 1) (T : Matrix n n ℝ) (i j : n) :
    |(diagonal ε * T * diagonal ε) i j| = |T i j| := by
  rw [sign_gauge_entry, abs_mul, abs_mul]
  have key : ∀ k, |ε k| = 1 := fun k => by
    have h0 := abs_nonneg (ε k)
    have hs : |ε k| ^ 2 = 1 := by rw [sq_abs]; exact hε k
    nlinarith [hs, h0]
  have h1 := key i
  have h2 := key j
  rw [h1, h2]; ring

/-- A diagonal similarity `s_i t / s_j`, `s_j t / s_i` keeps a nonzero symmetric pair symmetric
only if `s_i² = s_j²`. -/
theorem symmetric_similarity_forces_sign (si sj t : ℝ) (hi : si ≠ 0) (hj : sj ≠ 0) (ht : t ≠ 0)
    (h : si * t / sj = sj * t / si) : si ^ 2 = sj ^ 2 := by
  rw [div_eq_div_iff hj hi] at h
  have : t * (si ^ 2 - sj ^ 2) = 0 := by linear_combination h
  rcases mul_eq_zero.mp this with h0 | h0
  · exact absurd h0 ht
  · linear_combination h0

/-- **P3, the congruence.** `det(S S + x • S J S) = det S ^ 2 * det(1 + x • J)`. -/
theorem congruence_det (S J : Matrix n n ℝ) (x : ℝ) :
    det (S * S + x • (S * J * S)) = det S ^ 2 * det (1 + x • J) := by
  have : S * S + x • (S * J * S) = S * (1 + x • J) * S := by
    simp [mul_add, add_mul, Matrix.mul_smul]
  rw [this, det_mul, det_mul]
  ring

/-- **P3, the row sums.** `(diag v · J · diag v) 1 = v ⊙ (J v)`. -/
theorem congruence_row_sums (v : n → ℝ) (J : Matrix n n ℝ) (i : n) :
    ((diagonal v * J * diagonal v) *ᵥ (fun _ => 1)) i = v i * (J *ᵥ v) i := by
  simp only [mulVec, dotProduct, Matrix.mul_apply, diagonal_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp [Finset.sum_ite_eq', Finset.sum_mul, mul_comm, mul_left_comm, mul_assoc]

end gauge

end QOU.MTowerF3c
