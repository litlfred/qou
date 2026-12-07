import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel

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

end BorromeanNF

end QOU
