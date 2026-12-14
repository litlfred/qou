/-
  Charge conjugation equals the bar involution on the irreducible characters of H₃(q).

  Ring-first: `K` is any commutative ring, `qi` is the inverse of `q` (`q * qi = 1`), and the
  bar involution `q ↦ q⁻¹` is the swap `(q, qi) ↦ (qi, q)`. The Hecke relation is
  `σᵢ² = (q - qi)σᵢ + 1` and `σᵢ⁻¹ = σᵢ - (q - qi)`; charge conjugation `C : σᵢ ↦ σᵢ⁻¹`
  acts on braid words.

  * `gen_quadratic`, `gen_braid`, `gen_mul_genInv`: the explicit matrices are a representation
    of `H₃(q)` (the `(2,1)` block) with the stated inverses;
  * `trace_conj_eq_trace_bar`: on `(2,1)`, `χ(C β)(q) = χ(β)(q⁻¹)` for every braid word, by the
    intertwiner `P = diag(1, q²)` with inverse `diag(1, qi²)`;
  * `char1_conj_eq_bar`: the same identity for the one-dimensional characters `σᵢ ↦ ε`,
    `ε ∈ {q, -qi}`, whose bar images are `qi`, `-q`;
  * `c_equals_bar_H3`: the three statements together.

  That these three are all the irreducible representations of `H₃(q)` in the split semisimple
  case, and the extension to every `n` by Tits deformation, are not formalised.

  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  -- Ref: [wenzl1988c] https://doi.org/10.1007/BF01388470
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic

open Matrix

namespace QOU.ParticleInteractions.CBar

variable {K : Type*} [CommRing K]

-- Close a polynomial identity that holds modulo `q * qi = 1` (hypothesis `hqi`).
set_option hygiene false in
local macro "qring" : tactic => `(tactic| first
  | ring1
  | linear_combination hqi | linear_combination -hqi
  | linear_combination q * hqi | linear_combination -q * hqi
  | linear_combination qi * hqi | linear_combination -qi * hqi
  | linear_combination q ^ 2 * hqi | linear_combination -q ^ 2 * hqi
  | linear_combination qi ^ 2 * hqi | linear_combination -qi ^ 2 * hqi
  | linear_combination (q * qi + 1) * hqi | linear_combination -(q * qi + 1) * hqi
  | linear_combination (q + qi) * hqi | linear_combination -(q + qi) * hqi
  | linear_combination (q - qi) * hqi | linear_combination (qi - q) * hqi
  | linear_combination (q ^ 2 * qi + q) * hqi | linear_combination -(q ^ 2 * qi + q) * hqi
  | linear_combination (q * qi ^ 2 + qi) * hqi | linear_combination -(q * qi ^ 2 + qi) * hqi)

/-- The two Hecke generators on the (2,1) representation of `H₃(q)`
(`q` times the reduced Burau matrices at `t = q⁻²`). -/
def gen (q qi : K) : Fin 2 → Matrix (Fin 2) (Fin 2) K
  | 0 => !![-qi, q; 0, q]
  | 1 => !![q, 0; qi, -qi]

/-- The inverse generator, `σ⁻¹ = σ - (q - qi)`. -/
def genInv (q qi : K) (i : Fin 2) : Matrix (Fin 2) (Fin 2) K :=
  gen q qi i - (q - qi) • (1 : Matrix (Fin 2) (Fin 2) K)

/-- The intertwiner `P = diag(1, q²)`. -/
def P (q : K) : Matrix (Fin 2) (Fin 2) K := !![1, 0; 0, q ^ 2]

section
variable {q qi : K} (hqi : q * qi = 1)
include hqi

theorem gen_quadratic (i : Fin 2) :
    gen q qi i * gen q qi i = (q - qi) • gen q qi i + 1 := by
  fin_cases i <;>
  · ext a b; fin_cases a <;> fin_cases b <;>
      simp [gen, Matrix.mul_apply, Fin.sum_univ_two] <;> qring

omit hqi in
theorem gen_braid :
    gen q qi 0 * gen q qi 1 * gen q qi 0 = gen q qi 1 * gen q qi 0 * gen q qi 1 := by
  ext a b; fin_cases a <;> fin_cases b <;>
    simp [gen, Matrix.mul_apply, Fin.sum_univ_two] <;> qring

theorem gen_mul_genInv (i : Fin 2) : gen q qi i * genInv q qi i = 1 := by
  fin_cases i <;>
  · ext a b; fin_cases a <;> fin_cases b <;>
      simp [gen, genInv, Matrix.mul_apply, Fin.sum_univ_two] <;> qring

/-- Intertwining for an inverse generator: `P σᵢ⁻¹(q) = σᵢ(q⁻¹) P`. -/
theorem P_genInv (i : Fin 2) : P q * genInv q qi i = gen qi q i * P q := by
  fin_cases i <;>
  · ext a b; fin_cases a <;> fin_cases b <;>
      simp [gen, genInv, P, Matrix.mul_apply, Fin.sum_univ_two] <;> qring

/-- Intertwining for a generator: `P σᵢ(q) = σᵢ⁻¹(q⁻¹) P`. -/
theorem P_gen (i : Fin 2) : P q * gen q qi i = genInv qi q i * P q := by
  fin_cases i <;>
  · ext a b; fin_cases a <;> fin_cases b <;>
      simp [gen, genInv, P, Matrix.mul_apply, Fin.sum_univ_two] <;> qring

end

theorem P_mul_P {q qi : K} (hqi : q * qi = 1) : P q * P qi = 1 := by
  ext a b; fin_cases a <;> fin_cases b <;> simp [P] ; linear_combination (q * qi + 1) * hqi

/-- A braid word: a list of letters `(i, positive?)`. -/
abbrev Word := List (Fin 2 × Bool)

/-- The matrix of a braid word on the (2,1) representation. -/
def eval (q qi : K) : Word → Matrix (Fin 2) (Fin 2) K
  | [] => 1
  | (i, true) :: w => gen q qi i * eval q qi w
  | (i, false) :: w => genInv q qi i * eval q qi w

/-- Charge conjugation `C : σᵢ ↦ σᵢ⁻¹` on words. -/
def conj (w : Word) : Word := w.map fun x => (x.1, !x.2)

theorem P_eval_conj {q qi : K} (hqi : q * qi = 1) (w : Word) :
    P q * eval q qi (conj w) = eval qi q w * P q := by
  induction w with
  | nil => simp [conj, eval]
  | cons x w ih =>
    obtain ⟨i, b⟩ := x
    cases b
    · simp only [conj, List.map_cons, Bool.not_false, eval] at ih ⊢
      rw [← mul_assoc, P_gen hqi, mul_assoc, ih, ← mul_assoc]
    · simp only [conj, List.map_cons, Bool.not_true, eval] at ih ⊢
      rw [← mul_assoc, P_genInv hqi, mul_assoc, ih, ← mul_assoc]

/-- **C = bar on the (2,1) character of `H₃(q)`.** For every braid word `β`,
`χ^{(2,1)}(C β)(q) = χ^{(2,1)}(β)(q⁻¹)`. -/
theorem trace_conj_eq_trace_bar {q qi : K} (hqi : q * qi = 1) (w : Word) :
    (eval q qi (conj w)).trace = (eval qi q w).trace := by
  have hPQ : P q * P qi = 1 := P_mul_P hqi
  have hQP : P qi * P q = 1 := P_mul_P (q := qi) (qi := q) (by rw [mul_comm]; exact hqi)
  have h := P_eval_conj hqi w
  have : eval q qi (conj w) = P qi * (eval qi q w * P q) := by
    rw [← h, ← mul_assoc, hQP, one_mul]
  rw [this, Matrix.trace_mul_comm, mul_assoc, hPQ, mul_one]

/-! ### One-dimensional characters -/

/-- The one-dimensional character `σᵢ ↦ e`, `σᵢ⁻¹ ↦ e - (q - qi)`, on a braid word. -/
def char1 (e q qi : K) : Word → K
  | [] => 1
  | (_, true) :: w => e * char1 e q qi w
  | (_, false) :: w => (e - (q - qi)) * char1 e q qi w

/-- `e = q` and `e = -qi` are the two one-dimensional representations: each satisfies the Hecke
quadratic `e² = (q - qi)e + 1`. -/
theorem char1_quadratic {q qi : K} (hqi : q * qi = 1) :
    q * q = (q - qi) * q + 1 ∧ (-qi) * (-qi) = (q - qi) * (-qi) + 1 := by
  constructor <;> linear_combination hqi

/-- If the inverse eigenvalue `e - (q - qi)` is `e'`, then `C` on words matches the character
`σᵢ ↦ e'` at the barred parameters. -/
theorem char1_conj (e e' q qi : K) (he : e - (q - qi) = e') (w : Word) :
    char1 e q qi (conj w) = char1 e' qi q w := by
  induction w with
  | nil => simp [conj, char1]
  | cons x w ih =>
    obtain ⟨i, b⟩ := x
    have he2 : e' - (qi - q) = e := by rw [← he]; ring
    cases b
    · simp only [conj, List.map_cons, Bool.not_false, char1] at ih ⊢
      rw [ih, he2]
    · simp only [conj, List.map_cons, Bool.not_true, char1] at ih ⊢
      rw [ih, he]

/-- **C = bar on the one-dimensional characters.** For `σᵢ ↦ q` (bar image `σᵢ ↦ qi`) and
`σᵢ ↦ -qi` (bar image `σᵢ ↦ -q`), `χ(C β)(q) = χ(β)(q⁻¹)` for every braid word. -/
theorem char1_conj_eq_bar (q qi : K) (w : Word) :
    char1 q q qi (conj w) = char1 qi qi q w ∧
    char1 (-qi) q qi (conj w) = char1 (-q) qi q w :=
  ⟨char1_conj _ _ _ _ (by ring) w, char1_conj _ _ _ _ (by ring) w⟩

/-- **`prop:c-equals-bar-iff-all-1dim`.** Over any commutative ring with `q * qi = 1`:
the `(2,1)` matrices satisfy the Hecke relations of `H₃(q)`, and `C = bar` holds on the `(2,1)`
character and on both one-dimensional characters, for every braid word. -/
theorem c_equals_bar_H3 {q qi : K} (hqi : q * qi = 1) :
    (∀ i, gen q qi i * gen q qi i = (q - qi) • gen q qi i + 1) ∧
    gen q qi 0 * gen q qi 1 * gen q qi 0 = gen q qi 1 * gen q qi 0 * gen q qi 1 ∧
    (∀ i, gen q qi i * genInv q qi i = 1) ∧
    ∀ w : Word,
      (eval q qi (conj w)).trace = (eval qi q w).trace ∧
      char1 q q qi (conj w) = char1 qi qi q w ∧
      char1 (-qi) q qi (conj w) = char1 (-q) qi q w :=
  ⟨gen_quadratic hqi, gen_braid, gen_mul_genInv hqi,
    fun w => ⟨trace_conj_eq_trace_bar hqi w, char1_conj_eq_bar q qi w⟩⟩

end QOU.ParticleInteractions.CBar
