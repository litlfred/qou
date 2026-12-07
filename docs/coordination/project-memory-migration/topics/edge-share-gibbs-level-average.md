---
name: edge-share-gibbs-level-average
description: 2026-12-06 Gibbs level-average reading of edge share, scope (a); PR 12539, issue 12531
---
- Reading: share = z_D (t<=1), (z_D+z_D^2)/2=0.494 (t>=2); depth 2 from D-trace killing third-row shapes. Table: mean 2.875 / weighted 1.998 vs L1 2.906 / 2.139. Table only has t_e in {0,1,2}, so depth 2 vs 3 untestable; decoy 1/[2]_q (0.4973) indistinguishable.
- Jump 1/2 -> z_D still NOT derived (premises: uniform levels, levels = cell count). Boltzmann gives z_D everywhere (bad). Bulk classical limit 3/8 not 1/2. Nothing wired; Lean carrier QOU.Core.GibbsLevelAverageShare (no instance).
- Probe computations/probes/edge_share_gibbs_level_average/, audit docs/audits/2026-12-06-edge-share-gibbs-level-average.md. Not pursued: Hilbert-series (PR 12505/12524) angle.
