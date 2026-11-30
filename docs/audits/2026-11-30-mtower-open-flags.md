# Mass-tower open flags → text → work items (F9, 2026-11-30)

Owner directive, verbatim: *"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items."*
Source list: `docs/audits/2026-11-30-mtower-open-questions.md` (Q1–Q13) plus the day's results. No mathematical statement was changed.

| flag | acknowledged in (block, PR) | bean |
|---|---|---|
| colour-level combination not forced (w_k a named choice; F12c #10539) | def:mass-tower-colour-fidelity item 3 (#10538) | qou-2y6k (new) |
| vacuum form open (F vs S/D; F10i #10532) | def:mass-tower-colour-fidelity item 4 (#10538) | qou-wfiy (new) |
| MeV scale chosen (Q_β(n), CAL-2; E₀, m_e unscored) | def:mass-tower-colour-fidelity open list (#10538) | qou-6tos (new) |
| slot-functional choices: (a) levels = one-strand framings, (S2) exclusion / fugacity sign (#10543) | rem:mtower-derivation-gap item 1; conj:mtower-verma-origin note (#10541) | qou-uptl (new) |
| orientation (v), particle/hole | rem:mtower-derivation-gap item 2 (main) | qou-uptl (may coincide with S2) |
| Jones–Wenzl general-k bar invariance is prose (now Lean in F8 #10546, `QOU.MTower.JonesWenzlBar.bar_jw`; cite once merged) | prop:mtower-radial-trace-log (#10541) | qou-qqyw (new; closed by #10546 on merge) |
| binding under-predicted; derived couplers fail the ratio test (under re-verification); paused (F10j #10537, F10j(b) #10540; audit Q1) | rem:mass-tower-colour-fidelity-vs-endomorphism (#10538) | qou-splp (existing, note appended) |
| adjacent-chain coupler fixes the binding ratios by the bond count, by construction (#10540 numbers under re-verification) | rem:mass-tower-colour-fidelity-vs-endomorphism (#10538) | qou-nyo9 (new) |
| flag dependence of the 𝔨⊕𝔭 split | prop:photon-cartan-split (#10535, already in text) | qou-ug27 (new) |
| missing critical planar graph for the massive Kenyon chain | prop:colour-ladder-massive-kenyon-chain (#10536, F3c; text proposed to the lead, not edited by F9) | qou-mx0b (new) |
| colour recurrence / tower tail (Q8) | rem:mtower-derivation-gap items (main) | qou-mtrc (existing) |
| descended-level-zero proof | conj:descended-level-zero (main) | qou-3d49 (existing) |
| two-term form vs derived form | conj:mass-endomorphism-tower note (this PR) | qou-splp, qou-mfx2 |
| braid-closure geometry (#10531, F7) | not swept by F9: no flag found in the list for it; F7 owns the block | — |

Beans pushed to `origin/cat/cat-harness/beans` (5c320bdbf, 53b35691c), all children of epic qou-mfx2.
