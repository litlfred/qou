---
name: cluster-point-group-coulomb
description: 2026-12-04 Michel-critical alpha-cluster shapes for the Coulomb shape factor; PR 11214, issue 11208; skeletons derived, size ratio needs energy, <1% of binding
metadata:
  type: project
---
- Probe computations/probes/cluster_point_group_coulomb/, audit docs/audits/2026-12-04-cluster-point-group-coulomb-shape.md, Lean QOU/Nuclear/MichelInvariantCritical.lean (sorry-free), branch claude/project-thread-y6y2r0.
- dim Fix = 1 (exact) for 8Be dumbbell, 12C triangle, 16O Td/square/centred triangle, 20Ne pentagon/Td+centre, 24Mg octahedron, 32S cube. Literature 20Ne D3h bipyramid has dim Fix = 2 (apex free, f moves 4.1%).
- Cluster size ratio x is symmetry-invariant, so needs the energy. Production radius split (Reading): f 0.521 (8Be) to 0.484 (32S); E_C +4 to +7% vs ball, <1% of binding. Shape is not where the binding error is.
- Not preregistered: 12C triangle f = p-shell f to 2e-4 (possible coincidence).
- Nothing wired. Related: [[binding-error-anatomy]]
