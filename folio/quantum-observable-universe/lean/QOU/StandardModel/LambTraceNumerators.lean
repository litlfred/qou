import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The Dirac traces of the Lamb electron factor as polynomials

`vertexNum`, `spanNum`, `selfNum` are the values of the Dirac traces of the three diagrams of the
electron factor. They are computed outside Lean, by exact computer algebra
(`computations/probes/lamb_selfenergy_a50_realstate/`); here they are definitions over a commutative
ring `R`.

On the cut of an electron–positron pair the exchanged momentum is `i w` and the third component of the
photon momentum is `-i k`, where `i² = -1` and `2 w k = 1 - M - w²`. Then `i` drops out of the two
traces that enter (`vertexNum_pair`, `spanNum_pair`).

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

namespace QOU.StandardModel.LambRealStateCut

variable {R : Type*} [CommRing R]

/-- Trace of the electron line with a vertex correction; `a = p_z`, photon momentum `(l₀, ·, ·, l₃)`,
`P = l₁² + l₂²`. -/
def vertexNum (a l0 l3 P : R) : R :=
  -4 * (a ^ 2 * l0 - a ^ 2 - 2 * a * l0 * l3 + 2 * l0 ^ 2 + 4 * l0 + 2 * P + 2 * l3 ^ 2 - 4)

/-- Trace of the electron line with a photon across both Coulomb vertices. -/
def spanNum (a l0 l3 P : R) : R :=
  4 * (-2 * a * l0 * l3 - 2 * a * l3 + l0 ^ 3 + 3 * l0 ^ 2 + 3 * l0 * P + 3 * l0 * l3 ^ 2
    - 6 * l0 - P - l3 ^ 2 + 4)

/-- Trace of the electron line with a self-energy `A p̸ + B` on the inner line. -/
def selfNum (a A B : R) : R := -2 * (3 * a ^ 2 * A + a ^ 2 * B - 4 * A - 4 * B)

variable {i w k M r : R}

theorem vertexNum_pair (hi : i * i = -1) (hk : 2 * (w * k) = 1 - M - w ^ 2)
    (hr : r ^ 2 = k ^ 2 - M) (l0 P : R) :
    vertexNum (i * w) l0 (-i * k) P
      = -4 * (-w ^ 2 * l0 + w ^ 2 - (1 - M - w ^ 2) * l0 + 2 * l0 ^ 2 + 4 * l0 + 2 * P
          - 2 * (r ^ 2 + M) - 4) := by
  rw [hr, vertexNum]
  linear_combination (-4 * w ^ 2 * l0 + 4 * w ^ 2 - 8 * (w * k) * l0 - 8 * k ^ 2) * hi
    + 4 * l0 * hk

theorem spanNum_pair (hi : i * i = -1) (hk : 2 * (w * k) = 1 - M - w ^ 2)
    (hr : r ^ 2 = k ^ 2 - M) (l0 P : R) :
    spanNum (i * w) l0 (-i * k) P
      = 4 * (-(1 - M - w ^ 2) * (l0 + 1) + l0 ^ 3 + 3 * l0 ^ 2 + 3 * l0 * P
          - 3 * l0 * (r ^ 2 + M) - 6 * l0 - P + r ^ 2 + M + 4) := by
  rw [hr, spanNum]
  linear_combination (8 * (w * k) * (l0 + 1) + (12 * l0 - 4) * k ^ 2) * hi - 4 * (l0 + 1) * hk

end QOU.StandardModel.LambRealStateCut
