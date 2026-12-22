# This paper's Lean: Shell corrections for finite depth potentials: Particle continuum effects

**T. Vertse, A. T. Kruppa, R. J. Liotta, W. Nazarewicz, N. Sandulescu, T. R. Werner.** *Shell corrections for finite depth potentials: Particle continuum effects.* arXiv, arXiv:nucl-th/9802014v1. Source: <https://arxiv.org/abs/nucl-th/9802014>.

Library entry: [`library/arxiv-nucl-th-9802014v1/`](../../../library/arxiv-nucl-th-9802014v1/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `vertse1998`. Serves: nuclear (Strutinsky shell term; thread 'Diagonalise the ΔN=2 deformed oscillator', bean qou-dn2m). Relevance: **core**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Shell corrections for finite-depth potentials with the continuum handled through resonances. The plateau condition of Strutinsky smoothing seldom holds for such potentials, so it proposes a new recipe for E_shell and compares it with the Wigner-Kirkwood expansion; it also recalls that Strutinsky equals Wigner-Kirkwood only under the plateau condition. That is exactly the plateau test the dn2m thread runs (orders 2/4/6, widths 1.0-1.2).

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Sec. II, eq. (8) | Plateau condition: the smoothed energy should be stationary in the smoothing width gamma; for finite-depth potentials it usually fails. | analytic-derivation | none yet; formalisation candidate. Statement about a smoothing operator; the curvature-correction (Gauss-Hermite) smoothing preserves polynomials up to degree M, which is algebraic and Lean-able. |
| Sec. II (citing earlier proofs) | Strutinsky smoothing and the Wigner-Kirkwood expansion agree when the plateau condition holds. | deductive-proof | none yet; formalisation candidate. Cited result (earlier references); named hypothesis if used. |
| Abstract | Generalised Strutinsky smoothing with continuum agrees with Wigner-Kirkwood for weakly bound nuclei near the proton drip line; deviations remain for extreme cases. | computational-simulation | none (not a formalisation target). Comparison only. |

## Related Lean

None. Candidate (math PR, needs Carl's tap): the Gauss-Hermite curvature-corrected Strutinsky smoothing reproduces every polynomial of degree at most M, an algebraic averaging lemma; the dn2m plateau tests use this smoothing.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
