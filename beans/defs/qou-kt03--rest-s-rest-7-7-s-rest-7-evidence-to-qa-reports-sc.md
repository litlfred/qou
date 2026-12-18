---
# qou-kt03
$schema: bean/1.0.0
title: '[REST S-REST-7] Evidence to qa-reports'
status: completed
type: feature
priority: normal
tags:
    - migration
    - rest
created_at: 2026-10-04T16:36:00Z
updated_at: 2026-12-15T01:05:00Z
parent: qou-5lsb
---

From the REST migration analysis (2026-10-04), story S-REST-7. Full report: docs/audits/2026-10-04-workplan-and-migration/REST_report.md.

7. S-REST-7: Evidence to qa-reports. - Scope: `docs/qa`, `build-logs`, `.work/*.jsonl`. - Done when: the files are on the `qa-reports` branch with sha256 equal to main's, and main's copies are removed in the same PR. - Size S.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 — claimed (milestone drain qou-sfms)

Claimed: PR #14504 (issue #14503) moves 41 files (docs/qa/content-alignment-2026-04-25/, docs/qa/lean-external-tools-review.md, .work/) byte-identical to the Recycle Bin (fsh-guts dd8bf1f122), on the owner's 2026-12-15 card M tap. It keeps docs/qa/block-qa-format.md and build-logs/lean-build-status.json, which have live readers. The qa-reports branch is a per-commit generated store, so these hand-written reports went to the bin instead.

## 2026-12-15 — done

PR #14504 merged (merge commit 97c96a8968f699ec7fc11ebccad79684a1ad902c): 41 evidence files moved to fsh-guts (commit dd8bf1f122), byte-checked; block-qa-format.md and lean-build-status.json kept (live readers).
