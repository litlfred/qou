---
# qou-oagn
$schema: bean/1.0.0
title: 'Agy: fetch and ingest open-access link-genus sources for the generation-count PRs (Epstein 1966, Murasugi 1958 I-II)'
status: completed
type: task
priority: normal
owner: Antigravity
tags:
    - for-agy
    - for-antigravity
    - library-ingest
    - open-access
created_at: 2026-11-28T20:45:00Z
updated_at: 2026-11-28T21:55:00Z
parent: qou-s028
---

**For agy.** Owner request 2026-11-28 (the open-access literature thread).

Needed by: draft PRs litlfred/qou#10129 (`EssentialSeparatingLinkCount.lean`) and #10137 (`LinkAnnulusGenerationIndex.lean`), whose module docstrings cite Epstein, Farb-Margalit, Stallings, Torres, Crowell-Murasugi, Thurston and Rolfsen as unformalised pure-math inputs. None of them is in `library/`. The two below are the ones with a free copy.

## Papers
- [x] **D. B. A. Epstein**, *Curves on 2-manifolds and isotopies*, Acta Math. 115 (1966) 83-107, DOI 10.1007/BF02392204. No key yet. Acta Mathematica back issues are free on Project Euclid: https://projecteuclid.org/download/pdf_1/euclid.acta/1485889458 . Cited for §2 (disjoint essential curves, the multicurve step) in #10129.
- [x] **K. Murasugi**, *On the genus of the alternating knot I, II*, J. Math. Soc. Japan 10 (1958) 94-105 and 235-248. No key yet (`murasugi1987`/`murasugi1996` are other works). Free on J-STAGE / Project Euclid: part II https://www.jstage.jst.go.jp/article/jmath1948/10/3/10_3_235/_article/-char/en ; part I is in the same journal, vol. 10 no. 1 (J-STAGE jmath1948, or Project Euclid euclid.jmsj). The Murasugi half of Crowell-Murasugi (genus = span of Alexander polynomial for alternating links), used for the genus route in #10129.

## No open-access copy found (not filed; owner upload needed if wanted)
- J. Stallings, *Constructions of fibred knots and links*, Proc. Symp. Pure Math. 32 (1978).
- G. Torres, *On the Alexander polynomial*, Ann. of Math. 57 (1953).
- R. Crowell, *Genus of alternating link types*, Ann. of Math. 69 (1959).
- W. Thurston, *A norm for the homology of 3-manifolds*, Mem. AMS 339 (1986).
- D. Rolfsen, *Knots and Links* (book); B. Farb, D. Margalit, *A Primer on Mapping Class Groups* (Princeton, book; no author-hosted copy found).

## How to ingest (each paper)
1. Download the PDF from the OA link above (never a paywalled copy, never a shadow-library mirror). Prefer the newest arXiv version; record the version.
2. Put it in `library/<doc-id>/` (arXiv: `library/arxiv-<id>v<N>/`, matching the existing `arxiv-2012.00062v3` layout), then run the library intake pipeline (skill `document-intake`, which delegates arXiv papers to `paper-importer`): folio-assistant `pdf-structure.py` + `extract-candidates.py`, then `python3 scripts/summarize-library.py --apply` so `library/INDEX.md` gets its row.
3. Add a `library` block (`docId`, `dir`, `pdf`, `arxiv` where it has one) to the paper's `folio/references/<key>.json`, creating the reference entry if the key below says "no key yet".
4. Tick the paper here, and leave a one-line note on the consuming work item or PR named in its row.
5. One PR (or one commit on the state branch for this work item) per batch is fine. Do not change any content block or Lean file: ingest only. The consuming thread does the citation work.

Why Antigravity: the cloud sessions' egress proxy refuses arxiv.org and several publisher hosts (see `qou-agth`, `qou-cb98`), so the fetch cannot be done there. Owner ruling 2026-11-21 (`docs/coordination/owner-rulings.md`): resource-limited work goes to a work item for Antigravity.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:35:00Z)
- **Holder:** Sibling 4 (`b9bebe13`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws2-bridge-hecke`
- **Branch:** `claude/library-ingest-oagn-link-genus-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10171 (`murasugi-1958-genus-alternating-knot-i/ii` & Crossref-verified `epstein1966`) (`8de4aff066b01fe219c9efa3bba44cfbe5cfe899`).
