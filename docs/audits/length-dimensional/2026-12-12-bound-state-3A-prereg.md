# Preregistration: bound-state crossing number from the Hecke trace on 3A strands

Written before the run. Scope (a) if negative.

Setting. n = 3A strands (convention D, proton pin q = 1.1099785827513808). Channel weights are
f^λ y_λ (y_λ from `y_lambda_su_n`, two-row only, normalised sum f^λ y_λ = 1). The full twist
Δ² acts on block λ as q^(2 c(λ)), c = content sum. Twist-power trace
W(m) = Σ_λ f^λ y_λ q^(2 c(λ) m), m = 0,1,2,... (m full twists = m·n(n−1) crossings).

Bound condition (from HeckeGibbsVolumeFactor.lean, discrete): m (W(m+1) − W(m)) + N W(m) = 0, N = 3A.
Prediction P1: because every c(λ) of a two-row block can be negative, a root may exist
only if some channel has c(λ) < 0 with large weight. P2: if a root m* exists it is an integer
within 0.1 for fewer than the null rate of random integer targets. Null: none needed for P1.
Scored: A = 2, 3, 4. Choice of the volume proxy m is NOT derived (the diatomic thread's volume map
was not adopted); this is exploratory and nothing is wired.
Negative result reads: no m in [0,50] solves the condition.

## Result (scope a negative)
A = 2, 3, 4 (n = 6, 9, 12): no sign change of F(m) for m in [0, 50]; F > 0 throughout. Every
two-row channel with y_λ > 0 has content sum c(λ) > 0 (minimum 3, 12, 24), so all channels
grow with m, which is the single-sign case of `single_channel_no_bound_state`. The negative-
content (antisymmetric) channel that `second_channel_needed` requires is absent under convention D,
because y_λ vanishes for shapes with a third row. Conclusion: with the full-twist-power
volume proxy no bound state exists; this does not exclude another crossing-to-volume map.
1/ln q as a crossing length was not scored; dimensionally it is a unit times a pure number.
