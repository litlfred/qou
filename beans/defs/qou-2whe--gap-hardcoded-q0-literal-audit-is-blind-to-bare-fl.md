---
# qou-2whe
$schema: bean/1.0.0
title: 'GAP: hardcoded-q0-literal audit is blind to bare floats and to the canonical pin itself'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T11:24:04Z
updated_at: 2026-12-21T11:35:00Z
parent: qou-2002
---

`computations/audits/hardcoded_q0_literal_families_audit.py` exists to find
hardcoded transcriptions of the muon q0. Two spellings pass through it silently.
Both are in one line:

    _LITERAL = re.compile(r'["\'](1\.10997859555[0-9]{1,})["\']')
                           ^^^^^^                    ^^^^^^^^^^^^^
                           quotes REQUIRED           prefix PINNED to A/B

**1. Bare float literals are invisible.** Only a QUOTED value matches, i.e. a
string transcription. `Q0 = 1.1099785955573347` is a float64 literal and never
matches. Measured over non-deprecated `computations/**/*.py`: **201** files
carry a quoted A/B literal (visible), **130** carry a bare one, **104 carry ONLY
a bare one** — wholly invisible.

**2. The canonical pin's own literals are invisible.** `1.10997859555` is the
A/B family. Since `fca08de7d29` (2026-08-28) canonical is C,
`1.10997859564273...`, which this pattern cannot match in ANY form. **28**
non-deprecated files carry a C literal; none is examined.

**Verified against a FRESH witness, not the committed one** — that distinction
mattered: the committed witness showed assertion 2 passing, a fresh run has BOTH
assertions failing and ~219 divergent A-literals. **So this audit is loud, not
quiet** — an earlier draft of this finding said 'reports essentially nothing',
which was reading the stale committed witness. The defect is that its loudness
covers one spelling while two pass through.

Worked case (found via `qou-tekx`, not via this audit): the three
`probes/he_nu_sdp_*` producers, each `Q0 = 1.1099785955573347` bare, each NOT
LISTED. Three C-literal files spot-checked, also NOT LISTED.

## Do NOT just widen the regex

That would be worse than the blind spot. A class-(b) site in
`q0-literal-classification.json` names a superseded value **in order to detect
it** — my own census extension does exactly this and must carry all three — and
a witness recording history legitimately quotes A. The certain finding is about
the DETECTOR; the per-file verdict is not settled. Any widening needs the
triage classes extended alongside it, and the `BASELINE_DIVERGENT = 61` ratchet
re-baselined deliberately rather than as a side effect.

Documented in the audit's own source (comment-only; verified zero non-comment
lines changed) so the next reader is not misled by its output.


## THIRD BLIND SPOT: scope (measured 2026-08-30)

`_SCAN_ROOT = HERE.parent` resolves to `computations/` and nothing else, so
every producer outside that tree is unscanned. Measured .py files carrying a
q0-pin literal outside `computations/`, excluding `_deprecated`:

    19  docs/audits/scripts          <- EMITS COMMITTED WITNESSES; entirely unscanned
     3  qou-mass/src/qou_mass/_internal   (generated mirror — never hand-edit)
     2  tools/qou-substrate/python/qou_substrate
     2  tools/pyhecke/tests
     2  tools/pyhecke/python/pyhecke
     1  tools/qou-substrate/tests
     1  tests

`docs/audits/scripts/` is the one that matters. Found via `qou-tekx`: 6 of the
10 literal-transcribing producers behind unstamped off-canonical witnesses are
`docs/audits/scripts/keystone_*_probe.py`, invisible to this audit purely
because of where they live.

So the three blind spots are **quotes required**, **prefix pinned to A/B**, and
**scope limited to computations/** — and the same caution applies to all three:
widening without extending the triage classes would flag the class-(b) sites
that carry a superseded value in order to detect it.


## Progress Update — 2026-11-16 (PR litlfred/qou#8182)

- [x] **Lean 4 Formalization (`0` `sorry`, `0` vacuity audit hits/advisories)**:
  - `folio/quantum-observable-universe/lean/QOU/MassTheory/CrossAnchorStraddleAndSelfCertification.lean` (wired into `QOU.lean`) proves:
    - `stageB_truncation_bias_and_coxeter_trace` (`qou-2t9y`)
    - `detector_union_and_truncation_secant` (`qou-2whe`)
    - `operator_input_straddle_residual_and_amplification` (`qou-qyef`)
    - `env_diff_confound_and_true_pin_swing` (`qou-o922`)
    - `cal2_self_certification_roundtrip_and_discrepancy` (`qou-tekx`)
- [x] **50-dps Verification Probe & Witness (`0` raw `float64` fields)**:
  - `computations/probes/cross_anchor_straddle_and_self_certification_probe.py` -> `computations/probes/cross-anchor-straddle-and-self-certification-probe.witness.json` (`allPassed: true`, 5/5 assertions, `scriptHash: ccf81d198aee`, `scriptCommitSha: aa5f4d7a1cb250599dfceca8aa1274da33800a1a`).
- [x] **PR**: `litlfred/qou#8182` (`e87dd879c9ba7ce8a4dbb4751ce6e8dadbaf371b`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).

## 2026-12-20 re-measure on main d50adb012f (thread "Drain the stability backlog chores")
The audit is not wired into precision-gates.sh or staleness-gates.sh, and a fresh run fails both of its assertions (100+ divergent A literals). The three blind spots are unchanged: quotes required, A/B prefix, computations/ only. The wired q0 gates (q0_value_drift_audit.py, q0_anchor_consistency_audit.py, q0_anchor_ratchet.py) read witness fields, not source literals, so no wired gate sees a bare float q0 literal in source. Widening needs the triage classes extended first (as this item says), so it is not a drive-by. Not claimed.

## 2026-12-21 claimed (thread "Work the backlog, lane 1 of 3")
Widening the audit with triage classes extended alongside (tooling PR; no content change).

## 2026-12-21 PR #16844 (head 617b4542b4587da4f3fb21f64184b123c06efec4)
Wide pass scan_wide(): quoted+bare, A/B+C, 7 roots; legacy scan() unchanged (ledger keys on it). First run: 464 literals / 301 files (legacy sees 114); 31 divergent untriaged code sites (a?) = new ratchet. Close this bean when #16844 merges; the 31 a? sites are the follow-on read queue.

## 2026-12-21 completed: PR #16844 merged
The three blind spots are covered by the wide pass. Follow-on: the 31 untriaged (a?) code sites in the witness result.wide_scan are a read queue, and legacy assertions 1-2 stay red (107 vs baseline 61) until the ledger is re-baselined against the C anchor.

## 2026-12-21 follow-on PR #16853 merged
Ledger re-baselined (107 classified; 34 drained rows moved to drained_2026_12_21), wide pass 31 -> 0 via q0-literal-classification-wide.json. Assertion 2 of the families audit still fails by design change (all A literals diverge from C at one char).
