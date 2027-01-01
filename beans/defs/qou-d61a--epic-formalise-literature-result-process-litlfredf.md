---
# qou-d61a
$schema: bean/1.0.0
title: 'Epic: formalise-literature-result process (litlfred/folio-assistant-sci)'
status: completed
type: epic
priority: normal
created_at: 2026-11-25T16:33:19Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-pcit
---

Owner 2026-11-25: 'make sure process is fomalized in bpmn : ingest paper, extract thms/results to KG, if desired formalize results in lean ... ensure semnatic roundtrip equivsances ... if need to generalize, then lean paper stmt and general stmt and show attributtion/provenances'; 'desired = author request directly or b/c needed in proving a conjecture'; 'make sure reuse subprocesses etc, document needed skills'; 'add QA check when citing an external paper, has the result been formalized'; 'update processes too'. Author: session_01EucfRqJQewHVJR2mVqcuaB, branch claude/formalise-literature-result in folio-assistant-sci (sci has no bean store; filed here by coordinator).

2026-11-30: draft PR litlfred/folio-assistant-sci#257 (Process_FormaliseLiteratureResult + Process_GeneraliseLiteratureResult; skill formalise-literature-result). FLR1-4 done; FLR5-7 specified in skill, checker pending; FLR8 proposal for cat-harness-tools registry; FLR9 worked example not started (needs qou push); FLR10 gate checker not started; FLR11-12 proposals only.


## 2026-12-05T16:10Z (coordinator, relaying session_01EucfRqJQewHVJR2mVqcuaB)

folio-assistant-sci#257 is merged (860d8c4, 16:00Z), via the fast gate; the full tier was skipped. FLR1-4 are completed. FLR5-12 are open: the checker, the cite-formalisation-status registry entry, the qou worked example and the cat-harness proposals. If sci main-qa goes red on render:bpmn, bpmn:checklist, readme:sync or translate-bpmn, check the hand-patched generated files from #257 first.

These 13 beans had never reached cat/cat-harness/beans: they existed only in a stale local mount (qou-na9p). They are pushed now.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `completed` (preserved/merged into `qou-pcit`). Core `formalise-literature-result` BPMN/schemas/tools/skills/translations shipped in `litlfred/folio-assistant-sci`; summary merged into `qou-pcit` and 6 downstream FLR follow-up tasks (`qou-awow`, `qou-j5xf`, `qou-jje1`, `qou-trbh`, `qou-vlt7`, `qou-wm8a`) preserved under `qou-pcg5`.
