# Weak-vertex placement and G2 twist as multiplicative corrections to the neutron Q (2026-12-06)

Scope (a). Owner standing rule 2026-12-06 (try the other options too). Preregistration, probe and `result.json`: `computations/probes/neutron_chiral_g2_q_corrections/`. Nothing wired.

## Literature and corpus first
`2026-12-05-chirality-followup-vertex-g2-twist-mass.md` (PR 12165) tested these two shapes against g_A and the beta-Q isospin slope; it did not test them as a multiplier on the neutron Q. The one-sided vertex gives an odd part o = h/[2] = tanh(ln q) = 0.1034 at q0 and an even part rho = 1/2 classically (0.49059, 0.50141 by generator). The G2 twist block scalar is q^(2c), c = T(T+1) = 3/4 for d = 1, and its ground-state premise (G5, `TwistGroundState`) has no instance.

## Result against F_req = 0.824947
| arm | candidates | within 1 % | null | closest |
|---|---|---|---|---|
| weak vertex | 12 | **1** | 0.33 | 1/(1+2o) = 0.82786, +0.35 % off target |
| G2 twist | 10 | 0 | 0.32 | q^(-2c), c = 3/4: 0.85512, 3.7 % off |

## Reading
* **G2 twist: scope-(a) negative** at the corpus-stated exponents. G5 stays the limit: no instance, no derived scale.
* **Weak vertex: one hit, a flag.** 1 hit against a null of 0.33 meets the preregistered "more than twice null" bar, but the candidate list is mine, the hit is a factor 1/(1+2o) with an unexplained 2, and nothing derives a multiplier of that form on Q. It is odd in h and equals 1 at q = 1, so it is consistent with the earlier result that a chiral term can only act on the flow part. The same selection caveat as the sqrt(5) flag applies: the target chose what to count. A derivation would need the weak vertex to enter Q as a denominator (1 + 2 o) before looking at 0.8249; no such step exists in the corpus.
* Combined with PR 12419: the derived EM term is state-dependent (0 on p, -1/3 on n) and closes 34 %; the vertex flag is chirally odd; both are comparison-only.
