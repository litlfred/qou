---
# qou-ng5n
$schema: bean/1.0.0
title: qou-9ugp remaining surface is 83 COMPUTE candidates, not the 48 reported — 35 in computations/ top level are counted nowhere
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T04:05:58Z
updated_at: 2026-12-22T15:11:01Z
parent: qou-trd0
---

## Measured 2026-09-04 with a committed, self-tested tool

Do not quote this; re-run it. `computations/audits/retired_pin_live_code_audit.py`
(`--selftest` 8/8) over `computations tools scripts`:

    files containing the string  : 209   (what grep reports)
    ...with it in LIVE CODE      :  97   (grep over-counts 2.15x)
      COMPUTE    83      <- candidates
      UNCLEAR     2
      REFERENCE  12

    COMPUTE by directory:
      computations                                  35
      computations/qbeta                            29
      computations/audits                            9
      computations/substrate                         6
      computations/habiro                            2
      computations/hecke                             1
      computations/markov                            1
      tools/qou-substrate/python/qou_substrate       1

## The correction

A 2026-09-04 check-in recorded the remaining surface as **"48 producers, NOT the
137 a grep reports — grep over-counts ~3x. Breakdown: qbeta 31, audits 11,
substrate 6."**

Two things are wrong with it, and the second is the costly one.

**The over-count factor is 2.15x, not ~3x** (209 -> 97). Minor.

**The 48 is THREE DIRECTORIES, read as the whole tree.** qbeta, audits and
substrate together are 44 of the 83 COMPUTE candidates. The other 39 —
**35 of them in `computations/` TOP LEVEL**, plus habiro, hecke, markov and
`qou_substrate` itself — appear in no reported figure at all. An agent working
from 48 drains three directories, reports the tranche complete, and leaves
~39 files still binding the retired pin as a number.

Same failure shape as the "31 producers COMPLETE" correction earlier in this
arc: a scoped count inherited and re-reported as a total. The defence is that
the tool is committed and prints its own scope line, so the next reader can see
what was and was not scanned.

## COMPUTE is a CANDIDATE list, and that is calibrated rather than asserted

Hand-checked 4 files: **3 true positives**, each literally
`q = mp.mpf("1.1099785955573347...")` — `gap_a4_numeric_search`,
`lever1_gevrey_order_pin`, `binding_wn_derive_or_refute`. **1 false positive**:
`muon_pin_three_values_probe`, which carries the pin inside an assertion DETAIL
STRING and is legitimately about the three muon values.

The tool now requires the literal to PARSE as a number, which is what separates
`mp.mpf("1.10997...")` from prose containing a number; that case is pinned in
the selftest. Several `audits/` entries will still be legitimate for the same
reason — confirm one at a time, do not sweep.

## Not yet drained

Nothing in this bean is fixed. It is the measurement plus the tool. The drain
order that follows the risk is: `computations/` top level (35, largest and
entirely unreported), then qbeta (29), then the rest.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8403, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-12-03 — re-measured (session_0151ZZJy1AVkFZ7kVUxgipSw)

`python3 computations/audits/retired_pin_live_code_audit.py --selftest` 8/8; then `... computations tools scripts` on main `7d3442341`: 180 files contain the string, **60 in live code: COMPUTE 29, UNCLEAR 2, REFERENCE 29** (was COMPUTE 83 / UNCLEAR 2 / REFERENCE 12). COMPUTE by directory: computations 10, audits 8, substrate 6, habiro 2, hecke 1, markov 1, qou_substrate 1; **qbeta 0** (was 29). UNCLEAR: `markov/markov_identity_symbolic_probe.py`, `qbeta/qbeta_d_n1_factor_bar_midpoint_probe.py`. Not drained here: each site changes the number a producer computes, so it is per-file and not hygiene. Stays `todo`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.


## Re-measured 2026-12-19 on main 95c4efb43b (Run zero-fit benchmarks thread)

Same tool, same scope (computations tools scripts), --selftest 8/8:

    files containing the string : 164
    ...with it in LIVE CODE     :  45
      COMPUTE    15   (audits 8, computations 5, markov 1, qou_substrate 1)
      UNCLEAR     2   (markov_identity_symbolic_probe.py, qbeta_d_n1_factor_bar_midpoint_probe.py)
      REFERENCE  28

COMPUTE went 83 -> 29 (earlier note) -> 15. The migration is still draining. Do NOT change any value until each of the 15 has been checked against docs/coordination/owner-rulings.md: the audits/ hits may be deliberate comparisons (E1), and a retired c3 or pin value may be load-bearing for a ruling. Next: a per-site triage table, then ask the owner before editing. Stays todo.


## Per-site triage, 2026-12-19 (main 95c4efb43b). Nothing edited.

15 COMPUTE + 2 UNCLEAR, read one at a time:

- **12 detectors** (computations/audits/* x8; codata_truncation_audit, q0_provenance_audit + its test, mpf_import_time_dps_audit, witness_float64_padding_audit): the literal is the search key they look for. They are correct and are audit-tool false positives. Fix at the tool: exempt files whose purpose is detecting the pin. Small, but it is a tool change.
- **peel_anchor_identification_probe.py:112** identifies which pin a recorded witness used, so the retired value is the right key. Deliberate, not a defect.
- **markov_identity_symbolic_probe.py:209** (UNCLEAR) is already labelled muon_q0_RETIRED_PIN with a comment. Deliberate.
- **qbeta_d_n1_factor_bar_midpoint_probe.py:190,200** (UNCLEAR): sample points for a closed-form identity check, where any q works. But line 200 prints it under the label 'muon', which is the retired value. Cosmetic, and touches no number in a witness.
- **tools/qou-substrate/.../_constants_mp.py:425 Q_MUON_50_DIGIT_STR** is the ONE real site. It still holds the retired frozen value (A), while canonical has been CODATA-2022 (C) since fca08de7d2. It is a package constant, so changing it moves every consumer, and AGENTS.md constraints 1, 2 and 4 (anchor-defining, keep the definition, do not split) govern it. This is an owner/qou-tekx decision, not a drain item.

Net: the drainable surface is about 0 numbers. Open: (a) the owner decision on Q_MUON_50_DIGIT_STR; (b) an optional audit-tool exemption for detectors. Stays todo.

## 2026-12-22 — closed: every live hit is legitimate (thread "Drain the stability backlog chores")

Re-ran the item's own tool on origin/main 25651c4f38: `retired_pin_live_code_audit.py --selftest` 8/8, then over `computations tools scripts`:

    files containing the string  : 163
    ...with it in LIVE CODE      : 45
      COMPUTE    15
      UNCLEAR    2
      REFERENCE  28

Hand-checked all 17 COMPUTE and UNCLEAR files one at a time, as the item asks. None is a producer computing with the retired pin as its q:
- 13 are audits or tests whose subject is the retired value (he4_witness_convention_attribution_probe, inherited_q0_pin_audit, muon_pin_A_residual_surface_audit, muon_pin_migration_stage1_inventory, muon_pin_witness_census, producer_baked_pin_audit, q0_cross_layer_fallback_scan, q0_hardcoded_pin_audit, codata_truncation_audit, mpf_import_time_dps_audit, witness_float64_padding_audit, q0_provenance_audit, test_q0_provenance_audit).
- 3 are comparison probes that hold the muon and proton pins side by side by design (markov/peel_anchor_identification_probe, markov/markov_identity_symbolic_probe "muon_q0_RETIRED_PIN", qbeta/qbeta_d_n1_factor_bar_midpoint_probe).
- 1 is the named constant itself: `Q_MUON_50_DIGIT_STR` in qou_substrate/_constants_mp.py, which its own comment says must stay frozen (qou-1c4y, PR #5500).

So the 83 COMPUTE candidates of 2026-09-04 have drained to 0 real defects; the tool's COMPUTE count of 15 is its known false-positive floor for pin audits. Nothing was edited.
