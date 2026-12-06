# Is a triangle one crossing on a fresh strand? Y-Delta, face-as-relation and Pachner counting (A = 3..8)

Scope (a) throughout: each verdict excludes only the stated word, not other constructions. Preregistered first (commit `84ec45425`): `computations/probes/triangle_one_crossing/PREREGISTRATION.md`. Probe `triangle_one_crossing_probe.py`, witness `triangle-one-crossing.witness.json`. mpf only (30 dps, `set_compute_dps`), TL core reused from `edge_share_triangle_count/`. Nothing wired, no empirical input, nothing deleted.

## Result in one paragraph
**No candidate derives "a face is one crossing on a fresh strand".** The Y-Delta analysis does explain exactly why the star gave 0.48-0.70 in PR 12264: in TL_n the star on a fresh strand is *one fresh crossing times two edge letters of the same triangle*, exactly (vector equality, 6 of 6 searched forms per face at A = 3, 4, 5). Markov gives z_D for the fresh crossing; the rest of the shortfall is two extra edge crossings. So a face is one crossing only if the two edge letters are cancelled, and by counting that cannot be done at A >= 4 because edges are shared between faces.

## Literature
Corpus only (corpus-search CLI unavailable here; disclosed): `2026-12-05-yd-fresh-strand-face-letter.md`, `2026-12-05-face-lettered-tait-word.md`, `2026-12-05-markov-step-per-cell-exponent.md`, `2026-12-06-edge-share-state-sum-euler.md`, `2026-12-06-edge-share-cycle-rank.md`, `2026-12-06-binding-gaps-status.md` section 4.1, `2026-12-05-potts-star-triangle-tait-weights.md`, and the Kennelly Y-Delta Lean files in `folio/quantum-observable-universe/lean/MathlibExt/Electrical/` (`StarTriangleDuality.lean`, `CitedStarTriangle.lean`). The Kennelly statements are about conductances (star-triangle commutes with c -> 1/c); I used only the idea that the rotated crossing is the inverse crossing, as inverse letters in the words below, and did not re-prove them. External background, from memory and NOT checked against a source in this session: the Birman-Ko-Lee dual presentation of the braid group has one relation a_ts a_sr = a_tr a_ts = a_sr a_tr per triple, i.e. per triangle; the 1-3 Pachner move on a triangle adds a vertex joined to its three corners, which is a star. The relation I found below is exactly that one, but the citation is unverified.

## Candidate 1: Y-Delta by relation (exact identities)
- **R1 (P1a held).** For every triangle (i<j<k) of the nuclear complex, A = 3..8 (1, 4, 5, 8, 10, 14 triangles), with a = C(i,j), b = C(j,k), c = C(i,k): the three products ac, ba, cb are equal as TL_n vectors (to 1e-20), while ab, bc, ca are each different. This is the triangle relation of the dual braid presentation, one relation per face.
- **R2 (P1b held).** On the fresh strand f the star S = C(i,f)C(j,f)C(k,f) equals, exactly, C(i,j)C(i,k)C(i,f) (and equivalent forms: any of 3 corner choices times the 2-edge products of the triangle, edges first or fresh first). In group terms S = (two edges of the triangle)(one fresh crossing).
- **P1c held.** Appending `S · (two-edge word)^-1` to the edge word gives tau ratio 0.612688037146 = z_D at every face of A = 3, 4, 5 (identical to the lone fresh crossing). Appending S alone gives 0.709034 at A = 3 (not z_D). So the star's e = 0.70 / 0.51 / 0.48 (this probe reproduces PR 12264: 0.7019, 0.5102, 0.4801) is z_D times the trace of two more edge crossings.
- **P1d held.** Cancelling with the full three-edge Delta word instead, `S · D^-1`: e = 2.246 (A = 3), 1.130 (A = 4), 1.042 / 1.168 (A = 5, face letters before / after). Not 1, and order dependent at A = 5.
- **P1e held.** Cancelling needs two distinct edge letters per face. Edges: 3, 6, 8, 11, 14, 18; triangles: 1, 4, 5, 8, 10, 14 (A = 3..8). 2 n_t <= n_e only at A = 3. At A = 4, 5 (and by the counts at 6..8) the production word does not have two private letters per face.
- **In-place A = 3:** tau(star)/tau(D) = 0.3328 = 0.543 z_D, so replacing the Delta by the star is not a z_D move either (D carries three edges, the star only accounts for two).

Reading: Y-Delta does give a geometric reason for **"one fresh crossing"**, but with a price: the face's one crossing is bought with two of its own edges. That is a statement about a *vertex* stabilisation (strand f joined to i, j, k), the 1-3 Pachner picture, in which the new vertex also brings three new edges. It does not say a face on an existing complex is one crossing.

## Candidate 2: face as a relation (RIII), no letter (P2 held, and it points the other way)
Because the three products ac, ba, cb are the same vector, tau of any edge word is unchanged by rewriting one into another: the face as a relation contributes the factor **1**, i.e. exponent 0, not z_D. So this candidate does not support e = 1; it supports "triangles add no crossing" (PR 12245).

## Candidate 3: Pachner cell counting (P3 held)
L = ln|tau(W_e)| / ln z_D for the vertex-only edge word, A = 3..8: 0.7540, 1.4559, 2.7660, 3.2509, 2.6471, 3.7371 (all tau > 0). No integer combination a n_e + b n_t + c A, |a|,|b|,|c| <= 2, matches all six to 1e-6 (none found; not even n_e or n_t). One 1-3 move on a triangle (A = 3, n = 4), appending the three new edges as a star: tau(D S)/tau(D) = 0.7090, versus z_D = 0.6127 for a lone crossing. The star version carries the two extra edge letters (R2); the move changes n_e by 3 and n_t by 2 and the trace does not follow either count. Tait-word counts still do not separate n_e from n_t.

## Failed predictions
None failed. P2 is nearly a corollary of R1 (equal vectors have equal traces), so it adds no independent evidence. P1b's exact form (which two edges, in which order) was not predicted in advance; the search found it.

## What this does and does not give
- Scope (a), established: (i) the star = fresh crossing times two edges, exactly; (ii) the face relation is the BKL triangle relation and carries weight 1; (iii) the Tait-word trace is not a function of (n_e, n_t, A) with small integer coefficients.
- Not established: that the exponent n_t / n_e is wrong or right. The lone-crossing per face stays an assumption; the new observation is that the assumption is equivalent to "each face consumes two edge letters", which the shared-edge counting contradicts for A >= 4.
- No class to state: nothing derived e = 1, so no Lean class is proposed beyond `EdgeShareIsMarkovPowerOfCellsUncapped`, whose hypothesis is unchanged. No Lean was compiled (not needed).
- Possible next step, not taken: a weighted version where each shared edge's letter is split among its faces (this is what the edge-share exponent n_t/n_e looks like as an assignment), tested for whether the split reproduces z_D^(n_t/n_e); that is a fit-like route unless the split is derived, so I did not run it.
- Not tested: A = 6..8 with a fresh strand per triangle (14..22 strands, dense TL infeasible).
