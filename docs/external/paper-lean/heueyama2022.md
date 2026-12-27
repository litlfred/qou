# This paper's Lean: Twisted Segre products

**Ji-Wei He, Kenta Ueyama.** *Twisted Segre products.* arXiv:2111.04245v3 (2022-08-04). Source: <https://arxiv.org/abs/2111.04245>.

Library entry: [`library/arxiv-2111.04245v3/`](../../../library/arxiv-2111.04245v3/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `heueyama2022`. Serves: colour / strand-ring work (colours epic qou-zfe1). Relevance: **core**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Twisted Segre product A o_psi B of graded algebras by a twisting map. If A and B are noetherian Koszul AS-regular and the product is noetherian, it is a noncommutative graded isolated singularity; for k[u,v] and k[x,y] with a diagonal twist it is a noncommutative quadric surface. This is the source behind PR 15650, which proved the coloured strand ring (a twisted Segre product) noetherian.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Thm. 1.2 (Thm. 4.16) | Noetherian Koszul AS-regular A, B and a twisting map psi with A o_psi B noetherian give a noncommutative graded isolated singularity. | deductive-proof | none yet; formalisation candidate. Already used by PR 15650; cite this key. |
| Thm. 1.4 (Thm. 6.4(ii)) | For A = k[u,v], B = k[x,y] and a diagonal twisting map, A o_psi B is a noncommutative quadric surface, hence noetherian. | deductive-proof | none yet; formalisation candidate. Algebraic; the case closest to QOU's coloured strand ring. |
| Thm. 1.5 (Cor. 6.12) | The stable category of graded maximal Cohen-Macaulay modules over that quadric is computed explicitly. | deductive-proof | none (not a formalisation target). Background. |

## Related Lean

Used by PR 15650 (coloured strand ring noetherian, merged). This key gives that proof its source.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
