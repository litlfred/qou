/-
  Successor step of the geometric Pochhammer products `∏_{j ≤ n}(1 − w^j)` and
  `∏_{1 ≤ m < j}(1 + w^m)` over any commutative ring. Pure ring algebra; the 5₂ inner-sum
  modules instantiate it at the half-angle and root-of-unity units
  (strangler paydown, litlfred/qou#12311).
-/
import Mathlib.Algebra.BigOperators.Intervals

namespace QOU.Core

variable {K : Type*} [CommRing K]

theorem geomPoch_sub_succ (w : K) (n : ℕ) :
    ∏ j ∈ Finset.Icc 1 (n + 1), (1 - w ^ j)
      = (∏ j ∈ Finset.Icc 1 n, (1 - w ^ j)) * (1 - w ^ (n + 1)) :=
  Finset.prod_Icc_succ_top (by omega) _

theorem geomPoch_add_succ (w : K) {j : ℕ} (hj : 1 ≤ j) :
    ∏ m ∈ Finset.Ico 1 (j + 1), (1 + w ^ m)
      = (∏ m ∈ Finset.Ico 1 j, (1 + w ^ m)) * (1 + w ^ j) :=
  Finset.prod_Ico_succ_top hj _

end QOU.Core
