---
# qou-jwjg
$schema: bean/1.0.0
title: 'Planck-Reynolds dependants: restate with flow scale Re(N) = 2N (single chart)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T22:16:47Z
updated_at: 2026-12-14T16:36:27Z
parent: qou-0nqs
---

rem:planck-reynolds wrote Re_q = c_q hbar_q / nu_q = 2/(q-1), taking its velocity from the q-connection chart and nu_q from c_q = 1 units. With all three in one chart, Re = 2 per grain and Re(N) = 2N for a flow across N grains, with no dependence on q (docs/audits/2026-12-07-nu-q-which-half.md §8, Lean NuQWhichHalf.reynolds_single_chart).

Owner, 2026-12-07: chose the q-connection chart (card 21:39Z), then "Bean them, edit nothing" (card 22:09:20Z), then "Fix them" (22:09:31Z, read as: draft the fixes). Drafts on PR #13091, for the owner's review:
- conj:q-turbulence-spectrum (md + Lean QTurbulenceSpectrumContext: N_flow, Re_q = 2*N_flow; lean-verify exit 0)
- p2-critical-exponent (alpha = 4/3 survives; the log factor becomes ln 2N)
- q-ns-proof-strategy, p4-universality-argument, root-of-unity-truncation, vortex-intensity-modes-table-data, notation-collisions
Old text in fsh-guts at 809a877a5e and 73a9b8f19.

Done when: the owner has reviewed the drafts on #13091 and the PR has merged, or the owner has rejected them.

2026-12-14: merged in PR #13091 (merge commit c20aface1e), on the owner's "Merge all clean and ready" (2026-12-14).
