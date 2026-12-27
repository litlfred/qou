# This paper's Lean: Exact canonical occupation numbers in a Fermi gas with finite level spacing and a q-analog of Fermi-Dirac distribution

**Vyacheslavs Kashcheyevs.** *Exact canonical occupation numbers in a Fermi gas with finite level spacing and a q-analog of Fermi-Dirac distribution.* arXiv:1110.6264v1 (2011-10-28). Source: <https://arxiv.org/abs/1110.6264>.

Library entry: [`library/arxiv-1110.6264v1/`](../../../library/arxiv-1110.6264v1/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `kashcheyevs2011`. Serves: nuclear shell filling at fixed nucleon number. Relevance: **supporting**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Canonical (fixed n) occupation numbers from generating functions and cumulants: a recursion for Z_n and an explicit formula for occupations through the one-body partition function at n temperatures. For an equidistant spectrum the answer is in q-polynomials (q = e^{-beta delta}) and a Rogers-Ramanujan partial theta function: a q-analogue of Fermi-Dirac. A ready-made q-series reading of shell filling at fixed particle number.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Sec. 2 | Recursion for the canonical partition function and a closed formula for occupation numbers in terms of Z_1 at the temperatures beta, 2beta, ..., n beta. | analytic-derivation | none yet; formalisation candidate. Symmetric-function identity; algebraic. |
| Sec. 3 | For equidistant non-degenerate levels Z_n is a q-binomial-type product and the occupations are q-polynomials with a partial theta function: a q-deformed Fermi-Dirac law. | analytic-derivation | none yet; formalisation candidate. The equidistant Z_n is the Gaussian-binomial generating function for strict partitions; Lean-able over a commutative ring in q. |
| Sec. 4 | The deviation from Fermi-Dirac reads as a particle-hole gap in the chemical potential, with extra correlations when temperature is comparable to the spacing. | analytic-derivation | none (not a formalisation target). Interpretation. |

## Related Lean

Candidate: the equidistant-spectrum Z_n as a Gaussian-binomial generating function over a commutative ring in q.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
