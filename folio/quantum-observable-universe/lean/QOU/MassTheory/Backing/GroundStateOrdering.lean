import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul

/-!
# The interleaved, tail-packed arrangement does not minimise `Φ_q`

Backs `prop:ground-state-ordering`.  Everything is computed from the transfer-matrix
chain itself: the factor for a crossing of coefficient `d` is
`T(d) = !![h + d, 1; 1, d]` with `h = q - q⁻¹`, and `d = 0`, `-h/2`, `-h` for a
`pp`, `pn`, `nn` crossing.  At chain position `i` the product
`M_i = ∏_{j>i} T(d_ij)` is read out as `V̂_i = z · (M_i)₁₀ + (M_i)₁₁`, and
`Φ_q = Σ_i log |V̂_i|`.

Proved here, for `A = 5`, `Z = 1`, `N = 4`:
* the prescribed ordering `ordering[k] = proton ⟺ k odd ∧ k < 2Z` is `n p n n n`;
* for every `q > 1` and every `z` with `-q⁻¹ < z < q`, with the sorted position-`1`
  readout non-negative and the shared readouts at positions `2, 3` non-zero,
  `∏ |V̂_i| (p n n n n) < ∏ |V̂_i| (n p n n n)` (i.e. `Φ_q` with `log 0 = -∞`);
* at the canonical `z = q³/(q²+1)` and `1 < q ≤ 6/5`, `Φ_q(p n n n n) < Φ_q(n p n n n)`
  with `Real.log`;
* at `q = 1` the two volumes are equal (for every `z`).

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

/-- The quantum dilogarithm volume `Φ_q = Σ_i log |V̂_i|`. -/
noncomputable def Phi (q z : ℝ) (l : List Bool) : ℝ :=
  ((readouts q z l).map fun v => Real.log |v|).sum

/-- `exp Φ_q = ∏_i |V̂_i|` (faithful also when some readout vanishes). -/
noncomputable def absProd (q z : ℝ) (l : List Bool) : ℝ :=
  ((readouts q z l).map fun v => |v|).prod

/-- The interleaved, tail-packed arrangement: proton at `k` iff `k` odd and `k < 2Z`. -/
def ordering (A Z : ℕ) : List Bool :=
  (List.range A).map fun k => decide (k % 2 = 1 ∧ k < 2 * Z)

/-- The sorted arrangement `p n n n n`. -/
def sorted5 : List Bool := [true, false, false, false, false]

theorem ordering_5_1 : ordering 5 1 = [false, true, false, false, false] := by decide

/-! ### Eigen-coordinates -/

noncomputable def cPlus (q z : ℝ) : ℝ := (z + q⁻¹) / (q + q⁻¹)
noncomputable def cMinus (q z : ℝ) : ℝ := (q - z) / (q + q⁻¹)
noncomputable def cMix (q : ℝ) : ℝ := (q + q⁻¹) / 2
noncomputable def vhat (q z μp μm : ℝ) : ℝ := cPlus q z * μp + cMinus q z * μm

theorem denom_pos {q : ℝ} (hq : 0 < q) : 0 < q + q⁻¹ := by positivity

/-- The readouts of `p n n n n`, computed from the matrix chain. -/
theorem readouts_sorted {q : ℝ} (hq : 0 < q) (z : ℝ) :
    readouts q z sorted5 =
      [vhat q z (cMix q ^ 4) (cMix q ^ 4), vhat q z (q ^ 3)⁻¹ (-(q ^ 3)),
        vhat q z (q ^ 2)⁻¹ (q ^ 2), vhat q z q⁻¹ (-q), 1] := by
  have hq0 : q ≠ 0 := hq.ne'
  have h : q + q⁻¹ ≠ 0 := (denom_pos hq).ne'
  set_option linter.unusedSimpArgs false in
  simp only [sorted5, readouts, readout, chainM, List.map, List.prod_cons, List.prod_nil, T, dcoef,
    Bool.and_true, Bool.and_false, Bool.or_true, Bool.or_false, Bool.true_and,
    Bool.false_and, Bool.true_or, Bool.false_or, if_true, if_false, Bool.false_eq_true,
    Matrix.mul_fin_two, Matrix.one_fin_two, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val',
    Matrix.cons_val_fin_one, List.cons.injEq, and_true]
  unfold vhat cPlus cMinus cMix
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- The readouts of `n p n n n`, computed from the matrix chain. -/
theorem readouts_interleaved {q : ℝ} (hq : 0 < q) (z : ℝ) :
    readouts q z (ordering 5 1) =
      [vhat q z (cMix q * (q ^ 3)⁻¹) (cMix q * q ^ 3), vhat q z (cMix q ^ 3) (-(cMix q ^ 3)),
        vhat q z (q ^ 2)⁻¹ (q ^ 2), vhat q z q⁻¹ (-q), 1] := by
  have hq0 : q ≠ 0 := hq.ne'
  have h : q + q⁻¹ ≠ 0 := (denom_pos hq).ne'
  rw [ordering_5_1]
  set_option linter.unusedSimpArgs false in
  simp only [readouts, readout, chainM, List.map, List.prod_cons, List.prod_nil, T, dcoef,
    Bool.and_true, Bool.and_false, Bool.or_true, Bool.or_false, Bool.true_and,
    Bool.false_and, Bool.true_or, Bool.false_or, if_true, if_false, Bool.false_eq_true,
    Matrix.mul_fin_two, Matrix.one_fin_two, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val',
    Matrix.cons_val_fin_one, List.cons.injEq, and_true]
  unfold vhat cPlus cMinus cMix
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> field_simp <;> ring


/-! ### The gap and the comparison -/

theorem cPlus_add_cMinus {q : ℝ} (hq : 0 < q) (z : ℝ) : cPlus q z + cMinus q z = 1 := by
  have h : q + q⁻¹ ≠ 0 := (denom_pos hq).ne'
  unfold cPlus cMinus; field_simp; ring

/-- The gap identity: `V̂₀V̂₁(n p n n n) - V̂₀V̂₁(p n n n n) = 2 c₊ c₋ κ⁴ (q⁶-1)/q³`. -/
theorem readout_gap {q : ℝ} (hq : 0 < q) (z : ℝ) :
    vhat q z (cMix q * (q ^ 3)⁻¹) (cMix q * q ^ 3) * vhat q z (cMix q ^ 3) (-(cMix q ^ 3))
      - vhat q z (cMix q ^ 4) (cMix q ^ 4) * vhat q z (q ^ 3)⁻¹ (-(q ^ 3))
      = 2 * cPlus q z * cMinus q z * cMix q ^ 4 * (q ^ 6 - 1) / q ^ 3 := by
  have hq0 : q ≠ 0 := hq.ne'
  have h : q + q⁻¹ ≠ 0 := (denom_pos hq).ne'
  unfold vhat cPlus cMinus cMix
  field_simp
  ring

/-- `4 c₊ c₋ = 4q(q - z)(qz + 1)/(q² + 1)²`. -/
theorem weight_prod {q : ℝ} (hq : 0 < q) (z : ℝ) :
    4 * cPlus q z * cMinus q z = 4 * q * (q - z) * (q * z + 1) / (q ^ 2 + 1) ^ 2 := by
  have hq0 : q ≠ 0 := hq.ne'
  have h : q + q⁻¹ ≠ 0 := (denom_pos hq).ne'
  unfold cPlus cMinus
  field_simp

/-- **General clause.**  For `q > 1` and `-q⁻¹ < z < q`, if the sorted position-`1`
readout is non-negative and the shared readouts at positions `2, 3` are non-zero, then
`exp Φ_q(p n n n n) < exp Φ_q(n p n n n)`. -/
theorem sorted_lt_interleaved_general {q z : ℝ} (hq : 1 < q) (hz1 : -q⁻¹ < z) (hz2 : z < q)
    (hU : 0 ≤ readout q z false [false, false, false])
    (h2 : readout q z false [false, false] ≠ 0) (h3 : readout q z false [false] ≠ 0) :
    absProd q z sorted5 < absProd q z (ordering 5 1) := by
  have hq0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have hqi : q⁻¹ ≠ 0 := inv_ne_zero hq0.ne'
  have hs5 := readouts_sorted hq0 z
  simp only [sorted5, readouts, List.cons.injEq] at hs5
  obtain ⟨-, e1, e2, e3, -⟩ := hs5
  rw [e1] at hU; rw [e2] at h2; rw [e3] at h3
  unfold absProd
  rw [readouts_sorted hq0, readouts_interleaved hq0]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, abs_one, mul_one]
  have hcp : 0 < cPlus q z := div_pos (by linarith) (denom_pos hq0)
  have hcm : 0 < cMinus q z := div_pos (by linarith) (denom_pos hq0)
  have hmix : 0 < cMix q := by unfold cMix; positivity
  have h6 : (0 : ℝ) < q ^ 6 - 1 := by
    have : (1 : ℝ) < q ^ 6 := one_lt_pow₀ hq (by norm_num)
    linarith
  have hV0 : vhat q z (cMix q ^ 4) (cMix q ^ 4) = cMix q ^ 4 := by
    unfold vhat; rw [← add_mul, cPlus_add_cMinus hq0, one_mul]
  have hs : 0 ≤ vhat q z (cMix q ^ 4) (cMix q ^ 4) * vhat q z (q ^ 3)⁻¹ (-(q ^ 3)) := by
    rw [hV0]; exact mul_nonneg (pow_pos hmix 4).le hU
  have hgap := readout_gap hq0 z
  have hpos : 0 < 2 * cPlus q z * cMinus q z * cMix q ^ 4 * (q ^ 6 - 1) / q ^ 3 := by
    positivity
  have hlt : |vhat q z (cMix q ^ 4) (cMix q ^ 4) * vhat q z (q ^ 3)⁻¹ (-(q ^ 3))|
      < |vhat q z (cMix q * (q ^ 3)⁻¹) (cMix q * q ^ 3)
          * vhat q z (cMix q ^ 3) (-(cMix q ^ 3))| := by
    rw [abs_of_nonneg hs, abs_of_nonneg (by linarith)]
    linarith
  have h23 : 0 < |vhat q z (q ^ 2)⁻¹ (q ^ 2)| * |vhat q z q⁻¹ (-q)| :=
    mul_pos (abs_pos.mpr h2) (abs_pos.mpr h3)
  rw [abs_mul, abs_mul] at hlt
  nlinarith

/-- The canonical Markov parameter `z = q³/(q² + 1)`. -/
noncomputable def zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- **Canonical clause.**  At `z = q³/(q²+1)` and `1 < q ≤ 6/5`,
`Φ_q(p n n n n) < Φ_q(n p n n n)`. -/
theorem sorted_lt_interleaved_canonical {q : ℝ} (hq : 1 < q) (hq5 : q ≤ 6 / 5) :
    Phi q (zD q) sorted5 < Phi q (zD q) (ordering 5 1) := by
  have hq0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have hq0' : q ≠ 0 := hq0.ne'
  have hd : q + q⁻¹ ≠ 0 := (denom_pos hq0).ne'
  have hp2 : q ^ 2 + 1 ≠ 0 := by positivity
  have e1 : vhat q (zD q) (q ^ 3)⁻¹ (-(q ^ 3)) = (q ^ 4 + 1 - q ^ 6) / (q ^ 3 * (q ^ 2 + 1)) := by
    unfold vhat cPlus cMinus zD; field_simp; ring
  have e2 : vhat q (zD q) (q ^ 2)⁻¹ (q ^ 2) = (q ^ 4 + 1) / (q ^ 2 * (q ^ 2 + 1)) := by
    unfold vhat cPlus cMinus zD; field_simp; ring
  have e3 : vhat q (zD q) q⁻¹ (-q) = 1 / (q * (q ^ 2 + 1)) := by
    unfold vhat cPlus cMinus zD; field_simp; ring
  have h2' : q ^ 2 ≤ 36 / 25 := by nlinarith
  have h4' : q ^ 4 ≤ 1296 / 625 := by nlinarith
  have hV1 : 0 < vhat q (zD q) (q ^ 3)⁻¹ (-(q ^ 3)) := by
    rw [e1]; apply div_pos _ (by positivity); nlinarith [pow_pos hq0 4]
  have hV2 : 0 < vhat q (zD q) (q ^ 2)⁻¹ (q ^ 2) := by rw [e2]; positivity
  have hV3 : 0 < vhat q (zD q) q⁻¹ (-q) := by rw [e3]; positivity
  have hz1 : -q⁻¹ < zD q := by
    have : 0 < zD q := by unfold zD; positivity
    linarith [inv_pos.mpr hq0]
  have hz2 : zD q < q := by
    unfold zD; rw [div_lt_iff₀ (by positivity)]; nlinarith
  have hs5 := readouts_sorted hq0 (zD q)
  simp only [sorted5, readouts, List.cons.injEq] at hs5
  obtain ⟨-, f1, f2, f3, -⟩ := hs5
  have hmain := sorted_lt_interleaved_general hq hz1 hz2
    (by rw [f1]; exact hV1.le) (by rw [f2]; exact hV2.ne') (by rw [f3]; exact hV3.ne')
  have hmix : 0 < cMix q := by unfold cMix; positivity
  have hV0 : vhat q (zD q) (cMix q ^ 4) (cMix q ^ 4) = cMix q ^ 4 := by
    unfold vhat; rw [← add_mul, cPlus_add_cMinus hq0, one_mul]
  -- `Φ = log ∏ |V̂_i|` once every factor is non-zero
  have hlog : ∀ l : List ℝ, (∀ v ∈ l, v ≠ 0) →
      (l.map fun v => Real.log |v|).sum = Real.log ((l.map fun v => |v|).prod) := by
    intro l hl
    induction l with
    | nil => simp
    | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, List.prod_cons]
      rw [ih (fun v hv => hl v (List.mem_cons_of_mem a hv)),
        Real.log_mul (abs_ne_zero.mpr (hl a (List.mem_cons_self))) ]
      exact List.prod_ne_zero (by
        simp only [List.mem_map, not_exists, not_and]
        intro x hx h0; exact hl x (List.mem_cons_of_mem a hx) (abs_eq_zero.mp h0))
  have hsne : ∀ v ∈ readouts q (zD q) sorted5, v ≠ 0 := by
    rw [readouts_sorted hq0]
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro v (rfl | rfl | rfl | rfl | rfl)
    · rw [hV0]; exact (pow_pos hmix 4).ne'
    · exact hV1.ne'
    · exact hV2.ne'
    · exact hV3.ne'
    · exact one_ne_zero
  have hpos : 0 < absProd q (zD q) sorted5 := by
    unfold absProd
    rw [readouts_sorted hq0]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, abs_one, mul_one]
    rw [hV0]
    have := pow_pos hmix 4
    positivity
  have hipos : 0 < absProd q (zD q) (ordering 5 1) := hpos.trans hmain
  have hine : ∀ v ∈ readouts q (zD q) (ordering 5 1), v ≠ 0 := by
    intro v hv h0
    have : absProd q (zD q) (ordering 5 1) = 0 := by
      unfold absProd
      exact List.prod_eq_zero (List.mem_map.mpr ⟨v, hv, by rw [h0, abs_zero]⟩)
    linarith
  unfold Phi
  rw [hlog _ hsne, hlog _ hine]
  exact Real.log_lt_log hpos hmain

/-- **At `q = 1` the two volumes are equal**: `h = 0`, every crossing coefficient vanishes,
and both arrangements give the same readouts. -/
theorem phi_eq_at_one (z : ℝ) : Phi 1 z sorted5 = Phi 1 z (ordering 5 1) := by
  rw [ordering_5_1]
  simp [Phi, sorted5, readouts, readout, chainM, dcoef, T]

/-- **Proposition (`prop:ground-state-ordering`), bundled.**  The interleaved,
tail-packed arrangement at `A = 5`, `Z = 1` is `n p n n n`; it is not a `Φ_q`-minimiser for
`1 < q ≤ 6/5` at `z = q³/(q²+1)`, the sorted `p n n n n` being strictly smaller; the
general-window clause holds; and at `q = 1` the two volumes are equal. -/
theorem ground_state_ordering :
    ordering 5 1 = [false, true, false, false, false]
    ∧ (∀ q : ℝ, 1 < q → q ≤ 6 / 5 → Phi q (zD q) sorted5 < Phi q (zD q) (ordering 5 1))
    ∧ (∀ q z : ℝ, 1 < q → -q⁻¹ < z → z < q →
        0 ≤ readout q z false [false, false, false] →
        readout q z false [false, false] ≠ 0 → readout q z false [false] ≠ 0 →
        absProd q z sorted5 < absProd q z (ordering 5 1))
    ∧ (∀ z : ℝ, Phi 1 z sorted5 = Phi 1 z (ordering 5 1)) :=
  ⟨ordering_5_1, fun _ hq hq5 => sorted_lt_interleaved_canonical hq hq5,
    fun _ _ hq hz1 hz2 hU h2 h3 => sorted_lt_interleaved_general hq hz1 hz2 hU h2 h3,
    phi_eq_at_one⟩

end QOU.MassTheory.Backing.GroundStateOrdering
