---
# qou-tzeg
$schema: bean/1.0.0
title: '[TARGET T4] Implement no-orphan-lean, report-only'
status: completed
type: feature
priority: normal
tags:
    - migration
    - target
    - upstream-fa
created_at: 2026-10-04T16:35:39Z
updated_at: 2026-12-15T01:10:00Z
parent: qou-ahxm
---

From the TARGET migration analysis (2026-10-04), story T4. Full report: docs/audits/2026-10-04-workplan-and-migration/TARGET_report.md.

T4 — Implement `no-orphan-lean`, report-only. Size S. Target: sci. - Done when its output equals the ORPH lean rows. No file moves.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — claimed (milestone drain qou-sfms, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Implemented report-only in PR #14501 (issue #14497): `scripts/no-orphan-lean-audit.py` with a self-test, a baseline of the 13 block `.lean` files that have no `.ts` sibling at main bb693bd304, and `--check` (fails only on a new orphan). It moves nothing. The done-when "equals the ORPH lean rows" was mis-aimed: those rows (835 lean-not-built, 759 lean-unlinked) are Lake modules outside the build root, which `scripts/lean-root-coverage-audit.py` already measures. Close when #14501 merges; the 13 dispositions belong to L6 (qou-193h).

## 2026-12-15 — done

PR #14501 merged (3c58dc3051d4f054bcfe3d15a0d81436225844c8): scripts/no-orphan-lean-audit.py, report-only, with a baseline of 13 that may only shrink. The 13 go to the owner as L6 (card R3).
