---
# qou-oamr
$schema: bean/1.0.0
title: 'Agy: fetch and ingest open-access papers with measured or calculated resonance numbers (materials survey: biomolecules, quartz, NV, transmons, circuit QED, spin qubits, oscillators)'
status: completed
type: task
priority: normal
owner: Antigravity
tags:
    - for-agy
    - for-antigravity
    - library-ingest
    - open-access
created_at: 2026-11-28T20:55:00Z
updated_at: 2026-11-28T21:55:00Z
parent: qou-s028
---

**For agy.** Companion to `qou-oars` (theory of resonance). Owner request 2026-11-28 ("Bean it up for anti-gravity retrieve and ingest"), list from the owner's materials-with-measured-resonance survey, `/mnt/project-files/crystal-photon-collision/materials-survey.md`, sent by the thread "Prove coherent q-tower structure survives collisions". The owner's bar: only papers that report measured or calculated resonance numbers. These are reference data for that thread; they never enter a formal proof.

## Papers
- [x] **Babcock et al.** (2024), tryptophan superradiance in protein networks. OA: https://pmc.ncbi.nlm.nih.gov/articles/PMC11075083/ ; arXiv https://arxiv.org/abs/2302.01469 .
- [x] **M. Tegmark** (2000), *Importance of quantum decoherence in brain processes*, Phys. Rev. E 61. OA: https://arxiv.org/abs/quant-ph/9907009 .
- [x] **M. Goryachev et al.** (2012), *Extremely low-loss acoustic phonons in a quartz bulk acoustic wave resonator at millikelvin temperature*. OA: https://arxiv.org/abs/1202.4556 (title confirmed; journal ref to fill from the arXiv page).
- [x] **J. Chan et al.** (2011), *Laser cooling of a nanomechanical oscillator into its quantum ground state*, Nature 478. OA: https://arxiv.org/abs/1106.3614 .
- [x] **N. Bar-Gill et al.** (2013), *Solid-state electronic spin coherence time approaching one second*, Nat. Commun. 4. OA: https://arxiv.org/abs/1211.7094 .
- [x] **M. W. Doherty et al.** (2013), *The nitrogen-vacancy colour centre in diamond*, Phys. Rep. 528. OA: https://arxiv.org/abs/1302.3288 .
- [x] **A. P. M. Place et al.** (2021), *New material platform for superconducting transmon qubits with coherence times exceeding 0.3 milliseconds*, Nat. Commun. 12 (an open-access journal). DOI 10.1038/s41467-021-22030-5 , https://www.nature.com/articles/s41467-021-22030-5 .
- [x] **J. Koch et al.** (2007), *Charge-insensitive qubit design derived from the Cooper pair box*, Phys. Rev. A 76. OA: https://arxiv.org/abs/cond-mat/0703002 .
- [x] **A. Wallraff et al.** (2004), *Strong coupling of a single photon to a superconducting qubit using circuit QED*, Nature 431. OA: https://arxiv.org/abs/cond-mat/0407325 (id confirmed; the arXiv title reads "Circuit quantum electrodynamics: coherent coupling of a single photon to a Cooper pair box").
- [x] **A. Blais et al.** (2021), *Circuit quantum electrodynamics*, Rev. Mod. Phys. 93. OA: https://arxiv.org/abs/2005.12667 .
- [x] **M. Veldhorst et al.** (2014), *An addressable quantum dot qubit with fault-tolerant control fidelity*, Nat. Nanotech. 9. OA: https://arxiv.org/abs/1407.1950 .
- [x] **F. L. Walls** (NIST, 1995), oscillator frequency stability / Q (NIST Time and Frequency paper 1086). OA (US government work): https://tf.nist.gov/general/pdf/1086.pdf .
- [x] **Duan et al.** (2017), FMO complex electronic coherence, PNAS. OA: https://pmc.ncbi.nlm.nih.gov/articles/PMC5559008/ .
- [x] **Alberts et al.**, *Molecular Biology of the Cell*, chapter on microtubules (NCBI Bookshelf, free to read). https://www.ncbi.nlm.nih.gov/books/NBK26862/ . Ingest that one chapter only.

## Not open access (cite only, not filed)
- Xu et al. (2021), cryptochrome magnetic sensitivity, Nature 594, DOI 10.1038/s41586-021-03618-9 (paywalled; check for an author or PMC copy before ingesting, otherwise skip).

## Already held
None of the above is in `library/` (checked by arXiv id on 2026-11-28).

## How to ingest (each paper)
1. Download the PDF from the OA link above (never a paywalled copy, never a shadow-library mirror). Prefer the newest arXiv version; record the version.
2. Put it in `library/<doc-id>/` (arXiv: `library/arxiv-<id>v<N>/`, matching the existing `arxiv-2012.00062v3` layout), then run the library intake pipeline (skill `document-intake`, which delegates arXiv papers to `paper-importer`): folio-assistant `pdf-structure.py` + `extract-candidates.py`, then `python3 scripts/summarize-library.py --apply` so `library/INDEX.md` gets its row.
3. Add a `library` block (`docId`, `dir`, `pdf`, `arxiv` where it has one) to the paper's `folio/references/<key>.json`, creating the reference entry if the key below says "no key yet".
4. Tick the paper here, and leave a one-line note on the consuming work item or PR named in its row.
5. One PR (or one commit on the state branch for this work item) per batch is fine. Do not change any content block or Lean file: ingest only. The consuming thread does the citation work.

Why Antigravity: the cloud sessions' egress proxy refuses arxiv.org and several publisher hosts (see `qou-agth`, `qou-cb98`), so the fetch cannot be done there. Owner ruling 2026-11-21 (`docs/coordination/owner-rulings.md`): resource-limited work goes to a work item for Antigravity.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:35:00Z)
- **Holder:** Sibling 8 (`a508bf94`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws12-pr9180`
- **Branch:** `claude/library-ingest-oamr-measured-resonance-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10175 (14 OA measured-resonance works) (`a685b0fadc2d24b82530388d213d97b995a4e37a`).
