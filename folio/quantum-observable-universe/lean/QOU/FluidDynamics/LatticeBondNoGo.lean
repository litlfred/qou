import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# A non-negative pair weight cannot bind at zero pressure (bean qou-m6pc)

Scope (a). No measured value enters. The Lean form of the lattice-bond no-go
(`docs/audits/diatomic/2026-12-13-lattice-bond-no-go-findings.md`), which was only checked by exact
enumeration there.

Setting: `N` knots on `V` sites with `z` neighbours per site, hard core, and Gibbs weight `μ` on a bonded
pair. The Gibbs volume factor is `W(V) = 1 + (μ - 1) z / V`, and the zero-pressure (bound-state)
condition `V W' = - N W` of `BoundKnotGasLaw`, cleared of denominators, reads
`(1 - μ) (N - 1) z = N V`.

* `bound_condition_iff`: over any commutative ring with `V` a unit, `V W' = -N W` for
  `W = 1 + (μ - 1) z V⁻¹`, `W' = -(μ - 1) z V⁻²` is the polynomial condition above.
* `no_bound_state_of_nonneg`: over an ordered ring, if `μ ≥ 0`, `0 ≤ z ≤ V - 1` and `N ≥ 1`,
  the condition fails. So a non-negative pair weight, attractive or repulsive, never binds.
* `bound_weight_negative`: if the condition holds with `z` and `N` bounded as above,
  then `μ < 0`. A bound state needs a negative weight on the bonded pair.
-/

namespace QOU.FluidDynamics.LatticeBondNoGo

/-- The zero-pressure condition for the lattice Gibbs factor, cleared of denominators. -/
theorem bound_condition_iff {R : Type*} [CommRing R] (μ z N V Vi : R) (hV : V * Vi = 1) :
    V * (-(μ - 1) * z * Vi ^ 2) = -N * (1 + (μ - 1) * z * Vi) ↔
      (1 - μ) * (N - 1) * z = N * V := by
  constructor
  · intro h
    linear_combination (-V) * h + (N * μ * z - N * z - V * Vi * μ * z + V * Vi * z - μ * z + z) * hV
  · intro h
    linear_combination (-Vi) * h + (-N - Vi * μ * z + Vi * z) * hV

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **No-go.** A non-negative pair weight never satisfies the zero-pressure condition. -/
theorem no_bound_state_of_nonneg (μ z N V : R) (hμ : 0 ≤ μ) (hz : 0 ≤ z) (hzV : z ≤ V - 1)
    (hN : 1 ≤ N) : (1 - μ) * (N - 1) * z < N * V := by
  have h1 : (1 - μ) * (N - 1) * z ≤ (N - 1) * z := by nlinarith [mul_nonneg (sub_nonneg.mpr hN) hz]
  have h2 : (N - 1) * z ≤ (N - 1) * (V - 1) := mul_le_mul_of_nonneg_left hzV (by linarith)
  nlinarith

/-- **A bound state forces a negative bonded weight.** -/
theorem bound_weight_negative (μ z N V : R) (hz : 0 ≤ z) (hzV : z ≤ V - 1) (hN : 1 ≤ N)
    (h : (1 - μ) * (N - 1) * z = N * V) : μ < 0 := by
  by_contra hμ
  exact absurd h (ne_of_lt (no_bound_state_of_nonneg μ z N V (not_lt.mp hμ) hz hzV hN))

end QOU.FluidDynamics.LatticeBondNoGo
