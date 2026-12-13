---
# qou-7l5v
title: 'O_q(SL3): minimal definition + PBW normal form in Lean (base for SU(3) Haar rows)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T04:16:27Z
updated_at: 2026-12-13T04:30:47Z
---

2026-12-13: step 1 done: OqMatDefs.lean (O_q(M_n) FRT quotient, relations, lift). Next: qdet for n=3, O_q(SL3), spanning by ordered monomials, then independence via a representation.

2026-12-13 queued from Peter-Weyl thread: class SU3FundamentalWeights (w_{j+1}/w_j = q^2, h(u_ij S(u_kl)) = delta_il delta_jk w_j) as a named Conditional hypothesis; derive ratio from S^2(u_ij)=q^{2(i-j)}u_ij plus modularity. Needs first: qdet n=3, coproduct, antipode on O_q(SL3) (none exist yet in OqMatDefs).
