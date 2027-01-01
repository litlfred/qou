---
# qou-0d7z
$schema: bean/1.0.0
title: Define trace-dominant and PSD-dominant Wedderburn blocks of canonical atom braids so conj:psd-trace-orthogonality can be stated
status: completed
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-27T16:01:17Z
parent: b9cj
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean carrier was vacuous (an empty decomposition satisfied it) and is in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjecture `conj:psd-trace-orthogonality` stays (its .ts cites qou-cj05, which is a different work item).

Missing objects: the canonical atom braid of each element, its Wedderburn blocks at q_0, and the trace-dominant and PSD-dominant selections of those blocks.

Done when: the orthogonality is a named Prop on these objects.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Δ_λ / Plancherel and hook combinatorics (card G3, park).



## 2026-12-27 06:31Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations': define the blocks and selections at generic q, then state the orthogonality as a non-vacuous Prop; the definitions go on an owner card.



## 2026-12-27 07:09Z done locally, waiting on the owner card
Defined in Lean: the nuclear braid; the blocks, as cell modules over a linearly ordered commutative ring with q > 0 a unit; and both selections. The orthogonality is the named Prop TraceOrthogonal. It requires both dominant blocks to exist, so an empty decomposition cannot satisfy it. It is proved for every nucleus and every q > 0. Refuted: the clause that PSD-dominant partitions have three or more rows. For one proton and one neutron at q > 1 the block is (2,1). The ratchets, the KG check and the preflight pass.



## 2026-12-27 11:03Z
The owner approved it on its card; the PR is being opened by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27 12:26Z
litlfred/qou#20656 is open with the merge manager. Close this bean when it merges.



## 2026-12-27 16:02Z: litlfred/qou#20656 merged (aaf447f915)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
