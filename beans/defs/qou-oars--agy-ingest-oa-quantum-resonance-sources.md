---
# qou-oars
$schema: bean/1.0.0
title: 'Agy: fetch and ingest open-access sources on how quantum resonance happens (Dyatlov-Zworski, Zworski survey, Kuchment, Joannopoulos et al., Jensen-Nenciu)'
status: completed
type: task
priority: high
owner: Antigravity
tags:
    - for-agy
    - for-antigravity
    - library-ingest
    - open-access
created_at: 2026-11-28T20:50:00Z
updated_at: 2026-11-28T21:55:00Z
parent: qou-s028
---

**For agy.** Owner request 2026-11-28: "What do we need from the on how quantum resonance happens?" then "Bean it up for anti-gravity retrieve and ingest". List supplied by the thread "Prove coherent q-tower structure survives collisions", plus the coordinator's topics (resonances as poles / Gamow states, Fermi golden rule, Floquet-Bloch, photon-lattice coupling). Open access only.

## Papers
- [x] **S. Dyatlov, M. Zworski**, *Mathematical Theory of Scattering Resonances*, AMS GSM 200 (2019). No key yet. The authors host a free draft: start at https://math.mit.edu/~dyatlov/res/ (URL given by the collisions thread, not verified from here; take the final draft PDF linked there). Resonances as poles of the meromorphically continued resolvent: the mathematician's definition.
- [x] **M. Zworski**, *Mathematical study of scattering resonances*, Bull. Math. Sci. 7 (2017). No key yet. OA: https://arxiv.org/abs/1609.03550 . Short survey of the same theory; the fallback if the book draft is gone.
- [x] **P. Kuchment**, *An overview of periodic elliptic operators*, Bull. AMS 53 (2016) 343-414. No key yet. OA: https://arxiv.org/abs/1510.00971 . Floquet-Bloch theory, band structure for periodic (crystal) operators.
- [x] **J. D. Joannopoulos, S. G. Johnson, J. N. Winn, R. D. Meade**, *Photonic Crystals: Molding the Flow of Light*, 2nd ed. (Princeton 2008). No key yet. Free PDF from the authors: http://ab-initio.mit.edu/book/ . A photon on a periodic lattice, band gaps.
- [x] **A. Jensen, G. Nenciu**, *On the Fermi golden rule: degenerate eigenvalues*. No key yet. The arXiv id math-ph/0605009 could not be confirmed; the paper is free on mp_arc as preprint 06-157: https://web.ma.utexas.edu/mp_arc-bin/mpa?yn=06-157 (and the Aalborg repository, https://vbn.aau.dk/en/publications/on-the-fermi-golden-rule-degenerate-eigenvalues ). Their companion *Fermi golden rule, threshold, resonance, exponential decay* is mp_arc 05-148: https://web.ma.utexas.edu/mp_arc-bin/mpa?yn=05-148 . Rigorous golden rule. Use the journal version's citation once found.

## No open-access copy (cite only, not filed)
- G. Breit, E. Wigner, *Capture of slow neutrons*, Phys. Rev. 49 (1936) 519.
- M. Kashiwara, *On crystal bases of the q-analogue of universal enveloping algebras*, Duke Math. J. 63 (1991) 465.

## Already held (skip)
`arxiv-math-9806163v1` (weights of Markov traces), `arxiv-0911.4494v2` (geometry of Markov traces), `arxiv-2604.05244v1` (Floquet sidebands).

## How to ingest (each paper)
1. Download the PDF from the OA link above (never a paywalled copy, never a shadow-library mirror). Prefer the newest arXiv version; record the version.
2. Put it in `library/<doc-id>/` (arXiv: `library/arxiv-<id>v<N>/`, matching the existing `arxiv-2012.00062v3` layout), then run the library intake pipeline (skill `document-intake`, which delegates arXiv papers to `paper-importer`): folio-assistant `pdf-structure.py` + `extract-candidates.py`, then `python3 scripts/summarize-library.py --apply` so `library/INDEX.md` gets its row.
3. Add a `library` block (`docId`, `dir`, `pdf`, `arxiv` where it has one) to the paper's `folio/references/<key>.json`, creating the reference entry if the key below says "no key yet".
4. Tick the paper here, and leave a one-line note on the consuming work item or PR named in its row.
5. One PR (or one commit on the state branch for this work item) per batch is fine. Do not change any content block or Lean file: ingest only. The consuming thread does the citation work.

Why Antigravity: the cloud sessions' egress proxy refuses arxiv.org and several publisher hosts (see `qou-agth`, `qou-cb98`), so the fetch cannot be done there. Owner ruling 2026-11-21 (`docs/coordination/owner-rulings.md`): resource-limited work goes to a work item for Antigravity.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:35:00Z)
- **Holder:** Sibling 14 (`8b8d6ac5`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws8-thetak-gerbes`
- **Branch:** `claude/library-ingest-oars-quantum-resonance-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10172 (6 open-access quantum resonance sources) (`81a92c378583ef1c1dd14d500b6419dfffa3c964`).
