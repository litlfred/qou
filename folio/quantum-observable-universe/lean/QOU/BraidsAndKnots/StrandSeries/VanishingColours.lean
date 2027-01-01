import QOU.BraidsAndKnots.StrandSeries.FigureEightDegree
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.RingTheory.Polynomial.Basic

/-!
# Why the alternating series of `V` is read at `vʲ` and `-vʲ`

`linkedEuler v N x` is the alternating series of the exterior complex of the strand of degree two, linked with the
colour of size `N`. `linked_exterior` uses it at `x = vʲ` and `x = -vʲ`. This file says why these points occur.

* `linkedEuler_eq`: the series is `(1 - x v^N)(1 - x v^(-N))`. So `x` is the phase of a charge line `L` in
  `V ⊗ L`, and the series vanishes when this phase cancels the phase of one of the two states of `V`.
* `linkedEuler_self`, `linkedEuler_self_sign`: on the colour of size `j` the series vanishes at `vʲ`; with the sign, on
  the colour whose loop value has the opposite sign.
* `evenLoop_sub`: `{N-j}{N+j}` is the difference of the even loop values `v^(2N) + v^(-2N)` of the colours `N` and `j`.
* `eq_prod_of_vanish`: a monic polynomial of degree `n` in the even loop value that vanishes on the colours of sizes
  `1, …, n` is the product of these differences. So the `n`-th term of the figure-eight sum is forced.

*Why.* The `n`-th term uses `n` parallel even loops and must not see a colour of size at most `n`, because the sum for
such a colour stops before it. A monic polynomial is fixed by as many roots as its degree when the differences of the
roots are units. Each root gives one layer `j`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.StrandSeries

open Polynomial Finset

variable {R : Type*} [CommRing R] (v : Rˣ)

/-- The series factors over the two states of `V`. -/
theorem linkedEuler_eq (N : ℤ) (x : R) :
    linkedEuler v N x = (1 - x * (v ^ N : Rˣ)) * (1 - x * (v ^ (-N) : Rˣ)) := by
  have h := val_zpow_mul v N (-N)
  rw [add_neg_cancel, zpow_zero, Units.val_one] at h
  rw [linkedEuler]
  linear_combination (-x ^ 2) * h

theorem linkedEuler_self (j : ℤ) : linkedEuler v j (v ^ j : Rˣ) = 0 := by
  have h := val_zpow_mul v j (-j)
  rw [add_neg_cancel, zpow_zero, Units.val_one] at h
  rw [linkedEuler_eq, h, sub_self, mul_zero]

/-- If the phase of the colour `N` is `e vʲ`, the series vanishes at `e vʲ`. For `e = -1` this is the second point. -/
theorem linkedEuler_self_sign {N j : ℤ} {e : Rˣ} (hN : v ^ N = e * v ^ j) :
    linkedEuler v N ((e : R) * (v ^ j : Rˣ)) = 0 := by
  have h : e * v ^ j * v ^ (-N) = 1 := by rw [← hN, ← zpow_add, add_neg_cancel, zpow_zero]
  have h' : (e : R) * (v ^ j : Rˣ) * (v ^ (-N) : Rˣ) = 1 := by
    rw [← Units.val_mul, ← Units.val_mul, h, Units.val_one]
  rw [linkedEuler_eq, h', sub_self, mul_zero]

/-- The even loop value of the colour of size `N`. -/
def evenLoop (N : ℤ) : R := (v ^ (2 * N) : Rˣ) + (v ^ (-(2 * N)) : Rˣ)

theorem evenLoop_sub (N j : ℤ) : evenLoop v N - evenLoop v j = br v (N - j) * br v (N + j) := by
  rw [br_mul, evenLoop, evenLoop, show N - j + (N + j) = 2 * N by ring,
    show N - j - (N + j) = -(2 * j) by ring, show N + j - (N - j) = 2 * j by ring]
  ring

/-- **The vanishing on the small colours fixes the term.** -/
theorem eq_prod_of_vanish {n : ℕ} (hu : ∀ i j : ℕ, i < j → j < n →
      IsUnit (br v ((j : ℤ) - i) * br v ((j : ℤ) + i + 2)))
    {P : R[X]} (hP : P.Monic) (hd : P.natDegree = n)
    (h0 : ∀ j : ℕ, j < n → P.eval (evenLoop v ((j : ℤ) + 1)) = 0) :
    P = ∏ j ∈ range n, (X - C (evenLoop v ((j : ℤ) + 1))) := by
  have hco : ∀ i j : ℕ, i < j → j < n →
      IsCoprime (X - C (evenLoop v ((i : ℤ) + 1)) : R[X]) (X - C (evenLoop v ((j : ℤ) + 1))) := by
    intro i j hij hj
    refine (isCoprime_X_sub_C_of_isUnit_sub ?_).symm
    rw [evenLoop_sub, show (j : ℤ) + 1 - (i + 1) = j - i by ring,
      show (j : ℤ) + 1 + (i + 1) = j + i + 2 by ring]
    exact hu i j hij hj
  have hm : (∏ j ∈ range n, (X - C (evenLoop v ((j : ℤ) + 1))) : R[X]).Monic :=
    monic_prod_of_monic _ _ fun j _ => monic_X_sub_C _
  have hdvd : (∏ j ∈ range n, (X - C (evenLoop v ((j : ℤ) + 1))) : R[X]) ∣ P := by
    refine Finset.prod_dvd_of_coprime ?_ fun j hj => dvd_iff_isRoot.2 (h0 j (mem_range.1 hj))
    intro i hi j hj hij
    have hi' : i < n := by simpa using hi
    have hj' : j < n := by simpa using hj
    rcases lt_or_gt_of_ne hij with h | h
    · exact hco i j h hj'
    · exact (hco j i h hi').symm
  rcases subsingleton_or_nontrivial R with hs | hs
  · exact Subsingleton.elim _ _
  · refine eq_of_monic_of_dvd_of_natDegree_le hm hP hdvd ?_
    rw [natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _, hd]
    simp

/-- So the value on the colour of size `N` is the product of the brackets, one layer for each `j`. -/
theorem eval_of_vanish {n : ℕ} (hu : ∀ i j : ℕ, i < j → j < n →
      IsUnit (br v ((j : ℤ) - i) * br v ((j : ℤ) + i + 2)))
    {P : R[X]} (hP : P.Monic) (hd : P.natDegree = n)
    (h0 : ∀ j : ℕ, j < n → P.eval (evenLoop v ((j : ℤ) + 1)) = 0) (N : ℤ) :
    P.eval (evenLoop v N) =
      ∏ j ∈ range n, br v (N - ((j : ℤ) + 1)) * br v (N + ((j : ℤ) + 1)) := by
  rw [eq_prod_of_vanish v hu hP hd h0, eval_prod]
  exact prod_congr rfl fun j _ => by rw [eval_sub, eval_X, eval_C, evenLoop_sub]

end QOU.BraidsAndKnots.StrandSeries
