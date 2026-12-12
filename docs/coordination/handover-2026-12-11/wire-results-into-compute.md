---
thread: Wire proven and conditional results into compute
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMB4PmkRMHp3yDnRjc6kSkNy
state: working
updated: 2026-12-11T14:10Z
---
# Wire proven and conditional results into compute

## Goal and state
Wire proven, derived and Conditional results into compute. Every Conditional scorecard row now links a paper conjecture with a Lean class (PR 11340, merged Dec 4). All producers were rerun and the stale Table 3.2c binding mean was fixed, 5.51% → 30.37% (PR 11473, merged Dec 5). Now running: a per-PR before/after for the producers touched by 11420 (E_Z averaging), 11444 (divided-power slot) and 11486 (exact production compute).

## Open PRs and branches
- None open. Both local branches (wire-proven-conditional, recompute-new-lean) are merged, and their remote branches are deleted.

## Next derivation step
Finish the per-PR timing and scorecard diff (scratchpad per_pr.sh). Put the table in /mnt/project-files/recompute-2026-12-04/, open a PR if any witness moved, and report to Carl.

## Waiting on Carl (cards and taps)
- None open. "Adopt all five draft conjectures" was tapped by Carl (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSGdoxYyyxTyrtL7sB88VRD, recorded in owner-rulings). The per-PR rerun card was closed under the standing take-recommended rule (coordinator relay), not tapped by Carl.

## Beans
- qou-myts accuracy umbrella; qou-o16c, qou-r6r0 Pauli ladder.

## Notes for the next session
c = q₀² (PR 11344) was scored side by side, unmerged per Carl's tap. The numbers are in /mnt/project-files/recompute-2026-12-04/before-after.md.
