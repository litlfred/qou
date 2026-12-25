---
thread: Strangle nuclear transcendental modules
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMAbGeiS9diLaqMiWZV6PcoK
state: working (Carl tapped "Continue, PR per batch" on card cmsg_01CLiYvjTLE97k3bqmy2GDQMP5KEd7uE3UxqDPnPLDnmGy, 2026-12-11 14:49Z)
updated: 2026-12-11T14:15Z
---
# Strangle nuclear transcendental modules (shard S1-nuclear)

## Goal and state
This is the per-theorem transcendental strangler for shard S1-nuclear (117 modules; brief at /mnt/project-files/transcendental-strangler-2026-12-04/shards-2026-12-04-2305/S1-nuclear.md). All six S1 PRs merged on Dec 5: 11634, 11639, 11645, 11651, 11663, 11667. Together they took debt from 8822 to 8695.

On main as of Dec 11, total debt is 5612 and S1 debt is 547. The largest S1 modules are QHankelOrthogonalityAndInversionReal (44), FiveTwoNinthPower (30), SpectatorEnergyMap (18) and FiveTwoSaddleSumRule (18). tnza PR 11538 was closed without merging, so its 26 modules are free again; check them on main first. All the cut infrastructure has merged: 11697 (CutBelow, LogCutOrder), 11704 (LogCutAdd, LogCutMulPos), 11721 (cutOf) and 11736 (Cut.neg/smul/invPos).

## Open PRs and branches
- qou#13445 batch 7: retires 7 SpectatorEnergyMap readings to the cut layer (18→11). Merged 2026-12-11.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/s1-nuclear-strangler-b7 && git pull
- Branches b1..b6 are merged.

## Next derivation step
Batch 7 (PR 13445) has already retired 7 of the readings below. What remains in SpectatorEnergyMap is the exp readings (same_weight_iff, state_weight, qd2_is_partition, via ExpCutAdd) and the order readings. After those, take the ex-11538 modules.
Convert SpectatorEnergyMap's 13 real-parameter readings that have no Lean consumer (routeT/routeD cells, common_factor_log_cell, cell_eq_eigen_gap, grouplike_weight, state_weight, qd2_is_partition, same_weight_iff, routeD_converted, dictionary_unit, log_cell_tower_lt_two, dictionary_beta_lt_quantum_beta, log_spectatorInvariant) into Core cut lemmas. Use applyMono with logCut, logCut_mul/mulPos, Cut.smul/neg/invPos and cutOf. Retire each removed ℝ theorem with scripts/retire-to-fsh-guts.sh. log_cell_bounds stays as debt because BetaVertexBudget uses it. After that, take the ex-11538 modules.

## Waiting on Carl (cards and taps)
- None.

## Beans
- None of this thread's own. Parent milestone: qou-tnz0.

## Notes for the next session
- Memory note: s1-nuclear-strangler.md. The Dec 5 handover is at /mnt/project-files/handover-2026-12-05/s1-nuclear-strangler.md.
- Never weaken a reading to rational q (hub ruling).
- Transcendental modules must not import Bridges/*.
- Core must not type ℝ or ℂ, and must not use [Field] or field_simp.
- Gates: transcendental-per-theorem-audit.py --check and strangler-ratchet-diff.py --base origin/main.
- No empirical values in any proof.
