# This paper's Lean: Accurate evaluation of molecular potential energy functions through vibrational quantum defect analysis

**Haikel Jelassi, Ridha Horchani, Amira Zaouak.** *Accurate evaluation of molecular potential energy functions through vibrational quantum defect analysis.* Springer Nature (Scientific Reports 15:36305), doi:10.1038/s41598-025-20295-0. Source: <https://doi.org/10.1038/s41598-025-20295-0>.

Library entry: [`library/jelassi2025-scirep-s41598-025-20295-0/`](../../../library/jelassi2025-scirep-s41598-025-20295-0/) (referenced entry, fair use; copy in litlfred/qou-private). Reference key `jelassi2025`. Serves: anharmonic vibrational ladder (bean qou-zf3c, PR #13600). Relevance: **supporting**.

Attribution: statements below are short paraphrases in this folio's words, with locators; read the source for the exact text.

## Why it is here

Vibrational quantum defect (VQD) test: from measured RKR levels, compute delta(v) by inverting each model's closed-form level formula, and plot delta against energy; a good potential gives a flat delta. Applied to Morse, improved Manning-Rosen, improved Poschl-Teller and Tietz-Hua for Li2, Na2, K2, Cs2 and CO. A cheap, parameter-free diagnostic of a ladder's shape that the anharmonic-ladder thread can run on its braid-derived Morse ladder against H2 levels; the potentials it compares are all fitted.

## Results and their Lean

| Locator | Result (paraphrase) | Evidence | Lean in qou |
|---|---|---|---|
| Method section | Vibrational quantum defect: write the model's level formula as E(v + delta) and solve for the non-integer shift delta(v) that reproduces each measured level. | analytic-derivation | none (not a formalisation target). A comparison procedure, not a theorem. |
| Results and Conclusion | For the dimers studied, models with more adjustable parameters (Tietz-Hua) give the flattest VQD; Morse and improved Poschl-Teller agree closely for ground states. | empirical-measurement | none (not a formalisation target). Comparison only. |

## Related Lean

None formalises this paper. Bears on: `twistLadder_shape` (PR #13600): an exact Morse level formula, so the VQD inversion E(v+delta) is solvable in closed form for it.

Measured and computed numbers from this paper are comparison targets only: they never enter a formal proof.
