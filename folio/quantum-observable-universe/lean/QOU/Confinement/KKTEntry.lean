import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The entrywise step of the KKT kernel computation

At a strictly complementary optimal pair of a semidefinite program, the primal and dual matrices
are diagonal in one frame. The linearised complementarity equation then splits into one scalar
equation for each matrix entry. `kkt_entry` is that scalar statement over an ordered commutative
ring. It is used for the stability index in `QOU.Transcendental.Confinement.StabilityIndexAnalytic`.
-/

namespace QOU.Confinement

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **One matrix entry.** `x, x'` and `z, z'` are the eigenvalues of the optimal pair at the two
indices of the entry, and `d, e` are the entries of the primal and dual directions. The linearised
complementarity equation makes `d * e` non-positive. When it is zero, both products that the
kernel computation needs vanish. -/
theorem kkt_entry {x z d e : R} {x' z' : R} (hx : 0 ≤ x) (hz : 0 ≤ z) (hx' : 0 ≤ x') (hz' : 0 ≤ z')
    (h : 0 < x + z) (h' : 0 < x' + z') (he : (x + x') * e + (z + z') * d = 0) :
    d * e ≤ 0 ∧ (d * e = 0 → d * z' = 0 ∧ e * x' = 0) := by
  rcases (add_nonneg hx hx').eq_or_lt with hX | hX
  · have h1 : x = 0 := by linarith
    have h2 : x' = 0 := by linarith
    subst h1 h2
    have hd : d = 0 := by
      have : (z + z') * d = 0 := by linear_combination he
      exact (mul_eq_zero.1 this).resolve_left (by linarith)
    subst hd; simp
  · rcases (add_nonneg hz hz').eq_or_lt with hZ | hZ
    · have h1 : z = 0 := by linarith
      have h2 : z' = 0 := by linarith
      subst h1 h2
      have hd : e = 0 := by
        have : (x + x') * e = 0 := by linear_combination he
        exact (mul_eq_zero.1 this).resolve_left hX.ne'
      subst hd; simp
    · have key : (x + x') * (d * e) = -((z + z') * d ^ 2) := by linear_combination d * he
      refine ⟨?_, fun h0 => ?_⟩
      · by_contra hc
        push_neg at hc
        have h1 := mul_pos hX hc
        have h2 := mul_nonneg hZ.le (sq_nonneg d)
        linarith
      · have hd : d = 0 := by
          have : (z + z') * d ^ 2 = 0 := by linear_combination key - (x + x') * h0
          exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 this).resolve_left hZ.ne')
        have he' : e = 0 := by
          have : (x + x') * e = 0 := by linear_combination he - (z + z') * hd
          exact (mul_eq_zero.1 this).resolve_left hX.ne'
        simp [hd, he']

end QOU.Confinement
