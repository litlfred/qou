---
# qou-vn63
$schema: bean/1.0.0
title: Re-run and drain the genuinely-stale B-population producers
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T15:06:29Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-5vkl
---

Drained 5 of 20 PRIMARY candidates (B cleared in all 5). The other 15 are blocked: 6 on absent upstream witnesses (qou-f8rr), 2 on real producer defects (qou-ozts, qou-s7g0), 3 unmeasured timeouts (qou-m8s9), 3 UNCHANGED (nothing to drain), 1 legit-muon.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-28 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 handoff from thread "Finish library ingests and translations" (PR 15831, qou-7aum)
These witnesses are stale: a re-run moves recorded values, so each refresh needs a numbers check before it is committed. charm-mass-tower, me-additive-term-structure, takata-fig8-recurrence-hunt (Nmax 60 to 26), whitehead-c-sigma-hiprec, em-linking-invariant-scoping, option-e-v8-hecke-involution-isospin-mirror, option-e-v9-all-symmetries, borromean-kashaev-positive-sum-probe, deltalambda/saturating-shared-channel, ground-state-ordering-argmin-sweep, nv-pslq-extended-basis, sublemma-2-1-deuteron-branching, probes: bpp-higher-a-sparse, count-channel-carrier-locus, gswz_psi_section_division, gt-matrix-pslq-probe, pair-locality-shortfall. Note: nv-pslq-extended-basis and gt-matrix-pslq-probe also appear on qou-6irj batch-1 leftovers.
