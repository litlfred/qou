---
# qou-fsw2
$schema: bean/1.0.0
title: '[LEANNODES L4] lean.ref ledger'
status: completed
type: feature
priority: normal
tags:
    - migration
    - leannodes
    - needs-owner
created_at: 2026-10-04T16:35:48Z
updated_at: 2026-12-15T04:00:00Z
parent: qou-ahxm
---

From the LEANNODES migration analysis (2026-10-04), story L4. Full report: docs/audits/2026-10-04-workplan-and-migration/LEANNODES_report.md.

| L4 | `lean.ref` ledger | 73 rows with candidate and verdict; only owner-approved edits applied; statement fields byte-identical | S | owner, L3 |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — owner ruled (card R), work in PR

L4: 13 refs repointed to the declaration their sibling holds (PR #14552); 6 recorded dangling: QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition, QOU.CyclotomicPrincipalPart, QOU.LiftingDescent.CosimplicialCrossedGroupoid.YekutieliTriple, QOU.QuantumBloch.pentagon_uv_commutation_inter_level, QOU.SortingColorEnergyGap, ToricConicOpt.CollisionBarrier.Allowed (owner tap 'Repoint 13, record 6 dangling'). Closes when #14552 merges.

## 2026-12-15 — completed (milestone drain, batch D)
PR https://github.com/litlfred/qou/pull/14552 merged (ec2effa4b5 2026-12-15T02:22:11Z). Done-when met by that PR; see its body for the checks.
