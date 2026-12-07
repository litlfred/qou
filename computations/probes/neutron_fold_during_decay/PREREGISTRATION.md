# Preregistration: does a tetrahedron fold during decay explain the neutron Q gap? (written before the run)

Scope (a). Owner idea 2026-12-06 13:15Z ("the 12 is there because some tetrahedra need to be rearranged and folded during the decay"); this thread tests the n-p side, the mass thread the 12 side. Parent PR 12419.

## Literature and corpus first
`beta-final-fold.json` (PR 11081, via `2026-12-05-ga-np-folding-qwigner-eckart.md`): n and p share the core word V0^3 and n->p is the strand relabel d->u with NO fold; the folding word V0^3 V3^2 V4 does not act on the nucleon spin-flavour space and needs a gluing rule (C-FW1, `FoldSlotShift`, no instance). The strand-level and contact-packing audits (`2026-12-06-bridge-contact-packing-and-hecke-collapse.md`) find no perfect packing into disjoint tetrahedra beyond small A and no corpus rule placing sites into tetrahedra. The corpus record is therefore that the nucleon-side decay has no fold; the test below asks whether a fold, granting one, could be the size of the gap.

## Candidates (fixed now)
A fold adds n_x extra crossings beyond V0^3: n_x in {1 (V4), 2 (V3^2), 3 (V3^2 V4)}. Multipliers on Q, each an ordinary one-step weight of the corpus:
q^(-n_x), q^(-n_x/2), 1 - n_x hbar_q, 1/(1 + n_x hbar_q); plus the fold-as-tetrahedron-count variants (one tetrahedron of four sites moves: 1 - 1/4, 1 - 1/12 of Q's share, i.e. multipliers 3/4 and 11/12).
Target F_req = 0.824947. Hit within 1 %. Null: candidates x 2*0.01/log-span. Notable only if hits exceed twice the null.
