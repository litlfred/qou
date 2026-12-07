---
name: edge-share-markov-property
description: 2026-12-06 Markov conditional-expectation reading of edge-share exponent; PR 12333, issue 12332
---
- Markov property derives one z_D per added strand => exponent V-2 only. Derived fraction (V-2)/n_t: 0.62 (A<=6), 0.35 (9-20), 0.19 (A>=60), 1/8 FCC bulk; 2-tree on 1/2542 rows. Derived-only arm mean 34.35% vs N3 3.43%.
- Open sharpened: factor for a triangle closing an existing cycle (2-handle / skein), not a Markov step. Audit docs/audits/2026-12-06-edge-share-markov-property.md, probe computations/probes/edge_share_markov_property/. Nothing wired.
