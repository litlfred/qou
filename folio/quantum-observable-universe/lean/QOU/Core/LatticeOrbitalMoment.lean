/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.Tactic

/-!
# Lattice orbital moments: the ring half

The algebraic half of `QOU.Transcendental.Nuclear.LatticeOrbitalMoment` (same namespace, same
declaration name). With the q-Bessel diagonal coefficient `a = 1 + p^m` (`m = 2ν`), a larger
`ν` gives a strictly smaller mean square radius whenever `0 < p < 1`. This is a statement
about powers in an ordered commutative ring; no sum, square root or real number enters.
-/

namespace QOU.Nuclear.LatticeOrbitalMoment

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- With the q-Bessel coefficients `a = 1 + p^m` (`m = 2ν`), a larger `ν` gives a strictly
smaller mean square radius when `0 < p < 1`. -/
theorem msr_strictAnti {p : K} (hp0 : 0 < p) (hp1 : p < 1) {m m' : ℕ} (hm : m < m') :
    1 + p ^ m' < 1 + p ^ m := by
  have := pow_lt_pow_right_of_lt_one₀ hp0 hp1 hm
  linarith

end QOU.Nuclear.LatticeOrbitalMoment
