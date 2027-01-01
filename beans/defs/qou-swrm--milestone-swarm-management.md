---
# qou-swrm
$schema: bean/1.0.0
title: 'Milestone: Swarm management (one handover work item per live swarm)'
status: in-progress
type: epic
priority: high
tags:
    - swarm-management
    - swarm
    - handoff
    - stability
created_at: 2026-12-14T11:30:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-5vkl
---

Owner, 2026-12-14 11:19Z, verbatim: "I want to update the swarm management processes.  All swarms should go under a single milestone for swarm management. If it doesn't exist, it should be created. Each swarm manager creates a work item underneath that milestone for this one that they're managing. That work item is the handover document which as they manage this form they give updates to and push to the repo Branch at least every 30 minutes. This is a way that we can tell if a swarm manager has stole or not. Updating of the swarm work item. Make sure this is documented as proper subprocesses and linked to existing processes"

Owner, 2026-12-14 11:22Z, verbatim: "And swarm managers should see if they're active, other store managers and use work items to help coordinate if so" ("store" = swarm).

Owner, 2026-12-14 11:19Z: "Make sure all skills and tools are defined" and "put your handover document into that swarm management milestone and let's start using this process".

## Rule

1. Every live swarm has exactly one **swarm work item** (a `task` bean) whose parent is this milestone. It is created by that swarm's manager when the swarm starts, or when a manager adopts a swarm that has none.
2. The swarm work item **is** the handover document: goal, manager thread, sibling sections, PRs, open questions, next step.
3. The manager updates it and pushes it to the beans state branch (`cat/cat-harness/beans`) **at least every 30 minutes**, even when nothing changed (append a heartbeat log line).
4. A swarm work item with `status: in-progress` whose `updated_at` on the state branch is older than 30 minutes marks a **stale (stalled) manager**. Any agent may then adopt the swarm (claim the work item, record the takeover, keep pushing).
5. **Peer check.** At start and at every heartbeat, a manager lists the other swarm work items under this milestone that are `in-progress` and pushed within 30 minutes (active peers). If there are any, it coordinates through work items: add each active peer's id to its own item's `related`, record overlapping scope (shared files, PRs, beans) in a "Peers" section, and put any shared decision or contested resource in one coordination bean under this milestone that both items link.
6. When the swarm ends, the manager sets the item `completed` with a closing summary. Nothing is deleted.

Process docs: cat-harness skill `swarm-handover-work-item` and its BPMN, linked from `swarm-monitor`, `epic-continuity-and-stall-handover` and the status-report process.

## Swarm work items

- qou-ho13 — the QOU project swarm (coordinator), keeper thread "Update the swarm handover bean". Supersedes qou-cohd.

• qou-sfms — milestone-backlog drain swarm, manager thread "Drain the milestone backlogs" (2026-12-14).


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-5vkl; children unchanged.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Retired Dec-01 continuity handover `qou-s028` (all 12 real physics derivation tasks re-homed to their topical epics `qou-wk5c`, `qou-afb0`, `qou-qs0e`, `qou-v2g2`, `qou-geoc`, `qou-e5dy`).
- Retired Nov-23 backlog-drain umbrella `qou-xip2` (its 2 live GitHub-issue clusters moved to `qou-9nnz` [`qou-9f1c`] and `qou-1qhv` [`qou-nr6r`]).
