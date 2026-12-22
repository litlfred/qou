import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.Polynomial.SpecificDegree
import Mathlib.Algebra.Polynomial.Cardinal
import Mathlib.Data.Rat.Cardinal
import Mathlib.Algebra.Algebra.Rat

/-!
# The `5₂` cubic over `ℚ`

`ℚ[X]/(p)` is countable (`mk_adjoinRoot_le`). This file proves that `X³ − 2X² + 3X − 1` has no rational root and is irreducible
over `ℚ` (`irreducible_fiveTwoCubic`): a rational root `n/d` in lowest terms would give
`d ∣ n³` and `n ∣ d³`, so `n/d = ±1`, and neither is a root.
-/

open Cardinal Polynomial

namespace FiveTwoCubicRational

noncomputable section


/-- `ℚ[X]/(p)` is countable. -/
theorem mk_adjoinRoot_le (p : ℚ[X]) : #(AdjoinRoot p) ≤ ℵ₀ := by
  calc #(AdjoinRoot p) ≤ #ℚ[X] := Cardinal.mk_le_of_surjective AdjoinRoot.mk_surjective
    _ ≤ max #ℚ ℵ₀ := Polynomial.cardinalMk_le_max
    _ = ℵ₀ := by rw [Cardinal.mkRat, max_self]

/-! ## The `5₂` cubic is irreducible over `ℚ` -/

/-- `X³ − 2X² + 3X − 1`, the minimal polynomial of the `5₂` shape. -/
def fiveTwoCubic : ℚ[X] := X ^ 3 - 2 * X ^ 2 + 3 * X - 1

theorem eval_fiveTwoCubic (r : ℚ) : fiveTwoCubic.eval r = r ^ 3 - 2 * r ^ 2 + 3 * r - 1 := by
  simp [fiveTwoCubic]

theorem aeval_fiveTwoCubic {A : Type*} [CommRing A] [Algebra ℚ A] (x : A) :
    aeval x fiveTwoCubic = x ^ 3 - 2 * x ^ 2 + 3 * x - 1 := by
  simp only [fiveTwoCubic, map_sub, map_add, map_mul, map_pow, aeval_X, map_one, map_ofNat]

/-- **No rational root**: a root `n/d` in lowest terms forces `d ∣ n³` and `n ∣ d³`. -/
theorem fiveTwoCubic_ne_zero (r : ℚ) : r ^ 3 - 2 * r ^ 2 + 3 * r - 1 ≠ 0 := by
  intro h
  set n : ℤ := r.num
  set d : ℤ := (r.den : ℤ)
  have hd0 : (0 : ℤ) < d := Int.natCast_pos.2 r.den_pos
  have hrd : r * (d : ℚ) = (n : ℚ) := by
    simp only [n, d, Int.cast_natCast]; exact Rat.mul_den_eq_num r
  have hq : (n : ℚ) ^ 3 - 2 * n ^ 2 * d + 3 * n * d ^ 2 - (d : ℚ) ^ 3 = 0 := by
    linear_combination (d : ℚ) ^ 3 * h -
      ((n : ℚ) ^ 2 + n * r * d + r ^ 2 * d ^ 2 - 2 * d * (n + r * d) + 3 * d ^ 2) * hrd
  have hz : n ^ 3 - 2 * n ^ 2 * d + 3 * n * d ^ 2 - d ^ 3 = 0 := by exact_mod_cast hq
  have hcop : IsCoprime d n := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]
    simpa [n, d, Int.gcd, Int.natAbs_natCast] using r.reduced
  -- `d ∣ n³`, so `d ∣ 1`
  have hdn : d ∣ 1 * n ^ 3 := ⟨2 * n ^ 2 - 3 * n * d + d ^ 2, by linear_combination hz⟩
  have hd1 : d ∣ 1 := (hcop.pow_right).dvd_of_dvd_mul_right hdn
  have hd : d = 1 := Int.eq_one_of_dvd_one hd0.le hd1
  rw [hd] at hz
  -- `n (n² − 2n + 3) = 1`
  have hu : n * (n ^ 2 - 2 * n + 3) = 1 := by linear_combination hz
  rcases Int.eq_one_or_neg_one_of_mul_eq_one hu with h1 | h1 <;> rw [h1] at hu <;> norm_num at hu

theorem natDegree_fiveTwoCubic : fiveTwoCubic.natDegree = 3 := by
  unfold fiveTwoCubic; compute_degree!

/-- **`X³ − 2X² + 3X − 1` is irreducible over `ℚ`.** -/
theorem irreducible_fiveTwoCubic : Irreducible fiveTwoCubic := by
  rw [Polynomial.irreducible_iff_roots_eq_zero_of_degree_le_three
    (by rw [natDegree_fiveTwoCubic]; norm_num) (by rw [natDegree_fiveTwoCubic])]
  refine Multiset.eq_zero_of_forall_notMem fun r hr => ?_
  rw [mem_roots', IsRoot.def, eval_fiveTwoCubic] at hr
  exact fiveTwoCubic_ne_zero r hr.2

end

end FiveTwoCubicRational
