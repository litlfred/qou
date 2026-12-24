# Does a tetrahedron fold during decay explain the neutron Q gap? (2026-12-06)

Scope (a), negative. Owner idea 2026-12-06 13:15Z. Preregistration, probe and result: `computations/probes/neutron_fold_during_decay/`. Nothing wired. The mass thread tests the "12" side; this tests the n-p side.

## Literature and corpus first
`beta-final-fold.json` (PR 11081): n and p share the core word V0^3 and n->p is a strand relabel d->u with no fold; the folding word V0^3 V3^2 V4 does not act on the nucleon spin-flavour space and needs a gluing rule (C-FW1 `FoldSlotShift`, no instance) (`2026-12-05-ga-np-folding-qwigner-eckart.md`). The contact-packing audit finds no perfect packing into disjoint tetrahedra beyond small A and no corpus rule placing sites into tetrahedra. So the corpus has no fold on the nucleon side of the decay to evaluate.

## Result
Granting a fold of n_x = 1, 2 or 3 extra crossings (and two tetrahedron-count variants), 16 one-step multipliers on Q were tried against F_req = 0.824947: **0 within 1 %** (null 0.93). Closest: 1/(1+2 hbar_q) = 0.8346 (+1.17 %), q^-2 = 0.8117 (-1.61 %), 1 - 2 hbar_q = 0.8018 (-2.80 %). All three are the same two-crossing fold with different step conventions, so the near-misses are one candidate, not three.

## Reading
Scope (a) negative for these multipliers: a two-crossing fold in the decay is the only size that comes near, and it lands outside 1 % in every convention tried. The deeper limit is structural: with no evaluated fold operator (C-FW1 has no instance), the multiplier is a posited shape, not a computation. The question the user asked, whether the 12 comes from a fold, is for the mass thread; this result says only that a fold of this size, posited on the n-p side, does not reproduce the Q gap.
