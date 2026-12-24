/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Commute
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Balanced-writhe neutral states on two and three strands (SM row 36)

Row 36 of the Standard Model completeness table asks whether a *balanced-writhe neutral state*
exists: a non-split class of pure braids (named choice N26, restated on conjugacy classes) with
writhe `0` whose image under the gauge representation is trivial. Read as the corpus's own
closing sentence reads it, "trivial image" means the braid lies in the kernel of the Hecke
representation `B_n → H_n(q)` at generic `q`.

This file proves the pieces that hold on two and three strands, over a commutative ring with a
unit `q` (`q * qInv = 1`), ring-first and with no fractions:

* `wordChar_eq_zpow`, `writhe_eq_zero_of_char_eq_one`: the one-dimensional representation
  `T_i ↦ q` of `H_n(q)` (`trivial_char_hecke_quadratic`) sends a word to `q ^ writhe`; so a word
  in the Hecke kernel has writhe `0` whenever `q` has infinite order. The writhe condition of
  row 36 is implied by the kernel condition, not an extra input.
* `two_strand_kernel_trivial`: on two strands a word is `σ₀^k`, and the only kernel element is
  `σ₀^0`, whose closure is the split two-component unlink. No state exists.
* `burau_quadratic`, `burau_braid`, `hecke_rescale`: the reduced Burau matrices `s₀, s₁` satisfy
  the braid relation and `(s + t)(s - 1) = 0`; with `t = qInv²` the rescaled `q • s` satisfies
  the Hecke relation `T² = (q - qInv) T + 1`. So `T_i ↦ q • s_i` is a representation of
  `H_3(q)`, and `V = σ₀σ₁⁻¹` maps to `s₀ s₁⁻¹` there (the factors `q` cancel).
* `vertex_cube_entry`, `vertex_cube_ne_one`: the bottom-right entry of `(s₀ s₁⁻¹)³ - 1` is
  `-(t - 1)² · tInv³`; so in a domain with `t ≠ 1`, i.e. `q² ≠ 1`, the vertex cube `V³` is not
  in the Hecke kernel. By N26 Part B (`PureBraidConjugacyClass`) `V³` is the least-length
  non-split pure class with zero pairwise linking on three strands, so the N26 candidate on three
  strands is not a balanced-writhe neutral state.

For every pure three-strand braid (not only the N26 candidate) the conclusion is the cited
faithfulness of the reduced Burau representation on `B₃` (Magnus–Peluso 1969); for `n ≥ 4` the
question is the faithfulness of `B_n → H_n(q)`. For `n = 4` its kernel lies inside the kernel of
reduced Burau, whose faithfulness on `B₄` is claimed in a 2026 preprint (Bharathram–Birman–Brendle,
arXiv:2607.05283); for `n ≥ 5` it is open. None of this is proved here.

Ref: [magnus-peluso1969] W. Magnus and A. Peluso, *On a theorem of V. I. Arnol'd*, Comm. Pure
Appl. Math. 22 (1969) 683–692 (Burau faithful on `B₃`). [bigelow1999] S. Bigelow, *The Burau
representation is not faithful for n = 5*, Geom. Topol. 3 (1999) 397–404. [birman1974]
J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), ch. 3 (Burau matrices).
[jones1987] V. F. R. Jones, *Hecke algebra representations of braid groups and link
polynomials*, Ann. of Math. 126 (1987) 335–388.
-/

namespace QOU.StandardModel.BalancedWritheNeutralState

/-! ## 1. The writhe condition is implied by the kernel condition -/

section Writhe

variable {M : Type*} [Group M]

/-- A braid word seen by the one-dimensional representation: only the sign of each letter
matters (`true` for `σᵢ`, `false` for `σᵢ⁻¹`). -/
def writhe : List Bool → ℤ
  | [] => 0
  | true :: w => writhe w + 1
  | false :: w => writhe w - 1

/-- The image of a word under `σᵢ ↦ u` for a unit `u`. -/
def wordChar (u : M) : List Bool → M
  | [] => 1
  | true :: w => u * wordChar u w
  | false :: w => u⁻¹ * wordChar u w

/-- The one-dimensional representation sends a word to `u ^ writhe`. -/
theorem wordChar_eq_zpow (u : M) : ∀ w : List Bool, wordChar u w = u ^ writhe w
  | [] => by simp [wordChar, writhe]
  | true :: w => by
      rw [wordChar, writhe, wordChar_eq_zpow u w, zpow_add_one]
      exact (Commute.self_zpow u (writhe w)).eq.symm ▸ rfl
  | false :: w => by
      rw [wordChar, writhe, wordChar_eq_zpow u w, zpow_sub_one]
      exact ((Commute.self_zpow u (writhe w)).inv_left).eq

/-- If `u` has infinite order, a word whose one-dimensional image is `1` has writhe `0`. -/
theorem writhe_eq_zero_of_char_eq_one (u : M) (hu : ∀ k : ℤ, u ^ k = 1 → k = 0)
    (w : List Bool) (h : wordChar u w = 1) : writhe w = 0 :=
  hu _ (by rw [← wordChar_eq_zpow]; exact h)

/-- `T ↦ q` satisfies the Hecke relation `T² = (q - qInv) T + 1`, so it is a one-dimensional
representation of `H_n(q)`. -/
theorem trivial_char_hecke_quadratic {R : Type*} [CommRing R] (q qInv : R) (h : q * qInv = 1) :
    q * q = (q - qInv) * q + 1 := by
  linear_combination h

end Writhe

/-! ## 2. Two strands -/

/-- On two strands a word in `σ₀^{±1}` represents `σ₀^(writhe)`. If its image under `σ₀ ↦ u` is
`1` and `u` has infinite order, its writhe is `0`: it is the identity of `B₂`, whose closure is
the split two-component unlink. -/
theorem two_strand_kernel_trivial {M : Type*} [Group M] (u : M)
    (hu : ∀ k : ℤ, u ^ k = 1 → k = 0) (w : List Bool) (h : wordChar u w = 1) : writhe w = 0 :=
  writhe_eq_zero_of_char_eq_one u hu w h

/-! ## 3. Three strands: the reduced Burau representation of `H_3(q)`

Two-by-two matrices are written as four entries `(a, b; c, d)` with the product written out, so
no `Matrix` API and no division enter. -/

section Burau

variable {R : Type*} [CommRing R]

/-- A two-by-two matrix `(a, b; c, d)` over `R`. -/
@[ext] structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace M2

/-- Matrix product. -/
def mul (X Y : M2 R) : M2 R :=
  ⟨X.a * Y.a + X.b * Y.c, X.a * Y.b + X.b * Y.d, X.c * Y.a + X.d * Y.c, X.c * Y.b + X.d * Y.d⟩

/-- Identity matrix. -/
def one : M2 R := ⟨1, 0, 0, 1⟩

/-- `x • X + y • 1`. -/
def lin (x : R) (X : M2 R) (y : R) : M2 R := ⟨x * X.a + y, x * X.b, x * X.c, x * X.d + y⟩

/-- Scalar multiple. -/
def smul (x : R) (X : M2 R) : M2 R := ⟨x * X.a, x * X.b, x * X.c, x * X.d⟩

end M2

open M2

/-- Reduced Burau matrix of `σ₀`. -/
def s₀ (t : R) : M2 R := ⟨-t, 1, 0, 1⟩

/-- Reduced Burau matrix of `σ₁`. -/
def s₁ (t : R) : M2 R := ⟨1, 0, t, -t⟩

/-- Reduced Burau matrix of `σ₁⁻¹`, written with `tInv`. -/
def s₁Inv (tInv : R) : M2 R := ⟨1, 0, 1, -tInv⟩

theorem s₁_mul_s₁Inv (t tInv : R) (h : t * tInv = 1) : mul (s₁ t) (s₁Inv tInv) = one := by
  ext <;> simp [mul, one, s₁, s₁Inv]
  linear_combination h

theorem s₁Inv_mul_s₁ (t tInv : R) (h : t * tInv = 1) : mul (s₁Inv tInv) (s₁ t) = one := by
  ext <;> simp [mul, one, s₁, s₁Inv] <;>
    first | ring1 | linear_combination h | linear_combination (-1 : R) * h

/-- The braid relation `s₀ s₁ s₀ = s₁ s₀ s₁`. -/
theorem burau_braid (t : R) :
    mul (mul (s₀ t) (s₁ t)) (s₀ t) = mul (mul (s₁ t) (s₀ t)) (s₁ t) := by
  ext <;> simp [mul, s₀, s₁]

/-- The Burau quadratic relation `s² = (1 - t) s + t`, i.e. `(s + t)(s - 1) = 0`, for `s₀`. -/
theorem burau_quadratic₀ (t : R) : mul (s₀ t) (s₀ t) = lin (1 - t) (s₀ t) t := by
  ext <;> simp [mul, lin, s₀] <;> ring

/-- The Burau quadratic relation for `s₁`. -/
theorem burau_quadratic₁ (t : R) : mul (s₁ t) (s₁ t) = lin (1 - t) (s₁ t) t := by
  ext <;> simp [mul, lin, s₁] <;> ring

/-- Rescaling: if `s² = (1 - t) s + t` with `t = qInv²`, then `T = q • s` satisfies the Hecke
relation `T² = (q - qInv) T + 1`. So `T_i ↦ q • s_i` is a representation of `H_3(q)`, and the
vertex `T₀ T₁⁻¹` maps to `s₀ s₁⁻¹`: the factors `q` cancel. -/
theorem hecke_rescale (q qInv : R) (h : q * qInv = 1) (s : M2 R)
    (hs : mul s s = lin (1 - qInv ^ 2) s (qInv ^ 2)) :
    mul (smul q s) (smul q s) = lin (q - qInv) (smul q s) 1 := by
  have ha := congrArg M2.a hs
  have hb := congrArg M2.b hs
  have hc := congrArg M2.c hs
  have hd := congrArg M2.d hs
  simp only [mul, lin] at ha hb hc hd
  ext <;> simp only [mul, lin, smul]
  · linear_combination q ^ 2 * ha + (q * qInv + 1 - q * s.a * qInv) * h
  · linear_combination q ^ 2 * hb + (-(q * s.b * qInv)) * h
  · linear_combination q ^ 2 * hc + (-(q * s.c * qInv)) * h
  · linear_combination q ^ 2 * hd + (q * qInv + 1 - q * s.d * qInv) * h

/-- The vertex `V = σ₀σ₁⁻¹` in the Burau representation: `(1 - t, -tInv; 1, -tInv)`. -/
def vertex (t tInv : R) : M2 R := mul (s₀ t) (s₁Inv tInv)

theorem vertex_eq (t tInv : R) : vertex t tInv = ⟨1 - t, -tInv, 1, -tInv⟩ := by
  ext <;> simp [vertex, mul, s₀, s₁Inv]
  ring

/-- The bottom-right entry of `V³ - 1` is `-(t - 1)² · tInv³`. -/
theorem vertex_cube_entry (t tInv : R) (h : t * tInv = 1) :
    (mul (mul (vertex t tInv) (vertex t tInv)) (vertex t tInv)).d - 1
      = -(t - 1) ^ 2 * tInv ^ 3 := by
  rw [vertex_eq]
  simp only [mul]
  linear_combination (t * tInv ^ 2 - 2 * tInv ^ 2 + tInv + 1) * h

/-- In a domain with `t ≠ 1` (for `t = qInv²`: `q² ≠ 1`), the vertex cube `V³` is not the
identity in the Burau representation, hence not in the kernel of `B₃ → H_3(q)`. -/
theorem vertex_cube_ne_one [IsDomain R] (t tInv : R) (h : t * tInv = 1) (ht : t ≠ 1) :
    mul (mul (vertex t tInv) (vertex t tInv)) (vertex t tInv) ≠ one := by
  intro hV
  have he := vertex_cube_entry t tInv h
  rw [hV] at he
  simp only [one, sub_self] at he
  have htInv : tInv ≠ 0 := by
    rintro rfl
    simp at h
  have hsub : t - 1 ≠ 0 := sub_ne_zero.mpr ht
  have h0 : (t - 1) ^ 2 * tInv ^ 3 = 0 := by linear_combination he
  rcases mul_eq_zero.mp h0 with h1 | h1
  · exact hsub (pow_eq_zero_iff (by norm_num) |>.mp h1)
  · exact htInv (pow_eq_zero_iff (by norm_num) |>.mp h1)

/-- Non-vacuity: over `ℤ` with `t = tInv = -1` (`t * tInv = 1`, `t ≠ 1`) the hypotheses hold
and the vertex cube is not the identity. -/
example : mul (mul (vertex (-1 : ℤ) (-1)) (vertex (-1) (-1))) (vertex (-1) (-1)) ≠ one :=
  vertex_cube_ne_one (-1 : ℤ) (-1) (by norm_num) (by norm_num)

end Burau

/-! ## 4. Package -/

open M2

/-- Row 36 on two and three strands, bundled: (1) a word in the kernel of the one-dimensional
representation `T_i ↦ q` (a representation of `H_n(q)`) has writhe `0` when `q` has infinite
order, which on two strands says the word is `σ₀^0`; (2) the rescaled Burau matrices satisfy the
braid and Hecke relations, so they give a representation of `H_3(q)`; (3) the vertex cube is not
the identity in it when `qInv² ≠ 1`. -/
theorem balanced_writhe_neutral_state_package {R : Type*} [CommRing R] [IsDomain R]
    (q qInv : R) (h : q * qInv = 1) (hq : qInv ^ 2 ≠ 1) :
    q * q = (q - qInv) * q + 1 ∧
      (∀ u : Rˣ, (u : R) = q → (∀ k : ℤ, u ^ k = 1 → k = 0) →
        ∀ w : List Bool, wordChar u w = 1 → writhe w = 0) ∧
      mul (mul (s₀ (qInv ^ 2)) (s₁ (qInv ^ 2))) (s₀ (qInv ^ 2))
        = mul (mul (s₁ (qInv ^ 2)) (s₀ (qInv ^ 2))) (s₁ (qInv ^ 2)) ∧
      mul (smul q (s₀ (qInv ^ 2))) (smul q (s₀ (qInv ^ 2)))
        = lin (q - qInv) (smul q (s₀ (qInv ^ 2))) 1 ∧
      mul (smul q (s₁ (qInv ^ 2))) (smul q (s₁ (qInv ^ 2)))
        = lin (q - qInv) (smul q (s₁ (qInv ^ 2))) 1 ∧
      mul (mul (vertex (qInv ^ 2) (q ^ 2)) (vertex (qInv ^ 2) (q ^ 2))) (vertex (qInv ^ 2) (q ^ 2))
        ≠ one := by
  have hinv : qInv ^ 2 * q ^ 2 = 1 := by linear_combination (q * qInv + 1) * h
  exact ⟨trivial_char_hecke_quadratic q qInv h,
    fun u _ hu w hw => writhe_eq_zero_of_char_eq_one u hu w hw,
    burau_braid _, hecke_rescale q qInv h _ (burau_quadratic₀ _),
    hecke_rescale q qInv h _ (burau_quadratic₁ _), vertex_cube_ne_one _ _ hinv hq⟩

end QOU.StandardModel.BalancedWritheNeutralState
