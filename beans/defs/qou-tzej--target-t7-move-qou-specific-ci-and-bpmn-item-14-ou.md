---
# qou-tzej
$schema: bean/1.0.0
title: '[TARGET T7] Move qou-specific CI and BPMN (item 14) out of the platform'
status: completed
type: feature
priority: normal
tags:
    - migration
    - target
created_at: 2026-10-04T16:35:40Z
updated_at: 2026-12-23T11:57:50Z
parent: qou-k3er
---

From the TARGET migration analysis (2026-10-04), story T7. Full report: docs/audits/2026-10-04-workplan-and-migration/TARGET_report.md.

T7 — Move qou-specific CI and BPMN (item 14) out of the platform. Size M. Depends on: T6. - Done when: - The moves are pure renames. - `check:workflow-coverage` is green in both repositories.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-23 claimed (thread "Clear the stabilization platform chores"; owner approved the platform items by card, 07:07Z)
Re-measured: of item 14 only atomic-mass-drift-check.bpmn (with its checklist, picture and translation templates) is still in folio-assistant-sci, and pyhecke.yml, pyhecke-pypi-publish.yml, pyhecke-native-wheels.yml in folio-assistant. Plan: sci PR removes, one qou PR adds and re-pins.

## 2026-12-23 PRs open
litlfred/folio-assistant-sci#340 (diagram out) and litlfred/folio-assistant#3244 (three pyhecke workflows out), checks passed. qou half next: add both sets of files and re-pin; the files are in lane-R5-N4-pending/tzej.

2026-12-23 08:15Z: the owner tapped 'Merge all three' at 08:01Z; cat-harness-tools PRs 2722 and 2705 and folio-assistant-sci PR 340 are merged. The re-pin of qou is ready (issue #18147) and goes up after PR #18096 and the neutron-mass PR (#18133). Close this bean when it merges and folio-assistant PR 3244 has merged too.

2026-12-23: re-pin with the drift-check diagram is PR #18216, in the merge queue.

2026-12-23: closed. All moves are done: folio-assistant-sci#340, PR #18216 and litlfred/folio-assistant#3244 (owner tap 11:56Z) are merged. `check-workflow-coverage.ts` exits 0 on main 722ebdae79f. No content file changed.
