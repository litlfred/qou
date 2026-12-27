---
# qou-pjfi
$schema: bean/1.0.0
title: '[REST S-REST-1] Declare qou''s undeclared directories'
status: in-progress
type: feature
priority: normal
tags:
    - migration
    - rest
    - upstream-fa
created_at: 2026-10-04T16:35:58Z
updated_at: 2026-12-22T23:19:49Z
parent: qou-n4r9
---

From the REST migration analysis (2026-10-04), story S-REST-1. Full report: docs/audits/2026-10-04-workplan-and-migration/REST_report.md.

1. S-REST-1: Declare qou's undeclared directories. - Scope: add `docs` (split into `notes`/`archive` context kinds), `uploads`, `schemas` and `figures` entries to `qou.json`. - Done when: `harness:dirs:check` and `audit:coverage` list them; `git diff --stat` touches only `qou.json`. - Size S. Depends on: platform pin move (qou-8321).

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.



## Blocked 2026-10-04: no fitting graph kind

Checked against the platform graph-kind registry at 26c5d37: `docs` is renderable and needs docs/docs.json (it would pull qou's working notes into the site), `uploads` is an intake queue (holds: state), and `schemas` needs a schemas.json concern-group declaration. There is no `notes` (context) kind for working notes, which the REST analysis already named as a platform gap. Unblocks when folio-assistant adds that kind; until then declaring docs/ would be wrong rather than incomplete.



## Owner ruling 2026-10-04: split docs/

- Outstanding-work docs (docs/backlog/, plans, attack-option lists) go to beans (agent work) or todos/ (the owner's own work).
- Math notes (derivation notes, cheat sheets, proofs, refutations) are NOT todos: filing them there would count finished derivations as open work. They wait for a working-notes graph kind, filed upstream as folio-assistant bean folio-assistant-8npa (child of 8jt6), or move into folio/ blocks only by an owner-approved verbatim move.
- Handoffs and coordination logs go to beans/notes; status surveys to beans/surveys (classify first, move by rename after approval).


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-07 — uploads/ declared (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
The `notes` kind now exists (cat-harness-tools 3641e0f, graph-typology-registry.ts:1348). qou#12958 declares uploads/ (check:declared-dirs 165→166, same 5 findings). figures/ was already declared. schemas/ needs a schemas/schemas.json; docs/ must be split first (owner 2026-10-04) — qou-2dsk's classification is the first step. Note: harness:dirs:check lists only cat-harness's own dirs, so it cannot serve as this bean's done-when.

## 2026-12-07 progress
- `uploads/` declared in qou.json (#12958, merged). `schemas/` and `docs/` declarations remain.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 — schemas/ declared (thread "Clear the stabilization platform chores")
qou.json declares schemas/ (typology `schemas`), with schemas/schemas.json naming no concern group and the two TypeScript modules marked as not schema documents. check-declared-dirs goes 168 → 169 with the same 8 findings; check-concern-groups reports nothing new. It goes into the lane's next PR, after #17535 merges. Patch kept in milestone-drain-2026-12-22/patches/. Left: docs/, which the owner ruled must be split first (2026-10-04).

## 2026-12-22 — schemas/ half merged (PR #17675, 1f70d40258)
Left: docs/, which must be split first (owner, 2026-10-04).


2026-12-27 (thread Drain stability epic, third sibling): owner card "Move 484 unlinked now" (475 after a stricter check). Moved 310 QA reports to cat/cat-harness/qa-reports archive/docs-audits/ (5e023e0c97) and 165 surveys to beans/surveys/docs-audits/. qou PR #20945 removes them from main; docs/audits/MOVED-2026-12-27.md maps each file. Remaining: 301 referenced QA reports and surveys (240 named in code) move in batches after their references are repointed; the attestation, note and content classes are not started.
