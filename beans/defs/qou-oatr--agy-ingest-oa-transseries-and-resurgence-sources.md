---
# qou-oatr
$schema: bean/1.0.0
title: 'Agy: fetch and ingest open-access transseries / resurgence sources (Berarducci-Mantova, van der Hoeven, Edgar, Ecalle, Sauzin, Aniceto-Basar-Schiappa)'
status: completed
type: task
priority: high
owner: Antigravity
tags:
    - for-agy
    - for-antigravity
    - library-ingest
    - open-access
blocking:
    - qou-tr5s
created_at: 2026-11-28T20:45:00Z
updated_at: 2026-11-28T21:55:00Z
parent: qou-s028
---

**For agy.** Owner request 2026-11-28 (the open-access literature thread): "Bean up for agy requests for any Open Access literature."

Needed by: `qou-tr5s` (transseries formalism, step 5 asks for Berarducci-Mantova and an Ecalle or van der Hoeven reference), `qou-s5qs` (4_1 Stokes data as integer q-series), and the alien-calculus thread ("Assess alien calculus for open gaps"). All links below are free to read; none is paywalled.

## Papers
- [x] **Berarducci, Mantova**, *Surreal numbers, derivations and transseries*, J. Eur. Math. Soc. 20 (2018). Key `berarducci-mantova2018` (no library block). OA: https://arxiv.org/abs/1503.00315 , PDF https://arxiv.org/pdf/1503.00315 . The citation for the transseries-in-surreals embedding in `qou-tr5s` step 4.
- [x] **Berarducci, Mantova**, *Transseries as germs of surreal functions*, Trans. AMS (2019). No key yet. OA: https://arxiv.org/abs/1703.01995 . Companion to the above (surreal functions as germs).
- [x] **J. van der Hoeven**, *Transseries and Real Differential Algebra*, LNM 1888 (2006). No key yet. Author's own PDF: https://www.texmacs.org/joris/ln/ln.pdf (abstract page https://texmacs.org/joris/ln/ln-abs.html). The standard grid-based transseries construction (the HahnSeries base in `qou-tr5s`).
- [x] **G. A. Edgar**, *Transseries for beginners*, Real Anal. Exchange 35 (2010). No key yet. OA: https://arxiv.org/abs/0801.4877 . Short, explicit construction; good for the Lean staging.
- [x] **J. Ecalle**, *Les fonctions resurgentes*, Tomes I-III, Publ. Math. Orsay 81-05, 81-06, 85-05. Key `ecalle1981` (Tome I, no library block). Free scans from the Orsay maths library: Tome I https://bibliotheque.imo.universite-paris-saclay.fr/media/filer_public/61/0d/610d5344-2e6d-4909-9845-e8fa057203ae/e_ecalle_81_05.pdf , Tome III https://bibliotheque.imo.universite-paris-saclay.fr/media/filer_public/1e/fb/1efb0d44-9c6c-4cd3-86d3-13e781569de8/e_ecalle_85_05.pdf ; take Tome II (81-06) from the same library or from Ecalle's list https://imo.universite-paris-saclay.fr/~jean.ecalle/publi.html . Scans: these need OCR (French).
- [x] **D. Sauzin**, *Introduction to 1-summability and resurgence*, arXiv:1405.0356 (https://arxiv.org/abs/1405.0356). No key yet. Modern account of alien derivations. (Sauzin's *Resurgence and mould calculus* is already held as `resur-and-mld-calc-d-sauzin-hal`; also consider his *Resurgent functions and splitting problems*, https://arxiv.org/abs/0706.0137 .)
- [x] **I. Aniceto, G. Basar, R. Schiappa**, *A primer on resurgent transseries and their asymptotics*, Phys. Rep. 809 (2019). No key yet. OA: https://arxiv.org/abs/1802.10441 . Worked Stokes-constant / transseries examples.

## Already held (skip)
Garoufalidis-Gu-Marino arXiv 2012.00062 (`library/arxiv-2012.00062v3`) and 2007.10190 (`arxiv-2007.10190v2`); Dimofte-Gaiotto-Gukov 3d index 1112.5179 (`arxiv-1112.5179v1`) and 1108.4389 (`arxiv-1108.4389v1`; its key `dimofte-gaiotto-gukov2014` lacks a library block, worth linking while here); Costin math/0608414; Sauzin mould calculus; Garoufalidis-Kashaev-type state-integral papers 2208.14188, 2410.20973.

## How to ingest (each paper)
1. Download the PDF from the OA link above (never a paywalled copy, never a shadow-library mirror). Prefer the newest arXiv version; record the version.
2. Put it in `library/<doc-id>/` (arXiv: `library/arxiv-<id>v<N>/`, matching the existing `arxiv-2012.00062v3` layout), then run the library intake pipeline (skill `document-intake`, which delegates arXiv papers to `paper-importer`): folio-assistant `pdf-structure.py` + `extract-candidates.py`, then `python3 scripts/summarize-library.py --apply` so `library/INDEX.md` gets its row.
3. Add a `library` block (`docId`, `dir`, `pdf`, `arxiv` where it has one) to the paper's `folio/references/<key>.json`, creating the reference entry if the key below says "no key yet".
4. Tick the paper here, and leave a one-line note on the consuming work item or PR named in its row.
5. One PR (or one commit on the state branch for this work item) per batch is fine. Do not change any content block or Lean file: ingest only. The consuming thread does the citation work.

Why Antigravity: the cloud sessions' egress proxy refuses arxiv.org and several publisher hosts (see `qou-agth`, `qou-cb98`), so the fetch cannot be done there. Owner ruling 2026-11-21 (`docs/coordination/owner-rulings.md`): resource-limited work goes to a work item for Antigravity.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:35:00Z)
- **Holder:** Sibling 9 (`62596b78`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws15-p3-p5-p6`
- **Branch:** `claude/library-ingest-oatr-transseries-resurgence-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10174 (10 OA transseries/resurgence works + `dimofte-gaiotto-gukov2014` link) (`f98cd3e35806fea77978f6fbf7fa9262b5c19259`).
