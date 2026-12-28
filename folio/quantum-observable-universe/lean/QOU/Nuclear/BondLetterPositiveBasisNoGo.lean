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

What this file proves, over a commutative ring and then over an ordered commutative ring:

* `trace_V`: the `(2,1)` character of one letter is `tr V = 1 - q² - q⁻² = -(1 + h²)`, and
  `det V = 1`; so `tr V < 0` in every ordered commutative ring.
* A nonnegative combination of matrices with nonnegative trace has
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

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A nonnegative combination of matrices with nonnegative trace has nonnegative trace. -/
theorem trace_nonneg_of_cone {ι : Type*} (s : Finset ι) (b : ι → Matrix (Fin 2) (Fin 2) K)
    (c : ι → K) (hb : ∀ i ∈ s, 0 ≤ (b i).trace) (hc : ∀ i ∈ s, 0 ≤ c i) :
    0 ≤ (∑ i ∈ s, c i • b i).trace := by
  rw [Matrix.trace_sum]
  exact Finset.sum_nonneg fun i hi => by
    rw [Matrix.trace_smul, smul_eq_mul]; exact mul_nonneg (hc i hi) (hb i hi)

/-- One bond letter has negative `(2,1)` character over every ordered commutative ring. -/
theorem trace_V_neg (q qi : K) (hqi : q * qi = 1) : (V q qi).trace < 0 := by
  rw [trace_V_eq_neg q qi hqi]
  have : 0 ≤ (q - qi) ^ 2 := sq_nonneg _
  linarith

/-- No-go: a bond letter is not a nonnegative combination of any family of `(2,1)`-block matrices
with nonnegative trace. -/
theorem V_not_in_cone (q qi : K) (hqi : q * qi = 1) {ι : Type*} (s : Finset ι)
    (b : ι → Matrix (Fin 2) (Fin 2) K) (c : ι → K) (hb : ∀ i ∈ s, 0 ≤ (b i).trace)
    (hc : ∀ i ∈ s, 0 ≤ c i) : V q qi ≠ ∑ i ∈ s, c i • b i := by
  intro h
  have h1 := trace_nonneg_of_cone s b c hb hc
  rw [← h] at h1
  exact absurd (trace_V_neg q qi hqi) (not_lt.mpr h1)

/-- The Temperley–Lieb diagram basis of `TL_3` on the `(2,1)` block. -/
def tlBasis (d : K) : Fin 5 → Matrix (Fin 2) (Fin 2) K :=
  ![1, e1 d, e2 d, e1 d * e2 d, e2 d * e1 d]

/-- The Kazhdan–Lusztig basis `C'_w` of `H_3` on the `(2,1)` block. -/
def klBasis (d : K) : Fin 6 → Matrix (Fin 2) (Fin 2) K :=
  ![1, C1 d, C2 d, C1 d * C2 d, C2 d * C1 d, C1 d * C2 d * C1 d - C1 d]

theorem tlBasis_trace_nonneg (d : K) (hd : 0 ≤ d) (i : Fin 5) : 0 ≤ (tlBasis d i).trace := by
  fin_cases i <;> simp [tlBasis, e1, e2, trace_fin_two, hd]

theorem klBasis_trace_nonneg (d : K) (hd : 0 ≤ d) (i : Fin 6) : 0 ≤ (klBasis d i).trace := by
  fin_cases i <;>
    simp [klBasis, trace_C1, trace_C2, trace_C1C2, trace_C2C1, C_w0_zero, hd]

/-- The inverse of a positive element is positive. -/
theorem inv_pos_of_mul {q qi : K} (hq : 0 < q) (hqi : q * qi = 1) : 0 < qi :=
  (pos_iff_pos_of_mul_pos (hqi ▸ one_pos)).1 hq

/-- No nonnegative expansion of a bond letter in the Temperley–Lieb diagram basis. -/
theorem V_not_TL_positive (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) (c : Fin 5 → K)
    (hc : ∀ i, 0 ≤ c i) : V q qi ≠ ∑ i, c i • tlBasis (q + qi) i :=
  V_not_in_cone q qi hqi Finset.univ _ c
    (fun i _ => tlBasis_trace_nonneg _ (add_pos hq (inv_pos_of_mul hq hqi)).le i) (fun i _ => hc i)

/-- No nonnegative expansion of a bond letter in the Kazhdan–Lusztig basis `C'_w`. -/
theorem V_not_KL_positive (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) (c : Fin 6 → K)
    (hc : ∀ i, 0 ≤ c i) : V q qi ≠ ∑ i, c i • klBasis (q + qi) i :=
  V_not_in_cone q qi hqi Finset.univ _ c
    (fun i _ => klBasis_trace_nonneg _ (add_pos hq (inv_pos_of_mul hq hqi)).le i) (fun i _ => hc i)

/-- The nucleon factor `V³` is positive on the `(2,1)` block exactly in the window
`(1 + h²)² < 3`; one letter is negative there. -/
theorem trace_V_cube_pos (q qi : K) (hqi : q * qi = 1) (hw : (1 + (q - qi) ^ 2) ^ 2 < 3) :
    0 < ((V q qi) ^ 3).trace := by
  rw [trace_V_cube q qi hqi]
  have : 0 < 1 + (q - qi) ^ 2 := by positivity
  exact mul_pos this (by linarith)

/-- **No positive basis for a bond letter**, every item: the determinant and the trace of the letter,
no expansion with nonnegative coefficients in any family with nonnegative traces, in particular in
the diagram basis or the Kazhdan–Lusztig basis, and the trace of the cube. The letter is
`V = (q - e₁)(q⁻¹ - e₂)`, over an ordered commutative ring. -/
theorem bond_letter_every_item (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) :
    ((∀ e ∈ [e1 (q + qi), e2 (q + qi)], e * e = (q + qi) • e) ∧
      e1 (q + qi) * e2 (q + qi) * e1 (q + qi) = e1 (q + qi) ∧
      e2 (q + qi) * e1 (q + qi) * e2 (q + qi) = e2 (q + qi) ∧
      V q qi = (q • 1 - e1 (q + qi)) * (qi • 1 - e2 (q + qi))) ∧
    ((V q qi).det = 1 ∧ (V q qi).trace = 1 - q ^ 2 - qi ^ 2 ∧
      (V q qi).trace = -(1 + (q - qi) ^ 2) ∧ (V q qi).trace < 0) ∧
    (∀ (m : ℕ) (b : Fin m → Matrix (Fin 2) (Fin 2) K) (c : Fin m → K), (∀ i, 0 ≤ (b i).trace) →
      (∀ i, 0 ≤ c i) → V q qi ≠ ∑ i, c i • b i) ∧
    (∀ c : Fin 5 → K, (∀ i, 0 ≤ c i) → V q qi ≠ ∑ i, c i • tlBasis (q + qi) i) ∧
    (∀ c : Fin 6 → K, (∀ i, 0 ≤ c i) → V q qi ≠ ∑ i, c i • klBasis (q + qi) i) ∧
    (((V q qi) ^ 3).trace = (1 + (q - qi) ^ 2) * (3 - (1 + (q - qi) ^ 2) ^ 2) ∧
      ((1 + (q - qi) ^ 2) ^ 2 < 3 → 0 < ((V q qi) ^ 3).trace)) :=
  ⟨⟨by simp [e1_sq, e2_sq], e1_e2_e1 _, e2_e1_e2 _, rfl⟩,
    ⟨det_V q qi hqi, trace_V q qi, trace_V_eq_neg q qi hqi, trace_V_neg q qi hqi⟩,
    fun _ b c hb hc => V_not_in_cone q qi hqi _ b c (fun i _ => hb i) (fun i _ => hc i),
    V_not_TL_positive q qi hq hqi, V_not_KL_positive q qi hq hqi,
    trace_V_cube q qi hqi, trace_V_cube_pos q qi hqi⟩

end Ordered

end QOU.Nuclear.BondLetterPositiveBasisNoGo
