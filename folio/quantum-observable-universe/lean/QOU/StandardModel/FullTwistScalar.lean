/-
The full twist acts on a channel by `q^{2c(λ)}` (bean qou-wlkl; follows
`QOU.StandardModel.TotalDerivativeIBP`). This is the exact form of the IBP defect,
`q^{2c(λ)} − 1 = h c(λ) + O(h²)`.

1. `word_mul_eigen`: if every generator in a word fixes `x` up to the scalar `μ`, the word
   multiplies `x` by `μ ^ length`.
2. `full_twist_sym`: on the symmetric channel (`Tᵢ x = q x` for all `i`), the full twist on `n`
   strands, a word of length `n(n−1) = 2·C(n,2)`, acts by `q^{n(n−1)}`, which is `q^{2c}` with
   `c((n)) = C(n,2)`. This holds for every `n`.
3. `full_twist_antisym`: on the antisymmetric channel (`Tᵢ y = −q⁻¹ y`), the full twist acts by
   `q⁻¹^{n(n−1)}`, which is `q^{−2C(n,2)}`, the content sum of `(1ⁿ)`.
4. `full_twist_three_central`: on three strands the full twist is the square of the half
   twist and commutes with both generators, using the braid relation only.

Generic `R`-algebras, no archimedean input, no measured value.
-/
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

set_option autoImplicit false

namespace QOU.StandardModel.FullTwistScalar

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

set_option linter.unusedSectionVars false

/-- A word of generators, each scaling `x` by `μ`, scales `x` by `μ ^ length`. -/
theorem word_mul_eigen (μ : R) (x : A) :
    ∀ l : List A, (∀ T ∈ l, T * x = algebraMap R A μ * x) →
      l.prod * x = algebraMap R A (μ ^ l.length) * x
  | [], _ => by simp
  | T :: l, hl => by
      have ih := word_mul_eigen μ x l (fun S hS => hl S (List.mem_cons_of_mem T hS))
      rw [List.prod_cons, mul_assoc, ih, ← mul_assoc, ← Algebra.commutes, mul_assoc,
        hl T List.mem_cons_self, ← mul_assoc, ← map_mul, List.length_cons, pow_succ, mul_comm]

/-- The full-twist word on `n` strands: `(T₁ ⋯ T_{n−1})ⁿ`, from a list of generators. -/
def fullTwist (gens : List A) (n : ℕ) : List A :=
  (List.replicate n gens).flatten

theorem fullTwist_length (gens : List A) (n : ℕ) :
    (fullTwist gens n).length = n * gens.length := by
  simp [fullTwist, List.length_flatten, List.map_replicate, List.sum_replicate]

theorem mem_fullTwist {gens : List A} {n : ℕ} {T : A} (h : T ∈ fullTwist gens n) : T ∈ gens := by
  simp only [fullTwist, List.mem_flatten, List.mem_replicate] at h
  obtain ⟨l, ⟨_, rfl⟩, hT⟩ := h
  exact hT

/-- Symmetric channel: with `n − 1` generators all acting by `q`, the full twist acts by
`q^{n(n−1)} = q^{2·C(n,2)}`. -/
theorem full_twist_sym (q : R) (x : A) (n : ℕ) (gens : List A)
    (hlen : gens.length = n - 1) (hx : ∀ T ∈ gens, T * x = algebraMap R A q * x) :
    (fullTwist gens n).prod * x = algebraMap R A (q ^ (n * (n - 1))) * x := by
  rw [word_mul_eigen q x _ (fun T hT => hx T (mem_fullTwist hT)), fullTwist_length, hlen]

/-- Antisymmetric channel: generators acting by `−q⁻¹` give the full twist `(q⁻¹)^{n(n−1)}`,
the sign disappearing because `n(n−1)` is even. -/
theorem full_twist_antisym (qi : R) (y : A) (n : ℕ) (gens : List A)
    (hlen : gens.length = n - 1) (hy : ∀ T ∈ gens, T * y = algebraMap R A (-qi) * y) :
    (fullTwist gens n).prod * y = algebraMap R A (qi ^ (n * (n - 1))) * y := by
  rw [word_mul_eigen (-qi) y _ (fun T hT => hy T (mem_fullTwist hT)), fullTwist_length, hlen,
    Even.neg_pow (Nat.even_mul_pred_self n)]

/-- The half twist `Δ = T₁T₂T₁` swaps the generators: `Δ T₁ = T₂ Δ`. -/
theorem half_twist_swap_one (T₁ T₂ : A) (hb : T₁ * T₂ * T₁ = T₂ * T₁ * T₂) :
    (T₁ * T₂ * T₁) * T₁ = T₂ * (T₁ * T₂ * T₁) := by
  calc (T₁ * T₂ * T₁) * T₁ = (T₂ * T₁ * T₂) * T₁ := by rw [hb]
    _ = T₂ * (T₁ * T₂ * T₁) := by noncomm_ring

/-- `Δ T₂ = T₁ Δ`. -/
theorem half_twist_swap_two (T₁ T₂ : A) (hb : T₁ * T₂ * T₁ = T₂ * T₁ * T₂) :
    (T₁ * T₂ * T₁) * T₂ = T₁ * (T₁ * T₂ * T₁) := by
  calc (T₁ * T₂ * T₁) * T₂ = T₁ * (T₂ * T₁ * T₂) := by noncomm_ring
    _ = T₁ * (T₁ * T₂ * T₁) := by rw [hb]

/-- The full twist on three strands is the square of the half twist. -/
theorem full_twist_three_eq_sq (T₁ T₂ : A) (hb : T₁ * T₂ * T₁ = T₂ * T₁ * T₂) :
    (T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂) = (T₁ * T₂ * T₁) * (T₁ * T₂ * T₁) := by
  calc (T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂) = (T₁ * T₂ * T₁) * (T₂ * T₁ * T₂) := by noncomm_ring
    _ = (T₁ * T₂ * T₁) * (T₁ * T₂ * T₁) := by rw [← hb]

/-- On three strands the full twist is central: it commutes with `T₁` and with `T₂`. -/
theorem full_twist_three_central (T₁ T₂ : A) (hb : T₁ * T₂ * T₁ = T₂ * T₁ * T₂) :
    ((T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂)) * T₁ = T₁ * ((T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂)) ∧
    ((T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂)) * T₂ = T₂ * ((T₁ * T₂) * (T₁ * T₂) * (T₁ * T₂)) := by
  rw [full_twist_three_eq_sq T₁ T₂ hb]
  have s1 := half_twist_swap_one T₁ T₂ hb
  have s2 := half_twist_swap_two T₁ T₂ hb
  generalize T₁ * T₂ * T₁ = D at s1 s2 ⊢
  constructor
  · calc D * D * T₁ = D * (D * T₁) := by rw [mul_assoc]
      _ = D * (T₂ * D) := by rw [s1]
      _ = (D * T₂) * D := by rw [mul_assoc]
      _ = (T₁ * D) * D := by rw [s2]
      _ = T₁ * (D * D) := by rw [mul_assoc]
  · calc D * D * T₂ = D * (D * T₂) := by rw [mul_assoc]
      _ = D * (T₁ * D) := by rw [s2]
      _ = (D * T₁) * D := by rw [mul_assoc]
      _ = (T₂ * D) * D := by rw [s1]
      _ = T₂ * (D * D) := by rw [mul_assoc]

end QOU.StandardModel.FullTwistScalar
