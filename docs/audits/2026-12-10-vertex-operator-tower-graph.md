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

## Dec 11: the joining statement at every level, under one named hypothesis

Lean: `QOU/QuantumObservableUniverses/VertexOperatorTowerStar.lean` (ring-first, no division, no
sorry; axioms ⊆ {propext, Quot.sound}).

The argument is the literature route made explicit. Write `f_λ` for the central idempotents of
`H_{n+1}` and `e_μ` for a central idempotent of `H_n`.

1. `pivot_on_block`: a pivot `α = a + bJ`, with `J` commuting with `H_n` and acting on the block
   `e_μ f_λ` by `κ_{μλ}`, commutes with that block and acts on it by `Δ_{μλ} = a + bκ_{μλ}`.
2. `block_pivot_inverse`: so `e_μ f_λ α⁻¹ = Δ_{μλ}⁻¹ e_μ f_λ`.
3. `expect_central_commutes`: `E_n(f_λ)` commutes with all of `H_n` (bimodule property only).
4. `edge_weight_exists`: under the named hypothesis `BlockCentreScalar` (a central element cut
   down by `e_μ` is a scalar multiple of `e_μ`; Schur's lemma for the centre of a simple block),
   `E_n(e_μ f_λ) = w_{μλ} e_μ`.
5. `star_formula`: summing over `λ` with `Σ f_λ = 1` gives
   `E_n(e_μ α⁻¹) = (Σ_λ Δ_{μλ}⁻¹ w_{μλ}) e_μ`.
6. `edge_weight_trace`, `edge_weight_mul_markov`: if the trace is compatible (`τ ∘ E_n = τ`) and
   takes the Markov values `τ(e_μ) = d_μ y_μ`, `τ(e_μ f_λ) = d_μ y_λ` (multiplicity-free
   branching), then `w_{μλ} y_μ = y_λ`, so `w_{μλ} = y_λ / y_μ`.

What stays assumed, all of it standard for the Hecke tower at generic `q` (Wenzl 1988;
Goodman–de la Harpe–Jones 1989 §2.7–2.9): the split semisimple block decomposition
(`BlockCentreScalar`, the `f_λ`), the conditional expectation as a trace-compatible bimodule map,
and the Markov values on blocks. No value of `q` enters, and no measured value enters. With these
hypotheses the conjecture's display is a theorem; promoting the block to a conditional proposition
is a restatement and waits for the owner's card.

### BlockCentreScalar discharged from matrix units

`blockCentreScalar_of_matrixUnits`: if a central idempotent `e` of `H_n` has its corner
`e H_n e` spanned by a system of matrix units `u_{ij}` (`u_{ij} u_{ln} = δ_{jl} u_{in}`,
`e = Σ u_{ii}`), then `BlockCentreScalar` holds. Sandwiching a central `X = e z` by `u_{aa}`
and `u_{bb}` reads off its coefficients. Commuting with `u_{b0}` shows that the diagonal
coefficients agree, so `X = c_{00} e`. The proof uses no field and no linear independence. What
remains assumed for the joining statement at generic `q` is the existence of the Wedderburn matrix
units on each block (Wenzl 1988, the path idempotents), the trace-compatible expectation, and the
Markov values on blocks.

### New-strand pivots σ_n (n ≥ 2): the defect in closed form

The Hecke relation `σ² = hσ + 1` gives `(a + bσ)⁻¹ = N⁻¹((a + bh) − bσ)` with
`N = a² + abh − b² = (a + bq)(a − bq⁻¹)` (`newStrand_pivot_inverse`). With the Markov property
`E_n(xσ_n) = z x`, the traced inverse is `N⁻¹(a + bh − bz)` times `x`, the same on every block
(`newStrand_traced_inverse`). The star value on block μ, with leaf pivots `Δ₊ = a + bq`,
`Δ₋ = a − bq⁻¹` and edge weights `w₊ + w₋ = 1`, differs from it by exactly
`N⁻¹ b ((q + q⁻¹) w₊ − (z + q⁻¹))` (`newStrand_star_defect`, a polynomial identity). So the star
formula holds for σ_n on a block iff `(q + q⁻¹) w_{μ,+} = z + q⁻¹`. At the Jones–Ocneanu value
this says `w_{μ,+} = [3]/[2]²`, the level-one weight. Since `w_{μ,+} = [d+1]/([2][d])` on the
two-row block with `d − 1` the difference of row lengths, this holds only at `d = 2`. That is the
obstruction of the section above, now with the exact size of the defect on every block.
