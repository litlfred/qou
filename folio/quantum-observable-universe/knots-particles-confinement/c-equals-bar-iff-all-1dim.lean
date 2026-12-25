/-
  Charge conjugation equals the bar involution on the characters of `H_n(q)` in the seminormal form,
  for every `n` and every partition (`c_equals_bar`), with a direct proof for `H₃(q)`.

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

  `c_equals_bar` joins the `H₃(q)` statements to the identity for every `n` and every partition.
  That these are all the irreducible representations is not formalised here.

  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  -- Ref: [wenzl1988c] https://doi.org/10.1007/BF01388470
-/
import HeckeTemperleyLieb.SeminormalRep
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

/-! ## Every `n` and every partition

In Hoefsmit's seminormal form the entry of `σ_k` at a tableau with axial distance `d` is
`a(d) = (q - q⁻¹)/(1 - q^(-2d))`. Replacing `q` by `q⁻¹` turns it into `a(d) - (q - q⁻¹)`, and it
does not change the entries off the diagonal. So the operator of `σ_k⁻¹ = σ_k - (q - q⁻¹)` at `q`
is the operator of `σ_k` at `q⁻¹`, entry by entry. -/

section General

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.TableauCells QOU.Mathlib

variable {q qi : K}

theorem seminormalParam_bar_neg (hqi : q * qi = 1) (d : ℤ) :
    seminormalParam qi d = -seminormalParam q (-d) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have h1 : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  have h2 : Ring.inverse qi = q := inverse_eq_of_mul_eq_one (by rw [mul_comm, hqi])
  have h3 : rzpow qi (-2 * d) = rzpow q (-2 * -d) := by
    rw [← h1, rzpow_inverse hq]; congr 1; ring
  rw [seminormalParam, seminormalParam, h1, h2, h3]
  ring

theorem seminormalParam_bar (hqi : q * qi = 1) (hq2 : GenericUnits q) {d : ℤ} (hd : d ≠ 0) :
    seminormalParam qi d = seminormalParam q d - (q - qi) := by
  have h := seminormalParam_add_neg_of_isUnit q d (IsUnit.of_mul_eq_one (a := q) qi hqi)
    (hq2 (-2 * d) (by omega))
  rw [inverse_eq_of_mul_eq_one hqi] at h
  rw [seminormalParam_bar_neg hqi, ← h]
  ring

theorem offDiag_bar (hqi : q * qi = 1) (d : ℤ) : offDiag qi d = offDiag q d := by
  simp only [offDiag, seminormalParam_bar_neg hqi, neg_neg]
  split_ifs <;> ring

/-- A braid word on `n + 1` strands: letters `σ_i^{±1}`, `true` for `σ_i`. -/
abbrev BraidWord (n : ℕ) := List (Fin n × Bool)

/-- Charge conjugation: invert every letter. -/
def conjWord {n : ℕ} (w : BraidWord n) : BraidWord n := w.map fun x => (x.1, !x.2)

/-- The letter `σ_i^{±1}` in `H_{n+1}(q)`; the inverse of `σ_i` is `σ_i - (q - q⁻¹)`. -/
def letter (q qi : K) (n : ℕ) (x : Fin n × Bool) : Hecke K q qi n :=
  bif x.2 then Hecke.σ K q qi n x.1 else Hecke.σ K q qi n x.1 - (q - qi) • 1

/-- The element of `H_{n+1}(q)` of a braid word. -/
def heckeWord (q qi : K) (n : ℕ) (w : BraidWord n) : Hecke K q qi n := (w.map (letter q qi n)).prod

theorem letter_mul_inv (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    letter q qi n (i, true) * letter q qi n (i, false) = 1 ∧
    letter q qi n (i, false) * letter q qi n (i, true) = 1 := by
  have h := Hecke.σ_quadratic K q qi n i
  rw [hqi, one_smul] at h
  constructor <;> simp [letter, mul_sub, sub_mul, h]

variable {μ : YoungDiagram}

theorem seminormalGen_bar (hqi : q * qi = 1) (hq2 : GenericUnits q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (i : Fin n) :
    seminormalGen (μ := μ) qi n hN i = seminormalGen q n hN i - (q - qi) • 1 := by
  ext T' T
  have hd : axialDist T ((i : ℕ) + 1) ≠ 0 :=
    axialDist_ne_zero T ⟨by omega, by have := i.isLt; omega⟩
      ⟨by omega, by have := i.isLt; omega⟩
  by_cases h : T' = T
  · subst h
    simp [seminormalGen, seminormalParam_bar hqi hq2 hd]
  · simp [seminormalGen, genMat, h, offDiag_bar hqi]

/-- The operator of an inverted word at `q` is the operator of the word at `q⁻¹`. -/
theorem seminormalRepEndOf_conjWord (hqi : q * qi = 1) (hiq : qi * q = 1) (hq2 : GenericUnits q)
    (hqi2 : GenericUnits qi) (n : ℕ) (hN : μ.cells.card = n + 1) (w : BraidWord n) :
    seminormalRepEndOf q qi hqi hq2 n hN (heckeWord q qi n (conjWord w))
      = seminormalRepEndOf qi q hiq hqi2 n hN (heckeWord qi q n w) := by
  induction w with
  | nil => simp [heckeWord, conjWord]
  | cons x w ih =>
    have hx : seminormalRepEndOf q qi hqi hq2 n hN (letter q qi n (x.1, !x.2))
        = seminormalRepEndOf qi q hiq hqi2 n hN (letter qi q n x) := by
      obtain ⟨i, b⟩ := x
      cases b
      · simp only [letter, Bool.not_false, cond_true, cond_false, map_sub, map_smul, map_one,
          seminormalRepEndOf_σ, seminormalGen_bar hqi hq2 n hN i]
        rw [sub_sub, ← add_smul]; simp
      · simp only [letter, Bool.not_true, cond_true, cond_false, map_sub, map_smul, map_one,
          seminormalRepEndOf_σ, seminormalGen_bar hqi hq2 n hN i]
    have e1 : heckeWord q qi n (conjWord (x :: w))
        = letter q qi n (x.1, !x.2) * heckeWord q qi n (conjWord w) := by
      simp [heckeWord, conjWord]
    have e2 : heckeWord qi q n (x :: w) = letter qi q n x * heckeWord qi q n w := by
      simp [heckeWord]
    rw [e1, e2, map_mul, map_mul, ih, hx]

end General

/-- **`prop:c-equals-bar-iff-all-1dim`.** (1) Let `K` be a commutative ring, `q * qi = 1` and
`1 - q^m` a unit for every `m ≠ 0` (over a field: `q` not a root of unity). For every `n` and every
partition of `n + 1`, the seminormal representation satisfies `ρ_q(C β) = ρ_{q⁻¹}(β)` for every
braid word `β`, so the characters satisfy `χ(C β)(q) = χ(β)(q⁻¹)`; the letters are inverse to each
other. (2) For `H₃(q)` the same holds with no condition on the units `1 - q^m`: on the `(2,1)`
character and on both one-dimensional characters. -/
theorem c_equals_bar {q qi : K} (hqi : q * qi = 1) :
    (∀ (hiq : qi * q = 1) (hq2 : QOU.SchurWeyl.GenericParameter.GenericUnits q)
      (hqi2 : QOU.SchurWeyl.GenericParameter.GenericUnits qi) (n : ℕ) (μ : YoungDiagram)
      (hN : μ.cells.card = n + 1),
      (∀ i, letter q qi n (i, true) * letter q qi n (i, false) = 1 ∧
        letter q qi n (i, false) * letter q qi n (i, true) = 1) ∧
      ∀ w : BraidWord n,
        QOU.SchurWeyl.SeminormalRep.seminormalRepEndOf q qi hqi hq2 n hN (heckeWord q qi n (conjWord w))
          = QOU.SchurWeyl.SeminormalRep.seminormalRepEndOf qi q hiq hqi2 n hN (heckeWord qi q n w) ∧
        LinearMap.trace K _ (QOU.SchurWeyl.SeminormalRep.seminormalRepEndOf q qi hqi hq2 n hN
            (heckeWord q qi n (conjWord w)))
          = LinearMap.trace K _ (QOU.SchurWeyl.SeminormalRep.seminormalRepEndOf qi q hiq hqi2 n hN
            (heckeWord qi q n w))) ∧
    ∀ w : Word,
      (eval q qi (conj w)).trace = (eval qi q w).trace ∧
      char1 q q qi (conj w) = char1 qi qi q w ∧
      char1 (-qi) q qi (conj w) = char1 (-q) qi q w :=
  ⟨fun hiq hq2 hqi2 n _ hN => ⟨letter_mul_inv hqi n, fun w =>
      ⟨seminormalRepEndOf_conjWord hqi hiq hq2 hqi2 n hN w,
        congrArg _ (seminormalRepEndOf_conjWord hqi hiq hq2 hqi2 n hN w)⟩⟩,
    (c_equals_bar_H3 hqi).2.2.2⟩

end QOU.ParticleInteractions.CBar
