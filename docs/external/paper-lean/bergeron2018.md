# This paper's Lean: SU_q(3) corepresentations and bivariate q-Krawtchouk polynomials

**Geoffroy Bergeron, Erik Koelink, Luc Vinet.** *SU_q(3) corepresentations and bivariate q-Krawtchouk polynomials.* arXiv:1811.02065v1 (2018-11-05). Source: <https://arxiv.org/abs/1811.02065>.

Library entry: [`library/arxiv-1811.02065v1/`](../../../library/arxiv-1811.02065v1/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `bergeron2018`. Serves: colour / strand-ring work (colours epic qou-zfe1). Relevance: **supporting**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Matrix elements of the unitary SU_q(3) corepresentations on q-symmetric powers of the natural representation are bivariate q-Krawtchouk polynomials. A quantum-group reading of a two-variable q-orthogonal family, next to QOU's colour SU_q(3) sector and its q-Askey spectrum work (PR 15579).

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Thm. 2 | The corepresentation of SU_q(3) on the degree-N q-symmetric power of the natural corepresentation is unitary. | deductive-proof | none yet; formalisation candidate. Algebraic over the Hopf algebra C_q[SU(3)]; a Lean statement over a commutative ring with q invertible is plausible. |
| Prop. 1, Props. 2-3 | Its matrix elements are bivariate q-Krawtchouk polynomials; evaluated in elementary representations they act as shift operators, giving the polynomials' recurrence and difference relations. | deductive-proof | none yet; formalisation candidate. Finite polynomial identities; Lean-able case by case. |

## Related Lean

Bears on the q-Askey spectrum on the quantum plane (PR 15579).

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
