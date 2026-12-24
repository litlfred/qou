# Why k = 2 for the one-sided vertex factor (preregistered, scope a)

Written before running probe.py. Nothing here is Derived.

Readings of "two weak vertices", each carrying a right weight with o = tanh(ln q):
- P (product of per-vertex factors): F = (1+o)^-2.
- C (composed rapidity): the two vertices compose as a formal-group sum o (+) o = 2o/(1+o^2), F = 1/(1+(o (+) o)).
- S (single shared vertex, k = 1): F = 1/(1+o).
- D (rapidity doubled): F = 1/(1+tanh(2 ln q)) = 1/(1+o(+)o) -- same as C (checked exact).
Exact identities to verify: (1+o)^2 = (1+o(+)o)(1+o^2), so P = C/(1+o^2) exactly.
Target F_req = 0.824947 (needed multiplier on the scored Q).
Pre-stated outcomes: P and C bracket the target (P below, C above) if the target sits between;
a hit means within 0.1 %. No reading is expected to hit; the test measures bracket and the
exact P-vs-C relation. A reading hitting within 0.1 % would be flagged a selection risk
(9 candidates already scored, null 0.41 hits within 1 %).
