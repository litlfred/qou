---
name: facet-subdivision-area-split
description: 2026-12-03 owner's 1→3 facet subdivision with energy by area: issue #11087, PR #11089, Lean FacetStellarCotan sorry-free; q-centre deferred
metadata:
  type: project
  modified: 2026-12-03T20:45:24.447Z
---
Thread "Test recursive facet subdivision with energy by area", branch claude/project-thread-wgap47, issue #11087, PR #11089 (merged); follow-up PR #11102 (doubled-star theorem qBarycentre_refinement_doubledKennelly + negative star_share_const: positive star cannot split locally by area).
- Lean `MathlibExt/Electrical/FacetStellarCotan.lean`: area additivity, cotangent energy = area²|g|², linear precision at centre (Kron-exact), recursive conservation, doubled Kennelly star with reversed sides Kron-exact, q-barycentre weights (1:q²:q)/[3]_q.
- Content: prop:facet-stellar-area-split (+ proof, reading remark) after prop:kennelly-stellar-exact.
- Catch: planar centre → ≥2 negative old sides (angle sum 360); Kennelly star positive but split not by area. Owner: "doesn't need to be 360" (lift centre) and q-spiral/Huygens angle idea (consistency = trig Ceva).
- Owner ruled (card 20:48Z) q-centre = Kennelly q-barycentre; Lean qBarycentre + aff_qBarycentre_eq_kennelly; owner-rulings row added. Open: which of positive/local/exact-area to give up; q-spiral rule (1:q angle split fails Ceva for q≠1; asked ofri which spiral). Visualizer thread building folded/net/depth views (issue #11073). Probe files /mnt/project-files/facet-subdivision-energy/.
See [[tetra-fold-visualizer]], [[knot-tower-fold-ribbon]].
