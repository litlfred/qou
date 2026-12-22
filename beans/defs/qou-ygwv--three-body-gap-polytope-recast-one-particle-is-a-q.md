---
# qou-ygwv
$schema: bean/1.0.0
title: 'Three-body gap: polytope recast — one particle is a q-deformed triangle, three particles a product of heptagons'
status: todo
type: task
created_at: 2026-11-29T16:44:47Z
updated_at: 2026-11-29T16:44:47Z
parent: qou-qdpz
---

Exact: V³ = 1 + h²V − h²V²; χ_(2,1)(V^k) = 2T_k(−(1+h²)/2); first confinement failure at k = 63. Reading-2 SDP data rank 243 of 2494. Lean for the cubic and Chebyshev recursion is PR #10265. Open: exact rational LP for reading 3 and the four-particle case.

Source: /mnt/project-files/polytope-three-particle-2026-11-29/report.md (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Lean #10265 merged; exact rational LP (reading 3) and the four-particle case still open. Grouped under Theme G (geometry, spectra and owner calls).

## 2026-12-15 exact rational LP landed (lattice-stiffness thread)

Reading 3 is now in the repo: `computations/probes/three_particle_exact_lp/` (PR #14707, issue #14706),
preregistered. All three pass rules hold: dual feasible on 1944 states with zero gap; g* = 18.5246380954…
identical rational (and duals, basis) to the 2026-11-29 scratch run; ILP = 30 at (3,3,3;1,2) and (3,3,3;2,1).
Float-free port. Still open: the physical reading, the 1.874093 threshold and the four-particle case.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d. Nothing new lands on the open part since the last entry; status stays todo, no claim taken.
