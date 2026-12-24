---
# qou-mhij
$schema: bean/1.0.0
title: 'z-parameter-echo is NOT a safe class: C propagates into payload that never equals z_C'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-23T23:05:02Z
updated_at: 2026-12-19T11:16:24Z
parent: qou-cdx1
---

The 2026-08-23 convention-C witness triage (docs/audits/2026-08-23-convention-c-witness-triage.{md,json}, bean qou-z11r, PR #5510) classifies 40 of 58 witnesses as z-parameter-echo -- 'C appears ONLY in z/markov-named fields, the witness recording which z it used' -- i.e. the benign class. That classification has a structural blind spot and vhat-per-crossing-chain is a MEASURED instance. The classifier keys on which FIELDS HOLD THE C VALUE 0.4993203340. But a producer can CONSUME z_C arithmetically and emit a result that does not equal z_C, so no value test can see it. vhat_per_crossing_chain computes V-hat = z*a + b. Its witness is classified z-parameter-echo with n_fields 1 (.constants.z). Regenerated under D it moves vhat_genuine_z_a_plus_b from 1.146101521079414 to 1.282420580225582 (+11.9 pct) on the proton sigma_0 record, and 0.9295042446238508 to 0.8934352738524302 (-3.9 pct) on another, with the p/n Delta figures moving with them. That is payload-or-mixed wearing an echo label. SAME SHAPE AS THE DETECTOR-BLINDNESS TAXONOMY, ONE LEVEL UP: that taxonomy catalogues detector-blind SOURCE spellings and the triage's value test is the correct answer to it; this is a detector-blind PAYLOAD PROPAGATION, which the value test is blind to by construction. The right discriminator is not the witness's field values but whether the PRODUCER uses z downstream of reading it -- which requires the producer, not the witness. NOT EXTRAPOLATED: I have one measured instance, not a count. The other 39 echo-class witnesses need re-checking against their producers; some will be genuine echoes (a witness that records z and never uses it). Do not assume the class is empty and do not assume it is all payload. Two of the 40 have producer null in the JSON twin, so for those the producer check is not even available.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8378, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-12-15 — re-measured (milestone drain qou-sfms, batch A, theme card 'convC' option A)
Measured on main a9aa42ae43 (2026-12-15): scripts/convention-c-producer-audit.py → 18 actionable convention-C Markov-parameter sites (11 sites/9 files exploratory probes, 6 sites/6 files computations/qbeta blocked on qou-cds1, 1 site/1 file live producers; 137 deliberately C-named comparison sites not counted); scripts/convention-c-witness-audit.py → 2 witnesses (ak-lp-dual-face, 129 dead-block entries; y-lambda-macdonald-telescope, 14 half-integer-power expressions); scripts/convention-c-value-audit.py → 51 C-sqrtvar sites.
The residue is tracked on qou-wgta. This bean's own open items were not verified closed, so its status is unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-15 — convention-C theme, manager option A (milestone drain qou-sfms, round 2, batch compute-binding)
Checked, stays open: its work is not a site count the audits close (a detector to build, a table or block to fix, a result to redo in convention D, or an owner ruling). Residue counts now live on qou-wgta.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.


## 2026-12-19 re-check (thread: Drain witness hygiene beans)
Re-checked the 40 witnesses the 2026-08-23 triage classed z-parameter-echo, on main at this date.
- 2 witnesses no longer exist.
- 32 no longer contain 0.4993203 anywhere.
- 6 still contain it. 5 hold it only in a labelled comparison arm (b4-slater-antisymmetrizer-exchange-sign rows/z_naive; deltalambda-bareven-b4-magnitude z_naive; deuteron-naive-z-physical-but-does-not-close z_naive_C_historical; qbeta-ladder-required-phase conventions[0]; h4-markov-weights-closed-form cross_check_alpha_k_jones_markov_h4/markov_z, labelled C deliberately). The sixth, reeb-g-structural-identity constants/z, is 1/[2]_v, equal to z_C numerically but a different object.
- Producers: scripts/convention-c-value-audit.py --all classes 148 C + 52 C-sqrtvar sites corpus-wide; none of them is in any of the 27 producers of these 40 witnesses (all their Markov-z bindings are D).
Conclusion: no live C propagation into these payloads. Caveat: the value audit sees bindings, not arithmetic downstream of a binding, so a C value computed inside an expression would still be missed; that limit is the general detector-blindness caveat, not specific to this bean.
