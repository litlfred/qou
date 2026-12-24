---
# qou-ft38
$schema: bean/1.0.0
title: 'RECHECK: colour-weighting trace magnitude fails on β_Bor (reference witness on the other word)'
status: completed
type: task
priority: normal
created_at: 2026-12-19T14:06:50Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-5vkl
---

Re-scored on β_Bor in PR #15964. computations/probes/colour-weighting-trace-magnitude.witness.json True→False: it compares against atomic-tr-m-mpfr, which carries the grouped word. Re-score that reference on β_Bor, then re-run. Cited in docs/audits/2026-12-10-uncited-negative-results-ledger.md. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.

2026-12-19 15:05Z claimed by thread 'Run zero-fit benchmarks' (coordinator relay).

## 2026-12-19 result (PR 15991)
The reference witness was already on beta_Bor (2026-12-16); the probe hardcoded the grouped-word deuteron value. Copy converted to a live read of atomic-tr-m-mpfr-50dps-proton; re-run 5/5 pass. Gap 1.41494661063e-4 unchanged. Side finding: canonical_tr_m_via_rust BIN_CANDIDATES points at tools/hecke-engine/target, binary now builds to target/release.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
PR #15991 is merged and computations/probes/colour-weighting-trace-magnitude.witness.json on main has allPassed true. Not re-run by me. The side finding (canonical_tr_m_via_rust.py looks only in tools/hecke-engine/target) is still true on main; this thread takes it as a separate chore.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
