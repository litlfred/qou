# Is the photon-pair join on a loop minus the pressure at sigma^2? A direct gamma-gamma check (issue 13860)

Scope (a). Exploratory, not preregistered: the computation was run before the rule was written down. Probe: `computations/probes/photon_pair_h3/photon_pair_h3_probe.py` (exact sympy, symbolic q); output `out.txt`.

## What the corpus proves, and for which vertex
`EmVertexPairScalarChain.vertexPair_eq_neg_hsq` and `EmPhotonJoinRules.barOdd_eq`: for a single Hecke generator sigma used as the vertex, the signed join -(sigma - sigma^-1)(tau - tau^-1) is -h^2 at any two positions. With PR 13851 (`ReebPressureBraided.reebOp_sq_hecke`, still open) at coincident positions this is minus the Reeb pressure at sigma^2. Both are ring identities.

## The ruled photon vertex is not a single generator
The photon vertex is sigma0 sigma1^-1 (`StandardModel.Photon.vertex`). Taking v = sigma0 sigma1^-1, vbar = sigma0^-1 sigma1 and the same bar-odd join -(v - vbar)(w - wbar), in H3(q):

| vertex | join | in terms of -h^2 |
|---|---|---|
| single generator sigma (position-blind) | -h^2 | 1 x (-h^2), proved |
| photon vertex v = sigma0 sigma1^-1, same position, 2-dim irrep | -(q^2-1)^2 (q^4+q^2+1)/q^4 | [3]_q x (-h^2) |
| photon vertex, v with w = sigma1 sigma0^-1, 2-dim irrep | +(...) | -[3]_q x (-h^2) |
| photon vertex, either 1-dim irrep | 0 (v = vbar = 1) | not a scalar of H3 |

So with the photon's own chiral vertex the join is not the scalar -h^2: it is -h^2 [3]_q on the 2-dim irrep and 0 on the one-dimensional ones, hence not central. The factor -h^2 is obtained only when each photon vertex is one Hecke generator.

## Reading
- "Photon pair = Reeb pressure at sigma^2" is not a gamma-gamma calculation: it holds for the single-generator vertex model and fails for the ruled sigma0 sigma1^-1 vertex.
- The extra premise is therefore that the loop vertex is a single generator (a one-crossing insertion), not the full chiral vertex. That premise, plus the ruled minus sign and the one-factor loop measure, is what stands behind the loop factor (1 - h^2 alpha).
- Not tested: other irreps of H_n for n > 3, the four-term photon gamma = 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 inserted as a whole (cross terms), and any trace/Markov weighting. A [3]_q appears, which is also the theta-graph value; whether that is meaningful is open.
- No class written, no score moves, nothing wired. The alpha_EM cross-reference sentence planned for after PR 13851 should say the identity holds for the single-generator vertex only.
