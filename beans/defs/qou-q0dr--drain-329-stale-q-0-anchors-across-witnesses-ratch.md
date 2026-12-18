---
# qou-q0dr
$schema: bean/1.0.0
title: 'DRAIN: 329 stale q_0 anchors across witnesses (ratchet baselined)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-06T23:23:43Z
updated_at: 2026-12-15T17:25:34Z
parent: qou-2002
---

q0_value_drift_audit.py classifies 1617 q0-bearing witness fields: 699 canonical (CAL-2 muon), 564 proton-pin (DOCUMENTED, legitimate -- do not touch), 329 STALE at -0.00284 ppb (2840 ppQ, ~2840x the L1 <=1 ppQ goal), 25 unknown. The stale value 1.10997859555418057528159407960950937799328227995870 matches no documented pin; it agrees with canonical only to 12 digits, i.e. an older or looser solve. ~229 of the 329 are in computations/_deprecated. DRAIN BY RE-RUNNING PRODUCERS, never hand-edit; then --rebaseline (count must go DOWN). Also: 3 witnesses carry 1.1097090248999998962631252652499824762344360351563, a float64 value serialized to 50 dps (option-e-canonical-reeb-v5, option-e-v6-combined-canonical) -- separate float64-padding defect. Found via qou-ny4j follow-up.

---

**ID CHANGED 2026-08-30: `qou-rrgk` -> `qou-q0dr`.** This bean and
`qou-rrgk--germ-viability-probe-...` both carried the ID `qou-rrgk`, and
`beans show qou-rrgk` resolved silently to *this* one -- so the germ bean was
unreachable by its own ID, and a commit message citing `qou-rrgk` read as
closing a q0-drain task it never touched.

This bean was chosen as the rename target because its ID was cited **nowhere**
outside `.beans/`, while the germ bean's is cited in four tracked files
(`computations/alpha_em_germ_viability_probe.py`,
`computations/alpha-em-germ-viability.witness.json`,
`docs/audits/2026-08-29-alpha-em-germ-viability-live.md`, and a landed commit
message). Verified with `git grep` at rename time; no intra-`.beans/`
references and no parent/child links existed either.

Report and guard: bean `qou-ut5r`.

## Progress Update (2026-11-16, PR #8188)
- [x] Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/CodataTruncationAndQ0AnchorRecentering.lean` (wired into `QOU.lean`, `0` `sorry`, `0` vacuity advisories across all 7 static audits).
- [x] Paired with 50-dps `mpmath` + `sympy` verification probe `computations/probes/codata_truncation_and_q0_anchor_recentering_probe.py` and stamped witness `computations/probes/codata-truncation-and-q0-anchor-recentering.witness.json` (`allPassed: true`, `0` raw `float64` fields, `scriptCommitSha: 4f0055fd85b9bb82232f9b87ef757139e895bd6d`).
- [ ] Awaiting merge of PR [`litlfred/qou#8188`](https://github.com/litlfred/qou/pull/8188) (`548ed6acbe88e5772065a0fdb4d623f3472d3430`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Re-ran computations/q0_value_drift_audit.py on main: 'stale total: 5   baseline: 329   NEW: 0' (3,835 q0-bearing fields: 68 canonical, 3,733 proton-pin, 5 stale, 26 unknown). Left: 5 option-e/probe fields and a --rebaseline to lock 329 → 5. Not closed.

## 2026-12-15 accuracy-witness batch (owner card R, "Everything, including migrations")
Fixed and merged: PR #14714 (qbeta coherent-collapse re-pinned to Q_50_DIGIT_STR), PR #14738 (keystone step-1 gate: q_at("proton") TypeError fell back to a stale literal; two-quark sweep re-pinned), PR #14746 (6 writer-less stale witnesses moved to fsh-guts/retired/stale-q0-orphan-witnesses-2026-12-15; plancherel 4-count key relabelled q0_frozen_codata2018_muon). q0 drift audit STALE 15 -> about 6.
Still stale: term5-aK-audit and qbeta-h4-route-a-gate (producers do not finish in 50 min; need a multi-hour run), build-six-term-substrate-model-b (blocked, qou-imkb), delta-n2-placeholder-audit (owner, qou-s1yn), top-level alpha-k-jones-markov-h4 (kept on purpose: known-positive fixture of consumer_control_arm_audit.py).
