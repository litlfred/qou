---
# qou-ou7a
$schema: bean/1.0.0
title: Ingest full text of the dilog-salvage sources into library/ (located, not fetched)
status: todo
type: task
priority: low
tags:
    - ingestion
    - library
created_at: 2026-12-10T19:20:00Z
updated_at: 2026-12-14T23:39:02Z
parent: qou-1qhv
---

Owner card selection (2026-12-10, relayed): *"Ingest the cited sources"*. Bibliographic nodes were created in PR #13377 from metadata checked through arxiv.org and the authors' publication list: `kashaev1996-heisenberg-double` (q-alg/9503005), `gangl2016-weight4` (arXiv 1609.05557), `chen-zhu-twist-knots-ii-2023` (arXiv 2307.13670), `ohtsuki2017-seven-crossings` (IJM 28 (2017) 1750096), and `ohtsuki-yokota2018` (MPCPS 2018). `garoufalidis-yoon-2024` (2411.03801) already existed.

**Located but unavailable:** in session 01EucfRpNM1Dk25meq51giGy, shell egress to export.arxiv.org and api.crossref.org was refused (HTTP 403), so no PDF was downloaded and no `library/<doc-id>/` entry was made. Nothing was fabricated.

**To do:** where egress allows, fetch the three arXiv PDFs (open access) into uploads/ and ingest them per document-intake / evidence-gathering-and-provenance. The two journal papers are not open access: put them in qou-private only, or ingest the cited theorem under fair use. Then link `library` in each reference JSON (`sync-references-library.py`).
