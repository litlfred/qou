/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# A one-letter strand has a finite degree exactly when its crossing is `q`, and then degree 1

Let `Y` be a strand on one letter (a free module of rank one, such as one weight line of a
Verma module) whose self-crossing is the scalar `s`, of Hecke type: `(s - q)(s + q⁻¹) = 0`.
On `Y^{⊗ j}` every elementary crossing acts by `s`, so the `q`-antisymmetriser
`Σ_w (-q)^{-ℓ(w)} T_w` acts by `Σ_w x^{ℓ(w)} = ∏_{i=1}^{j} (1 + x + ⋯ + x^{i-1})` with
`x = -s q⁻¹` (the inversion-count generating function of the symmetric group). So
`Λ^j Y ≠ 0` exactly when that product is nonzero.

* `s = q` gives `x = -1`; the factor `i = 2` is `1 + x = 0`, so `Λ² Y = 0`: degree 1.
* `s = -q⁻¹` gives `x = q⁻²`; when `q` is not a root of unity no factor vanishes, so
  `Λ^j Y ≠ 0` for every `j`: no finite degree.

Ring-first: `qi` is the inverse of `q` (`q * qi = 1`), and "not a root of unity" is stated
as `q ^ (2 i) ≠ 1` for `i ≥ 1`, over a domain.
-/
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace MathlibExt.HeckeLineDegree

open Finset

variable {R : Type*} [CommRing R]

/-- The scalar by which the `q`-antisymmetriser on `j` letters acts on `Y^{⊗ j}` when every
crossing is `s`: `∏_{i=1}^{j} (1 + x + ⋯ + x^{i-1})`, `x = -s q⁻¹`. -/
def antisym (s qi : R) (j : ℕ) : R :=
  ∏ i ∈ range j, ∑ l ∈ range (i + 1), (-s * qi) ^ l

/-- **Crossing `q`: degree one.** If `s = q` then `Λ² Y = 0`, and so `Λ^j Y = 0` for all
`j ≥ 2`. -/
theorem antisym_eq_zero_of_eq_q (q qi : R) (hq : q * qi = 1) (j : ℕ) (hj : 2 ≤ j) :
    antisym q qi j = 0 := by
  unfold antisym
  apply prod_eq_zero (i := 1) (mem_range.mpr (by omega))
  simp only [sum_range_succ, sum_range_zero, pow_zero, pow_one]
  linear_combination (-1 : R) * hq

/-- **Crossing `-q⁻¹`: no finite degree.** If `s = -q⁻¹` and `q` is not a root of unity,
then `Λ^j Y ≠ 0` for every `j`. -/
theorem antisym_ne_zero_of_eq_neg_qinv [IsDomain R] (q qi : R) (hq : q * qi = 1)
    (hroot : ∀ i : ℕ, 1 ≤ i → q ^ (2 * i) ≠ 1) (j : ℕ) :
    antisym (-qi) qi j ≠ 0 := by
  unfold antisym
  rw [prod_ne_zero_iff]
  intro i _ hsum
  have hx : -(-qi) * qi = qi ^ 2 := by ring
  rw [hx] at hsum
  -- `(1 - qi²) Σ_{l ≤ i} qi^{2l} = 1 - qi^{2(i+1)}`.
  have hgeom := geom_sum_mul (qi ^ 2) (i + 1)
  rw [hsum, zero_mul] at hgeom
  -- so `qi^{2(i+1)} = 1`, hence `q^{2(i+1)} = 1`.
  have h1 : (qi ^ 2) ^ (i + 1) = 1 := by linear_combination -hgeom
  have h2 : q ^ (2 * (i + 1)) = 1 := by
    have : (q * qi) ^ (2 * (i + 1)) = 1 := by rw [hq, one_pow]
    rw [mul_pow] at this
    have h1' : qi ^ (2 * (i + 1)) = 1 := by rw [pow_mul]; exact h1
    rw [h1', mul_one] at this
    exact this
  exact hroot (i + 1) (by omega) h2

/-- **A one-letter Hecke strand has a finite degree exactly when its crossing is `q`.**
With `(s - q)(s + q⁻¹) = 0` and `q` not a root of unity: some `Λ^j Y` with
`j ≥ 2` vanishes iff `s = q`. -/
theorem finite_degree_iff [IsDomain R] (q qi s : R) (hq : q * qi = 1)
    (hroot : ∀ i : ℕ, 1 ≤ i → q ^ (2 * i) ≠ 1)
    (hH : (s - q) * (s + qi) = 0) :
    (∃ j, 2 ≤ j ∧ antisym s qi j = 0) ↔ s = q := by
  constructor
  · rintro ⟨j, _, hj0⟩
    rcases mul_eq_zero.mp hH with h | h
    · exact sub_eq_zero.mp h
    · have hs : s = -qi := eq_neg_of_add_eq_zero_left h
      subst hs
      exact absurd hj0 (antisym_ne_zero_of_eq_neg_qinv q qi hq hroot j)
  · rintro rfl
    exact ⟨2, le_refl _, antisym_eq_zero_of_eq_q s qi hq 2 (le_refl _)⟩

end MathlibExt.HeckeLineDegree
