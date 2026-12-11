---
name: input-alignment-averaging
description: 2026-12-05 input-side alignment averaging for bond shares: PR 12140, issue 12138, negative
---
- Lone edge S3 (6) vs oriented cell C3 (3); rotation share 3/6=1/2 (3/12=1/4 with reversal); q-weighted 0.4822.
- t-cells rules R-orient (1,1/2,1/2) and R-pin (1,1/3,1/6) miss 0.98>0.90>0.61. No hit on z_D, Q_beta 0.8957, pairing 30, asymmetry 31.
- Round 2 (prereg 5f122c7a7): pn/like alignment weight by mean unlike u-d pairings = 4/5 exact vs table w_like 0.7881 (+1.5%; braid-weighted +2.8%), null prob of a 5% hit 0.29; q-6j tetrahedra (spins 1/2,1: 3 distinct) do not match rho 1.2204 or rho^2; only classical 1/6, -1/3 near-matches.
- Open: "class share" vs "allowed-set fraction" run opposite; not adopted (would be selecting on target). Untried: pn vs pp alignment weights, q-6j cell weights.
