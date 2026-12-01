/-
F16s: R-TL injectivity, TL_n(δ) → End((ℝ²)^{⊗n}), at small n (pre-registration
`f16s_tl_injectivity_preregistration.md`). Owner, verbatim (relayed): *"prove R-TL as a theorem"*.

V = ℝ² (the representation is defined over ℝ for real q), e on V⊗V the corpus cup-cap
e = [[0,0,0,0],[0,q,−1,0],[0,−1,q⁻¹,0],[0,0,0,0]] (e² = [2]e), Uᵢ = 1^{⊗(i−1)} ⊗ e ⊗ 1^{⊗(n−i−1)}.
The owner's sign e′ = −e rescales the generators by −1 and does not affect injectivity.

Proved (sorry-free, standard axioms), for every real q > 0, hence for q > 1:
* `F16sTL2.tl2_words_independent`  1, U₁ independent.
* `F16sTL3.tl3_words_independent`  the 5 Catalan words 1, U₁, U₂, U₁U₂, U₂U₁.
* `F16sTL4.tl4_words_independent`  the 14 Catalan words of TL₄.
Since these words form a basis of TL_n (dim = Catalan(n)), each statement is injectivity of
TL_n → End(V^{⊗n}). Method: a square minor of entries, generated with exact sympy, with
determinant q, q⁴, q¹⁷; then each coefficient is an explicit combination of the entry equations
(`linear_combination`).
* `F16sRoute.qint_pos`: [k]_q > 0 for q > 1 and k ≥ 1. This is the nonvanishing input of the
  general-n route (Jones–Wenzl / Markov-trace nondegeneracy), which is not formalised here.
-/
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 4000000

namespace F16sTL2

/-- U_1 on V^⊗2 (basis index = binary digits, first factor most significant). -/
noncomputable def U1 (q : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, 0;
    0, q, -1, 0;
    0, -1, 1/q, 0;
    0, 0, 0, 0]

/-- The 2 Catalan basis words of TL_2 act linearly independently on V^⊗2 for every q > 0;
with dim TL_2 = 2 this is injectivity of TL_2 → End(V^⊗2). Words: [[], [0]]. -/
theorem tl2_words_independent (q : ℝ) (hq : 0 < q) (c : Fin 2 → ℝ)
    (h : c 0 • ((1 : Matrix (Fin 4) (Fin 4) ℝ)) + c 1 • (U1 q) = 0) : c = 0 := by
  have hq0 : q ≠ 0 := hq.ne'
  have e0 := congrFun (congrFun h 0) 0
  simp [U1, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e0
  have e1 := congrFun (congrFun h 1) 1
  simp [U1, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e1
  funext j
  fin_cases j
  · show c 0 = 0
    linear_combination (norm := skip) ((1) / (1)) * e0
    field_simp
    ring
  · show c 1 = 0
    linear_combination (norm := skip) ((-1) / (q)) * e0 + ((1) / (q)) * e1
    field_simp
    ring

end F16sTL2

namespace F16sTL3

/-- U_1 on V^⊗3 (basis index = binary digits, first factor most significant). -/
noncomputable def U1 (q : ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  !![0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, q, 0, -1, 0, 0, 0;
    0, 0, 0, q, 0, -1, 0, 0;
    0, 0, -1, 0, 1/q, 0, 0, 0;
    0, 0, 0, -1, 0, 1/q, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0]

/-- U_2 on V^⊗3 (basis index = binary digits, first factor most significant). -/
noncomputable def U2 (q : ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  !![0, 0, 0, 0, 0, 0, 0, 0;
    0, q, -1, 0, 0, 0, 0, 0;
    0, -1, 1/q, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, q, -1, 0;
    0, 0, 0, 0, 0, -1, 1/q, 0;
    0, 0, 0, 0, 0, 0, 0, 0]

/-- The 5 Catalan basis words of TL_3 act linearly independently on V^⊗3 for every q > 0;
with dim TL_3 = 5 this is injectivity of TL_3 → End(V^⊗3). Words: [[], [0], [1], [0, 1], [1, 0]]. -/
theorem tl3_words_independent (q : ℝ) (hq : 0 < q) (c : Fin 5 → ℝ)
    (h : c 0 • ((1 : Matrix (Fin 8) (Fin 8) ℝ)) + c 1 • (U1 q) + c 2 • (U2 q) + c 3 • (U1 q * U2 q) + c 4 • (U2 q * U1 q) = 0) : c = 0 := by
  have hq0 : q ≠ 0 := hq.ne'
  have e0 := congrFun (congrFun h 0) 0
  simp [U1, U2, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e0
  have e1 := congrFun (congrFun h 1) 1
  simp [U1, U2, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e1
  have e2 := congrFun (congrFun h 1) 2
  simp [U1, U2, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e2
  have e3 := congrFun (congrFun h 2) 1
  simp [U1, U2, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e3
  have e4 := congrFun (congrFun h 2) 2
  simp [U1, U2, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e4
  funext j
  fin_cases j
  · show c 0 = 0
    linear_combination (norm := skip) ((1) / (1)) * e0
    field_simp
    ring
  · show c 1 = 0
    linear_combination (norm := skip) ((-q^2 - 1) / (q^3)) * e0 + ((1) / (q^3)) * e1 + ((1) / (q^2)) * e2 + ((1) / (q^2)) * e3 + ((1) / (q)) * e4
    field_simp
    ring
  · show c 2 = 0
    linear_combination (norm := skip) ((-1) / (q)) * e0 + ((1) / (q)) * e1
    field_simp
    ring
  · show c 3 = 0
    linear_combination (norm := skip) ((1) / (q^2)) * e0 + ((-1) / (q^2)) * e1 + ((-1) / (q)) * e3
    field_simp
    ring
  · show c 4 = 0
    linear_combination (norm := skip) ((1) / (q^2)) * e0 + ((-1) / (q^2)) * e1 + ((-1) / (q)) * e2
    field_simp
    ring

end F16sTL3

namespace F16sTL4

/-- U_1 on V^⊗4 (basis index = binary digits, first factor most significant). -/
noncomputable def U1 (q : ℝ) : Matrix (Fin 16) (Fin 16) ℝ :=
  !![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, q, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q, 0, 0, 0, -1, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, q, 0, 0, 0, -1, 0, 0, 0, 0;
    0, 0, 0, 0, -1, 0, 0, 0, 1/q, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, -1, 0, 0, 0, 1/q, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1/q, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1/q, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- U_2 on V^⊗4 (basis index = binary digits, first factor most significant). -/
noncomputable def U2 (q : ℝ) : Matrix (Fin 16) (Fin 16) ℝ :=
  !![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, q, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, q, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, -1, 0, 1/q, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, -1, 0, 1/q, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, q, 0, -1, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, q, 0, -1, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 1/q, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 1/q, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- U_3 on V^⊗4 (basis index = binary digits, first factor most significant). -/
noncomputable def U3 (q : ℝ) : Matrix (Fin 16) (Fin 16) ℝ :=
  !![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, q, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, -1, 1/q, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, q, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, -1, 1/q, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, q, -1, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1/q, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, q, -1, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1/q, 0;
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The 14 Catalan basis words of TL_4 act linearly independently on V^⊗4 for every q > 0;
with dim TL_4 = 14 this is injectivity of TL_4 → End(V^⊗4). Words: [[], [0], [1], [2], [0, 1], [0, 2], [1, 0], [1, 2], [2, 1], [0, 1, 2], [0, 2, 1], [1, 0, 2], [2, 1, 0], [1, 0, 2, 1]]. -/
theorem tl4_words_independent (q : ℝ) (hq : 0 < q) (c : Fin 14 → ℝ)
    (h : c 0 • ((1 : Matrix (Fin 16) (Fin 16) ℝ)) + c 1 • (U1 q) + c 2 • (U2 q) + c 3 • (U3 q) + c 4 • (U1 q * U2 q) + c 5 • (U1 q * U3 q) + c 6 • (U2 q * U1 q) + c 7 • (U2 q * U3 q) + c 8 • (U3 q * U2 q) + c 9 • (U1 q * U2 q * U3 q) + c 10 • (U1 q * U3 q * U2 q) + c 11 • (U2 q * U1 q * U3 q) + c 12 • (U3 q * U2 q * U1 q) + c 13 • (U2 q * U1 q * U3 q * U2 q) = 0) : c = 0 := by
  have hq0 : q ≠ 0 := hq.ne'
  have e0 := congrFun (congrFun h 0) 0
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e0
  have e1 := congrFun (congrFun h 1) 1
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e1
  have e2 := congrFun (congrFun h 1) 2
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e2
  have e3 := congrFun (congrFun h 1) 4
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e3
  have e4 := congrFun (congrFun h 2) 1
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e4
  have e5 := congrFun (congrFun h 2) 2
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e5
  have e6 := congrFun (congrFun h 2) 4
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e6
  have e7 := congrFun (congrFun h 3) 3
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e7
  have e8 := congrFun (congrFun h 3) 5
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e8
  have e9 := congrFun (congrFun h 4) 1
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e9
  have e10 := congrFun (congrFun h 4) 2
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e10
  have e11 := congrFun (congrFun h 4) 4
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e11
  have e12 := congrFun (congrFun h 5) 3
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e12
  have e13 := congrFun (congrFun h 5) 5
  simp [U1, U2, U3, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] at e13
  funext j
  fin_cases j
  · show c 0 = 0
    linear_combination (norm := skip) ((1) / (1)) * e0
    field_simp
    ring
  · show c 1 = 0
    linear_combination (norm := skip) ((-q^4 - q^2 - 1) / (q^5)) * e0 + ((1) / (q^5)) * e1 + ((1) / (q^4)) * e2 + ((1) / (q^3)) * e3 + ((1) / (q^4)) * e4 + ((1) / (q^3)) * e5 + ((1) / (q^2)) * e6 + ((1) / (q^3)) * e9 + ((1) / (q^2)) * e10 + ((1) / (q)) * e11
    field_simp
    ring
  · show c 2 = 0
    linear_combination (norm := skip) ((-q^2 - 1) / (q^3)) * e0 + ((1) / (q^3)) * e1 + ((1) / (q^2)) * e2 + ((1) / (q^2)) * e4 + ((1) / (q)) * e5
    field_simp
    ring
  · show c 3 = 0
    linear_combination (norm := skip) ((-1) / (q)) * e0 + ((1) / (q)) * e1
    field_simp
    ring
  · show c 4 = 0
    linear_combination (norm := skip) ((q^2 + 1) / (q^4)) * e0 + ((-1) / (q^4)) * e1 + ((-1) / (q^3)) * e2 + ((-1) / (q^3)) * e4 + ((-1) / (q^2)) * e5 + ((-1) / (q^2)) * e9 + ((-1) / (q)) * e10
    field_simp
    ring
  · show c 5 = 0
    linear_combination (norm := skip) ((q^4 + 2*q^2 + 1) / (q^6)) * e0 + ((-q^4 - 2*q^2 - 1) / (q^6)) * e1 + ((-q^2 - 1) / (q^5)) * e2 + ((-q^2 - 1) / (q^4)) * e3 + ((-q^2 - 1) / (q^5)) * e4 + ((-1) / (q^4)) * e5 + ((-1) / (q^3)) * e6 + ((1) / (q^4)) * e7 + ((1) / (q^3)) * e8 + ((-q^2 - 1) / (q^4)) * e9 + ((-1) / (q^3)) * e10 + ((-1) / (q^2)) * e11 + ((1) / (q^3)) * e12 + ((1) / (q^2)) * e13
    field_simp
    ring
  · show c 6 = 0
    linear_combination (norm := skip) ((q^2 + 1) / (q^4)) * e0 + ((-1) / (q^4)) * e1 + ((-1) / (q^3)) * e2 + ((-1) / (q^2)) * e3 + ((-1) / (q^3)) * e4 + ((-1) / (q^2)) * e5 + ((-1) / (q)) * e6
    field_simp
    ring
  · show c 7 = 0
    linear_combination (norm := skip) ((1) / (q^2)) * e0 + ((-1) / (q^2)) * e1 + ((-1) / (q)) * e4
    field_simp
    ring
  · show c 8 = 0
    linear_combination (norm := skip) ((1) / (q^2)) * e0 + ((-1) / (q^2)) * e1 + ((-1) / (q)) * e2
    field_simp
    ring
  · show c 9 = 0
    linear_combination (norm := skip) ((-1) / (q^3)) * e0 + ((1) / (q^3)) * e1 + ((1) / (q^2)) * e4 + ((1) / (q)) * e9
    field_simp
    ring
  · show c 10 = 0
    linear_combination (norm := skip) ((-q^2 - 1) / (q^5)) * e0 + ((q^2 + 1) / (q^5)) * e1 + ((q^2 + 1) / (q^4)) * e2 + ((1) / (q^4)) * e4 + ((1) / (q^3)) * e5 + ((-1) / (q^3)) * e7 + ((1) / (q^3)) * e9 + ((1) / (q^2)) * e10 + ((-1) / (q^2)) * e12
    field_simp
    ring
  · show c 11 = 0
    linear_combination (norm := skip) ((-q^2 - 1) / (q^5)) * e0 + ((q^2 + 1) / (q^5)) * e1 + ((1) / (q^4)) * e2 + ((1) / (q^3)) * e3 + ((q^2 + 1) / (q^4)) * e4 + ((1) / (q^3)) * e5 + ((1) / (q^2)) * e6 + ((-1) / (q^3)) * e7 + ((-1) / (q^2)) * e8
    field_simp
    ring
  · show c 12 = 0
    linear_combination (norm := skip) ((-1) / (q^3)) * e0 + ((1) / (q^3)) * e1 + ((1) / (q^2)) * e2 + ((1) / (q)) * e3
    field_simp
    ring
  · show c 13 = 0
    linear_combination (norm := skip) ((1) / (q^4)) * e0 + ((-1) / (q^4)) * e1 + ((-1) / (q^3)) * e2 + ((-1) / (q^3)) * e4 + ((-1) / (q^2)) * e5 + ((1) / (q^2)) * e7
    field_simp
    ring

end F16sTL4

namespace F16sRoute

/-- [k]_q = (q^k − q^{−k})/(q − q^{−1}) > 0 for real q > 1 and k ≥ 1. -/
theorem qint_pos (q : ℝ) (hq : 1 < q) (k : ℕ) (hk : 1 ≤ k) :
    0 < (q ^ k - (q ^ k)⁻¹) / (q - q⁻¹) := by
  have hq0 : 0 < q := by linarith
  have h1 : 1 < q ^ k := one_lt_pow₀ hq (by omega)
  have hnum : 0 < q ^ k - (q ^ k)⁻¹ := by
    have : (q ^ k)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
    linarith
  have hden : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  exact div_pos hnum hden

end F16sRoute
