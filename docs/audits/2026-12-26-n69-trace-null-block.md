# N69: the (1,1,1) leftover is invisible to the cited trace (2026-12-26)

Owner card tap 21:10Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM15fkfr1KJ31885JjzF6Vgh), option "Lean PR only, keep N69 open".

The 2026-12-25 reopening of N69 gave two objections: (1) the Lean takes the two chosen requirements (conjugation invariance, trace preservation on the central sectors) as hypotheses, so it restates the row; (2) uniqueness of E_Z holds only modulo the (1,1,1) block on the cited trace.

New Lean `MathlibExt/TraceNullBlock.lean` (axioms: propext) addresses (2): for a ring A, an additive readout τ and a central idempotent p with τ(p·y) = 0 for all y, two maps that agree off the block, (1 − p)·P x = (1 − p)·P' x, give τ(P x · y) = τ(P' x · y) for every probe y (`readout_eq_of_eq_off_block`). For the Jones / sl₂ Markov trace on H₃(q) the (1,1,1) block is such a block (Λ³ of a two-dimensional fundamental vanishes; cited, not re-proved here), so the ambiguity of E_Z there changes no trace-observable.

Objection (1) is not addressed: deriving the two requirements from closure invariance (Markov) and τ as the readout is still prose. N69 stays open; the register row is not reworded.
