# The vertex operator on the tower graph (2026-12-10)

Owner, verbatim (2026-12-10): *"And then we need to show that it operates on the tower graph."*
Card answers: *"Re-type via E_n (Recommended)"*; *"Join A and B by a conjecture"*, *"B: Kron tower
with defect"*, *"A: Bratteli path action"*; note *"i thought we already had vertex operators working
on q^k-interaction tower od particle exchange. check corpus"*.

## Literature checked

- `scripts/library-question-scan.py "vertex operator acting on paths of Bratteli diagram fusion graph
  tower Kron reduction"`. Top hits, each with a verdict:
  - goodman-delaharpe-jones1989 (held): Bratteli diagrams, basic construction, Markov trace as the
    Perron–Frobenius vertex weight. On point; cited for A and for the general-n route of the conjecture.
  - dorfler-bullo2013 (held): Kron reduction is the Schur complement. Cited for B.
  - vonneumann2015, erlijman-wenzl: background only.
  - arxiv-1107.5588 (dimers), arxiv-1203.1256 (Kenyon Laplacian): not about vertex operators.
- Outside the library:
  - Foda, Jimbo, Miwa, Miki and Nakayashiki, *Vertex operators in solvable lattice models*,
    hep-th/9305100: vertex operators on RSOS height-path spaces, with sector i → i ± 1 and a
    corner-transfer-matrix grading. This is the nearest published picture of a vertex operator on
    a path graph. It works over U_q(ŝl₂) at level k, not the QOU Hecke tower, and is not cited as
    a proof.
  - Frenkel–Reshetikhin and Davies–Foda–Jimbo–Miwa–Nakayashiki: q-vertex operators as
    intertwiners.
  - Lam–Yamada–Yamauchi, math/0403010: a McKay E₈ VOA, not an action on a graph.
  - Frenkel–Lepowsky–Meurman, Kac, Frenkel–Ben-Zvi: VOA axioms, with no graph action. Recalled
    from memory, not fetched.
  - Nothing found states a vertex operator acting on a Kron (Schur-complement) tower.

## Corpus check (owner's "q^k-interaction tower of particle exchange")

Grep terms: interaction tower, exchange tower, particle exchange, q^k, exchange current,
photon vertex, Kron–Schur, star–mesh, colour tower, fusion tower, M-tower, mass tower, Sweedler,
K[2, K[3, SM-36 rows 30–32, brane/jet tower, and "vertex operator" together with
tower/ladder/exchange. Searched the content blocks, `lean/QOU`, `MathlibExt`, `beans/defs`,
`docs/audits` and `fsh-guts`. `corpus_search` (path 0) was not run, because the MCP server and its
CLI need the session-start mount, which this session did not run.

| Found | What it states | Relation |
|---|---|---|
| `rem:colour-tower-ladder` (`MathlibExt/Electrical/LadderContinuedFraction.lean`) | The colour tower (quantum dimensions [k+1], scale q^k) is a Kron/star–mesh ladder | The q^k tower as a Kron tower. It has no vertex operator |
| `prop:mtower-framed-colour-tower` (`QOU.MTower.RibbonBondColour`) | A bond letter aσ+bσ⁻¹ inserted at colour k multiplies by β_k/[k+1], with β_k = aθ_k + bθ_k⁻¹ | The vertex-level (twist) shadow of an R-matrix insertion on the exchange tower |
| `MathlibExt/Electrical/MarkovKron.lean`, `MarkovKronLadder.lean` | The conditional expectation commutes with Kron elimination through old strands; a new-strand pivot gives a defect ∝ q⁴+q²+1; `ladder_step`; spectral weights | B in substance, already compiled. Not cited by any block before this PR |
| `prop:tl-bratteli-walk`, `prop:wedderburn-bratteli-recursion`, `prop:hoefsmit-seminormal-form` | The Bratteli graph, its Markov weights, and the path representation (which has fractions) | The ingredients of A |
| SM-36 rows 30–32 (`prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`) | Arity-2 and arity-3 Kron–Schur couplings | Exchange as Schur complement. It has no vertex operator |
| `prop:vertex-algebra-relations`, `rem:categorical-transfer-matrix-properties`, `rem:vertex-operator-dictionary` | A presentation of the vertex algebra, insertion points, and a dictionary | No tower-graph action |

Verdict: no block stated that the vertex operator acts on a tower graph. B was mostly present in
uncited Lean.

## Candidate statements, and what was written

0. Definition defect. `a_m = tr_M(Ř_(a) z^m)` is a scalar. It is re-typed through E_n in PR #13373
   (`QOU/QuantumObservableUniverses/VertexOperatorModes.lean`).
1. **A**, `prop:vertex-operator-path-action`, proved. Modes are left multiplications by
   E_n(aσ_n^m), so they act on every path (cell) module and keep the level. The level-one edge
   weights [3]/[2]² and 1/[2]² are the spectral weights of the new strand.
2. **B**, `prop:vertex-operator-kron-tower`, proved. The zero mode commutes with Kron elimination
   through the old strands. A new-strand pivot gives the defect Δ⁻¹b²(1+hz−z²), which equals
   (q⁴+q²+1)/(q²+1)² times b²/Δ at the Jones–Ocneanu value.
3. **Join**, `conj:vertex-operator-tower-graph`, conjectured; tracking bean `qou-vtg1`. For
   commuting new-strand pivots, E_n(e_μ α⁻¹) is the Kron reduction of the Bratteli star at μ with
   conductances y_λ/y_μ. It is proved at n = 1.

## Obstruction

For n ≥ 2, σ_n does not commute with H_n, so it does not act by a scalar on Bratteli edges. Its
traced inverse is block-independent (E_n(σ_n) = z), while the edge ratios y_λ/y_μ =
[d±1]/([2][d]) depend on μ. The two agree only at d = 2, which is the level-one vertex. The
literature route for commuting pivots (E_n(e_λ) = Σ (y_λ/y_μ) e_μ) needs the semisimple Wedderburn
split of H_n at generic q. Ring-first Lean would carry that split as a named hypothesis
(`qou-lean-rules` §7c).

Constraints kept: the weights are quantum dimensions; nothing assumes that modes commute with each
other or with 6j data; G = Aut^⊗(τ) is not pulled back to the aether; the Lean is ring-first (T2)
and has no fractions.
