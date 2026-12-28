import QOU.Transcendental.MathlibExt.BringSchottkyZeros

/-!
# The theta series and complex conjugation: `conj_series`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T2 `conj_series`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The two theta series have real coefficients. -/
theorem conj_series (z : ℂ) : conj (ser3 z) = ser3 (conj z) ∧ conj (serU z) = serU (conj z) := by
  constructor
  · simp only [ser3, serX, map_add, map_mul, map_one, map_ofNat, conj_tsum, map_pow]
  · simp only [serU, conj_tsum, map_pow]

end

end MathlibExt.BringSchottkyZeros
