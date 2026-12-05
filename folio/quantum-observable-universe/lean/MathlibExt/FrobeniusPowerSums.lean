import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

/-!
# Frobenius power sums: the algebraic trace formula in characteristic `p`

For a curve of genus one over `𝔽_q` the zeta function is
`Z(T) = (1 - αT)(1 - βT) / ((1 - T)(1 - qT))`, with `α + β = a` (the trace of Frobenius) and
`αβ = q`. The point counts are `#E(𝔽_{q^n}) = q^n + 1 - (α^n + β^n)` (Weil; Lefschetz trace
formula). That is the characteristic-`p` explicit formula: the geometric side (point counts)
is a finite sum over the spectral side (Frobenius eigenvalues).

This file proves the algebra that the trace formula rests on, over any commutative ring:
the power sums `s_n = α^n + β^n` satisfy `s_{n+2} = a s_{n+1} - q s_n`, so all point counts
are integer polynomials in `a` and `q`. The relation `αβ = q` is the forced relation on the
spectral side (it is the functional equation `T ↦ 1/(qT)`); `FrobeniusAngles` in
`QOU.Transcendental.Zeta.SpectralLinearIndependence` asks whether the angles satisfy any other.

The cited curve facts (Weil's theorem, the point-count formula) are not used: this file is
pure ring algebra. Sorry-free, axiom-free.
-/

namespace MathlibExt.FrobeniusPowerSums

variable {R : Type*} [CommRing R]

/-- The power sum `s_n = α^n + β^n`. -/
def powerSum (α β : R) (n : ℕ) : R := α ^ n + β ^ n

/-- **Newton recurrence.** If `α + β = a` and `αβ = q`, then `s_{n+2} = a s_{n+1} - q s_n`. -/
theorem powerSum_succ_succ (α β a q : R) (ha : α + β = a) (hq : α * β = q) (n : ℕ) :
    powerSum α β (n + 2) = a * powerSum α β (n + 1) - q * powerSum α β n := by
  subst ha hq; unfold powerSum; ring

/-- The first two power sums: `s_0 = 2`, `s_1 = a`. -/
theorem powerSum_zero (α β : R) : powerSum α β 0 = 2 := by unfold powerSum; norm_num

theorem powerSum_one (α β a : R) (ha : α + β = a) : powerSum α β 1 = a := by
  unfold powerSum; simpa using ha

/-- **Supersingular forced relation.** If `a = 0` then `s_{n+2} = -q s_n`: the spectral data
satisfy `α² = -q`, a relation beyond `αβ = q`. -/
theorem powerSum_supersingular (α β q : R) (ha : α + β = 0) (hq : α * β = q) (n : ℕ) :
    powerSum α β (n + 2) = -q * powerSum α β n := by
  rw [powerSum_succ_succ α β 0 q ha hq]; ring

end MathlibExt.FrobeniusPowerSums
