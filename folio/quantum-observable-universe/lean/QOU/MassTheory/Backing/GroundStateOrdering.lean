import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# The interleaved, tail-packed arrangement does not minimise `Φ_q` (ordered-ring part)

Backs `prop:ground-state-ordering`.  Everything is computed from the transfer-matrix
chain itself: the factor for a crossing of coefficient `d` is
`T(d) = !![h + d, 1; 1, d]` with `h = q - q⁻¹`, and `d = 0`, `-h/2`, `-h` for a
`pp`, `pn`, `nn` crossing.  At chain position `i` the product
`M_i = ∏_{j>i} T(d_ij)` is read out as `V̂_i = z · (M_i)₁₀ + (M_i)₁₁`, and
`exp Φ_q = ∏_i |V̂_i|` (`absProd`).

Proved here, for `A = 5`, `Z = 1`, `N = 4`, with ring arithmetic only (no logarithm; the
one relation used is `q · q⁻¹ = 1`, §7c):
* the prescribed ordering `ordering[k] = proton ⟺ k odd ∧ k < 2Z` is `n p n n n`;
* the readouts of both arrangements as Laurent polynomials in `q`, linear in `z`
  (`readouts_sorted`, `readouts_interleaved`), and the gap identity
  `(q + q⁻¹)² (V̂₀V̂₁(n p n n n) - V̂₀V̂₁(p n n n n)) = 2 (z + q⁻¹)(q - z) κ⁴ (q⁶ - 1) q⁻³`
  with `κ = (q + q⁻¹)/2` (`readout_gap`);
* for every `q > 1` and every `z` with `-q⁻¹ < z < q`, with the sorted position-`1`
  readout non-negative and the shared readouts at positions `2, 3` non-zero,
  `∏ |V̂_i| (p n n n n) < ∏ |V̂_i| (n p n n n)`;
* at the canonical `z = q³/(q²+1)` and `1 < q ≤ 6/5`, every readout of `p n n n n` is
  positive and the same strict inequality holds.

The logarithmic form `Φ_q = Σ_i log |V̂_i|` (`Real.log`) and the bundled proposition are
`QOU.Transcendental.MassTheory.Backing.GroundStateOrdering`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/ground-state-ordering.md
-/

namespace QOU.MassTheory.Backing.GroundStateOrdering

open Matrix

/-- The crossing coefficient: `0` for `pp`, `-h/2` for `pn`/`np`, `-h` for `nn`
(`true` = proton). -/
noncomputable def dcoef (q : ℝ) (x y : Bool) : ℝ :=
  if x && y then 0 else if x || y then -(q - q⁻¹) / 2 else -(q - q⁻¹)

/-- The transfer factor `T(d) = S + d·1`, `S = !![h, 1; 1, 0]`. -/
noncomputable def T (q d : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![q - q⁻¹ + d, 1; 1, d]

/-- `M_i`: the product of transfer factors over the suffix after a nucleon `x`. -/
noncomputable def chainM (q : ℝ) (x : Bool) (rest : List Bool) : Matrix (Fin 2) (Fin 2) ℝ :=
  (rest.map fun y => T q (dcoef q x y)).prod

/-- The readout `V̂ = z (M)₁₀ + (M)₁₁` of a nucleon `x` followed by `rest`. -/
noncomputable def readout (q z : ℝ) (x : Bool) (rest : List Bool) : ℝ :=
  z * chainM q x rest 1 0 + chainM q x rest 1 1

/-- The readouts along an arrangement. -/
noncomputable def readouts (q z : ℝ) : List Bool → List ℝ
  | [] => []
  | x :: rest => readout q z x rest :: readouts q z rest

/-- `exp Φ_q = ∏_i |V̂_i|` (faithful also when some readout vanishes). -/
noncomputable def absProd (q z : ℝ) (l : List Bool) : ℝ :=
  ((readouts q z l).map fun v => |v|).prod

/-- The interleaved, tail-packed arrangement: proton at `k` iff `k` odd and `k < 2Z`. -/
def ordering (A Z : ℕ) : List Bool :=
  (List.range A).map fun k => decide (k % 2 = 1 ∧ k < 2 * Z)

/-- The sorted arrangement `p n n n n`. -/
def sorted5 : List Bool := [true, false, false, false, false]

theorem ordering_5_1 : ordering 5 1 = [false, true, false, false, false] := by decide

/-- `κ = [2]_q / 2 = (q + q⁻¹)/2`, the symmetric eigenvalue of a `pn` crossing. -/
noncomputable def cMix (q : ℝ) : ℝ := (q + q⁻¹) / 2

/-! ### The readouts, from the matrix chain -/

/-- The readouts of `p n n n n`, computed from the matrix chain. -/
theorem readouts_sorted {q : ℝ} (hq0 : q ≠ 0) (z : ℝ) :
    readouts q z sorted5 =
      [cMix q ^ 4, -q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3,
        q ^ 2 - 1 + q⁻¹ ^ 2 - z * (q - q⁻¹), z - (q - q⁻¹), 1] := by
  have hu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  set_option linter.unusedSimpArgs false in
  simp only [sorted5, readouts, readout, chainM, List.map, List.prod_cons, List.prod_nil, T, dcoef,
    Bool.and_true, Bool.and_false, Bool.or_true, Bool.or_false, Bool.true_and,
    Bool.false_and, Bool.true_or, Bool.false_or, if_true, if_false, Bool.false_eq_true,
    Matrix.mul_fin_two, Matrix.one_fin_two, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val',
    Matrix.cons_val_fin_one, List.cons.injEq, and_true]
  unfold cMix
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (-q ^ 2 / 2 - q⁻¹ ^ 2 / 2 - 1) * hu
  · linear_combination (3 * q - 3 * q⁻¹ - 2 * z) * hu
  · linear_combination (-2) * hu
  · ring
  · ring

/-- The readouts of `n p n n n`, computed from the matrix chain. -/
theorem readouts_interleaved {q : ℝ} (hq0 : q ≠ 0) (z : ℝ) :
    readouts q z (ordering 5 1) =
      [(q ^ 4 - q ^ 3 * z + z * q⁻¹ ^ 3 + q⁻¹ ^ 4) / 2, cMix q ^ 2 * (2 * z - (q - q⁻¹)) / 2,
        q ^ 2 - 1 + q⁻¹ ^ 2 - z * (q - q⁻¹), z - (q - q⁻¹), 1] := by
  have hu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  rw [ordering_5_1]
  set_option linter.unusedSimpArgs false in
  simp only [readouts, readout, chainM, List.map, List.prod_cons, List.prod_nil, T, dcoef,
    Bool.and_true, Bool.and_false, Bool.or_true, Bool.or_false, Bool.true_and,
    Bool.false_and, Bool.true_or, Bool.false_or, if_true, if_false, Bool.false_eq_true,
    Matrix.mul_fin_two, Matrix.one_fin_two, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val',
    Matrix.cons_val_fin_one, List.cons.injEq, and_true]
  unfold cMix
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination
      (-2 * q ^ 2 + 3 * q * q⁻¹ + 3 * q * z / 2 - 2 * q⁻¹ ^ 2 - 3 * q⁻¹ * z / 2 - 1) * hu
  · linear_combination (q / 2 - q⁻¹ / 2 - z) * hu
  · linear_combination (-2) * hu
  · ring
  · ring

/-! ### The gap and the comparison -/

/-- The gap identity, denominators cleared:
`(q + q⁻¹)² (V̂₀V̂₁(n p n n n) - V̂₀V̂₁(p n n n n)) = 2 (z + q⁻¹)(q - z) κ⁴ (q⁶ - 1) q⁻³`. -/
theorem readout_gap {q : ℝ} (hq0 : q ≠ 0) (z : ℝ) :
    (q + q⁻¹) ^ 2 * ((q ^ 4 - q ^ 3 * z + z * q⁻¹ ^ 3 + q⁻¹ ^ 4) / 2 * (cMix q ^ 2 * (2 * z - (q - q⁻¹)) / 2)
      - cMix q ^ 4 * (-q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3))
      = 2 * (z + q⁻¹) * (q - z) * cMix q ^ 4 * (q ^ 6 - 1) * q⁻¹ ^ 3 := by
  have hu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  unfold cMix
  linear_combination
    (-q ^ 10*q⁻¹ ^ 3/8 - q ^ 10*q⁻¹ ^ 2*z/8 - q ^ 9*q⁻¹ ^ 4/2 - 3*q ^ 9*q⁻¹ ^ 3*z/8 + q ^ 9*q⁻¹
      ^ 2*z ^ 2/8 - q ^ 9*q⁻¹ ^ 2/8 - q ^ 9*q⁻¹*z/8 - 3*q ^ 8*q⁻¹ ^ 5/4 - q ^ 8*q⁻¹ ^
      4*z/4 + q ^ 8*q⁻¹ ^ 3*z ^ 2/2 - q ^ 8*q⁻¹ ^ 3/2 - 3*q ^ 8*q⁻¹ ^ 2*z/8 + q ^ 8*q⁻¹*z
      ^ 2/8 - q ^ 8*q⁻¹/8 - q ^ 8*z/8 - q ^ 7*q⁻¹ ^ 6/2 + q ^ 7*q⁻¹ ^ 5*z/4 + 3*q ^ 7*q⁻¹
      ^ 4*z ^ 2/4 - 3*q ^ 7*q⁻¹ ^ 4/4 - q ^ 7*q⁻¹ ^ 3*z/4 + q ^ 7*q⁻¹ ^ 2*z ^ 2/2 - q ^
      7*q⁻¹ ^ 2/2 - 3*q ^ 7*q⁻¹*z/8 + q ^ 7*z ^ 2/8 + q ^ 7/16 - q ^ 6*q⁻¹ ^ 7/8 + 3*q ^
      6*q⁻¹ ^ 6*z/8 + q ^ 6*q⁻¹ ^ 5*z ^ 2/2 - q ^ 6*q⁻¹ ^ 5/2 + q ^ 6*q⁻¹ ^ 4*z/4 + 3*q ^
      6*q⁻¹ ^ 3*z ^ 2/4 - 3*q ^ 6*q⁻¹ ^ 3/4 - q ^ 6*q⁻¹ ^ 2*z/4 + q ^ 6*q⁻¹*z ^ 2/2 + 5*q
      ^ 6*q⁻¹/16 - q ^ 6*z/16 + q ^ 5*q⁻¹ ^ 7*z/8 + q ^ 5*q⁻¹ ^ 6*z ^ 2/8 - q ^ 5*q⁻¹ ^
      6/8 + 3*q ^ 5*q⁻¹ ^ 5*z/8 + q ^ 5*q⁻¹ ^ 4*z ^ 2/2 - q ^ 5*q⁻¹ ^ 4/2 + q ^ 5*q⁻¹ ^
      3*z/4 + 3*q ^ 5*q⁻¹ ^ 2*z ^ 2/4 + 9*q ^ 5*q⁻¹ ^ 2/16 - 3*q ^ 5*q⁻¹*z/8 + q ^ 4*q⁻¹ ^
      6*z/8 + q ^ 4*q⁻¹ ^ 5*z ^ 2/8 - q ^ 4*q⁻¹ ^ 5/8 + 3*q ^ 4*q⁻¹ ^ 4*z/8 + q ^ 4*q⁻¹ ^
      3*z ^ 2/2 + 5*q ^ 4*q⁻¹ ^ 3/16 - 15*q ^ 4*q⁻¹ ^ 2*z/16 + q ^ 3*q⁻¹ ^ 5*z/8 + q ^
      3*q⁻¹ ^ 4*z ^ 2/8 - 5*q ^ 3*q⁻¹ ^ 4/16 - 5*q ^ 3*q⁻¹ ^ 3*z/4 - 9*q ^ 2*q⁻¹ ^ 5/16 -
      15*q ^ 2*q⁻¹ ^ 4*z/16 - 5*q*q⁻¹ ^ 6/16 - 3*q*q⁻¹ ^ 5*z/8 - q⁻¹ ^ 7/16 - q⁻¹ ^ 6*z/16) * hu

/-- **General clause.**  For `q > 1` and `-q⁻¹ < z < q`, if the sorted position-`1`
readout is non-negative and the shared readouts at positions `2, 3` are non-zero, then
`exp Φ_q(p n n n n) < exp Φ_q(n p n n n)`. -/
theorem sorted_lt_interleaved_general {q z : ℝ} (hq : 1 < q) (hz1 : -q⁻¹ < z) (hz2 : z < q)
    (hU : 0 ≤ readout q z false [false, false, false])
    (h2 : readout q z false [false, false] ≠ 0) (h3 : readout q z false [false] ≠ 0) :
    absProd q z sorted5 < absProd q z (ordering 5 1) := by
  have hq0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have hs5 := readouts_sorted hq0.ne' z
  simp only [sorted5, readouts, List.cons.injEq] at hs5
  obtain ⟨-, e1, e2, e3, -⟩ := hs5
  rw [e1] at hU; rw [e2] at h2; rw [e3] at h3
  unfold absProd
  rw [readouts_sorted hq0.ne', readouts_interleaved hq0.ne']
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, abs_one, mul_one]
  have hmix : 0 < cMix q := by unfold cMix; positivity
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq0
  have h6 : (0 : ℝ) < q ^ 6 - 1 := by
    have : (1 : ℝ) < q ^ 6 := one_lt_pow₀ hq (by norm_num)
    linarith
  have hs : 0 ≤ cMix q ^ 4 * (-q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3) :=
    mul_nonneg (pow_pos hmix 4).le hU
  have hgap := readout_gap hq0.ne' z
  have hrhs : 0 < 2 * (z + q⁻¹) * (q - z) * cMix q ^ 4 * (q ^ 6 - 1) * q⁻¹ ^ 3 := by
    have ha : 0 < z + q⁻¹ := by linarith
    have hb : 0 < q - z := by linarith
    positivity
  have hd : 0 < (q + q⁻¹) ^ 2 := by positivity
  have hpos : 0 < (q ^ 4 - q ^ 3 * z + z * q⁻¹ ^ 3 + q⁻¹ ^ 4) / 2 * (cMix q ^ 2 * (2 * z - (q - q⁻¹)) / 2)
      - cMix q ^ 4 * (-q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3) :=
    pos_of_mul_pos_right (hgap ▸ hrhs) hd.le
  have hlt : |cMix q ^ 4| * |-q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3|
      < |(q ^ 4 - q ^ 3 * z + z * q⁻¹ ^ 3 + q⁻¹ ^ 4) / 2| * |cMix q ^ 2 * (2 * z - (q - q⁻¹)) / 2| := by
    rw [← abs_mul, ← abs_mul, abs_of_nonneg hs, abs_of_nonneg (by linarith)]
    linarith
  have h23 : 0 < |q ^ 2 - 1 + q⁻¹ ^ 2 - z * (q - q⁻¹)| * |z - (q - q⁻¹)| :=
    mul_pos (abs_pos.mpr h2) (abs_pos.mpr h3)
  nlinarith

/-- The canonical Markov parameter `z = q³/(q² + 1)`. -/
noncomputable def zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- **Canonical clause.**  At `z = q³/(q²+1)` and `1 < q ≤ 6/5`, every readout of
`p n n n n` is positive, so `exp Φ_q(p n n n n) > 0`, and
`exp Φ_q(p n n n n) < exp Φ_q(n p n n n)`. -/
theorem sorted_lt_interleaved_canonical_absProd {q : ℝ} (hq : 1 < q) (hq5 : q ≤ 6 / 5) :
    0 < absProd q (zD q) sorted5 ∧ absProd q (zD q) sorted5 < absProd q (zD q) (ordering 5 1) := by
  have hq0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have hu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq0
  have hp2 : 0 < q ^ 2 + 1 := by positivity
  have hzD : zD q * (q ^ 2 + 1) = q ^ 3 := by unfold zD; exact div_mul_cancel₀ _ hp2.ne'
  -- `(q² + 1) · V̂ᵢ(zD)` for the shared readouts, linear in `z`
  set z := zD q with hz
  have e1 : (q ^ 2 + 1) * (-q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3) = q⁻¹ ^ 3 * (q ^ 4 + 1 - q ^ 6) := by
    linear_combination (q ^ 2 + q⁻¹ ^ 2 - 1) * hzD +
      (q ^ 5 * q⁻¹ ^ 2 + q ^ 4 * q⁻¹ - q ^ 3 * q⁻¹ ^ 2 + q ^ 3 + q * q⁻¹ ^ 2 - q + q⁻¹) * hu
  have e2 : (q ^ 2 + 1) * (q ^ 2 - 1 + q⁻¹ ^ 2 - z * (q - q⁻¹)) = q⁻¹ ^ 2 * (q ^ 4 + 1) := by
    linear_combination (-q + q⁻¹) * hzD + (-q ^ 3 * q⁻¹ + q * q⁻¹ + 1) * hu
  have e3 : (q ^ 2 + 1) * (z - (q - q⁻¹)) = q⁻¹ := by
    linear_combination hzD + q * hu
  have h2' : q ^ 2 ≤ 36 / 25 := by nlinarith
  have h4' : q ^ 4 ≤ 1296 / 625 := by nlinarith
  have hV1 : 0 < -q ^ 3 + q ^ 2 * z + q - z - q⁻¹ + z * q⁻¹ ^ 2 + q⁻¹ ^ 3 := by
    have : 0 < q ^ 4 + 1 - q ^ 6 := by nlinarith [pow_pos hq0 4]
    exact pos_of_mul_pos_right (e1 ▸ mul_pos (pow_pos hqi 3) this) hp2.le
  have hV2 : 0 < q ^ 2 - 1 + q⁻¹ ^ 2 - z * (q - q⁻¹) :=
    pos_of_mul_pos_right (e2 ▸ mul_pos (pow_pos hqi 2) (by positivity)) hp2.le
  have hV3 : 0 < z - (q - q⁻¹) := pos_of_mul_pos_right (by rw [e3]; exact hqi) hp2.le
  have hz1 : -q⁻¹ < z := by
    have : 0 < z := by rw [hz]; unfold zD; positivity
    linarith
  have hz2 : z < q := by
    rw [hz]; unfold zD; rw [div_lt_iff₀ hp2]; nlinarith
  have hs5 := readouts_sorted hq0.ne' z
  simp only [sorted5, readouts, List.cons.injEq] at hs5
  obtain ⟨-, f1, f2, f3, -⟩ := hs5
  have hmain := sorted_lt_interleaved_general hq hz1 hz2
    (by rw [f1]; exact hV1.le) (by rw [f2]; exact hV2.ne') (by rw [f3]; exact hV3.ne')
  have hmix : 0 < cMix q := by unfold cMix; positivity
  refine ⟨?_, hmain⟩
  unfold absProd
  rw [readouts_sorted hq0.ne']
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, abs_one, mul_one]
  have := pow_pos hmix 4
  rw [abs_of_pos this, abs_of_pos hV1, abs_of_pos hV2, abs_of_pos hV3]
  positivity

end QOU.MassTheory.Backing.GroundStateOrdering
