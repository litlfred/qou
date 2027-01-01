---
# qou-vewd
$schema: bean/1.0.0
title: "ACCURACY Conditional -> Derived (v_weak): discharge ElectroweakDressingFactor via OqSU2 Haar KMS variance & audit BringZeroModeScaleIdentification"
status: in-progress
type: task
priority: high
tags:
    - accuracy
    - gap-closure
created_at: 2026-11-28T15:38:39Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-afb0
---

2026-11-28 (Antigravity coordinator `92bff8c9-777d-458a-a380-8dd5bf5cc0f3`, assigned to `Sibling 1`): First-class `ACCURACY.md` `Conditional -> Derived` gap-closure bean for `v_weak`. Discharge `ElectroweakDressingFactor` via `OqSU2` Haar KMS variance (`#10022`) and audit `BringZeroModeScaleIdentification`; strictly proton-pinned (`physical_proton`) and anti-fit (`CAL-1/2/3` only).

- **2026-11-28 (merge-steward, PR `#10053` @ `a19f42b3970b3c367550076d0bba7501fa8e4131`)**: Discharged `ElectroweakDressingFactor` via `O_q(SU(2))` Haar KMS variance, narrowing `v_weak` from 2 premises down to 1 single scale premise (`BringZeroModeScaleIdentification`). Kept `in-progress` per Rule 13a until `BringZeroModeScaleIdentification` is discharged.

## 2026-12-13 - reopened (Rule 13a)
Status was completed, but the entry of 2026-11-28 itself says it was kept in-progress until BringZeroModeScaleIdentification (N_v = v_weak/m_p, the single remaining premise) is discharged, and the 2026-11-28 audit says it stays conditional (a physical coupling law, not an identity of complex analysis). A bean whose subject is an open premise is not closed (owner directive 2026-09-06). Reopened to todo by the kaon-selection thread. Literature not opened: arxiv.org is blocked in this session; no derivation attempted.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math/content. Verdict: open; math or content, owned elsewhere or too large for this round; no card. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-19 claim and read-through (SM-36 thread, session https://claude.ai/code/session_0151ZZK1EjsxsfvJ5kncY1e4)
Claimed by the SM-36 thread at the sibling follow-on request, then read against main 07510cc4c6. Not derived. The third-pass audit (docs/audits/2026-12-19-ew-vev-continue.md, merged) already renames the open premises: `VevUnitTwistIsProcessLetter` (beta-minus crossing does not fix chi, negative), `EwLoopClosedThroughEps` (a circular premise equal to sigma = -1, kept by the owner as a named premise 2026-12-19; a Higgs-doublet loop would give sigma = +1, a new tension). So Conditional -> Derived needs a hypercharge-blind loop content or an owner change to the premise, not more compute. Left `todo` (Rule 13a). No PR opened; this is a math-premise decision for the owner.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T15:30Z — epic-owner triage (thread "Drain swarm handover epics")
Re-read against main 801f7d798f. Nothing an agent can close here without an owner choice: the open premises VevUnitTwistIsProcessLetter / EwLoopClosedThroughEps are owner-held (2026-12-19). Left in-progress under the epic owner for tracking; no new compute run.

## 2026-12-27 18:10Z — owner chose "One research pass" (card 18:08Z)
Loop-sign premises are settled (σ = −1 custodial, 2026-12-24). The one premise left is BringZeroModeScaleIdentification (ElectroweakConditionalDischargeReal.lean). Thread "Drain swarm handover epics" runs one pass: literature first, preregistration, then a derivation attempt of the fixed-point form; result (positive or scope-(a) negative) in a PR; no production number moves. Bean stays open until the premise is derived (Rule 13a).

## 2026-12-29T08:45Z — Arakelov normalisation from a source (thread "Drain swarm handover epics", PR #21492)
Got the source via export.arxiv.org: de Jong, arXiv:math/0312357v2, §2, restates Arakelov's and Faltings' definitions. Ingested as a referenced entry (no text held). On Arakelov's normalisation the Cauchy kernel is (1/π)∂ log G², and it subtracts μ_Ar with unit weight, so the slot ArakelovCauchyPairing picks 1/π, not 1/(2π). Per real mode on Bring's curve that is 1/(8π). Also corrected my Poincaré–Lelong constant in the audit. Still open: that the v_weak readout is this pairing. That is a premise. The conjecture stays open (Rule 13a).
