---
# qou-ou7a
$schema: bean/1.0.0
title: Ingest full text of the dilog-salvage sources into library/ (located, not fetched)
status: in-progress
type: task
priority: low
tags:
    - ingestion
    - library
created_at: 2026-12-10T19:20:00Z
updated_at: 2026-12-22T16:06:12Z
parent: qou-1qhv
---

Owner card selection (2026-12-10, relayed): *"Ingest the cited sources"*. Bibliographic nodes were created in PR #13377 from metadata checked through arxiv.org and the authors' publication list: `kashaev1996-heisenberg-double` (q-alg/9503005), `gangl2016-weight4` (arXiv 1609.05557), `chen-zhu-twist-knots-ii-2023` (arXiv 2307.13670), `ohtsuki2017-seven-crossings` (IJM 28 (2017) 1750096), and `ohtsuki-yokota2018` (MPCPS 2018). `garoufalidis-yoon-2024` (2411.03801) already existed.

**Located but unavailable:** in session 01EucfRpNM1Dk25meq51giGy, shell egress to export.arxiv.org and api.crossref.org was refused (HTTP 403), so no PDF was downloaded and no `library/<doc-id>/` entry was made. Nothing was fabricated.

**To do:** where egress allows, fetch the three arXiv PDFs (open access) into uploads/ and ingest them per document-intake / evidence-gathering-and-provenance. The two journal papers are not open access: put them in qou-private only, or ingest the cited theorem under fair use. Then link `library` in each reference JSON (`sync-references-library.py`).

## 2026-12-19 — the three arXiv sources ingested (PR #15982)

Thread "Finish library ingests and translations" (claimed under qou-nr6r).
- `arxiv-2307.13670v1` (Chen–Zhu II): CC BY 4.0 on the arXiv abstract page, full ingest (14 sections from the LaTeX source, 24 candidates, blocks, manifest, licence).
- `arxiv-q-alg-9503005v1` (Kashaev, assumed 1991-2003) and `arxiv-1609.05557v1` (Gangl, non-exclusive distribution): recorded by reference, no text, paraphrased result index.
- PDFs in litlfred/qou-private branch `claude/dilog-salvage-pdfs-2026-12-19` (needs merging there).
- Still open: the two Ohtsuki journal papers, no open copy reachable. Owner decides qou-private copy or fair-use snapshot of the cited theorem. Bean stays open until #15982 merges and those two are settled.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.
