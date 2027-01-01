import CompactQuantumMetrics.OqSLExterior
import MathlibExt.DualQuasiBialgebra.ElementaryLetters

/-!
# The strand of `O_q(SL_k)` is elementary

`k ≥ 2`, over a commutative ring `R` with units `q`, `r` and `r ^ k * q = 1`. If `q² - 1` is no zero divisor and no positive
power of `q` is `1`, every endomorphism of the strand is a scalar, and no number of full turns of the strand around itself
is the identity.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open DualQuasiBialgebra MathlibExt.StrandsSplit

namespace QOU.AlgebraicSubstrate.OqMat

universe u

variable {R : Type u} [CommRing R] {q r : Rˣ} {n : ℕ} (hr : (r : R) ^ n * q = 1)

/-- **The strand of `O_q(SL_k)` is elementary.** -/
theorem strand_elementary (hn : 2 ≤ n) (hq : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0)
    (hq' : ∀ m : ℕ, 0 < m → (q : R) ^ m ≠ 1) : letI := slBraided q r hr
    Elementary R (strand R q n) :=
  letI := slBraided q r hr
  (strand_letters hr).elementary hn hq hq'

end QOU.AlgebraicSubstrate.OqMat
