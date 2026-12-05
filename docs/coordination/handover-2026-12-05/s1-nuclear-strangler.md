---
thread: Strangle nuclear transcendental modules
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMAbGeiS9diLaqMiWZV6PcoK
state: blocked
updated: 2026-12-05T09:10Z
---
# Strangle nuclear transcendental modules (shard S1-nuclear)

## Goal and state
This is the per-theorem transcendental strangler for shard S1-nuclear (117 modules; brief at /mnt/project-files/transcendental-strangler-2026-12-04/shards-2026-12-04-2305/S1-nuclear.md). Algebra moves to QOU/Core over a comm ring or ordered comm ring, using Ring.inverse and IsUnit. Each Transcendental module keeps one `Archimedean step: T1|T2|T3 <decl>`. Six stacked PRs take per-theorem debt from 8822 to 8695 (−127). All are green and queued, with no review asks. The movable algebra outside PR 11538 is used up. What remains is mostly extra real-parameter log, arg and cos readings, which need the cut infrastructure listed below.

## Open PRs and branches
Merge order: 11634, 11639, 11645, 11651, 11663, 11667. All are queued in the merge thread at about position 173 of 186, behind the physics-gaps-first PRs.
- qou#11634 batch 1 (BindingLawClassInvariants, BindingScaleCandidates)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b1 && git pull
- qou#11639 batch 2 (DLadderRadiusAlgebraicity, FiveTwoSaddleSumRule, Core/RingInverse)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b2 && git pull
- qou#11645 batch 3 (ClassicalLogBindingCycleCount, BondRuleGeneralN, ImQAnchorCarrier)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b3 && git pull
- qou#11651 batch 4 (FibreTowerBound, LadderConventionLocalisation, FiveTwoArgSector)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b4 && git pull
- qou#11663 batch 5 (QTetFccDeficitClosedForm, SpectatorEnergyMap, FiveTwoLevelSevenBridge)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b5 && git pull
- qou#11667 batch 6 (E0TowerWordWeights, LeverLogDerivative, LaurentBoundedness, BraidImageEigenphaseAlgebraic)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b6 && git pull

## Next derivation step
1. When tnza PR 11538 merges (the merge thread will message), take its 26 S1 modules. Same method: move the algebra to Core, put one marker per module, and keep 20–40 debt per PR.
2. When 11697, 11704 (S2), 11721 (cutOf) and 11736 (Cut.neg/smul/invPos) merge, convert SpectatorEnergyMap's 13 real-parameter readings that have no Lean consumer into Core cut lemmas. Use applyMono, logCut, logCut_mul/mulPos, Cut.smul and invPos. Retire each removed ℝ theorem with scripts/retire-to-fsh-guts.sh. log_cell_bounds stays as debt because BetaVertexBudget uses it. Never weaken a reading to rational q (hub ruling).

## Waiting on Carl (cards and taps)
- None. No cards are open from this thread.

## Beans
- None created by this thread. Parent milestone: qou-tnz0 (per-theorem strangler).

## Notes for the next session
- Memory note: s1-nuclear-strangler.md (project memory). Also see lean-cache-restore.md and tnza-physics-strangler.md.
- Container tools (re-create if lost): patched lean-build-cone.py (all local roots in IMPORT_RE, force-rebuild changed files); base-ring autolc.py from /mnt/project-files/strangler-guard-2026-12-04/base-ring/tools/ (pip install sympy); carve.py, which cuts named declarations together with their docstrings.
- Gates: scripts/transcendental-per-theorem-audit.py --check and scripts/strangler-ratchet-diff.py --base origin/main. Lower the baseline by regex edit only.
- Core must not type ℝ or ℂ (the base-ring audit flags it) and must not use [Field] or field_simp. Facts that only hold over ℝ stay in Transcendental.
- A Transcendental module must not import Bridges/* (the bridge-leak rule).
- Hub thread "Strangle each transcendental Lean proof" (cmsg_01CLiYvjTLE97k3bqmy2GDQM93vhLHfhqhCch3YfmwZvJS) owns the recipe. The merge thread is cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ.
- No empirical values in any proof.
