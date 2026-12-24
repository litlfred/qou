# Preregistration: can c = 3 (K6 pair conductance, k'=3) be derived from the two-nucleon braid network? (bean qou-mbfv)
Committed before code. Scope (a). Nothing wired. Follows PR 12091. Owner 2026-12-05: pursue all leads.
## Disclosure (read before this file)
The corpus witness high-energy-folding-rebound.witness.json already records the two-nucleon word W(3,3;1) Tait network: C_eff between the two nucleon vertices = 0.8994 (q0-chiral weights), after contact pleat 0.9216 (ratio 1.0247). So the corpus's own two-nucleon network is NOT K6 and gives no 3. This preregistration tests the remaining family, not that word.
## Literature (text only)
Tait graphs of braid closures (Tait; Kauffman); effective resistance (Klein-Randic); Kirchhoff index. For the deuteron: zero-range r_np = 3.05 fm (comparison, from the nucleon thread PR 12097).
## Candidate family (fixed now)
Words W(k0,k1;m) = V0^k0 V1^k1 (V2 V1)^m, k0,k1 in {1,2,3}, m in {0,1,2} (27 words), built by corpus build_h6_tait_edges, with two weight choices (unit, q0-chiral c_pos = q0, c_neg = 1/q0).
Quantities per network: (a) C_eff between the two nucleon vertices; (b) total conductance = sum of edge conductances. Each and its reciprocal.
Trials: 27 words x 2 weights x 2 quantities x 2 (value, reciprocal) = 216 values; targets for k'=3 only: c = 2.988 (d=3/2) and 2.913 (d*): 432 comparisons, +-3 % window. Chance expectation computed with the PR 12091 log-uniform rule.
Repulsion range: K6's k'=3 is not derived by this family; the range question is tested only by asking whether the network's own letter content gives a 3-strand bond: the number of strands in the contact pocket letters (V2 V1) bridge is 3 (strands 2,3,4). Recorded as a structural comment, not tested numerically.
## Predictions
- K1: the corpus word W(3,3;1) hits no target (C_eff 0.899, total conductance not within 3 % of 2.99).
- K2: hits over the family are within a factor 3 of chance (no network signal).
- K3: no word hits both targets by a physical (non-window-overlap) criterion: any hit near 2.95 is counted once.
- K4: distance d is not derivable from the network: no natural network quantity has the dimension of length; stated, not tested.
## Disposition
Negative if K1, K2. A hit is reported with chance level and the missing derivations (why that word, why k'=3).
