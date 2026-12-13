---
# qou-i9et
title: 'Strong charge symmetry: formalise Schur block form for Jimbo rep; production placement not equivariant'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T21:33:02Z
updated_at: 2026-12-13T21:37:36Z
---

conj:strong-charge-symmetric. PR 14202 proves StrongChargeSymmetric for every readout built from weight-space traces (EquivariantReadoutChargeSymmetric.lean). Open: (1) Schur's lemma block form 1 (x) M for H_n(q) on (C^2)^{(x)n} is numerical only (Dec 3 probe); (2) production strong part uses a classical preferred-sublattice placement, not covered. Owner call needed on how to record the conjecture status.


2026-12-13 (PR 14202, 30b760f5f): Schur block form replaced by (H1) Delta(F) commutes with Hecke image and (H2) F^m: W_m -> W_-m bijective. Proved: intertwiner => equal weight traces => StrongChargeSymmetric; H1 on two strands (jimboR_comm_coprodE/F/KK). Open: H1 locality to n strands; H2 (q not a root of unity, Kassel VII). Keep open.
