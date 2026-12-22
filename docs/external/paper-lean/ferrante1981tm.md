# This paper's Lean: Universal Binding Energy Relations in Metallic Adhesion

**J. Ferrante, J. R. Smith, J. H. Rose.** *Universal Binding Energy Relations in Metallic Adhesion.* NASA Lewis Research Center, NASA-TM-82706 (NTRS 19820003310). Source: <https://ntrs.nasa.gov/citations/19820003310>.

Library entry: [`library/nasa-tm-82706/`](../../../library/nasa-tm-82706/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `ferrante1981tm`. Serves: anharmonic vibrational ladder (bean qou-zf3c, PR #13600). Relevance: **supporting**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

First statement of the universal binding-energy relation (UBER): adhesive energies of Al, Zn, Mg, Na contacts collapse, after scaling energy by its maximum and length by a Thomas-Fermi screening length, onto E*(a*) = -(1 + beta a*) e^(-beta a*). That is the Rydberg function the ladder thread tested in R14.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Abstract and scaling section | Scaled adhesive energy E*(a*) = -(1 + beta a*) exp(-beta a*), with E* = E/|E_min| and a* = (a - a_m)/l a scaled separation; beta is fitted. | analytic-derivation | none yet; formalisation candidate. The function's shape facts (minimum -1 at a* = 0, curvature beta^2, inflection at a* = 1/beta) are pure analysis and Lean-able in QOU/Transcendental; beta is fitted and stays out. |

## Related Lean

None yet. Candidate (needs Carl's tap, math PR): shape lemmas for E*(a) = -(1+a)e^(-a) in `QOU/Transcendental/` (E*' = a e^(-a), minimum -1 at 0, inflection at a = 1).

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
