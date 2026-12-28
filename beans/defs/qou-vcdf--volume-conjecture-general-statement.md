---
# qou-vcdf
title: 'The general volume conjecture in Lean: a statement with content, and its proved cases'
status: in-progress
type: task
created_at: 2026-12-28T21:43:42Z
updated_at: 2026-12-28T22:27:42Z
parent: qou-rtxm
---

Item 2 of qou-k7rb. The class QOU.Kashaev.VolumeConjecture (Transcendental/BraidKnotOctonion/Kashaev.lean) carries the invariant and the volume as free data except on 4_1 and the Borromean rings, and it quantifies over all braids, although the conjecture is about hyperbolic knots only (a sum of two figure-eight knots has the limit 2 Vol(4_1), not 0).

The corpus now has both sides: colouredJonesR3 on links in R^3, and volume_eq_of_homeomorph (the volume of a hyperbolic 3-manifold is a topological invariant).

Plan: (1) HasHyperbolicVolume X v, unique by volume_eq_of_homeomorph; (2) VolumeConjecture : Prop, for all polygonal knots with hyperbolic complement; (3) proved case: the Borromean rings (links version), from borromean_quotient; (4) 4_1 and 5_2, if the drawn diagrams can be identified with the closed braids; (5) it implies TwoBridgeVolumeConjecture. The paper text and the replacement of the old class need the owner card.

Claimed 2026-12-28 by thread Clear stalled milestone items, part 1. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-28: parts 1 to 3 done on branch claude/volume-conjecture-statement (1a350fec74, on top of PR 21415). QOU.VolumeConjecture (statement, no free data), HasHyperbolicVolume and its uniqueness, volume_conjecture_wellPosed with the Borromean rings. prop:vol-through-tau restated for hyperbolic closures. The class QOU.Kashaev.VolumeConjecture is in the bin (retired-lean/2026-12-28-kashaev-volume-conjecture-class). Checks clean; waits for the owner's card. Open: (4) 4_1 and 5_2. figureEight_complement and fiveTwo_complement give the structure on the complement of Word.drawnLink inside Bridge (pillowcase x [0,1]); missing is a homeomorphism of S^3 that carries Word.drawnLink (with HalfTwists.turn: circular half turns in capChart) to the polygonal closed braid. Then hasHyperbolicVolume_of_isFundamentalDomain and volumeConjectureFor_iff finish. (5) implication to TwoBridgeVolumeConjecture: needs an SL2 group for folded_hyperbolic, which gives isometries only.

Plan for (4), not started. Use folded_link instead of the drawn diagram: Glue.Space (folded w) is Bridge 1 (-1) m n without the four STRAIGHT corner strands, for every word w with both letters (4_1 is RL). So the drawing can be chosen freely. Steps: (a) an explicit homeomorphism of the bridge with the slopes (0,1) and (0,1) or (1,0) to S^3, whose levels are pillows in R^3 that flatten onto a segment at each end; (b) the isotopy of exists_half_twist, corrected level by level by z -> z exp(chi(|z|) log(w_t/u_t)), so that the corners move on straight segments; (c) the link is then a polygon, and the polygon moves of QOU/Core/PolygonMoves (as in ClosedBraid.lean for the Borromean rings) carry it to the closed braid. Done for a general word this gives the volume of every 2-bridge link as a polygonal link. Size: about that of the Borromean complement (3000 lines).

2026-12-28 22:27Z: owner chose Open and merge. PR 21442, issue 21441; merges after PR 21415 and after the Lean port.
