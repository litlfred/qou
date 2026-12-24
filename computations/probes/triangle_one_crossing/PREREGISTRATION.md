# Preregistration: is a triangle ONE crossing on a fresh strand? (scope (a))

Written and committed before any run of `triangle_one_crossing_probe.py`. mpf only, 30 dps via the
`common.py` set-up of `../edge_share_triangle_count` (TL core reused). Nothing wired, no empirical input, no fit.

## Literature first
Corpus only (corpus-search CLI not available in this container; disclosed limitation):
`docs/audits/2026-12-05-yd-fresh-strand-face-letter.md` (one crossing = z_D per face, built in; star = 0.48-0.70),
`2026-12-05-face-lettered-tait-word.md`, `2026-12-05-markov-step-per-cell-exponent.md`,
`2026-12-06-edge-share-state-sum-euler.md`, `2026-12-06-edge-share-cycle-rank.md`,
`2026-12-05-potts-star-triangle-tait-weights.md`, Kennelly Y-Delta Lean statements under
`folio/quantum-observable-universe/lean/MathlibExt/Electrical/`. External background, quoted from memory and NOT
checked against a source here: Birman-Ko-Lee dual (band) presentation of the braid group, whose relations
a_ts a_sr = a_tr a_ts = a_sr a_tr are one relation per triple (= one per triangle); the 1-3 Pachner move adds a vertex
joined to the three corners of a triangle (a star).

## Declared conventions
TL_n(delta), delta = q+1/q, sigma = q - e, Markov trace tau, tau(sigma) = z_D. Letter C(i,k) as in `tl_core.letter`
(band generator of strands i<k). Words are applied left to right. "Equal" means equal as TL_n vectors (every
coefficient to 1e-20), checked on the actual vectors, not by trace.

## Candidates and predictions (declared now)
**C1, Y-Delta by relation.** Star on a fresh strand f over triangle i<j<k is S = C(i,f) C(j,f) C(k,f).
 P1a: in TL_n the BKL triangle relations hold for the edge letters of every triangle of the nuclear complex,
      A = 3..8, for exactly one orientation of the three products (all three products equal).
 P1b: S equals C(k,f) C(i,k) C(j,k) (or a permuted-order version found by the search over all one-fresh-letter times
      two-edge words), i.e. the star is ONE fresh crossing times TWO edge letters of the face. Exact equality at A = 3, 4, 5.
 P1c: the 0.48-0.70 of PR 12264 is therefore the two extra edge letters (z_D times tau of two further edge crossings),
      not a geometric failure of Y-Delta. Prediction: tau(W_e S_m) = z_D tau(W_e C(i,k) C(j,k)) per face, exactly.
 P1d: but replacing the whole three-edge Delta word D (all three edges, as production lists them) by the star does NOT
      give exactly z_D: |e - 1| > 0.05 at some A (the third edge is not cancelled).
 P1e (what would count): "a face is one crossing" is derived from geometry only if the cancelled letters are present in
      the edge word of the same face. I expect this FAILS: in the production Tait word every edge is a letter once, and
      each edge is shared by up to several faces, so the two cancelling letters cannot be assigned to one face. Prediction:
      no assignment of the two Delta letters per face to distinct edge letters exists at A = 4, 5 (shared edges), tested as
      a matching problem (triangle -> two of its edges, injective).
**C2, face as a relation (RIII), no letter.**
 P2: replacing the edge word by any BKL-equivalent reordering leaves tau unchanged exactly (ratio 1). So the face as a
     RELATION contributes exponent 0, not 1: C2 does NOT support e = 1 (it points the other way).
**C3, Pachner cell counting.**
 P3: for the complexes A = 3..8 no integer combination a n_e + b n_t + c V (|a|,|b|,|c| <= 2, V = A) reproduces
     L = ln|tau(W_e)|/ln z_D to 1e-6, and in particular neither L = n_e nor L = n_t. (Re-measures that counts do not
     separate by Tait word; not a derivation.) A single 1-3 move on one triangle (A=3 -> star over a triangle) is also
     reported: the new vertex strand multiplies tau(W_e) by a factor whose log in z_D units is reported.
## Verdict rule
A candidate "derives" e = 1 per face only if it gives |e - 1| <= 0.05 at A = 3, 4, 5 WITHOUT a letter chosen to be one
Markov step. Any pass by construction (a lone C(k,f)) is a control, not a result. If none passes, say so. All verdicts
scope (a): they exclude only the stated words, not other constructions.
## Not tested
A = 6..8 with a fresh strand per triangle (14-22 strands, dense TL infeasible); vertex-only checks (C1 relation, C2, C3)
do run to A = 8.
