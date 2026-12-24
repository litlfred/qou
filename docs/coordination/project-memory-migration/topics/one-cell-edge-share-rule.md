---
name: one-cell-edge-share-rule
description: 2026-12-06 one-cell-edge share Lean class, jump not derivable; PR 12425, issue 12424
---
- PR 12425, issue 12424, follow-up to PR 12412 (L1: z_D at t_e<=1 else 1/2; weighted 4.56->2.14 %, mean 6.11->3.25 %, 4He -28.7->-23.7 %).
- Lean QOU.Core.OneCellEdgeShareRule (generic CommRing; a [Field] draft tripped the base-ring ratchet, so zD/half are parameters with hypotheses zD(q^2+1)=q^3, 2 half=1). Conj block conj:one-cell-edge-share-rule. Audit docs/audits/2026-12-06-one-cell-edge-share-rule-class.md.
- Jump not derivable: at q=1 rule is constant 1/2 (no classical shadow); Markov multiplicativity gives z_D^2 at 2 cells, not 1/2. Bulk 1/2 and switch at t_e=2 are the undeduced pieces. MERGED 2026-12-06 (PR 12425). Owner card chose "Share alone, no ladder": row binding_one_cell_edge_share wired as Conditional (mean 2.91 %, weighted 2.14 % on 2542; production 6.11/4.55; light 13.7 %). Ladder on L1 is worse (5.84/4.07; ladder only helps shares that over-bind, like the uncapped Markov power). Probe computations/probes/ladder_plus_one_cell_edge_share. Jump 1/2 -> z_D still underived.
