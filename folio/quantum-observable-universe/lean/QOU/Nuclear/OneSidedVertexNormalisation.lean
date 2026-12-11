import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.GroupWithZero.Basic

/-!
# One-sided weak-vertex normalisation of `Q_β` (conjecture, generic ring)

Scope (a): a labelled comparison, never a derived row. Over any commutative ring, with `qi` the
inverse of `q` (`q * qi = 1`), the left and right vertex weights are `qi` and `q` and their symmetric
average is `(q + qi)/2`. Division is avoided: the average over the right weight is `(q+qi)/(2q)`.

The class states the single open hypothesis: the scored `Q` carries the symmetric average at each of
`k` weak vertices, the one-sided right-handed vertex carries `q`, so `Q_total·(2q)^k = Q_scored·(q+qi)^k`.
`k = 2` is the comparison column of the m_n row. No instance is given. The theorems derive the closed
forms with `o` the odd part, `o·(q+qi) = q − qi`.

-- Ref: [leitner2026] docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md
-/

namespace QOU.Nuclear.OneSidedVertexNormalisation

variable {R : Type*} [CommRing R]

/-- **Conjecture (`k` one-sided vertices replace the symmetric average).** -/
class OneSidedVertexNormalised (k : ℕ) (q qi qTotal qScored : R) : Prop where
  scale : qTotal * (2 * q) ^ k = qScored * (q + qi) ^ k

/-- The two-vertex case used by the comparison column. -/
abbrev TwoVertexOneSided (q qi qTotal qScored : R) : Prop :=
  OneSidedVertexNormalised 2 q qi qTotal qScored

/-- `(1+o)(q+qi) = 2q`. -/
theorem one_add_oddPart_mul (q qi o : R) (ho : o * (q + qi) = q - qi) :
    (1 + o) * (q + qi) = 2 * q := by
  linear_combination ho

/-- `1+o = (1−o)·q²` given `q·qi = 1`, cancelling `q+qi`. -/
theorem one_add_eq_sq_mul [NoZeroDivisors R] (q qi o : R) (hqi : q * qi = 1)
    (ho : o * (q + qi) = q - qi) (hs : q + qi ≠ 0) :
    1 + o = (1 - o) * q ^ 2 := by
  have h : ((1 + o) - (1 - o) * q ^ 2) * (q + qi) = 0 := by
    linear_combination (1 + q ^ 2) * ho - 2 * q * hqi
  rcases mul_eq_zero.mp h with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hs

/-- The class at `k` is `Q_total·(1+o)^k = Q_scored` once `q+qi` is cancelled. -/
theorem total_mul_one_add_pow [NoZeroDivisors R] (k : ℕ) (q qi o qTotal qScored : R)
    (ho : o * (q + qi) = q - qi) (hs : q + qi ≠ 0)
    [OneSidedVertexNormalised k q qi qTotal qScored] :
    qTotal * (1 + o) ^ k = qScored := by
  have h1 := OneSidedVertexNormalised.scale (k := k) (q := q) (qi := qi) (qTotal := qTotal) (qScored := qScored)
  have h2 : (1 + o) * (q + qi) = 2 * q := one_add_oddPart_mul q qi o ho
  rw [← h2, mul_pow] at h1
  have hk : (q + qi) ^ k ≠ 0 := pow_ne_zero k hs
  apply mul_right_cancel₀ hk
  linear_combination h1

/-- The Markov parameter `z_D = q³/(q²+1)` already carries the right-handed weight:
`2·z_D = q·(1+o)`. So the Markov vertex is handed, not symmetric. -/
theorem markov_param_handed [NoZeroDivisors R] (q qi o z : R) (hq : q ≠ 0) (hqi : q * qi = 1)
    (ho : o * (q + qi) = q - qi) (hz : z * (q ^ 2 + 1) = q ^ 3) (hs : q + qi ≠ 0) :
    2 * z = q * (1 + o) := by
  have h1 : z * (q + qi) = q ^ 2 := by
    have : q * (z * (q + qi)) = q * q ^ 2 := by
      linear_combination hz + z * hqi
    exact mul_left_cancel₀ hq this
  have h2 : (1 + o) * (q + qi) = 2 * q := one_add_oddPart_mul q qi o ho
  have h3 : (2 * z) * (q + qi) = (q * (1 + o)) * (q + qi) := by
    linear_combination 2 * h1 - q * h2
  exact mul_right_cancel₀ hs h3


/-- Gibbs reading: the quantum-trace probability `p` of the up state (`p·(q+qi) = q`)
satisfies `2p = 1+o`. -/
theorem gibbs_up_prob [NoZeroDivisors R] (q qi o p : R)
    (ho : o * (q + qi) = q - qi) (hp : p * (q + qi) = q) (hs : q + qi ≠ 0) :
    2 * p = 1 + o := by
  have h2 : (1 + o) * (q + qi) = 2 * q := one_add_oddPart_mul q qi o ho
  apply mul_right_cancel₀ hs
  linear_combination 2 * hp - h2

/-- The per-vertex factor "symmetric average over right weight", `f·(2q) = q+qi`,
is the inverse of `1+o`, i.e. uniform weight over Gibbs weight of the up state. -/
theorem avg_over_right_mul [NoZeroDivisors R] (q qi o f : R)
    (ho : o * (q + qi) = q - qi) (hf : f * (2 * q) = q + qi) (hs : q + qi ≠ 0) :
    f * (1 + o) = 1 := by
  have h2 : (1 + o) * (q + qi) = 2 * q := one_add_oddPart_mul q qi o ho
  apply mul_right_cancel₀ hs
  linear_combination (f) * h2 + hf

/-- Two independent vertices: the product factor is `(f·(1+o))²`-trivial, i.e. `f²(1+o)² = 1`. -/
theorem avg_over_right_sq [NoZeroDivisors R] (q qi o f : R)
    (ho : o * (q + qi) = q - qi) (hf : f * (2 * q) = q + qi) (hs : q + qi ≠ 0) :
    f ^ 2 * (1 + o) ^ 2 = 1 := by
  have h := avg_over_right_mul q qi o f ho hf hs
  calc f ^ 2 * (1 + o) ^ 2 = (f * (1 + o)) ^ 2 := by ring
    _ = 1 := by rw [h]; ring


/-- Composed-rapidity reading of two vertices: with `d·(1+o²) = 2o` (the formal-group sum
`o ⊕ o`), `(1+o)² = (1+d)·(1+o²)`. So the product reading differs from the composed reading
by exactly the factor `1+o²`. -/
theorem sq_one_add_eq_compose (o d : R) (hd : d * (1 + o ^ 2) = 2 * o) :
    (1 + o) ^ 2 = (1 + d) * (1 + o ^ 2) := by
  linear_combination -hd


/-- **Doppler identity** (classical Doppler factor `(1+v)/(1−v) = e^{2θ}` with `v = tanh θ`,
`q = e^θ`): `1 + o = (1 − o)·q²`. Alias of `one_add_eq_sq_mul`. -/
theorem doppler [NoZeroDivisors R] (q qi o : R) (hqi : q * qi = 1)
    (ho : o * (q + qi) = q - qi) (hs : q + qi ≠ 0) :
    1 + o = (1 - o) * q ^ 2 :=
  one_add_eq_sq_mul q qi o hqi ho hs

/-- **Velocity (rapidity) addition**: for `o_i = (q_i − q_i⁻¹)/(q_i + q_i⁻¹)` the odd part of the
product `q₁q₂` satisfies `o₁₂·(1 + o₁o₂) = o₁ + o₂`, i.e. `o₁₂ = (o₁+o₂)/(1+o₁o₂)`. -/
theorem velocity_addition [NoZeroDivisors R] (q1 qi1 q2 qi2 o1 o2 o12 : R)
    (h1 : o1 * (q1 + qi1) = q1 - qi1) (h2 : o2 * (q2 + qi2) = q2 - qi2)
    (h12 : o12 * (q1 * q2 + qi1 * qi2) = q1 * q2 - qi1 * qi2)
    (hs : (q1 + qi1) * (q2 + qi2) ≠ 0) :
    o12 * (1 + o1 * o2) = o1 + o2 := by
  apply mul_right_cancel₀ hs
  have hA : (1 + o1 * o2) * ((q1 + qi1) * (q2 + qi2)) = 2 * (q1 * q2 + qi1 * qi2) := by
    linear_combination (o2 * (q2 + qi2)) * h1 + (q1 - qi1) * h2 
  linear_combination o12 * hA + 2 * h12 - (q2 + qi2) * h1 - (q1 + qi1) * h2


/-- **Conjecture (composed-rapidity reading of two vertices).** The two right weights compose as
a rapidity sum, `d = o ⊕ o` (`d·(1+o²) = 2o`), and the total `Q` times `1+d` is the scored `Q`.
The alternative to `OneSidedVertexNormalised 2`; the two differ by exactly `1+o²`. -/
class ComposedRapidityVertex (o d qTotal qScored : R) : Prop where
  compose : d * (1 + o ^ 2) = 2 * o
  scale : qTotal * (1 + d) = qScored

/-- Under the composed reading, `qTotal·(1+o)² = qScored·(1+o²)`. -/
theorem composed_scale (o d qTotal qScored : R) [ComposedRapidityVertex o d qTotal qScored] :
    qTotal * (1 + o) ^ 2 = qScored * (1 + o ^ 2) := by
  have hc := ComposedRapidityVertex.compose (o := o) (d := d) (qTotal := qTotal) (qScored := qScored)
  have hs := ComposedRapidityVertex.scale (o := o) (d := d) (qTotal := qTotal) (qScored := qScored)
  rw [sq_one_add_eq_compose o d hc]
  linear_combination (1 + o ^ 2) * hs


/-- **Conjecture (quantum Hilbert-series reading).** The `U_q(su₂)` Hilbert series
`Σ [n+1]_q tⁿ = 1/((1−qt)(1−t/q))` at `t = −o` replaces `(1+o)⁻²` by `1/((1+q·o)(1+qi·o))`:
the total `Q` times `(1+q·o)(1+qi·o)` is the scored `Q`. -/
class QuantumHilbertVertex (q qi o qTotal qScored : R) : Prop where
  scale : qTotal * ((1 + q * o) * (1 + qi * o)) = qScored

/-- `(1+q·o)(1+qi·o) = 1 + (q+qi)·o + o²` when `q·qi = 1`: the `2` of `(1+o)²` becomes `[2]_q`. -/
theorem hilbert_factor (q qi o : R) (hqi : q * qi = 1) :
    (1 + q * o) * (1 + qi * o) = 1 + (q + qi) * o + o ^ 2 := by
  linear_combination o ^ 2 * hqi

end QOU.Nuclear.OneSidedVertexNormalisation
