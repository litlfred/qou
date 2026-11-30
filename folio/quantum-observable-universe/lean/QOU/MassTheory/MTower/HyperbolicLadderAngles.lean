import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

/-!
# M_tower front F3c — the q-6j ladder angles are hyperbolic right-triangle angles

Probe-side Lean for `computations/probes/mtower/f3c_hyperbolic_angles_probe.py` (H2; epic `qou-mfx2`).

With `Q = q²`, `λ = ln q`, the q-6j angle of the Jones–Wenzl step satisfies
`cos²α_k = [k]/([2][k+1]) = Q(Qᵏ − 1)/((Q + 1)(Q^{k+1} − 1))`, and `β_k := π − 2α_k` has
`cos β_k = 1 − 2 cos²α_k = (Q − 1)(Q^{k+1} + 1)/((Q + 1)(Q^{k+1} − 1)) = tanh λ / tanh((k+1)λ)`:
the hyperbolic right-triangle law `cos A = tanh(adjacent)/tanh(hypotenuse)` with leg `ln q` and
hypotenuse `(k+1) ln q`. The content is one polynomial identity, which holds over ANY commutative
ring `R` (the categorical ground ring; no division, no ℝ):

* `cosBeta_numerator`: `(Q + 1)(Q^{k+1} − 1) − 2Q(Qᵏ − 1) = (Q − 1)(Q^{k+1} + 1)`.

Dividing by `(Q + 1)(Q^{k+1} − 1)` (evaluation layer; it can vanish in some `R`, e.g. at roots of
unity) gives the cosine law. No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

theorem cosBeta_numerator {R : Type*} [CommRing R] (Q : R) (k : ℕ) :
    (Q + 1) * (Q ^ (k + 1) - 1) - 2 * Q * (Q ^ k - 1) = (Q - 1) * (Q ^ (k + 1) + 1) := by
  ring

end QOU.MTowerF3c
