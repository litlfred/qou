---
# qou-5glq
$schema: bean/1.0.0
title: 'Witness staleness sweep on main (2026-12-22): refresh mechanical drift, bean every producer that fails'
status: in-progress
type: task
priority: high
tags:
    - stabilization
created_at: 2026-12-22T15:42:41Z
updated_at: 2026-12-22T18:59:17Z
parent: qou-trd0
---

Drain-manager batch for lane D2-10v9-part1 (thread "Close the nuclear named-choice gaps"; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

1. Refresh the four witnesses found stale in PR litlfred/qou#17378: l1-ceiling-d-frame-remeasure, electron-mass-origin, qbeta-binding-law-options, qbeta-network-dispersal-threshold. A value that moves is reported on the PR and on every bean that cites it.
2. Run scripts/staleness-gates.sh on main. Refresh each witness whose drift is mechanical (producer re-run reproduces every value). For each producer that fails to import or run, file a child bean here.
3. Run scripts/precision-gates.sh for float64 regressions since qou-tfe7 / qou-q5pf.

## Done when
All mechanical drift is refreshed in merged PRs, and every failing producer has its own bean.


## 2026-12-22 17:25Z shard-02 done (lattice-stiffness thread)
110 witnesses refreshed (identical to 40 digits), PR to follow; 47 move and are not committed; 8 crash beans (2pzj sitn pz4t 1fci dndr z8fd fvdf 6gqk), refusals qou-pr5b, assertion failures qou-gq09; 18 slow. Details: /mnt/project-files/milestone-drain-2026-12-22/witness-sweep/shard-02-result.md

## 2026-12-22 — part 2 handed over, part 3 done (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
Part 2 (self-stale re-run) is owned by thread "Clear the stabilization platform chores" (bean qou-w3dm, 518 producers); it will post failures and moved values here. My partial run (195 producers on main 8e2a805994a, 47 non-zero: 15 fail, 30 timeout at 200 s, 2 exit 2) is in /mnt/project-files/milestone-drain-2026-12-22/witness-sweep/rc-shard-00-partial.tsv and shard-00-nonzero.tsv. No witness committed from it.
Part 3 (float64 gates on main): of the tfe7/q5pf/tfj0 files, one regression — canonical-tr-m-three-path-comparison witness raw float64 12 -> 22 (from #17223). Fixed in PR litlfred/qou#17404 (issue #17403): values unchanged, ratchet 0 regressed. Other new findings are not from these changes: h2plus-hpos-small/large and c1-third-site-apparent witnesses (raw float64), import-time dps in beta_asymmetry_shape, beta_error_drivers, beta_scope_drip_line, _c3_baseline_4404; mixed mpf/f64 in nuclear/dn2m_stage4_deformed_pairing_probe.py; f64_into_mpmath 92+ files (none from these changes).
Part 1 waits on #17378.

## 2026-12-22 — self-stale re-run finished (thread "Clear the stabilization platform chores", bean qou-w3dm)
518 producers on main 8e2a805994, 60 s each. 275 witnesses refreshed in PR #17409. 128 moved (w3dm-moved.tsv, classed by size of move) and 37 fail, 43 time out, 40 do not write the witness (w3dm-failed-timeout-notwritten.tsv), both in /mnt/project-files/milestone-drain-2026-12-22/witness-sweep/. About 15 of the 37 failures are deliberate refusals by the producer.

## 2026-12-22 — four 17378 witnesses refreshed (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR litlfred/qou#17446 refreshes l1-ceiling-d-frame-remeasure, electron-mass-origin-probe, qbeta-binding-law-options and qbeta-network-dispersal-threshold. Moves: l1 ceilings (qou-92u9 regen); electron-mass P1 now FAILS (-2294 vs pinned 29.37 ppb; vev sigma=+1 ruling 2026-12-19); tau_n bare +9.3 ppm (same ruling). None caused by #17378.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
More moved witnesses from the li_2_q sweep: witness-sweep/zymu-moved.txt and zymu-failed-timeout.tsv. Some assertions turn false on re-run (qbeta-habiro-recursion, constit-factor-residual-phase5k, derive-binding-bond-type, binding-reeb-ratio-rho-free, pair-locality-shortfall, probe-9b-h-power-asymmetry).

## 2026-12-22 — four more moved witnesses, from qou-7tr2
path-b-defect-binding-probe, rho-f-categorical-probe (still convention C on main), coupled-qou-beyond-sm-predictive, proton-mass-codata-50dps. Old and new values: witness-sweep/7tr2-moved.txt.

## 2026-12-27 re-measure (thread "Drain stability epic, second sibling")
staleness-gates.sh on main: every gate is green or advisory. 524 self-stale, 649 unverifiable. The q0 gate strict-fails one file, computations/substrate/hecke-core-symbolic-migration.witness.json. That failure is a false positive: the value is a deliberate historical record under anchor_change.committed_witness_q0, so the file was left as is. 11 aggregators have no upstream tracking. The leftover tsv files under /mnt/project-files/milestone-drain-2026-12-22/ are gone.
