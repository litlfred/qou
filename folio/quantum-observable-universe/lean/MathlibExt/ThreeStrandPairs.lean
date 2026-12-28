/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.BraidModular
import Mathlib.Algebra.Group.Conj
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Group

set_option autoImplicit false

/-!
# Two photons on three strands

`a`, `b` are the two crossings of three strands, `Δ = a * b * a` is the electron word and
`V = a * b⁻¹` the photon vertex.

* `electron_not_conj`: no product of two photon words is conjugate to the electron word, because the
  crossing sum of a product is at most two and that of the electron is three;
* `hopf_word`, `hopf_word_comm`: the two products of `a` and `V` are conjugate to each other and are
  `a² b⁻¹`; the electron word is conjugate to `a² b`;
* `vertex_mul_right`, `vertex_mul_left`: `V b = a` and `b V` is conjugate to `a`;
* `photon_pair_conj_iff`, `photon_pair_words`: in the braid group exactly two of the sixteen products
  are conjugate to `a² b⁻¹`;
* `characters`: the characters of these words on the two-dimensional block;
* `two_photons_read`, `order_difference`: the trace of the electron word with two photons on the
  two-dimensional block, and what changes when the photons are exchanged.
-/

namespace MathlibExt.ThreeStrandPairs

section Group

variable {G : Type*} [Group G]

/-- The four words of a photon. -/
def word (a b : G) : Fin 4 → G := ![1, a, b, a * b⁻¹]

/-- A crossing count is a homomorphism to the integers that is one on both crossings. No product of
two photon words is conjugate to the electron word. -/
theorem electron_not_conj {a b : G} (w : G →* Multiplicative ℤ)
    (ha : w a = Multiplicative.ofAdd 1) (hb : w b = Multiplicative.ofAdd 1) (i j : Fin 4) :
    ¬ IsConj (word a b i * word a b j) (a * b * a) := by
  intro h
  have h1 := isConj_iff_eq.1 (w.map_isConj h)
  fin_cases i <;> fin_cases j <;> simp [word, ha, hb] at h1 <;> revert h1 <;> decide

/-- A crossing followed by the vertex. -/
theorem hopf_word (a b : G) : a * (a * b⁻¹) = a ^ 2 * b⁻¹ := by rw [pow_two, mul_assoc]

/-- The two orders are conjugate. -/
theorem hopf_word_comm (a b : G) : IsConj (a * (a * b⁻¹)) (a * b⁻¹ * a) :=
  isConj_iff.2 ⟨a⁻¹, by group⟩

/-- The electron word is conjugate to `a² b`. -/
theorem electron_conj (a b : G) : IsConj (a ^ 2 * b) (a * b * a) :=
  isConj_iff.2 ⟨a⁻¹, by group⟩

theorem vertex_mul_right (a b : G) : a * b⁻¹ * b = a := by group

theorem vertex_mul_left (a b : G) : IsConj a (b * (a * b⁻¹)) :=
  isConj_iff.2 ⟨b, by group⟩

end Group

section Block

open Matrix

variable {R : Type*} [CommRing R] (q p : R)

/-- The crossing `σ₀` on the two-dimensional block; `p` is the inverse of `q`. -/
def A : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -p]

/-- The crossing `σ₁` on the two-dimensional block. -/
def B : Matrix (Fin 2) (Fin 2) R := !![-p, 0; 1, q]

/-- The inverse of `σ₁`. -/
def Bi : Matrix (Fin 2) (Fin 2) R := !![-q, 0; 1, p]

/-- The electron word. -/
def E : Matrix (Fin 2) (Fin 2) R := A q p * B q p * A q p

/-- The photon. -/
def photon (x y z : R) : Matrix (Fin 2) (Fin 2) R :=
  1 + x • A q p + y • B q p + z • (A q p * Bi q p)

variable {q p}

theorem A_sq (h : q * p = 1) : A q p * A q p = (q - p) • A q p + 1 := by
  simp only [A, mul_fin_two, smul_of, one_fin_two, ← Matrix.ext_iff, Fin.forall_fin_two]
  simp
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · linear_combination h
  · ring
  · linear_combination h

theorem B_mul_Bi (h : q * p = 1) : B q p * Bi q p = 1 := by
  simp only [B, Bi, mul_fin_two, one_fin_two, ← Matrix.ext_iff, Fin.forall_fin_two]
  simp
  refine ⟨?_, ?_⟩ <;> linear_combination h

/-- On this block the electron word exchanges the two basis vectors, with a sign. -/
theorem E_eq (h : q * p = 1) : E q p = !![0, -1; -1, 0] := by
  simp only [E, A, B, mul_fin_two, ← Matrix.ext_iff, Fin.forall_fin_two]
  simp
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  all_goals first
    | linear_combination -q * h
    | linear_combination p * h
    | linear_combination -2 * h
    | linear_combination -h
    | linear_combination 2 * h
    | linear_combination h

theorem braid (h : q * p = 1) : B q p * A q p * B q p = E q p := by
  rw [E_eq h]
  simp only [A, B, mul_fin_two, ← Matrix.ext_iff, Fin.forall_fin_two]
  simp
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  all_goals first
    | linear_combination -q * h
    | linear_combination p * h
    | linear_combination -2 * h
    | linear_combination -h
    | linear_combination 2 * h
    | linear_combination h

/-- The electron word is its own inverse on this block, so the block does not tell the electron word
from the positron word. -/
theorem E_mul_E (h : q * p = 1) : E q p * E q p = 1 := by
  rw [E_eq h, mul_fin_two, one_fin_two]; simp

theorem trace_E (h : q * p = 1) : (E q p).trace = 0 := by
  rw [E_eq h, trace_fin_two]; simp

/-- **Two photons read by the electron word.** -/
theorem two_photons_read (h : q * p = 1) (x y z x' y' z' : R) :
    (E q p * (photon q p x y z * photon q p x' y' z')).trace
      = -(x + y) - (x' + y') - (q - p) * (x + y) * (x' + y')
        - x * z' - z * y' + (q ^ 2 + p ^ 2) * (y * z' + z * x') := by
  rw [E_eq h]
  simp only [photon, A, B, Bi, mul_fin_two, one_fin_two, smul_of, trace_fin_two]
  simp
  linear_combination (y * z' + z * x' - x * z' - z * y') * h

/-- **What the order of the photons changes.** -/
theorem order_difference (h : q * p = 1) (x y z x' y' z' : R) :
    (E q p * (photon q p x y z * photon q p x' y' z')).trace
        - (E q p * (photon q p x' y' z' * photon q p x y z)).trace
      = (q ^ 2 + 1 + p ^ 2) * (z * (x' - y') - z' * (x - y)) := by
  rw [two_photons_read h, two_photons_read h]; ring

/-- The characters of the electron word, of the word `σ₀² σ₁⁻¹` and of one crossing on this block. -/
theorem characters (h : q * p = 1) :
    (E q p).trace = 0 ∧ (A q p * A q p * Bi q p).trace = -(q - p) * (q ^ 2 + p ^ 2) ∧
      (A q p).trace = q - p := by
  refine ⟨trace_E h, ?_, ?_⟩
  · simp only [A, Bi, mul_fin_two, trace_fin_two]
    simp
    linear_combination (p - q) * h
  · simp [A, trace_fin_two]; ring

/-- **What the electron reads**, every item of the proposition. -/
theorem reading_statement (h : q * p = 1) :
    (∀ x y z x' y' z' : R,
      (E q p * (photon q p x y z * photon q p x' y' z')).trace
        = -(x + y) - (x' + y') - (q - p) * (x + y) * (x' + y')
          - x * z' - z * y' + (q ^ 2 + p ^ 2) * (y * z' + z * x')) ∧
    (∀ x y z x' y' z' : R,
      (E q p * (photon q p x y z * photon q p x' y' z')).trace
          - (E q p * (photon q p x' y' z' * photon q p x y z)).trace
        = (q ^ 2 + 1 + p ^ 2) * (z * (x' - y') - z' * (x - y))) ∧
    E q p * E q p = 1 ∧
    ((E q p).trace = 0 ∧ (A q p * A q p * Bi q p).trace = -(q - p) * (q ^ 2 + p ^ 2) ∧
      (A q p).trace = q - p) :=
  ⟨two_photons_read h, order_difference h, E_mul_E h, characters h⟩

end Block

section Braid

open BraidModular

/-- The crossing sum on the braid group of three strands. -/
def crossingSum : B3 →* Multiplicative ℤ :=
  PresentedGroup.toGroup (f := fun _ => Multiplicative.ofAdd 1) (by
    intro r hr; simp only [braidRels, Set.mem_singleton_iff] at hr; subst hr; simp [← mul_assoc])

theorem crossingSum_σ₁ : crossingSum σ₁ = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of _
theorem crossingSum_σ₂ : crossingSum σ₂ = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of _

/-- The trace of the image in `SL(2, ℤ)`, an invariant of the conjugacy class. -/
theorem trace_eq_of_isConj {x y : B3} (h : IsConj x y) :
    ((toSL x : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ).trace
      = ((toSL y : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ).trace := by
  obtain ⟨c, rfl⟩ := isConj_iff.1 h
  rw [map_mul, map_mul, map_inv, Matrix.SpecialLinearGroup.coe_mul, Matrix.trace_mul_comm,
    ← Matrix.SpecialLinearGroup.coe_mul, ← mul_assoc, inv_mul_cancel, one_mul]

/-- The word `σ₀² σ₁⁻¹` is conjugate to a product of two photon words only for the two products of
`σ₀` and the vertex. The invariant is the trace in `SL(2, ℤ)`, which is `4` for the word. -/
theorem photon_pair_conj_iff (i j : Fin 4) :
    IsConj (word σ₁ σ₂ i * word σ₁ σ₂ j) (σ₁ ^ 2 * σ₂⁻¹) ↔ (i = 1 ∧ j = 3) ∨ (i = 3 ∧ j = 1) := by
  constructor
  · intro h
    have ht := trace_eq_of_isConj h
    fin_cases i <;> fin_cases j <;>
      simp [word, coe_T, Lmat, Matrix.adjugate_fin_two, Matrix.trace_fin_two,
        pow_two] at ht ⊢
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · have h : word σ₁ σ₂ 1 * word σ₁ σ₂ 3 = σ₁ ^ 2 * σ₂⁻¹ := hopf_word σ₁ σ₂
      rw [h]
    · have h := (hopf_word_comm σ₁ σ₂).symm
      rw [hopf_word] at h
      simpa [word] using h

/-- **Two photon words on three strands**, every item of the proposition: none of the sixteen
products is conjugate to the electron word; exactly two are conjugate to `σ₀² σ₁⁻¹`; the electron
word is conjugate to `σ₀² σ₁`; and a crossing `σ₁` followed or preceded by the vertex is conjugate
to one crossing. -/
theorem photon_pair_words :
    (∀ i j, ¬ IsConj (word σ₁ σ₂ i * word σ₁ σ₂ j) (σ₁ * σ₂ * σ₁)) ∧
    (∀ i j, IsConj (word σ₁ σ₂ i * word σ₁ σ₂ j) (σ₁ ^ 2 * σ₂⁻¹) ↔
      (i = 1 ∧ j = 3) ∨ (i = 3 ∧ j = 1)) ∧
    IsConj (σ₁ ^ 2 * σ₂) (σ₁ * σ₂ * σ₁) ∧
    (σ₁ * σ₂⁻¹ * σ₂ = σ₁ ∧ IsConj σ₁ (σ₂ * (σ₁ * σ₂⁻¹))) :=
  ⟨electron_not_conj crossingSum crossingSum_σ₁ crossingSum_σ₂, photon_pair_conj_iff,
    electron_conj σ₁ σ₂, vertex_mul_right σ₁ σ₂, vertex_mul_left σ₁ σ₂⟩

end Braid

end MathlibExt.ThreeStrandPairs
