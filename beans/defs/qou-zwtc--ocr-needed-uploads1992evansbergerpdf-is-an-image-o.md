---
# qou-zwtc
$schema: bean/1.0.0
title: 'OCR needed: library/1992evansberger/1992EvansBerger.pdf is an image-only scan (0 chars extractable on all 12pp; Xerox ColorQube, JBIG2 layers, no font resources). Run ocrmypdf/tesseract if its content is wanted; NOTE its Berger cross-term is available second-hand via Hornig-Mayer Appendix C eqs C.1-C.3 and comes out ANTISYMMETRIC (A1xF1 - A3xF3), so it does not solve O1 — low priority'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T20:49:51Z
updated_at: 2026-12-22T11:05:05Z
parent: qou-mub3
---

## 2026-12-22T11:05Z thread "Drain the exposition backlog lane"

Done on main. `library/1992evansberger/ocr/` holds OCR text for all 12 pages (3,636 words; pages 4 and 8 are nearly empty, 16 and 24 words) and `sections/` holds a section per page, so the scan can be searched. Landed by the merge of #15996 (79f04bcb67). Page 2 was read and is clean prose; formulas were not checked.
