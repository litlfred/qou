# This paper's Lean: Multilinear forms and graded algebras

**Michel Dubois-Violette.** *Multilinear forms and graded algebras.* arXiv:math/0604279v4 (2014-07-02). Source: <https://arxiv.org/abs/math/0604279>.

Library entry: [`library/arxiv-math-0604279v4/`](../../../library/arxiv-math-0604279v4/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `dubois-violette2007-multilinear`. Serves: colour / strand-ring work (colours epic qou-zfe1). Relevance: **supporting**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Connected graded algebras of finite global dimension D that are Gorenstein (and Koszul, N-homogeneous for D >= 4) are exactly the algebras A(w, N) of a twisted-cyclic preregular multilinear form w, which plays the role of a volume form (a Hochschild cycle of top degree in the quadratic case). Examples include the Yang-Mills algebra and the 4-dimensional Sklyanin algebra, with quantum-group actions. Background for AS-regular algebras in QOU's colour and strand-ring work.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Thm. 3 | In global dimension 2 the algebras are classified by nondegenerate bilinear forms b, as A = K<x_0..x_s>/(b(x_i, x_j) x_i x_j). | deductive-proof | none yet; formalisation candidate. Algebraic; Lean over a field. |
| Thm. 5 | A connected graded Gorenstein algebra of global dimension 3, finitely generated in degree 1, is A(w, N) for a 3-regular (N+1)-linear form w. | deductive-proof | none yet; formalisation candidate. Algebraic. |
| Thm. 11 | An N-homogeneous Koszul Gorenstein algebra of finite global dimension D is A(w, N) for a preregular m-linear form w, unique up to a scalar, with m = D if N = 2 and m = Np+1, D = 2p+1 if N >= 3. | deductive-proof | none yet; formalisation candidate. Algebraic. |

## Related Lean

Already cited for the colour vacuum ring (clause 4 of `def:flavoured-quantum-observable-universe`); this entry adds the library record.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
