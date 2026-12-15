---
# qou-gydc
$schema: bean/1.0.0
title: 'Issue #2472: Campaign: drain the 199 self-assuming-projection vacuity defects (/integration-backlog proof)'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-15T05:55:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/2472 (no bean was named in it).
Merged PRs that reference it: #4846, #4882.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

## Campaign tracker — `/integration-backlog proof` (Phase 1: self-assuming projections)

Durable resume target for the vacuity-drain campaign (the skill's `todos/integration-backlog-ledger.md` is gitignored / ephemeral in the cloud container, so this issue is the persistent ledger). Kicked off 2026-06-18.

### Lineage
- #2428 — vacuity scanner (initial 22 self-assuming).
- #2462 — recall-fix (22→201) + precision-fix (exempt 2 iff-from-directions) + drain queue. **Merged.**
- #2468 — read-only triage of all 201 → **199 degenerate / 2 legitimate**, per-candidate ledger. **Merged.**
- #2306 — sibling: wires 3 follow-up vacuity criteria + drains a couple by hand + catalogues sign-off items. File-disjoint from this campaign.

### Scope of Phase 1 (this issue)
The **199 degenerate** `proof-no-self-assuming-projection` defects, fully triaged in
[`docs/audits/2026-06-18-self-assuming-projection-triage.json`](https://github.com/litlfred/qou/blob/main/docs/audits/2026-06-18-self-assuming-projection-triage.json) (per-candidate `file · line · decl · pattern · verdict`).

- **114 field-projections** — `theorem : P := ctx.claim_foo`; the class carries the conclusion verbatim (degenerate by a typing argument).
- **85 tuple-splits** — `⟨ctx.p, ctx.q⟩` for a `∧`/`∃` conclusion whose conjuncts are carried as fields.

### Disposition per block (NOT mechanical — per-block judgement)
1. **Preferred — restate to derive** (`§3b-cond` item 5): rewrite the class so its fields are the *sub-hypotheses 

[... truncated; see the issue]

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open (stale since 2026-06). Recounted on main 3e553d3ac: 27 remain in scope (22 field projections, 5 tuple splits; was 199). Issue retitled to the 27 with the list in a comment; 21 rw-by-own-hypothesis congruence hits are out of scope. #4846/#4882 closed the 201-queue and found 84 more; open: apply restate/demote per candidate, adjudicate the 23, and the section 3b owner calls.

## 2026-12-15 drained in three PRs (owner card "Fix all 30 in batches now")

The 27 of the 2026-12-05 recount (#2472) plus 2 new hypothesis-is-conclusion hits:
- #14575 (merged): the 3 gauge-chapter projections (with ekga's Gram existential).
- #14579: 8 unused projections retired; `toFun_zero` kept as Mathlib simp API (ledger legit).
- #14581: 7 retired or inlined into their one caller.
- #14583: the last 13 (shell closure, ordering independence, lightning path, LP duality, JetHorizon) retired; `b1_figure_8_row` restated as a Prop. Also fixes the scanner's selftest fixtures.
`discrete_vortex_spectrum` was already gone from the scan. After all merge, `scripts/lean-self-assuming-audit.py` reports 1 field/conjunction projection (`toFun_zero`, legit). Complete this bean when #14579, #14581 and #14583 merge. The 27 `rewrite-by-own-hypotheses` hits are a different shape (mostly congruence lemmas) and out of scope.

## 2026-12-15 completed

#14575, #14579, #14581 and #14583 all merged. The only field/conjunction projection left is `toFun_zero` (legit Mathlib simp API).
