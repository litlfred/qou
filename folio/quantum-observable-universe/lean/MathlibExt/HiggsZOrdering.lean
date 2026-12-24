import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Higgs above `Z` is the quartic inequality `8λ > g² + g′²` (N12)

Tree-level electroweak masses over a commutative ring `R`: the scalar quartic gives
`m_H² = 2λ v²` and the neutral vector gives `4 m_Z² = (g² + g′²) v²`. Then

* `four_mul_sub`: `4 (m_H² − m_Z²) = v² (8λ − (g² + g′²))`, an identity over any `R`;
* `quartic_premise`: under the spin-one Plancherel premise `6 m_H = [3] v`
  (`thm:higgs-plancherel-and-spectral-quartic`), `36 (m_H² − m_Z²) = v² ([3]² − 9 (g² + g′²))`;
* `lt_iff`: over a strictly ordered commutative ring with `v ≠ 0` and nonnegative masses,
  `m_Z < m_H ↔ g² + g′² < 8λ`.

So the ordering of `H` and `Z` on the two remaining slots is not a separate reading: it is the
inequality `8λ > g² + g′²` between the quartic premise and the gauge couplings. No values enter.
-/

namespace HiggsZOrdering

section Ring

variable {R : Type*} [CommRing R]

/-- The mass-square gap of `H` over `Z`, cleared of the factor `4`. -/
theorem four_mul_sub {mH mZ v lam g g' : R}
    (hH : mH ^ 2 = 2 * lam * v ^ 2) (hZ : 4 * mZ ^ 2 = (g ^ 2 + g' ^ 2) * v ^ 2) :
    4 * (mH ^ 2 - mZ ^ 2) = v ^ 2 * (8 * lam - (g ^ 2 + g' ^ 2)) := by
  linear_combination 4 * hH - hZ

/-- With the Plancherel premise `6 m_H = [3] v` the gap reads `[3]² − 9 (g² + g′²)`. -/
theorem quartic_premise {mH mZ v d3 g g' : R}
    (hP : 6 * mH = d3 * v) (hZ : 4 * mZ ^ 2 = (g ^ 2 + g' ^ 2) * v ^ 2) :
    36 * (mH ^ 2 - mZ ^ 2) = v ^ 2 * (d3 ^ 2 - 9 * (g ^ 2 + g' ^ 2)) := by
  linear_combination (6 * mH + d3 * v) * hP - 9 * hZ

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For nonnegative masses and `v ≠ 0`, `H` lies above `Z` exactly when `8λ > g² + g′²`. -/
theorem lt_iff {mH mZ v lam g g' : R} (hmH : 0 ≤ mH) (hmZ : 0 ≤ mZ) (hv : v ≠ 0)
    (hH : mH ^ 2 = 2 * lam * v ^ 2) (hZ : 4 * mZ ^ 2 = (g ^ 2 + g' ^ 2) * v ^ 2) :
    mZ < mH ↔ g ^ 2 + g' ^ 2 < 8 * lam := by
  have hv2 : 0 < v ^ 2 := by positivity
  have key := four_mul_sub hH hZ
  constructor
  · intro h
    have h2 : mZ ^ 2 < mH ^ 2 := pow_lt_pow_left₀ h hmZ (by norm_num)
    have : 0 < v ^ 2 * (8 * lam - (g ^ 2 + g' ^ 2)) := by rw [← key]; linarith
    have := (pos_iff_pos_of_mul_pos this).mp hv2
    linarith
  · intro h
    have h1 : 0 < v ^ 2 * (8 * lam - (g ^ 2 + g' ^ 2)) := mul_pos hv2 (by linarith)
    have h2 : mZ ^ 2 < mH ^ 2 := by rw [← key] at h1; linarith
    exact lt_of_pow_lt_pow_left₀ 2 hmH h2

end Ordered

end HiggsZOrdering
