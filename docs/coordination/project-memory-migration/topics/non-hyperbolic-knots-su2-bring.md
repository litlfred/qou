---
name: non-hyperbolic-knots-su2-bring
description: 2026-12-05 PR #12129 merged — knot inventory on SU(2)/Bring, derivation of assigned knots, hyperbolic candidates
metadata:
  type: project
---
PR litlfred/qou#12129 (issue #12128), merged 2026-12-05. Doc: docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md (Parts I-V); probes in computations/probes/.

- Torus/Seifert knots have Vol=0; Dehn filling ties 4_1 and Borromean to Sigma(2,3,5), Sigma(2,3,7), S2(2,4,5).
- 6_2 and 8_11 cannot be derived from current gg words; 3H and 3He coincide in the derived route (needs a ruled gg nuclear word, qou-ales).
- 14 unseen hyperbolic genus<=4 knots from alternating 3-braids (8_5, 8_9, 8_10, 8_16, 8_17, 10_64, 10_79, 10_91, 10_94, 10_99, 10_100, 10_104, 10_106, 10_109). Selected by structural filters only.
- Reading 3 (Frobenius positivity) passes 0 of ~473k words (3-strand signed/Delta^2, 4-strand length 9). Reason: knot closure = n-cycle, (n-1,1) character is -1 at q=1; q0 too close to 1. Only links with short cycles (V^3, V^6) pass. Writhe 0 impossible for 4-strand knots (parity). Scope (a).
- Open offer: 5+ strands, longer words, other selection rule for knots.
