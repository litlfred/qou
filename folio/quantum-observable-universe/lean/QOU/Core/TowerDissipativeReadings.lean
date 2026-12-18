import Mathlib.Tactic
import QOU.Core.RingInverse
/-
# The E₀ tower factor under the dissipative sign: two readings

`QOU.QBeta.towerSum_of_const` (`TowerGeometricSum.lean`) gives the ruled E₀ tower factor
`1/(1 - x)`, `x = ℏ_q²`, as the series `Σ_{k≥0} xᵏ` with every level added with a plus sign.
PR #11039 (`QOU.Observations.BraneTowerResolvent`) shows the corpus q-heat equation
`∂ₜu = −Δ_q u` is dissipative, so on a mode the tower is the resolvent form `x/(1+x)`, whose
expansion alternates in sign.

Two readings of the E₀ factor are compatible with that sign, and nothing in the corpus picks
one (bean `qou-y3bm`, issue #11048):

* **A** keeps the order-zero term and adds the resolvent tower: `1 + x/(1+x) = (1+2x)/(1+x)`.
* **B** alternates from the first level: `Σ_{k≥0} (−x)ᵏ = 1/(1+x)`.

This file proves the facts that separate them. Nothing here selects a reading.

**Status (owner ruling 2026-12-03).** The ruled factor `1/(1 − x)` stays canonical. Readings A
and B are kept as labelled backup alternatives ("Keep the other Tower as back up").

* `readingA_eq`: `A = (1+2x)/(1+x)`.
* `ruled_sub_readingA`: `1/(1−x) − A = 2x²/(1−x²)`, so A agrees with the ruled factor to
  second order in `x`.
* `readingA_add_readingB`: `(A − 1) + (B − 1) = 0`. The two readings are mirror images about
  the order-zero value.
* `one_lt_readingA`, `readingB_lt_one`: A raises E₀ and B lowers it, for every `x > 0`.
* `readingB_hasSum`: for `0 ≤ x < 1` the alternating series sums to B.

At the proton pin `x = ℏ_q² = 0.0098171865…`: ruled `+0.99145 %`, A `+0.97217 %`,
B `−0.97217 %` (`computations/probes/heat_gap_sweep/probe.py`; not used in any proof).
-/

/-!
# TowerDissipativeReadings

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.TowerDissipativeReadings`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
noncomputable section

namespace QOU.Nuclear.TowerDissipativeReadings

open QOU.Core.RingInverse

section Ring

variable {R : Type*} [CommRing R]

/-- The ruled E₀ tower factor, all levels with a plus sign: `1/(1 − x)`. -/
def ruled (x : R) : R := Ring.inverse (1 - x)

/-- Reading A: order-zero term plus the resolvent tower `x/(1+x)`. -/
def readingA (x : R) : R := 1 + x * Ring.inverse (1 + x)

/-- Reading B: the tower alternates from the first level: `1/(1 + x)`. -/
def readingB (x : R) : R := Ring.inverse (1 + x)

/-- `A = (1+2x)/(1+x)`. -/
theorem readingA_eq (x : R) (hu : IsUnit (1 + x)) :
    readingA x = (1 + 2 * x) * Ring.inverse (1 + x) := by
  unfold readingA
  have e := Ring.mul_inverse_cancel _ hu
  · linear_combination (-1) * e

/-- `1/(1−x) − A = 2x²/(1−x²)`: reading A agrees with the ruled factor to first order. -/
theorem ruled_sub_readingA (x : R) (h1 : IsUnit (1 - x)) (h2 : IsUnit (1 + x))
    (h3 : IsUnit (1 - x ^ 2)) :
    ruled x - readingA x = 2 * x ^ 2 * Ring.inverse (1 - x ^ 2) := by
  unfold ruled readingA
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  · linear_combination (-x^3*Ring.inverse (1 - x)*Ring.inverse (1
      + x)*Ring.inverse (1 - x ^ 2) - x^2*Ring.inverse (1 - x)*Ring.inverse (1
      + x)*Ring.inverse (1 - x ^ 2) + 2*x^2*Ring.inverse (1 - x ^ 2)
      + x*Ring.inverse (1 - x)*Ring.inverse (1 + x)*Ring.inverse (1 - x ^ 2) + x*Ring.inverse (1
      + x) + Ring.inverse (1 - x)*Ring.inverse (1
      + x)*Ring.inverse (1 - x ^ 2) - Ring.inverse (1 - x) + 1) * e1
      + (-Ring.inverse (1 - x)*(x - 1)*(x^3*Ring.inverse (1 + x)*Ring.inverse (1 - x ^ 2)
      + 2*x^2*Ring.inverse (1 - x ^ 2) - x*Ring.inverse (1 + x)*Ring.inverse (1 - x ^ 2)
      + x*Ring.inverse (1 + x) - Ring.inverse (1 - x) + 1)) * e2
      + (-Ring.inverse (1 - x)*Ring.inverse (1 + x)*(x - 1)*(x + 1)*(x*Ring.inverse (1
      + x) - Ring.inverse (1 - x) + 1)) * e3

/-- `(A − 1) + (B − 1) = 0`: the two readings are mirror images about `1`. -/
theorem readingA_add_readingB (x : R) (hu : IsUnit (1 + x)) :
    (readingA x - 1) + (readingB x - 1) = 0 := by
  unfold readingA readingB
  have e := Ring.mul_inverse_cancel _ hu
  · linear_combination (1) * e

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem one_lt_readingA (x : K) (hx : 0 < x) (hu : IsUnit (1 + x)) : 1 < readingA x := by
  unfold readingA
  have : 0 < x * Ring.inverse (1 + x) := mul_pos hx (inverse_pos_of_pos (by linarith) hu)
  linarith

theorem readingB_lt_one (x : K) (hx : 0 < x) (hu : IsUnit (1 + x)) : readingB x < 1 := by
  unfold readingB
  have e := Ring.mul_inverse_cancel _ hu
  have hi := inverse_pos_of_pos (show (0 : K) < 1 + x by linarith) hu
  nlinarith

end Ordered

end QOU.Nuclear.TowerDissipativeReadings

end
