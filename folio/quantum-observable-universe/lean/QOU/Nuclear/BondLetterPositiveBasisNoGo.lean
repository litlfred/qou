import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# No letter-wise positive basis for nucleon bond words (bean `qou-brng`)

The bond letters are `V(s) = σ_s σ_{s+1}⁻¹` with `σ = q - e`, `σ⁻¹ = q⁻¹ - e` (convention D,
`σ - σ⁻¹ = h = q - q⁻¹`, loop value `d = q + q⁻¹`). On the two-dimensional `(2,1)` block of `TL_3`
(the `p21` nucleon block) the generators act by `e₁ = !![d, 1; 0, 0]`, `e₂ = !![0, 0; 1, d]`.

What this file proves, over a commutative ring and then over an ordered field:

* `trace_V`: the `(2,1)` character of one letter is `tr V = 1 - q² - q⁻² = -(1 + h²)`, and
  `det V = 1`; so `tr V < 0` for every real `q > 0`.
* `trace_nonneg_of_cone`: a nonnegative combination of matrices with nonnegative trace has
  nonnegative trace. Hence (`V_not_in_cone`) no basis whose members have nonnegative `(2,1)`
  character can expand a letter `V(s)` with nonnegative coefficients.
* The Temperley–Lieb diagram basis `1, e₁, e₂, e₁e₂, e₂e₁` and the Kazhdan–Lusztig basis
  `C'_1 = 1`, `C'_s = d - e_s`, `C'_{s₁s₂} = C'_{s₁} C'_{s₂}`, `C'_{w₀}` all have nonnegative `(2,1)`
  characters (`2, d, d, 1, 1` and `2, d, d, 1, 1, 0`) when `d ≥ 0`, and `C'_{w₀}` acts by zero on the
  block. So neither basis makes a bond letter positive (`V_not_TL_positive`, `V_not_KL_positive`).
* The obstruction is letter-wise only: `trace_V_cube` shows the nucleon factor `V³` has
  `(2,1)` character `(1 + h²)(3 - (1 + h²)²)`, positive exactly when `(1 + h²)² < 3`
  (`trace_V_cube_pos`). The sign of a word's character is a property of the whole word, which is
  why the one-sign decomposition of a reading-3 passer is its irreducible (Gelfand–Tsetlin) one.

Human statement: computations/probes/bond_word_positive_basis/README.md. Mathlib only; no
measured value enters; nothing fitted.
-/

namespace QOU.Nuclear.BondLetterPositiveBasisNoGo

open Matrix

section Ring

variable {R : Type*} [CommRing R]

/-- `e₁` on the `(2,1)` block of `TL_3`, loop value `d`. -/
def e1 (d : R) : Matrix (Fin 2) (Fin 2) R := !![d, 1; 0, 0]

/-- `e₂` on the `(2,1)` block of `TL_3`, loop value `d`. -/
def e2 (d : R) : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, d]

theorem e1_sq (d : R) : e1 d * e1 d = d • e1 d := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e1, Matrix.mul_apply, Fin.sum_univ_two]

theorem e2_sq (d : R) : e2 d * e2 d = d • e2 d := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e2, Matrix.mul_apply, Fin.sum_univ_two]

theorem e1_e2_e1 (d : R) : e1 d * e2 d * e1 d = e1 d := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e1, e2, Matrix.mul_apply, Fin.sum_univ_two]

theorem e2_e1_e2 (d : R) : e2 d * e1 d * e2 d = e2 d := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [e1, e2, Matrix.mul_apply, Fin.sum_univ_two]

/-- `σ = q - e` and `σ⁻¹ = q⁻¹ - e`, with `qi` standing for `q⁻¹`. -/
def sig (q : R) (e : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R := q • 1 - e

/-- The bond letter `V = σ₁ σ₂⁻¹` on the `(2,1)` block. -/
def V (q qi : R) : Matrix (Fin 2) (Fin 2) R := sig q (e1 (q + qi)) * sig qi (e2 (q + qi))

/-- The `(2,1)` character of one bond letter: `tr V = 1 - q² - q⁻²`. -/
theorem trace_V (q qi : R) : (V q qi).trace = 1 - q ^ 2 - qi ^ 2 := by
  simp [V, sig, e1, e2, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- Same, as `-(1 + h²)` with `h = q - q⁻¹`. -/
theorem trace_V_eq_neg (q qi : R) (hq : q * qi = 1) :
    (V q qi).trace = -(1 + (q - qi) ^ 2) := by
  rw [trace_V q qi]; linear_combination (-2 : R) * hq

theorem det_V (q qi : R) (hq : q * qi = 1) : (V q qi).det = 1 := by
  simp [V, sig, e1, e2, Matrix.det_fin_two]
  linear_combination (q * qi + 1) * hq

/-- Cayley–Hamilton for a `2 × 2` matrix of determinant one: `M² = (tr M) M - 1`. -/
theorem sq_of_det_one (M : Matrix (Fin 2) (Fin 2) R) (h : M.det = 1) :
    M * M = M.trace • M - 1 := by
  rw [Matrix.det_fin_two] at h
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | ring1 | linear_combination h | linear_combination -h

/-- Trace recursion: `tr V^(k+2) = (tr V) tr V^(k+1) - tr V^k`. -/
theorem trace_pow_succ_succ (M : Matrix (Fin 2) (Fin 2) R) (h : M.det = 1) (k : ℕ) :
    (M ^ (k + 2)).trace = M.trace * (M ^ (k + 1)).trace - (M ^ k).trace := by
  have : M ^ (k + 2) = M.trace • M ^ (k + 1) - M ^ k := by
    rw [pow_add M k 2, pow_two, sq_of_det_one M h, mul_sub, mul_smul_comm, mul_one, ← pow_succ]
  rw [this, Matrix.trace_sub, Matrix.trace_smul, smul_eq_mul]

/-- The nucleon factor `V³` on the `(2,1)` block: `tr V³ = c³ - 3c`, `c = tr V`. -/
theorem trace_V_cube (q qi : R) (hq : q * qi = 1) :
    ((V q qi) ^ 3).trace = (1 + (q - qi) ^ 2) * (3 - (1 + (q - qi) ^ 2) ^ 2) := by
  have h3 := trace_pow_succ_succ (V q qi) (det_V q qi hq) 1
  have h2 := trace_pow_succ_succ (V q qi) (det_V q qi hq) 0
  simp only [pow_zero, Matrix.trace_one, Fintype.card_fin, pow_one, zero_add] at h2 h3
  rw [show (1 : ℕ) + 2 = 3 from rfl] at h3
  rw [h3, h2, trace_V_eq_neg q qi hq]
  push_cast; ring

/-! ### Kazhdan–Lusztig elements on the `(2,1)` block -/

/-- `C'_s = σ_s + q⁻¹ = d - e_s`. -/
def C1 (d : R) : Matrix (Fin 2) (Fin 2) R := d • 1 - e1 d
def C2 (d : R) : Matrix (Fin 2) (Fin 2) R := d • 1 - e2 d

/-- `C'_{w₀} = C'_1 C'_2 C'_1 - C'_1` acts by zero on the `(2,1)` block. -/
theorem C_w0_zero (d : R) : C1 d * C2 d * C1 d - C1 d = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [C1, C2, e1, e2, Matrix.mul_apply, Fin.sum_univ_two]

theorem trace_C1 (d : R) : (C1 d).trace = d := by
  simp [C1, e1, Matrix.trace_fin_two]; ring

theorem trace_C2 (d : R) : (C2 d).trace = d := by
  simp [C2, e2, Matrix.trace_fin_two]; ring

theorem trace_C1C2 (d : R) : (C1 d * C2 d).trace = 1 := by
  simp [C1, C2, e1, e2, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]

theorem trace_C2C1 (d : R) : (C2 d * C1 d).trace = 1 := by
  simp [C1, C2, e1, e2, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]

theorem trace_e1e2 (d : R) : (e1 d * e2 d).trace = 1 := by
  simp [e1, e2, Matrix.trace_fin_two]

theorem trace_e2e1 (d : R) : (e2 d * e1 d).trace = 1 := by
  simp [e1, e2, Matrix.trace_fin_two]

end Ring

section Ordered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A nonnegative combination of matrices with nonnegative trace has nonnegative trace. -/
theorem trace_nonneg_of_cone {ι : Type*} (s : Finset ι) (b : ι → Matrix (Fin 2) (Fin 2) K)
    (c : ι → K) (hb : ∀ i ∈ s, 0 ≤ (b i).trace) (hc : ∀ i ∈ s, 0 ≤ c i) :
    0 ≤ (∑ i ∈ s, c i • b i).trace := by
  rw [Matrix.trace_sum]
  exact Finset.sum_nonneg fun i hi => by
    rw [Matrix.trace_smul, smul_eq_mul]; exact mul_nonneg (hc i hi) (hb i hi)

/-- One bond letter has negative `(2,1)` character at every real `q > 0`. -/
theorem trace_V_neg (q : K) (hq : 0 < q) : (V q q⁻¹).trace < 0 := by
  rw [trace_V_eq_neg q q⁻¹ (mul_inv_cancel₀ hq.ne')]
  have : 0 ≤ (q - q⁻¹) ^ 2 := sq_nonneg _
  linarith

/-- No-go: a bond letter is not a nonnegative combination of any family of `(2,1)`-block matrices
with nonnegative trace. -/
theorem V_not_in_cone (q : K) (hq : 0 < q) {ι : Type*} (s : Finset ι)
    (b : ι → Matrix (Fin 2) (Fin 2) K) (c : ι → K) (hb : ∀ i ∈ s, 0 ≤ (b i).trace)
    (hc : ∀ i ∈ s, 0 ≤ c i) : V q q⁻¹ ≠ ∑ i ∈ s, c i • b i := by
  intro h
  have := trace_nonneg_of_cone s b c hb hc
  rw [← h] at this
  exact absurd (trace_V_neg q hq) (not_lt.mpr this)

/-- The Temperley–Lieb diagram basis of `TL_3` on the `(2,1)` block. -/
def tlBasis (d : K) : Fin 5 → Matrix (Fin 2) (Fin 2) K :=
  ![1, e1 d, e2 d, e1 d * e2 d, e2 d * e1 d]

/-- The Kazhdan–Lusztig basis `C'_w` of `H_3` on the `(2,1)` block. -/
def klBasis (d : K) : Fin 6 → Matrix (Fin 2) (Fin 2) K :=
  ![1, C1 d, C2 d, C1 d * C2 d, C2 d * C1 d, C1 d * C2 d * C1 d - C1 d]

theorem tlBasis_trace_nonneg (d : K) (hd : 0 ≤ d) (i : Fin 5) : 0 ≤ (tlBasis d i).trace := by
  fin_cases i <;> simp [tlBasis, e1, e2, Matrix.trace_fin_two, hd]

theorem klBasis_trace_nonneg (d : K) (hd : 0 ≤ d) (i : Fin 6) : 0 ≤ (klBasis d i).trace := by
  fin_cases i <;>
    simp [klBasis, trace_C1, trace_C2, trace_C1C2, trace_C2C1, C_w0_zero, hd]

/-- No nonnegative expansion of a bond letter in the Temperley–Lieb diagram basis. -/
theorem V_not_TL_positive (q : K) (hq : 0 < q) (c : Fin 5 → K) (hc : ∀ i, 0 ≤ c i) :
    V q q⁻¹ ≠ ∑ i, c i • tlBasis (q + q⁻¹) i :=
  V_not_in_cone q hq Finset.univ _ c
    (fun i _ => tlBasis_trace_nonneg _ (add_pos hq (inv_pos.mpr hq)).le i) (fun i _ => hc i)

/-- No nonnegative expansion of a bond letter in the Kazhdan–Lusztig basis `C'_w`. -/
theorem V_not_KL_positive (q : K) (hq : 0 < q) (c : Fin 6 → K) (hc : ∀ i, 0 ≤ c i) :
    V q q⁻¹ ≠ ∑ i, c i • klBasis (q + q⁻¹) i :=
  V_not_in_cone q hq Finset.univ _ c
    (fun i _ => klBasis_trace_nonneg _ (add_pos hq (inv_pos.mpr hq)).le i) (fun i _ => hc i)

/-- The nucleon factor `V³` is positive on the `(2,1)` block exactly in the window
`(1 + h²)² < 3`; one letter is negative there. -/
theorem trace_V_cube_pos (q : K) (hq : 0 < q) (hw : (1 + (q - q⁻¹) ^ 2) ^ 2 < 3) :
    0 < ((V q q⁻¹) ^ 3).trace := by
  rw [trace_V_cube q q⁻¹ (mul_inv_cancel₀ hq.ne')]
  have : 0 < 1 + (q - q⁻¹) ^ 2 := by positivity
  exact mul_pos this (by linarith)

end Ordered

end QOU.Nuclear.BondLetterPositiveBasisNoGo
