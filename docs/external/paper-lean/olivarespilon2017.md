# This paper's Lean: H2+, HeH and H2: approximating potential curves, calculating rovibrational states

**Horacio Olivares-Pilón, Alexander V. Turbiner.** *H2+, HeH and H2: approximating potential curves, calculating rovibrational states.* arXiv, arXiv:1705.03608v2. Source: <https://arxiv.org/abs/1705.03608>.

Library entry: [`library/arxiv-1705.03608v2/`](../../../library/arxiv-1705.03608v2/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `olivarespilon2017`. Serves: anharmonic vibrational ladder (bean qou-zf3c, PR #13600). Relevance: **supporting**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Two-point Pade interpolations of the H2+, HeH and H2 potential curves, matching the united-atom Taylor series at small R to the multipole plus one-instanton (exchange) series at large R. The large-R gap uses the same Herring-Flicker form R^(5/2) e^(-2R). The curves are fitted (10 free parameters for the H2 gap), so they are benchmarks and a source for the two exact limits, not a derivation.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Sec. IV.A, eqs. (55)-(56), p. 25 | H2 singlet-triplet gap: Delta E(0) = E_He(2^3S) - E_He(1^1S) + 0*R + O(R^2); Delta E(R) ~ R^(5/2) e^(-2R) (eps0 + eps1/R + ...) at large R. | analytic-derivation | none yet; formalisation candidate. The two limits are exact; the interpolant (57)-(58) is fitted and must not enter a proof. |
| Sec. IV.B, eq. (60), p. 26 | Ground-state dissociation energy at small R: 2/R + E_He(1^1S) + 0*R + O(R^2) (united-atom limit). | analytic-derivation | none yet; formalisation candidate. Exact united-atom limit; Lean only as a named hypothesis. |
| Abstract; Sec. II.C | The H2+ 1s sigma_g curve holds 19 vibrational states (v, 0); 2p sigma_u holds one. | computational-simulation | none (not a formalisation target). Numerical count; benchmark only. |

## Related Lean

None. The united-atom and large-R limits would enter Lean only as named hypotheses.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
