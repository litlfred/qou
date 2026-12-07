import QOU.Core.CoordinationSurfaceDeficit
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The production chain's bond count and per-nucleon law: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.SurfaceExponentIsDimension`**
(per-theorem strangler, issue #12311). Both statements keep their old name and namespace; they
are pure ring identities over `ℝ` and use no real powers. The `A^(-p)` statements stay in the
Transcendental module.
-/

namespace QOU.Mass.SurfaceExponentIsDimension

open QOU.Mass.CoordinationSurfaceDeficit

/-- **The path graph's bond count is `A − 1`.** With interior degree `k = 2`, endpoint degree
`k' = 1` and exactly two endpoints, the handshake count of `CoordinationSurfaceDeficit` gives
`A − 1` — which is the production word's one inter-nucleon letter per adjacent pair. -/
theorem chain_bondCount (A : ℝ) : bondCount 2 1 (A - 2) 2 = A - 1 := by
  unfold bondCount; ring

/-- **The chain's per-nucleon binding is `ε − ε/A`:** exponent `p = 1`. -/
theorem chain_perNucleon (ε A : ℝ) (hA : A ≠ 0) :
    ε * bondCount 2 1 (A - 2) 2 / A = ε - ε / A := by
  rw [chain_bondCount, mul_sub, mul_one, sub_div, mul_div_assoc, div_self hA, mul_one]

end QOU.Mass.SurfaceExponentIsDimension
