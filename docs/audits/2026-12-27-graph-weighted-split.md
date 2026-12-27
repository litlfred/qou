# The graph's own weights and q-strand counting do not give the even bond split (bean qou-6ldx)

Owner, 2026-12-27 14:14Z: *"We should not just be averaging. There are weights for the
graph and such."* and *"And also q-strand counting...."*. This redoes PRs 20743 and 20770
with those weights.

## Method
Preregistered (`computations/probes/graph_weighted_split/PREREGISTRATION.md`, 54f86d5675).
- **Weights.** Each bond is weighted by production's own edge weight
  λ_e = s_e·d_kind (`binding_block_multiplicative`: cell share z·q^(−cells/2), isospin
  bond energy F(1) − F(μ±)), at the proton q₀.
- **q-strand counting**, in two readings: [2]_q per occupied bond, or [k]_q! per nucleon
  carrying k strand pairs.
- **Computation.** Exact sums over every placement with at most three bonds per nucleon,
  and the additive ground state.

## Result
- **No even split.** No variant splits a nucleon's bonds evenly in ⁸Be, ¹²C or ¹⁶O.
  The per-nucleon spread runs from 0.171 to 0.392.
- **Ground state.** The additive ground state under production's weights saturates in
  ¹⁶O but not in ⁸Be (11 of 12 bonds) or ¹²C (17 of 18), as PR 20748 found.
- **Mixture.** As activities, production's weights (all below 1) give about one bond
  per nucleon. That depends on their absolute scale.
- All four predictions pass.

## Consequence
The even split assumed by production's 3/geomean cap is not produced by uniform
weighting, temperature, the graph's own edge weights, or q-strand counting. It stays a
separate premise of the port-cap conjecture, tracked as register row F38. The block is unchanged.

## Scope
(a). Two q-count readings fixed before the run, production weights at one q₀, A ≤ 16.
Nothing wired.
