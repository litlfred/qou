---
# qou-fvb0
title: 'Facet split alternative C: sqrt3 edge-flip refinement, prove the positive q range'
status: todo
type: task
created_at: 2026-12-03T22:18:15Z
updated_at: 2026-12-03T22:18:15Z
---

Alternative kept open by owner ruling 2026-12-03 (option A adopted for now). C: after splitting all four facets of the chiral q-tetrahedron at the q-barycentre, flip the six old edges across the hinges (sqrt3-subdivision). Measured only (60-digit probe, computations/probes/facet-subdivision/sqrt3_tet_probe.out.txt): all cotangent weights positive at q=1 and q=1.1, four negative edges at q=2 (centroid fails at q=4). Energy is not conserved: flipping lowers it by a fixed multiple of the squared kink across each hinge (2/7 at q=1). Open: find and prove the exact q interval where every flipped weight stays positive; state the energy-loss identity as a Lean lemma. No empirical input in the proof. PR #11122.
