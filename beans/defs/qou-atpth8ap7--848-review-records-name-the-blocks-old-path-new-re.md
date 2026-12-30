---
# qou-atpth8ap7
$schema: bean/1.0.0
title: 848 review records name the block's old path; new reviews cannot be written
status: in-progress
type: task
priority: high
created_at: 2026-12-23T06:49:30Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-trd0
---

848 files under `test/attestations/block-qa/` name a block path (`subject.path`, `subject.id`) that differs from their own location: the chapter reorganisation moved the files and not the names. `folio/pipeline/qa-agent-entry.ts` then refuses to write ("attestation store corrupt"), so no review can be recorded for those blocks. Measured 2026-12-23 on lane2-surreal with main merged.

Fix: rewrite `subject.id` and `subject.path` to the file's location, for files whose location holds the block. A check in the move script would stop it coming back. One file (birthday-axioms-underdetermine) is already repaired on lane2-surreal.

## Done when
The count is 0 and the block-move tool rewrites both fields.
