import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.LinearCombination

/-!
# The honeycomb lattice has a Dirac point: an algebraic statement over a commutative ring

The nearest-neighbour Bloch Hamiltonian of the honeycomb lattice is the 2 x 2 block with off-diagonal
entry `f(a, b) = 1 + a + b`, where `a`, `b` are the two Bloch phases of the lattice translations; its
spectrum is `± |f|`. The band gap closes exactly where `f` vanishes with `a` and `b` a pair of mutually
inverse phases. This module proves the division-free statement: if `w` is a primitive cube root of
unity in a domain (the phases at the corner K of the Brillouin zone), then `f(w, w^2) = 0`,
`f(w^2, w) = 0` and `w * w^2 = 1`. Nothing archimedean is used and no measured value enters.
Scope (a), bean qou-zf1g, observable G1.
-/

namespace QOU.Core.HoneycombGaplessAlgebra

variable {R : Type*} [CommRing R]

/-- The off-diagonal Bloch entry of the honeycomb nearest-neighbour Hamiltonian. -/
def bloch (a b : R) : R := 1 + a + b

/-- A cube root of unity `w` with `1 + w + w^2 = 0` closes the gap at the K point. -/
theorem bloch_K_eq_zero {w : R} (h : 1 + w + w ^ 2 = 0) : bloch w (w ^ 2) = 0 := h

/-- The conjugate corner K' also closes the gap. -/
theorem bloch_K'_eq_zero {w : R} (h : 1 + w + w ^ 2 = 0) : bloch (w ^ 2) w = 0 := by
  unfold bloch; linear_combination h

/-- The phases at the Dirac point are mutually inverse: `w * w^2 = 1`. -/
theorem phases_inverse {w : R} (h : 1 + w + w ^ 2 = 0) : w * w ^ 2 = 1 := by
  linear_combination (w - 1) * h

/-- Over a domain, a primitive cube root of unity satisfies the relation above. -/
theorem primitive_cube_root_closes_gap [IsDomain R] {w : R} (hw : IsPrimitiveRoot w 3) :
    bloch w (w ^ 2) = 0 := by
  have := hw.geom_sum_eq_zero (by norm_num)
  simp [Finset.sum_range_succ] at this
  unfold bloch; linear_combination this

end QOU.Core.HoneycombGaplessAlgebra
