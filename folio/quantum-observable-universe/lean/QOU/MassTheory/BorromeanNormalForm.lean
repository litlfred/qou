import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# The Borromean word `(σ₁σ₂⁻¹)³` in `H₃(q)`

The Borromean braid `𝓑₃ = (σ₁σ₂⁻¹)³ ∈ B₃` maps to a definite element of the
Hecke algebra `H₃(q)`. This file gives its coordinate vector in the six-element
normal-form basis `{1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁}` (the basis of
`QOU.Archimedean.H3`), computed by the right actions `rs1` (multiply by `σ₁`)
and `rs2inv` (multiply by `σ₂⁻¹ = σ₂ − c`). Everything is over a commutative
ring with Hecke parameter `c` (`c = q − q⁻¹` for a unit `q`), so no field is
needed, and proves that this vector evaluates to `(σ₁σ₂⁻¹)³`
in every `R`-algebra whose two generators satisfy the Hecke quadratic relation
and the braid relation.

This backs the "well defined" half of `prop:categorical-proton-exists` and
`prop:categorical-neutron-exists`: the proton `𝓑₃(𝔲,𝔲,𝔡)` and neutron
`𝓑₃(𝔲,𝔡,𝔡)` are the same braid word with different colour labels, so both
are this element. Frobenius stability is not claimed here.
-/

namespace QOU

namespace BorromeanNF

variable {R : Type*} [CommRing R]

/-- Coordinates on the normal-form basis `{1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁}`. -/
structure Coord (R : Type*) where
  e : R
  a : R
  b : R
  ab : R
  ba : R
  aba : R

/-- The unit. -/
def one : Coord R := ⟨1, 0, 0, 0, 0, 0⟩

/-- Right multiplication by `σ₁` under `σ₁² = c σ₁ + 1`. -/
def rs1 (c : R) (v : Coord R) : Coord R :=
  ⟨v.a, v.e + c * v.a, v.ba, v.aba, v.b + c * v.ba, v.ab + c * v.aba⟩

/-- Right multiplication by `σ₂` under `σ₂² = c σ₂ + 1` and the braid relation. -/
def rs2 (c : R) (v : Coord R) : Coord R :=
  ⟨v.b, v.ab, v.e + c * v.b, v.a + c * v.ab, v.aba, v.ba + c * v.aba⟩

/-- Right multiplication by `σ₂⁻¹ = σ₂ − c`. -/
def rs2inv (c : R) (v : Coord R) : Coord R :=
  let w := rs2 c v
  ⟨w.e - c * v.e, w.a - c * v.a, w.b - c * v.b, w.ab - c * v.ab, w.ba - c * v.ba,
    w.aba - c * v.aba⟩

/-- Coordinates of `(σ₁σ₂⁻¹)ⁿ`. -/
def borromeanPow (c : R) : ℕ → Coord R
  | 0 => one
  | n + 1 => rs2inv c (rs1 c (borromeanPow c n))

section Embed

variable {A : Type*} [Ring A] [Algebra R A] (c : R) (s1 s2 : A)

/-- Evaluation of coordinates at chosen generators `s₁, s₂`. -/
def eval (v : Coord R) : A :=
  v.e • (1 : A) + v.a • s1 + v.b • s2 + v.ab • (s1 * s2) + v.ba • (s2 * s1)
    + v.aba • (s1 * s2 * s1)

theorem eval_rs1 (h1 : s1 * s1 = c • s1 + 1) (v : Coord R) :
    eval s1 s2 (rs1 c v) = eval s1 s2 v * s1 := by
  have k1 : s2 * s1 * s1 = c • (s2 * s1) + s2 := by
    rw [mul_assoc, h1, mul_add, mul_smul_comm, mul_one]
  have k2 : s1 * s2 * s1 * s1 = c • (s1 * s2 * s1) + s1 * s2 := by
    rw [mul_assoc, h1, mul_add, mul_smul_comm, mul_one]
  simp only [eval, rs1, add_mul, smul_mul_assoc, one_mul, h1, k1, k2]
  simp only [smul_add, add_smul, mul_smul]
  module

theorem eval_rs2 (h2 : s2 * s2 = c • s2 + 1) (hbr : s1 * s2 * s1 = s2 * s1 * s2)
    (v : Coord R) : eval s1 s2 (rs2 c v) = eval s1 s2 v * s2 := by
  have k1 : s1 * s2 * s2 = c • (s1 * s2) + s1 := by
    rw [mul_assoc, h2, mul_add, mul_smul_comm, mul_one]
  have k2 : s1 * s2 * s1 * s2 = c • (s1 * s2 * s1) + s2 * s1 := by
    rw [hbr, mul_assoc, h2, mul_add, mul_smul_comm, mul_one]
  simp only [eval, rs2, add_mul, smul_mul_assoc, one_mul, k1, k2, ← hbr]
  simp only [h2, smul_add, add_smul, mul_smul]
  module

theorem s2_inv_right (h2 : s2 * s2 = c • s2 + 1) : s2 * (s2 - c • (1 : A)) = 1 := by
  rw [mul_sub, h2, mul_smul_comm, mul_one]; abel

theorem s2_inv_left (h2 : s2 * s2 = c • s2 + 1) : (s2 - c • (1 : A)) * s2 = 1 := by
  rw [sub_mul, h2, smul_mul_assoc, one_mul]; abel

theorem eval_rs2inv (h2 : s2 * s2 = c • s2 + 1) (hbr : s1 * s2 * s1 = s2 * s1 * s2)
    (v : Coord R) : eval s1 s2 (rs2inv c v) = eval s1 s2 v * (s2 - c • (1 : A)) := by
  have hl : eval s1 s2 (rs2inv c v) = eval s1 s2 (rs2 c v) - c • eval s1 s2 v := by
    simp only [eval, rs2inv, sub_smul, mul_smul, smul_add]
    abel
  rw [hl, eval_rs2 c s1 s2 h2 hbr, mul_sub, mul_smul_comm, mul_one]

theorem eval_borromeanPow (h1 : s1 * s1 = c • s1 + 1) (h2 : s2 * s2 = c • s2 + 1)
    (hbr : s1 * s2 * s1 = s2 * s1 * s2) (n : ℕ) :
    eval s1 s2 (borromeanPow c n) = (s1 * (s2 - c • (1 : A))) ^ n := by
  induction n with
  | zero => simp [borromeanPow, one, eval]
  | succ n ih =>
    rw [borromeanPow, eval_rs2inv c s1 s2 h2 hbr, eval_rs1 c s1 s2 h1, ih, pow_succ, mul_assoc]

end Embed

/-- **The Borromean word is a well-defined element of `H₃(q)`.** There is one
    coordinate vector in the normal-form basis that evaluates to `(σ₁σ₂⁻¹)³`
    in every algebra whose generators satisfy the Hecke relation
    `σᵢ² = c σᵢ + 1` and the braid relation, where `σ₂⁻¹ = σ₂ − c` is a
    two-sided inverse of `σ₂`. -/
theorem borromean_word_well_defined (c : R) :
    ∃ v : Coord R, ∀ {A : Type*} [Ring A] [Algebra R A] (s1 s2 : A),
      s1 * s1 = c • s1 + 1 → s2 * s2 = c • s2 + 1 → s1 * s2 * s1 = s2 * s1 * s2 →
      s2 * (s2 - c • (1 : A)) = 1 ∧ (s2 - c • (1 : A)) * s2 = 1 ∧
      eval s1 s2 v = (s1 * (s2 - c • (1 : A))) ^ 3 :=
  ⟨borromeanPow c 3, fun s1 s2 h1 h2 hbr =>
    ⟨s2_inv_right c s2 h2, s2_inv_left c s2 h2, eval_borromeanPow c s1 s2 h1 h2 hbr 3⟩⟩

section Faithful

universe u
variable {R : Type u} [CommRing R]

/-- Left multiplication by `σ₁` on the basis `(1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁)`. -/
def L1 (c : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 1, 0, 0, 0, 0; 1, c, 0, 0, 0, 0; 0, 0, 0, 1, 0, 0;
     0, 0, 1, c, 0, 0; 0, 0, 0, 0, 0, 1; 0, 0, 0, 0, 1, c]

/-- Left multiplication by `σ₂` on the same basis. -/
def L2 (c : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, 1, 0, 0, 0; 0, 0, 0, 0, 1, 0; 1, 0, c, 0, 0, 0;
     0, 0, 0, 0, 0, 1; 0, 1, 0, 0, c, 0; 0, 0, 0, 1, 0, c]

theorem L1_hecke (c : R) : L1 c * L1 c = c • L1 c + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [L1, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

theorem L2_hecke (c : R) : L2 c * L2 c = c • L2 c + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [L2, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

theorem L12 (c : R) : L1 c * L2 c =
    !![0, 0, 0, 0, 1, 0; 0, 0, 1, 0, c, 0; 0, 0, 0, 0, 0, 1;
       1, 0, c, 0, 0, c; 0, 0, 0, 1, 0, c; 0, 1, 0, c, c, c ^ 2] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [L1, L2, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

theorem L_braid (c : R) : L1 c * L2 c * L1 c = L2 c * L1 c * L2 c := by
  rw [L12, mul_assoc (L2 c), L12]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [L1, L2, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring


/-- Column `0` of the evaluation in the left regular representation recovers the
    coordinates, so evaluation there is injective. -/
theorem eval_L_col (c : R) (v : Coord R) :
    (fun i => eval (L1 c) (L2 c) v i 0) = ![v.e, v.a, v.b, v.ab, v.ba, v.aba] := by
  funext i; fin_cases i <;>
    simp [eval, L1, L2]

theorem eval_L_injective (c : R) : Function.Injective (eval (L1 c) (L2 c) : Coord R → _) := by
  intro v w h
  have hv := eval_L_col c v
  have hw := eval_L_col c w
  rw [h] at hv
  have k := hv.symm.trans hw
  have e0 := congrFun k 0; have e1 := congrFun k 1; have e2 := congrFun k 2
  have e3 := congrFun k 3; have e4 := congrFun k 4; have e5 := congrFun k 5
  simp at e0 e1 e2 e3 e4 e5
  cases v; cases w; simp_all

/-- **The Borromean word has a unique normal form.** A coordinate vector that
    evaluates to `(σ₁σ₂⁻¹)³` in every algebra satisfying the Hecke and braid
    relations is `borromeanPow c 3`. -/
theorem borromean_normal_form_unique (c : R) (v : Coord R)
    (hv : ∀ (A : Type u) [Ring A] [Algebra R A] (s1 s2 : A),
      s1 * s1 = c • s1 + 1 → s2 * s2 = c • s2 + 1 → s1 * s2 * s1 = s2 * s1 * s2 →
      eval s1 s2 v = (s1 * (s2 - c • (1 : A))) ^ 3) :
    v = borromeanPow c 3 := by
  apply eval_L_injective c
  rw [hv _ (L1 c) (L2 c) (L1_hecke c) (L2_hecke c) (L_braid c),
    eval_borromeanPow c _ _ (L1_hecke c) (L2_hecke c) (L_braid c)]

/-- In any algebra with the braid relation, `σ₂` is conjugate to `σ₁` by `σ₁σ₂`
    (`(σ₁σ₂)σ₁ = σ₂(σ₁σ₂)`), yet in the left regular representation the two
    generators differ: conjugate braids with one closure have distinct normal forms. -/
theorem generators_conjugate_distinct [Nontrivial R] (c : R) :
    (∀ (A : Type u) [Ring A] (s1 s2 : A), s1 * s2 * s1 = s2 * s1 * s2 →
      s1 * s2 * s1 = s2 * (s1 * s2)) ∧ L1 c ≠ L2 c := by
  refine ⟨fun A _ s1 s2 h => by rw [h, mul_assoc], fun h => ?_⟩
  have := congrFun (congrFun h 0) 1
  simp [L1, L2] at this

end Faithful

end BorromeanNF

end QOU
