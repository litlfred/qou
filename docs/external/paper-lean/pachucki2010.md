# This paper's Lean: Born-Oppenheimer potential for H2

**Krzysztof Pachucki.** *Born-Oppenheimer potential for H2.* arXiv, arXiv:1007.0322v2. Source: <https://arxiv.org/abs/1007.0322>.

Library entry: [`library/arxiv-1007.0322v2/`](../../../library/arxiv-1007.0322v2/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `pachucki2010`. Serves: anharmonic vibrational ladder (bean qou-zf3c, PR #13600). Relevance: **core**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

The X 1Sigma_g+ Born-Oppenheimer curve of H2 to about 1e-15 over 0.1-20 a0, from analytic two-centre integrals. It is the benchmark for every ground-state H2 observable the ladder thread scores (r_e, D_e, omega_e, omega_e x_e), and it confirms numerically the Herring-Flicker exchange asymptote E_u - E_g ~ gamma R^(5/2) e^(-2R), gamma = 1.6365714602..., an exact large-R law with no fitted parameter.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Abstract; Table I, p. 9 | BO energy at r = 1.4011 a0 is -1.1744759314002167(3) hartree. | computational-simulation | none (not a formalisation target). Measured-like numerical benchmark: comparison only, never in a proof. |
| Sec. IV, p. 9 (citing Herring-Flicker 1964) | The singlet-triplet exchange splitting behaves as e^(-2r) r^(5/2) (gamma + O(r^(-1/2))) with gamma = 1.6365714602...; the fit to the 6-20 a0 data gives gamma = 1.6(1). | analytic-derivation | none yet; formalisation candidate. The asymptotic law is Herring-Flicker's (PR 134, A362), not this paper's; a Lean statement would be a named hypothesis in QOU/Transcendental. |
| Secs. II-III, pp. 3-7 | James-Coolidge basis at short range and Heitler-London-times-polynomial basis at long range, with recursions for two-centre two-electron exponential integrals. | computational-simulation | none (not a formalisation target). Method. |

## Related Lean

None formalises this paper. Bears on: `twistLadder_shape` and `twistLadder_secondDiff` in `QOU/Molecular/VibrationalLadder.lean` (PR #13600), whose Morse-shape ladder this BO curve benchmarks.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
