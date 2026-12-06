# Vertex-average rule on strong and EM vertices, composition, q-ILP and consumers (scope a)

Thread "Test vertex averaging on strong and EM vertices". Probe and preregistration (written first):
`computations/probes/vertex_average_strong_em/`. Exact sympy plus mpmath at 60 dps. Nothing wired, no row changed,
no Derived claim, no new Lean class (no row is added, so none is required).

## Literature first
Corpus: `2026-12-06-weak-vertex-factor-on-neutron-q.md` (rule, Gibbs reading, Markov test),
`2026-12-05-chirality-audit-beta-binding-mass.md` (V^3 mirror-even, electron mirror-odd),
`2026-12-04-q-ilp-partition-function.md` (weights q^-cost). External: Gibbs/quantum-trace state on U_q(sl2) (Kassel,
*Quantum Groups*); Jones 1985; V-A (Feynman-Gell-Mann 1958; Sudarshan-Marshak 1958). Not re-fetched.

## Results (all preregistered predictions held; 'held' is about the prediction, not the rule)
| Test | Result |
|---|---|
| S1 strong vertex V = s0 s1^-1, Borromean V^3 (writhe 0) | factor exactly 1. The strong vertices in the nucleon word are unhanded by construction, so the rule adds nothing there and cannot move any binding row. |
| S2 chiral words: Hopf/trefoil/electron (writhe 2/3/3) | factor 1/(1+tanh(w ln q)): 0.8294 (w=2), 0.7674 (w=3) at q0. A handed factor exists only on words with nonzero writhe: electron, deuteron-type closures, single photon letters. |
| E1 EM vertex of alpha_EM | two handed photon vertices would move alpha^-1 by -17.95 %; the scored Form B/C sit below 1 ppb. **The rule cannot be applied to the alpha_EM vertex.** Either the photon vertex is exempt (vector coupling, both chiralities) or the scored form already contains the factor; this probe cannot say which. |
| M1 composition | n independent vertices multiply (f_1^2 = 0.8205); a fused vertex gives one factor with summed writhe (f_2 = 0.8294). They differ, so k is a vertex count, not a free constant. Writhe-0 vertices cancel to 1 in any number. |
| Q1 q-ILP weights | weight q^-cost with cost step 2 between adjacent levels is exactly the Gibbs ratio p-/p+ = q^-2, p+ = (1+o)/2 (exact). The ILP cost is already a Gibbs exponent; the 40-state ILP sums need no extra vertex factor, and p+ is not a new input. This is an identity, not evidence for the rule. |

## C1 consumer scan (scope a, comparison only)
48 candidate factors f_w^k (w = +-1..3, k = -4..4) against needed multipliers: Q_beta 0.824947 (two hits, the known (1+o)^-2
and a w=2 single factor 0.8294 at +0.54 %), n-p unit 2 (hit f_-2^3 = 1.9955), n-p unit 1/2 and spin-orbit 1/2 (hit f_-2^-3 = 0.5011),
sqrt5 family 2.2360116 (no hit). **Null hit probability per target is 0.37** (400 log-uniform decoys in [0.4, 2.5]); 4 of 5 targets hit
against about 1.8 expected, p about 0.2 for 4 or more. **No signal.** The two 'hits' at 2 and 1/2 use mirrored writhe -2 with k = 3 and
are one datum (inverse), and nothing derives w = -2 or k = 3 for the n-p unit or the shell term; reading them as support would be
selection against the target. Not wired.
Not testable: pairing scale 29.7 and asymmetry 31 are far outside the range any f_w^k can reach; the Pauli cap and shell
degeneracies have no recorded scalar multiplier, only integer counts, so a handed factor of order 1 cannot enter them.

## Standing
- Rule scope narrows: it can act only on words of nonzero writhe; strong V vertices are unhanded (1), EM vertex of alpha is
  excluded by the ppb match, so the live consumer remains the weak vertex of the neutron cell (PR 12419).
- Open: whether the photon vertex is exempt or already carries the factor in Forms B/C (needs the vertex word of Form B).
  Untested: multi-output processes with a derived outcome set (blocked on the gamma-gamma/SDP outcome set, qou-ales), R-matrix tilt.
Recommendation (judgement): keep the rule weak-only and Conditional; do not look for strong/EM consumers.
