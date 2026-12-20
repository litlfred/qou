import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The Gibbs volume factor of a bound strand system from the Hecke trace (issue #13878)

Scope (a). No measured value enters. Context: `BoundKnotGasLaw` writes `Z(V) = V^N W(V)` and
shows the bound-state pressure condition is `V W' = - N W`, but does not construct `W`.

Construction (a reading, class below): take the volume proxy to be a crossing number `k`, and
`W k` the Markov trace of `sigma^k` in the two-row Hecke algebra. `sigma` has eigenvalues `q`
(symmetric channel) and `r = -qi` (antisymmetric channel, `r q = -1`), so
`W k = a q^k + b r^k` with channel weights `a`, `b` (the Frobenius-pairing weights, `a + b = 1`).
The discrete bound-state condition is `k (W (k+1) - W k) + N W k = 0`.

* **Proved (`bound_condition_channels`).** The condition equals
  `a q^k (k (q - 1) + N) + b r^k (k (r - 1) + N) = 0`.
* **Proved negative (`single_channel_no_bound_state`).** With one channel (`b = 0`, `a > 0`),
  `q > 1` and `N > 0`, there is no bound state: the Gibbs factor of a single positive channel
  is increasing, so it cannot cancel the ideal-gas term. A bound state needs the second
  (antisymmetric) channel.
* **Conditional class (`TwoChannelGibbsFactor`, no instance).** That `W` is the Hecke trace of
  `sigma^k` with weights `a, b >= 0`, `a + b = 1` fixed by the Frobenius pairing, and that the
  crossing number is the volume proxy. The class holds the hypotheses; the two theorems above
  are derived from the algebra, not from the class.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.HeckeGibbsVolumeFactor

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Hecke trace of `sigma^k` in two channels with eigenvalues `q` and `r`. -/
def W (a b q r : R) (k : ℕ) : R := a * q ^ k + b * r ^ k

/-- The discrete bound-state condition `k (W(k+1) - W k) + N W k = 0`. -/
def BoundCondition (a b q r N : R) (k : ℕ) : Prop :=
  (k : R) * (W a b q r (k + 1) - W a b q r k) + N * W a b q r k = 0

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem bound_condition_channels (a b q r N : R) (k : ℕ) :
    BoundCondition a b q r N k ↔
      a * q ^ k * ((k : R) * (q - 1) + N) + b * r ^ k * ((k : R) * (r - 1) + N) = 0 := by
  unfold BoundCondition W
  constructor
  · intro h
    linear_combination h
  · intro h
    linear_combination h

/-- One positive channel with `q > 1` has no zero-pressure bound state. -/
theorem single_channel_no_bound_state (a q r N : R) (ha : 0 < a) (hq : 1 < q) (hN : 0 < N)
    (k : ℕ) : ¬ BoundCondition a 0 q r N k := by
  intro h
  rw [bound_condition_channels] at h
  have hq0 : 0 < q := by linarith
  have hk : 0 ≤ (k : R) * (q - 1) := mul_nonneg (Nat.cast_nonneg k) (by linarith)
  have hp : 0 < a * q ^ k := by positivity
  have h1 : 0 < a * q ^ k * ((k : R) * (q - 1) + N) := mul_pos hp (by linarith)
  have h' : a * q ^ k * ((k : R) * (q - 1) + N) = 0 := by linear_combination h
  linarith


/-- Conjecture class (no instance): the Gibbs volume factor of a bound strand system is the
two-channel Hecke trace of `sigma^k`, with Frobenius-pairing weights `a, b >= 0`, `a + b = 1`,
channel eigenvalues `q > 1` and `r` with `r q = -1`, and the system has a zero-pressure bound
state at some crossing number `k` and strand count `N > 0`. -/
class TwoChannelGibbsFactor (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  a : R
  b : R
  q : R
  r : R
  wa : 0 ≤ a
  wb : 0 ≤ b
  norm : a + b = 1
  rq : r * q = -1
  q_gt : 1 < q
  bound : ∃ (k : ℕ) (N : R), 0 < N ∧ BoundCondition a b q r N k

/-- Derived, not assumed: a bound state forces a nonzero antisymmetric channel weight. -/
theorem second_channel_needed [inst : TwoChannelGibbsFactor R] : 0 < inst.b := by
  by_contra hb
  have hb0 : inst.b = 0 := le_antisymm (not_lt.mp hb) inst.wb
  have ha : 0 < inst.a := by have := inst.norm; rw [hb0] at this; linarith
  obtain ⟨k, N, hN, h⟩ := inst.bound
  rw [hb0] at h
  exact single_channel_no_bound_state inst.a inst.q inst.r N ha inst.q_gt hN k h

end QOU.FluidDynamics.HeckeGibbsVolumeFactor
