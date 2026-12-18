---
# qou-bnq7
$schema: bean/1.0.0
title: '[REST S-REST-4] Route uploads/ out'
status: completed
type: feature
priority: normal
tags:
    - migration
    - rest
created_at: 2026-10-04T16:35:59Z
updated_at: 2026-12-14T16:35:00Z
parent: qou-n4r9
---

From the REST migration analysis (2026-10-04), story S-REST-4. Full report: docs/audits/2026-10-04-workplan-and-migration/REST_report.md.

4. S-REST-4: Route uploads/ out. - Scope: 8 platform PDFs → cat-harness library, 7 WHO → smart-base. - Done when: every PDF's sha256 is found in its destination entry's record, and qou `uploads/` holds only the keep marker. - Size S.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Measured: `uploads/` on main holds only `.gitignore` (the keep marker). The local half of the done-when is met. NOT checked: whether each PDF's sha256 is recorded at its destination (cat-harness library, smart-base). Close once that parity is shown.


## 2026-11-21 — follow-up check (session_01Qmmkt7b8yRZEmMY5Qwa33W)

Traced every PDF that was in `uploads/` on 2026-10-04 (40 files):
- **7 WHO PDFs**: removed in qou `210c6bd25a` (2026-10-10) after a full sha256 check against `source.sha256` in litlfred/smart-base main `391f71c` (`smart-base/library/<id>/structure.json`). Met.
- **`Home _ folio-assistant.pdf`**: same commit; sha256 equal to `fsh-guts/uploads/Home-_-folio-assistant.pdf` on folio-assistant `cat/cat-harness/fsh-guts` (owner: 'Move it to fsh-guts'). Met.
- **`arxiv-astro-ph-0203462v1/`** (23-file extraction residue): removed in `76805d3cb7`; `library/arxiv-astro-ph-0203462v1` is the ingested entry. Met.
- **8 agentic-SE / MCDM arXiv PDFs**: removed in `a0fbe79bf0` (2026-11-15; owner asked to move them to folio-assistant for redistribution, not to the cat-harness library). The receiving PR **litlfred/folio-assistant#3149 is still OPEN and draft** (mergeable_state unstable, last update 2026-11-15). The git blob shas of all 10 files on that PR equal the qou blobs at `a0fbe79bf0^` (measured today), so the bytes are identical and safe on that branch and in qou history, but no destination record holds them yet.

**Done-when not met** until folio-assistant#3149 merges. Nothing is left to do on the qou side.



## 2026-11-29 — owner card: destination is qou-private
Owner tapped "Yes, qou-private" (thread "Drain the stability epic"). The 8 agentic-SE / MCDM PDFs go to litlfred/qou-private, as with the 11-25 rulings; done-when is restated as: PDFs in qou-private, listed in uploads/PDFS-IN-QOU-PRIVATE.md.

## 2026-12-07 — moved to qou-private (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
None of the 10 files removed in a0fbe79bf0 were in qou-private (checked by path through the API). All 10 (the bean said 8; the commit removed 10) were pushed to litlfred/qou-private#9, each git blob sha verified equal to the removed qou blob. qou#12948 lists them in uploads/PDFS-IN-QOU-PRIVATE.md. Close when both merge.

## 2026-12-12 progress
- 2026-12-10: #12948 (PDF list in qou) merged. Waiting on qou-private#9 (the PDFs themselves) before close.

## 2026-12-14 done
- qou-private#9 (the 10 agentic PDFs) merged, and #12948 (the list in qou) merged on 2026-12-10. Closed.
