---
# qsb4
$schema: bean/1.0.0
title: 'QA drain: da-* adversarial-review fails triage (1192)'
status: in-progress
type: task
priority: normal
tags:
    - qa-drain
    - lean-proof-progress-table
    - reorg-2026-10-04
created_at: 2026-07-02T16:43:24Z
updated_at: 2026-12-23T17:40:00Z
parent: qou-5vkl
targets:
    - 'prop:confinement-phase-stratification'
    - 'prop:fiber-adjoint-involution'
    - 'conj:three-calibration-inputs'
    - 'rem:observation-braid'
    - 'rem:observation-intent-energy'
    - 'conj:n-v-tower-depth-ninety'
    - 'conj:q-plancherel-asymptotic-skeleton'
---

Worst: quantum-observable-universes 223, particle-interactions 223, mass-theory 154. Start with top blocks prop:lepton-meson-torus-knot-dictionary (15 fails), prop:confinement-phase-stratification (10), prop:fiber-adjoint-involution (7). Judgment-heavy: each needs re-review + fix or rebut per devils-advocate-watcher.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

2026-12-23: claimed (thread "Drain the exposition backlog lane"). Re-measured on main: 96 current fails (latest entry per block and criterion) on 73 blocks, 3 of them on blocks that no longer exist; the 1,192 of July were mostly re-reviewed since. Every one of the 96 was read against older text, so each needs reading against the page as it is now.

2026-12-23 (later): triage done, issue #18475. All 93 current fails on existing blocks read against today's text: 74 pass, 2 warn, 17 still fail on 13 blocks. New verdicts are appended in PR #18477, which also cleans process notes and small errors on seven pages. Corrections for 8 of the 13 blocks are on branch `claude/review-math-corrections`, waiting for the owner's card. The other 5 need something else:

- `conj:three-calibration-inputs` (mass-theory): the statement asks for values in Z[q0^(1/2), q0^(-1/2)], but m_e/(q0(q0-1)) and m_e*8G, both used in the paper, are not of that form. Owner's choice of the value ring.
- `rem:observation-braid`, `rem:observation-intent-energy`: observer intent as a physical driver. A reading of the author's; owner's choice.
- `conj:n-v-tower-depth-ninety`: 90 is chosen by the residual; tracked by qou-aw45.
- `conj:q-plancherel-asymptotic-skeleton`: the Lean theorem is about a variance majorant 1/sqrt(n-3) that the page no longer states. Needs a Lean target that matches a clause of the page.

2026-12-23: the owner approved the corrections and the merges on a card. PR #18477 (cleanup), PR #18562 (eighteen corrected pages, stacked on it) and PR #18494 (q* values) are with the merge steward.

2026-12-24: PR #18477, PR #18562 and PR #18494 are merged. Left for this item: the five blocks listed above that need a decision or other work.
