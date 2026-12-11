---
# qou-fzdu
$schema: bean/1.0.0
title: 'Owner: keep full text of 3 unknown-licence ingests?'
status: completed
type: task
priority: normal
created_at: 2026-11-25T15:52:43Z
updated_at: 2026-11-25T16:27:58Z
parent: qou-qrrb
---

cond-mat/0404617 (Levin-Wen), 0712.2456 (Bhattacharyya et al.), 0704.1313 (Chmutov-Lando) have no licence in the arXiv record (licence.json status unknown). Seven others are arXiv non-exclusive (same as ~313 existing entries); one CC BY 4.0. Default: keep, as for the existing entries.

2026-11-25 owner: 'full texts stay in qou-private.' Done: full entries in litlfred/qou-private PR #2; the public branch keeps structure/summary/licence only, with history rewritten.

2026-11-25 (2): owner, relayed by the coordinator: 'pdfs stay in qou-private, derived KG is fair use'. The PDFs were added to qou-private PR #2. Public main still has 20 PDFs (3 library/, 14 uploads/, 2 figures/, 1 papers/), not moved, waiting for the coordinator. Open: do sections/ and candidates.json count as derived KG? They are kept private for now.
