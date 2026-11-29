---
# qou-oyhc
title: 'Audit: non-linear algorithms (computational bottleneck)'
status: todo
type: task
priority: normal
created_at: 2026-11-29T01:42:54Z
updated_at: 2026-11-29T02:06:29Z
---

Owner, 2026-11-29 (thread "Try polytope methods for three particles"): "We should keep an audit of the algorithms that are not linear ... part of a bean to be worked on for computational bottleneck." And: "nature is linear ... It's a rule. That rule may depend on q value, but it is something that can be executed in linear time."

## Measured so far (PR #10243, exact/60-dps, proton q0)
- LINEAR: Markov trace (convention D) of the N-particle chain. The chain word reorders to V0 (V1 B0)(V2 B1)... ; each step overlaps the previous only on 2 strands (bond B_i = s_{3i+2}s_{3i+3}^-1 s_{3i+1}s_{3i+2}^-1). The conditional expectation onto the prefix then lands in H_2 of the overlap, so the transfer is a 2x2 matrix per step. Measured at H_9: cut-unfolding rank exactly 2 for all 9 bond settings and both cuts (third singular value < 1.1e-62 at 60 dps). Cost O(N).
- LINEAR-WIDTH (O(N^2) total): per-block characters chi_lambda. In the Gelfand-Tsetlin basis the product is a sum over Bratteli paths of local factors; bond index = path segment at the 2-strand overlap. Under convention D only two-row lambda carry weight, so the width is O(N). Not yet implemented; derivation only.
- NOT LINEAR (the bottleneck): the confinement ILP/LP over word choices. States = 7^N powers x 3^(N-1) bonds; reading 3 needs chi_lambda >= 0 per block, a positivity of a sum over paths, which does not split along the chain, so no DP is known. Current exact LP at N=3: 1944/3087 states, ~4.5 min.
- NOT LINEAR: dense seminormal representations (dim f^lambda grows exponentially; H_12 max 7700).
- NOT LINEAR: markov_peel.tr_M_atomic for A >= 4 (AGENTS.md long-compute class).

## Open
- Is there a q-dependent local rule (per-step admissibility test) that decides reading-3 confinement in O(N)? Candidate: the per-particle rule cos(k theta(q)) >= 0 plus a per-bond rule; not shown.
- Owner asked whether the Bring-surface triangulation gives such a path. Corpus-grep (folio md, bring + triangulation / transfer / linear) found no stated route. Hypothesis only.
- Extend this audit to other producers (Hecke reduction, SDP, PSLQ) with measured scaling.


## 2026-11-29 update (scratch scripts in /mnt/project-files/polytope-three-particle-2026-11-29/)
- N=4 (H_12): Markov-trace cut rank exactly 2 at all three cuts (middle cut 9x9), bonds (1,1,1),(2,2,2),(1,2,3); 3rd s.v. < 5e-62 at 60 dps. n4.log.
- Per-block path-sum transfer (pathsum.py) matches exact seminormal H_9 traces 1215/1215.
- TL link-pattern integer Laurent polynomials for two-row blocks (tlpoly.py) match 1215/1215 at q0.
- Chamber (chamber.py, exact fmpz_poly + arb at 300 bits): 7016 distinct switch polys, 9283 real roots in (1,1.7); q0 chamber (1.1096864527920268, 1.1103079264047926); 283 switch roots in (1,q0). Simplest rational q* = 91/82. ILP at q0 = ILP at q* = ILP at h-adic germ (q->1+): cost 30, states (3,3,3;1,2),(3,3,3;2,1), 40 feasible. Germ sign = q0 sign on 15263/15552 constraints.
- OPEN: germ rule for larger N/k (expected to fail: one particle alone fails at k=63); linear-time computation of the h-adic leading term.
