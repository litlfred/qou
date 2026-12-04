---
# qou-gu23
title: 'GAP: monodromy of a branched G-cover as a voltage map (yslf step 2)'
status: todo
type: task
priority: low
tags:
    - mathlib-gap
    - bring-foundations
created_at: 2026-11-27T22:05:07Z
updated_at: 2026-12-04T00:53:44Z
parent: qou-6qbv
blocking:
    - qou-yslf
---

Split out of qou-yslf on 2026-11-27 (branch claude/equivariant-triangulation-2026-11-27). Given a compact Riemann surface X with a holomorphic action of a finite group G, and a triangulation of X/G with every branch value a vertex: show X is homeomorphic to the voltage lift (MathlibExt/VoltageLift.lean, liftPerm) of that triangulation along the monodromy voltages, with face voltages trivial and voltages generating G. Needs: X minus the fibres of branch values is a regular G-covering of the complement, and its monodromy. Mathlib has IsCovering but no monodromy or classification of covers. Open. No axiom or class may stand in for it.



2026-11-27: now a BACKUP route. By owner ruling (map-first) the chi = -6 chain starts from the finite Bring map (QOU/BringsSurface/BringMapChain.lean) and the smooth surface is a model of the map, so the chain does not need this bean.


## 2026-12-03 — Bring gaps thread (session_0151ZZJwWJeKmxFdwiSoh9Gz, PR #11138)
S5EuclideanSignatures.lean (sorry-free): S5 has no generating vector of signature (2,2,2,2), (3,3,3), (2,4,4), (2,3,6). So s5_least_genus_four holds with hEuc replaced by hMono (monodromy half of Riemann existence, qou-gu23). Audit docs/audits/2026-12-03-bring-gaps-status.md. Owner decision cards posted in the thread (G2, G3, existence step). Open; do not close.

## 2026-12-03 owner ruling (card 22:33Z): prove for map surfaces
Regular-map case done: S5RegularMapTorus.no_S5_regular_map_on_torus (sorry-free, PR #11138). Open: S5-maps with several dart orbits (product-one relation needs planarity of the quotient map). Do not close.

2026-12-03: step (ii) combinatorial Riemann-Hurwitz proved, CombinatorialRiemannHurwitz.lean (PR #11143, 298c77364). Steps (i) voltage converse and (iii) planar product-one remain.

2026-12-03: step (i) voltage converse proved, MathlibExt/VoltageRecover.lean (0a802d6f3, PR #11143). Only step (iii) planar product-one relation remains.


2026-12-04: hMono proved for S5 voltage hypermaps (PR #11159, dc632bd3d): S5HypermapGenus.egv_of_planar_genus_one and s5_voltage_least_genus_four (4 <= g modulo hTorus). Remaining: hTorus (no unbranched genus-1 S5 cover of a genus-1 base; needs abelian holonomy). Keep open.
