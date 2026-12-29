---
# qou-qilp
$schema: bean/1.0.0
title: 'q-ILP for particle interactions: terms, constraints, strands, and the quantum pressure'
status: todo
type: feature
priority: high
tags:
    - q-ilp
    - interactions
created_at: 2026-12-28T04:20:00Z
updated_at: 2026-12-28T04:20:00Z
parent: qou-f2xg
---

Work item asked for by litlfred, 2026-12-28 04:14Z: *"should be workitem on this or in corpus. was work to fix up the q-ILP terms/constrains and strands for better particle interactions."*

One place for the open q-ILP work on particle interactions. Before this bean, the items were spread over issues and PRs and no bean tracked them.

## Already done (corpus)
- `def:fixed-strand-q-ilp`: a fixed number of strands, inactive and active pairs, and a one-strand neutrino. PR #20738, Lean `QOU/StandardModel/FixedStrandQILP.lean`, audit `docs/audits/2026-12-27-q-ilp-with-a-fixed-number-of-strands.md`.
- Active pairs and the order of the nucleon's states: PR #20875.
- Bond split under the q-ILP cost order: PR #20832 (bean qou-6ldx).
- q-ILP partition function and crystal limit: `def:q-ilp-crystal-limit`, `ConfinementILPPartition.lean`.
- Twist-exponent cost for the reading-3 ILP: PR #14301.

## Open
- [ ] Issue #20592, "Put the vertex operators through the q-ILP":
  - state each vertex operator's insertion as a q-ILP;
  - fold W, Z, the Higgs and the gluon pair as tetrahedra;
  - prove or refute least action of the q-ILP braid in a stated class;
  - link the T(3,5) insertion and the matrix Δ_β.
- [ ] **Quantum pressure in the q-ILP** (issue #21165, PR #21166, Lean `QOU/FluidDynamics/WickStepPressure.lean`):
  - Today the cost has no pressure term.
  - At each Wick step the pressure between linked components changes exactly when their Reeb weights differ. This is proved.
  - Open choice for the owner: where the pressure goes in the cost.
    - In the action (third component): it can only reorder states already tied on crossings and active pairs (proved, `tie_of_order_change`).
    - As a first-class term: it would change ground states.
  - Open: which Reeb weight a linked component carries.
- [ ] A q-ILP solver that evaluates the action, so the per-step pressure can be scored. No producer has one yet.

## Done when
Every open box above is either proved, refuted with its scope, or put to the owner as a decision.

## 2026-12-28 lightning-walk results (PR 21166, fb3502c84f)
- Local descent on the reading-3 q-ILP is NOT exact: 716/780 midpoint-convexity violations, 14 false local minima (probe qilp_lnat_convexity). Feasible set = {3,6}^3 x M.
- Elimination IS exact, proved: min_sigma (Bellman, min-plus), min_product, partitionFn_sigma (WickStepPressure.lean). Solver need = interface-table DP, not local search.
- Boundary from two braid words: values vs currents are different problems unless a Dirichlet-to-Neumann map is chosen (owner choice, open).
- Open: walk end point = tetrahedral folding (class WalkFoldingAgreement, no instance). Still open: where pressure enters the cost (owner choice).
- 2026-12-28 later (2e6deec2d2): neighbour-walk failure = scale mismatch. Chebyshev rows force each strand count into 3Z (pure braid, ruleQ_pure_iff); with pure-braid steps V^{±3}, 0 false local minima (vs 14). Ribbon flip per step = non-abelian Stokes spoke cancellation (RibbonFlipStokes.lean). WalkFoldingAgreement still open; braid-word avenue untested.

2026-12-28: Yekutieli 3D Stokes on one tetrahedron, discrete (YekutieliTetrahedronStokes.lean, no sorry): balloon value inert, central, additive under edge splits (balloon_split); shared face cancels up to Peiffer twist; need not be 1. Exact check: photon commutes with sigma0 iff phi1=phi01=0, so phi01 always leaves a flip leftover. Pentagon/photon-loop reading is the owner choice, not derived. Open: 2-3 and 1-4 Pachner moves; Lean version of the commutator check; WalkFoldingAgreement. PR 21166, audit section 10.

2026-12-28 06:1xZ: owner chose twisted Dirac per sector. Derived: Bring quadric smooth so even theta chars have no harmonic spinors; odd have 2-dim kernel; zero-mode twists = odd S5 orbits 20,20,20,60. Open: stabiliser characters on H0(theta); sector assignment is a choice. Audit section 11.

2026-12-29: stabiliser charges on Bring zero modes derived: uniform spinorial (transposition -> +-i, 3-cycle trivial) in all four odd orbits, so no sector separation; three 20-orbits are one Galois triple of 16s^3-24s^2-13s-2 (S3, disc -80000), real split 1+2. Audit 11.1.
