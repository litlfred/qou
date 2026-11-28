---
# qou-oacl
$schema: bean/1.0.0
title: 'Agy: fetch and ingest open-access coloured link-invariant sources (Murakami-Murakami 2001, Kuperberg sl3 spiders)'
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
    - qou-g71v
created_at: 2026-11-28T20:45:00Z
updated_at: 2026-11-28T21:55:00Z
parent: qou-s028
---

**For agy.** Owner request 2026-11-28 (the open-access literature thread).

Needed by: the n-p thread ("Split n from p with a coloured invariant"), which is testing coloured (sl2 and sl3) Markov-invariant traces on the n and p words, and work item `qou-g71v` (Murakami-Murakami is cited 63 times and is not held).

## Papers
- [x] **H. Murakami, J. Murakami**, *The colored Jones polynomials and the simplicial volume of a knot*, Acta Math. 186 (2001) 85-104, DOI 10.1007/BF02392716. Key `murakami-murakami2001` (no library block). OA: https://arxiv.org/abs/math/9905075 . Hand back to `qou-g71v` to check its locators.
- [x] **G. Kuperberg**, *Spiders for rank 2 Lie algebras*, Comm. Math. Phys. 180 (1996). No key yet. OA: https://arxiv.org/abs/q-alg/9712003 . The sl3 (A2) web calculus, for the sl3 coloured check in the n-p thread (item 3 of its shortlist).

## No open-access copy found (not filed)
- J. Milnor, *Link groups*, Ann. of Math. 59 (1954) (the mu-bar invariants).

## Already held (skip)
Habiro math/0605314; the colored-Jones / HOMFLY / BMW papers in `library/INDEX.md` (24 colored-Jones rows). Bring's-surface Hodge and period sources are all held: Riera-Rodriguez PJM 154 (`pjm-v154-n1-p09-s`), Braden-Northover SIGMA 8 (2012) 065 (`sigma12-065`), *Bring's curve: old and new* (`s40879-023-00706-0`), Hecke-Farey coordinates 2402.08782.

## How to ingest (each paper)
1. Download the PDF from the OA link above (never a paywalled copy, never a shadow-library mirror). Prefer the newest arXiv version; record the version.
2. Put it in `library/<doc-id>/` (arXiv: `library/arxiv-<id>v<N>/`, matching the existing `arxiv-2012.00062v3` layout), then run the library intake pipeline (skill `document-intake`, which delegates arXiv papers to `paper-importer`): folio-assistant `pdf-structure.py` + `extract-candidates.py`, then `python3 scripts/summarize-library.py --apply` so `library/INDEX.md` gets its row.
3. Add a `library` block (`docId`, `dir`, `pdf`, `arxiv` where it has one) to the paper's `folio/references/<key>.json`, creating the reference entry if the key below says "no key yet".
4. Tick the paper here, and leave a one-line note on the consuming work item or PR named in its row.
5. One PR (or one commit on the state branch for this work item) per batch is fine. Do not change any content block or Lean file: ingest only. The consuming thread does the citation work.

Why Antigravity: the cloud sessions' egress proxy refuses arxiv.org and several publisher hosts (see `qou-agth`, `qou-cb98`), so the fetch cannot be done there. Owner ruling 2026-11-21 (`docs/coordination/owner-rulings.md`): resource-limited work goes to a work item for Antigravity.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:35:00Z)
- **Holder:** Sibling 3 (`aff53963`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/main-base`
- **Branch:** `claude/library-ingest-oacl-coloured-invariants-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10170 (`arxiv-math-9905075v2` `murakami-murakami2001` & `arxiv-q-alg-9712003v1` `kuperberg1996`) (`4f8c3bc2fd20d3b8f46332ec95a667631a596479`).
