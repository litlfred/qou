import MathlibContrib.LinearAlgebra.Matrix.BondLetterPositiveBasisNoGo

/-!
# `QOU.Nuclear.BondLetterPositiveBasisNoGo` (import shim)

This module moved to `MathlibContrib.LinearAlgebra.Matrix.BondLetterPositiveBasisNoGo` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.Nuclear.BondLetterPositiveBasisNoGo` lines keep working.
-/

namespace QOU.Nuclear.BondLetterPositiveBasisNoGo

open Matrix

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! The cone results over an ordered commutative ring with a unit `q`. The moved module
`MathlibContrib.LinearAlgebra.Matrix.BondLetterPositiveBasisNoGo` states them over an ordered field
with `q⁻¹`, under the same names, so the ring versions live in `CommRingForm`; `bond_letter_every_item` is stated inside that
namespace (so its names resolve to the ring versions) and keeps its original full name. -/

namespace CommRingForm


section Cone

variable {ι : Type*} (s : Finset ι) (b : ι → Matrix (Fin 2) (Fin 2) K)

/-- A nonnegative combination of matrices with nonnegative trace has nonnegative trace. -/
theorem trace_nonneg_of_cone (c : ι → K) (hb : ∀ i ∈ s, 0 ≤ (b i).trace)
    (hc : ∀ i ∈ s, 0 ≤ c i) : 0 ≤ (∑ i ∈ s, c i • b i).trace := by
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
theorem V_not_in_cone (q qi : K) (hqi : q * qi = 1) (c : ι → K) (hb : ∀ i ∈ s, 0 ≤ (b i).trace)
    (hc : ∀ i ∈ s, 0 ≤ c i) : V q qi ≠ ∑ i ∈ s, c i • b i := by
  intro h
  have h1 := trace_nonneg_of_cone s b c hb hc
  rw [← h] at h1
  exact absurd (trace_V_neg q qi hqi) (not_lt.mpr h1)

end Cone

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

/-- The inverse of a positive element is positive. -/
theorem inv_pos_of_mul {q qi : K} (hq : 0 < q) (hqi : q * qi = 1) : 0 < qi :=
  (pos_iff_pos_of_mul_pos (hqi ▸ one_pos)).1 hq

/-- No nonnegative expansion of a bond letter in the Temperley–Lieb diagram basis. -/
theorem V_not_TL_positive (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) (c : Fin 5 → K)
    (hc : ∀ i, 0 ≤ c i) : V q qi ≠ ∑ i, c i • tlBasis (q + qi) i :=
  V_not_in_cone Finset.univ _ q qi hqi c
    (fun i _ => tlBasis_trace_nonneg _ (add_pos hq (inv_pos_of_mul hq hqi)).le i) (fun i _ => hc i)

/-- No nonnegative expansion of a bond letter in the Kazhdan–Lusztig basis `C'_w`. -/
theorem V_not_KL_positive (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) (c : Fin 6 → K)
    (hc : ∀ i, 0 ≤ c i) : V q qi ≠ ∑ i, c i • klBasis (q + qi) i :=
  V_not_in_cone Finset.univ _ q qi hqi c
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
theorem _root_.QOU.Nuclear.BondLetterPositiveBasisNoGo.bond_letter_every_item (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) :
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
    fun _ b c hb hc => V_not_in_cone _ b q qi hqi c (fun i _ => hb i) (fun i _ => hc i),
    V_not_TL_positive q qi hq hqi, V_not_KL_positive q qi hq hqi,
    trace_V_cube q qi hqi, trace_V_cube_pos q qi hqi⟩

end CommRingForm

end Ordered

end QOU.Nuclear.BondLetterPositiveBasisNoGo
