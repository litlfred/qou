---
thread: Base ring BR-3 (Observations / StandardModel / FluidDynamics)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM6jPv45bWqj41gEMEEfKZdM
state: review_ready
updated: 2026-12-11T14:15Z
---
# Base ring BR-3

## Goal and state
This thread restates the BR-3 Lean files from Field to CommRing (bean qou-8318, ruling §7c). Batches 7–13 (PRs 11527, 11535, 11543, 11548, 11552, 11556, 11560) merged on Dec 5. The exceptions PR 11565 landed through train #11812. Observations, StandardModel and EightfoldWay now belong to shard S-BR7. On main, the one FluidDynamics file still flagged is HeckeMultispeciesLift, and it is being restated on the branch below.

## Open PRs and branches
- qou#13452 HeckeMultispeciesLift over CommRing: open, ready for the merge queue.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-base-ring-br3-2026-12-11-pr16 && git pull

## Next derivation step
Merge #13452. After that, nothing in FluidDynamics is flagged on main, so BR-3 is done.

## Waiting on Carl (cards and taps)
- None.

## Beans
- qou-8318 base-ring strangler: BR-3 part nearly done.

## Notes for the next session
The report is at /mnt/project-files/strangler-guard-2026-12-04/base-ring/br3-report.md. Run base-ring-audit.py --selftest/--check and strangler-ratchet-diff.py before each PR. Never use --write.
