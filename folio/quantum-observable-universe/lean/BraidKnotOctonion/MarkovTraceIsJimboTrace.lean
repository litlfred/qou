import BraidKnotOctonion.JimboActionKernel

/-!
# Every convention-D Markov trace is the weighted trace of the Jimbo action

Bean `qou-jq13` (issue #7550) asked whether the trace used for masses is the trace of one
operator on a representation, for every number of strands. For the Markov parameter
`z = q³/(q² + 1)` it is: any Markov trace family on the Hecke tower with that parameter is
`x ↦ Tr(K^{⊗(n+1)} ρ(x)) / (1 + q²)^{n+1}`, `ρ` the Jimbo action on the `(n+1)`-fold tensor power of
the rank-two module and `K = diag(1, q²)`, at every `n`. The ring is any commutative ring in which
`q` and `q² + 1` are units.

Ref: [leitner2026] `thm:fibre-categorical-trace-forces-jones`.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.MarkovTraceIsJimboTrace

open QOU.SchurWeyl QOU.SchurWeyl.JimboActionKernel

variable {R : Type*} [CommRing R] {q qi : R}

/-- **One operator for every strand number.** A Markov trace family with parameter
`z = q³/(q² + 1)` is the normalised `K`-weighted trace of the Jimbo action, at every `n`. -/
theorem tr_eq_weighted_jimbo_trace (hqi : q * qi = 1) (hq21 : IsUnit (q ^ 2 + 1))
    (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) (n : ℕ)
    (x : Hecke R q qi n) :
    T.tr n x = Ring.inverse ((1 + q ^ 2) ^ (n + 1)) * qtr q (jimboOf q qi hqi n x) :=
  HeckeCoset.markovTrace_unique T (jimboMarkovOf q qi hqi hq21) n x

/-- Without division: `(1 + q²)^{n+1}` times the Markov trace is the weighted trace. -/
theorem pow_mul_tr_eq_weighted_jimbo_trace (hqi : q * qi = 1) (hq21 : IsUnit (q ^ 2 + 1))
    (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) (n : ℕ)
    (x : Hecke R q qi n) :
    (1 + q ^ 2) ^ (n + 1) * T.tr n x = qtr q (jimboOf q qi hqi n x) := by
  rw [tr_eq_weighted_jimbo_trace hqi hq21 T, ← mul_assoc,
    Ring.mul_inverse_cancel _ ((by rwa [add_comm] : IsUnit (1 + q ^ 2)).pow _), one_mul]

end QOU.BraidKnotOctonion.MarkovTraceIsJimboTrace
