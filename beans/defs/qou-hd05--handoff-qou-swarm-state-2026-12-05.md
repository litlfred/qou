---
# qou-hd05
$schema: bean/1.0.0
title: 'Handoff: QOU swarm state (2026-12-05; one note per thread)'
status: completed
type: task
priority: high
tags:
    - handoff
    - stability
created_at: 2026-12-05T09:20:00Z
updated_at: 2026-12-27T14:15:00Z
parent: qou-s028
---

User (Carl), 2026-12-05 09:03Z, verbatim: "prepare handover among you and sibligns." 09:10Z: "ASAP on handover. push remtoe", "get sibling input".

**Purpose.** A fresh coordinator or thread session reads THIS bean first, then the index, then the note for the thread it resumes. Supersedes the per-section layout of qou-cohd (2026-12-04), which stays as the earlier ledger.

**Where.** Index: `docs/coordination/handover-2026-12-05/README.md` (PR #11748, branch `claude/swarm-handover-2026-12-05`). One note per thread: `docs/coordination/handover-2026-12-05/<slug>.md`, format `_TEMPLATE.md` (goal and state; open PRs and branches with the switch command; next derivation step; cards/taps waiting on Carl with tap message ids; beans). Working copy also in the project folder `handover-2026-12-05/`.

**Resume command.** reset; cd ~/space_cats/qou && git fetch && git switch claude/swarm-handover-2026-12-05 && git pull

**Standing rules.** No empirical values in formal proofs; no fitting; never choose between alternatives by their miss. Axiom, core-definition and master-parameter changes (q₀, core axioms, Coulomb c) need Carl's own tap; never claim a tap without its message id. Only the merge thread merges qou. Dec 5 09:02Z: merge all ready even if CI red, fix forward.

**Status.** 43 threads have notes; the rest are listed in the index as "not yet written" and are added in follow-up commits as siblings answer.


## 2026-12-23 note (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW, for qou-bstl)
A dated 2026-12-05 swarm handover, written and merged in #11750. It may be finished as a record, but whether follow-up notes were still expected is unclear, so it is left open for its owner to close.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T14:15:00Z completed (thread "Drain swarm handover epics")

Record of the 2026-12-05 swarm handover. Its PR #11750 merged (#11748 closed as superseded by it). Later handovers qou-ho13 (2026-12-13), qou-hd19 (2026-12-19), qou-hd24 (2026-12-24) and the coordinator ledger qou-cohd carry the live state, so this one is finished as a record. Reopen if a thread still writes notes here.
