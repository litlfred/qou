---
# qou-mh27
$schema: bean/1.0.0
title: 'Handover: qou merge queue state at 2026-12-27 02:27Z'
status: scrapped
type: task
priority: high
tags:
    - merge-queue
    - handover
created_at: 2026-12-27T02:35:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-swrm
---

## For the new qou merge manager

The previous merge manager stopped at 02:27Z on the owner's word. It had merged 313 PRs plus #19718 on Dec 26 and 27, each through the gates: `scripts/kg-update-check.sh --check`, `scripts/strangler-ratchet-diff.py` (plus `--fast`, run in shadow) and `scripts/paper-preflight.sh`. It used rebase-merge through `bun run cat merge:guard <pr> --merge` and never squashed.

## Held PRs

- **Train 31**: #20063, #20195, #20239, #20240, #20241, #20243, #20245, #20246. All gates passed on Dec 26 ~23:00Z. Six strangler crossings, each with a `Strangler-admit:` line citing the owner's card. The owner approved landing all eight on Dec 26 at 23:25Z, but they were never landed. Main has moved since, so re-gate first.
- **Stacked on train 31** (merge after their bases): #20242 on #20063 (20 Matrix uses), #20261 on #20195, #20268 on #20245.
- **#20311** (restate 22 results over a commutative ring): the reworded statements of 10 attested blocks read `agreement:stale` and need re-attesting: harmonic-modes-flat-twist, hecke-crossing-stochastic-tick, viscosity-half-not-forced, four-row-plancherel-hankel, full-twist-two-row-isospin, pair-counts-miss-supermultiplet-term, two-row-content-spin-casimir, oq-su2-cartan-functional-unique, oq-su2-points-jump-at-one, oq-su2-twisted-derivation-relations. It also has a strangler-dodge open-hide 0 → 4 in `lean/QOU/Nuclear/SU4FourRowHankelNormalization.lean`.
- **#20307** (SU(2) examples, bean qou-sz0i): conflicts with main in the generated `notation/definition-index.md`. Merge main and regenerate the index; never hand-merge it.
- **Not to merge**: #20110 (superseded by #20155), #19807 (folded into #20063), #19831 (targets the beans branch).

## Ready but not gated

- #20084: the last 3 half-power uses, with main merged in (head 20d1bff502).
- #20351: nucleon colour-k Jones, on the owner's card "Open it" (head 4d1a1b75d4). Its k = 2 kernel check needs about 7 GB and 2.5 minutes.
- #19567: N71 gauge-embedding premise, with main merged in (head 1db73b65283). Its thread reports the KG check, preflight and the named-choice ratchet pass, on the owner's Dec 25 tap.
- #19909: W/Z/H torus-link triplet. Checks are green.
- #20394: N18 Lean and a rewording, on the owner's tap at 03:11Z. It overlaps #20033: keep #20394's N18 wording.
- #20396: ledger refresh. #20405: an audit note on the Verma exterior cube.

## Main's gates at 829edb30f2

- KG check: PASS.
- `strangler-ratchet-diff --base 0fc708afe8` exits 1. These PRs merged without the gates between 01:28Z and 01:45Z:
  - pre-transcription, post-transcription 0 → 3 in `QOU/Core/SpinChainSymmetric.lean`, from #20212 or #20055;
  - pre-transcription, post-transcription 0 → 3 in `QOU/StandardModel/StrandSumQuantisation.lean`, from #20180;
  - 3 pre-transcription baseline entries for the Bring files `BringContact`, `BringOsculatingDivisor` and `BringPlaneSections` (#20309). Its body cites the owner's card of 2026-12-27 00:13Z, "Open, allow the three files".
- `--fast` and preflight were not finished on this head.

## Fast strangler shadow

`--fast` matched the full check on all 32 trains run (exit code and finding lines). The strangler hub reviews this on Dec 28.

## 2026-12-31 — Superseded (Scrapped)
Superseded point-in-time merge-queue snapshot (`2026-12-27 02:27Z`); live queue tracked under `qou-hd30`.
