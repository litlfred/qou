import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.IntervalCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The pre-archimedean functional equation: a weighted palindrome

For a smooth projective curve of genus `g` over `𝔽_q` the zeta function is
`Z(T) = L(T) / ((1 − T)(1 − qT))` with `deg L ≤ 2g`, and Riemann–Roch with Serre duality gives
the functional equation `Z(1/(qT)) = q^(1−g) T^(2−2g) Z(T)` (Schmidt 1931, Weil 1948). The
exponent `2 − 2g` is the Euler characteristic `χ`. There is no archimedean place and no
analysis: the equation is a statement about the polynomial `L`.

Fraction-free form. `1/(qT)` is removed by reflecting and rescaling: with
`L^∨ := (reflect (2g) L)(qT) = Σ_i a_i q^(2g−i) T^(2g−i)`, the functional equation of `L` is

  `L^∨ = q^g · L`,

and `weil_fe_iff` shows it is the coefficient palindrome `a_(2g−j) q^j = q^g a_j`, `j ≤ 2g`.
This holds over any commutative ring, with `q` any element.

`(1 − T)(1 − qT)` itself satisfies the same equation with `g = 1` (`weil_fe_denominator`), so
the ratio `Z = L / ((1−T)(1−qT))` picks up the weight `q^(g−1)`, which is the `χ` in the
exponent. A genus-one numerator `1 − aT + qT²` is the elliptic case (`weil_fe_genus_one`).

Literature: F. K. Schmidt, Math. Z. 33 (1931); A. Weil, *Sur les courbes algébriques* (1948);
see also Rosen, *Number Theory in Function Fields*, GTM 210, Ch. 5.

`solution` / `solution_fe` / `eq_solution_of_fe` classify the solutions for fixed `(g, q)`:
`g + 1` free coefficients.

Algebraic, generic commutative ring, no fraction, no analysis.
-/

set_option autoImplicit false

namespace QOU.Core.WeilFunctionalEquation

open Polynomial

variable {R : Type*} [CommRing R]

/-- **The pre-archimedean functional equation is a weighted palindrome.** For `deg L ≤ 2g`,
`(reflect (2g) L)(qT) = q^g L(T)` iff `a_(2g−j) q^j = q^g a_j` for every `j ≤ 2g`. -/
theorem weil_fe_iff (q : R) (g : ℕ) (L : R[X]) (hL : L.natDegree ≤ 2 * g) :
    (reflect (2 * g) L).comp (C q * X) = C (q ^ g) * L ↔
      ∀ j ≤ 2 * g, L.coeff (2 * g - j) * q ^ j = q ^ g * L.coeff j := by
  constructor
  · intro h j hj
    have := congrArg (fun P : R[X] => P.coeff j) h
    simp only [comp_C_mul_X_coeff, coeff_reflect, revAt_le hj, coeff_C_mul] at this
    exact this
  · intro h
    ext j
    rw [comp_C_mul_X_coeff, coeff_reflect, coeff_C_mul]
    by_cases hj : j ≤ 2 * g
    · rw [revAt_le hj]; exact h j hj
    · have hj' : 2 * g < j := lt_of_not_ge hj
      have hrev : revAt (2 * g) j = j := by
        simp [revAt, hj]
      rw [hrev, coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt hL hj'), zero_mul, mul_zero]

/-- The denominator `(1 − T)(1 − qT) = 1 − (1+q)T + qT²` satisfies the functional equation with
`g = 1`. -/
theorem weil_fe_denominator (q : R) :
    (reflect 2 (1 - C (1 + q) * X + C q * X ^ 2)).comp (C q * X)
      = C q * (1 - C (1 + q) * X + C q * X ^ 2) := by
  have hdeg : (1 - C (1 + q) * X + C q * X ^ 2 : R[X]).natDegree ≤ 2 * 1 := by
    compute_degree
  have := (weil_fe_iff q 1 (1 - C (1 + q) * X + C q * X ^ 2) hdeg).2 (by
    intro j hj
    interval_cases j <;>
      simp [coeff_X, coeff_one, coeff_C_mul, coeff_X_pow, coeff_sub, coeff_add] <;> ring)
  simpa only [Nat.mul_one, pow_one] using this

/-- The genus-one numerator `1 − aT + qT²` (an elliptic curve with trace `a`) satisfies the
functional equation with `g = 1`. -/
theorem weil_fe_genus_one (q a : R) :
    (reflect 2 (1 - C a * X + C q * X ^ 2)).comp (C q * X)
      = C q * (1 - C a * X + C q * X ^ 2) := by
  have hdeg : (1 - C a * X + C q * X ^ 2 : R[X]).natDegree ≤ 2 * 1 := by
    compute_degree
  have := (weil_fe_iff q 1 (1 - C a * X + C q * X ^ 2) hdeg).2 (by
    intro j hj
    interval_cases j <;>
      simp [coeff_X, coeff_one, coeff_C_mul, coeff_X_pow, coeff_sub, coeff_add] <;> ring)
  simpa only [Nat.mul_one, pow_one] using this

/-! ## Classification of the pre-archimedean functional equations of genus `g`

For fixed `(g, q)` the solutions of degree `≤ 2g` are parametrised by their first `g + 1`
coefficients: `solution q g c` has coefficients `c j` for `j ≤ g` and `q^(j−g) c (2g−j)` for
`g < j ≤ 2g`. Every `solution` solves the equation (`solution_fe`, any `q`). When `q` is a
non-zero-divisor every solution is a `solution` of its own first `g+1` coefficients
(`eq_solution_of_fe`). So, once `χ = 2 − 2g` fixes the shape, a functional equation has exactly
`g + 1` free coefficients. -/

/-- The coefficient function of the solution with free data `c`. -/
def solCoeff (q : R) (g : ℕ) (c : ℕ → R) (j : ℕ) : R :=
  if j ≤ g then c j else if j ≤ 2 * g then q ^ (j - g) * c (2 * g - j) else 0

/-- The solution with free data `c 0, …, c g`. -/
noncomputable def solution (q : R) (g : ℕ) (c : ℕ → R) : R[X] :=
  ∑ j ∈ Finset.range (2 * g + 1), C (solCoeff q g c j) * X ^ j

theorem coeff_solution (q : R) (g : ℕ) (c : ℕ → R) (j : ℕ) :
    (solution q g c).coeff j = solCoeff q g c j := by
  simp only [solution, finset_sum_coeff, coeff_C_mul_X_pow]
  rw [Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · simp only [Finset.mem_range, not_lt] at h
    unfold solCoeff
    rw [if_neg (by omega), if_neg (by omega)]

theorem natDegree_solution_le (q : R) (g : ℕ) (c : ℕ → R) :
    (solution q g c).natDegree ≤ 2 * g := by
  refine natDegree_le_iff_coeff_eq_zero.2 fun j hj => ?_
  rw [coeff_solution]
  have : 2 * g < j := by exact_mod_cast hj
  unfold solCoeff
  rw [if_neg (by omega), if_neg (by omega)]

/-- **Every `solution` satisfies the genus-`g` functional equation**, for any `q`. -/
theorem solution_fe (q : R) (g : ℕ) (c : ℕ → R) :
    (reflect (2 * g) (solution q g c)).comp (C q * X) = C (q ^ g) * solution q g c := by
  refine (weil_fe_iff q g _ (natDegree_solution_le q g c)).2 fun j hj => ?_
  rw [coeff_solution, coeff_solution]
  unfold solCoeff
  by_cases hjg : j ≤ g
  · by_cases hjg' : j = g
    · subst hjg'
      rw [if_pos (by omega), if_pos le_rfl, show 2 * j - j = j by omega, mul_comm]
    · rw [if_neg (by omega), if_pos (by omega), if_pos hjg, show 2 * g - (2 * g - j) = j by omega,
        show 2 * g - j - g = g - j by omega, mul_assoc, mul_comm (c j), ← mul_assoc, ← pow_add,
        show g - j + j = g by omega]
  · rw [if_pos (by omega), if_neg hjg, if_pos hj, mul_comm (c _), ← mul_assoc, ← pow_add,
      show g + (j - g) = j by omega]

/-- **Classification.** If `q` is a non-zero-divisor and `L` (of degree `≤ 2g`) satisfies the
genus-`g` functional equation, then `L` is the `solution` of its own first `g + 1`
coefficients. -/
theorem eq_solution_of_fe {q : R} (hq : q ∈ nonZeroDivisors R) (g : ℕ) (L : R[X])
    (hL : L.natDegree ≤ 2 * g)
    (hfe : (reflect (2 * g) L).comp (C q * X) = C (q ^ g) * L) :
    L = solution q g (fun j => L.coeff j) := by
  have h := (weil_fe_iff q g L hL).1 hfe
  ext j
  rw [coeff_solution]
  unfold solCoeff
  by_cases hjg : j ≤ g
  · rw [if_pos hjg]
  · rw [if_neg hjg]
    by_cases hj : j ≤ 2 * g
    · rw [if_pos hj]
      -- from the equation at `2g − j`: `q^(2g−j) a_j = q^g a_(2g−j)`
      have e := h (2 * g - j) (by omega)
      rw [show 2 * g - (2 * g - j) = j by omega] at e
      have hreg : q ^ (2 * g - j) ∈ nonZeroDivisors R := pow_mem hq _
      have : q ^ (2 * g - j) * (L.coeff j - q ^ (j - g) * L.coeff (2 * g - j)) = 0 := by
        rw [mul_sub, ← mul_assoc, ← pow_add, show 2 * g - j + (j - g) = g by omega, mul_comm,
          e, sub_self]
      exact sub_eq_zero.1 (mul_left_mem_nonZeroDivisors_eq_zero_iff hreg |>.1 this)
    · rw [if_neg hj]
      exact coeff_eq_zero_of_natDegree_lt (by omega)

end QOU.Core.WeilFunctionalEquation
