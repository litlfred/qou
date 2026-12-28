---
# qou-mr17
$schema: bean/1.0.0
title: Review of main 2026-12-01 to 12-17 — follow-ups from the digest
status: completed
type: task
priority: normal
tags:
    - needs-owner
    - post-merge-review
created_at: 2026-12-17T13:25:32Z
updated_at: 2026-12-28T05:31:23Z
parent: qou-xip2
---

Digest: docs/audits/2026-12-17-main-review-2026-12-01-to-12-17.md (PR #15413, draft).
Window: 55458534b..90c5f8bb7, 2,894 merged PRs. Review only; nothing changed.

Open follow-ups (each needs an owner call or a follow-up PR):

- [x] N64 to N67 were added to the named-choices register in #14091 with no
      recorded owner card (the PR body said adding them waits for the owner).
      N64 and N66 are active. Owner to confirm or retire.
- [x] Stage-T2 wave of 12-08 to 12-10 (#13253 to #13357, 71 feat(...) PRs):
      three scorecard rows were relabelled Selected only after the owner asked.
      Audit every other row the wave introduced for selected ingredients.
- [x] "substrate" is in 45 QOU prose blocks (5 at the window start); ruling
      2026-11-27 says aether. Rewording is content: ask the owner first.
- [ ] scripts/generate-accuracy-scorecard.py --check fails on main:
      computations/accuracy/accuracy-headlines.witness.json is stale.
- [x] Axiom guard registry names a module with no source:
      QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.VolumeTowerDecomposition.tendstoZero
- [x] transcendental-per-theorem audit and strangler-ratchet-diff did not
      finish inside 100 s in the review container; re-run where Lean is built.
- [x] N51 to N54 (production nuclear arm constants) are labelled fits or
      selected constants and still feed the headline nuclear rows.

Not follow-ups (recorded so nobody re-reports them): the 4 real sorries in
FothLeitner2003 are "as printed" errata under the 2026-12-04 ruling; no axiom
was added net (117 to 74); KG JSON-LD check and check:l1-complete pass.

## 2026-12-19 — items 4 and 5 re-measured on main (thread "Finish mixing and electroweak PRs")

- **Item 5 (axiom-guard registry names a module with no source): resolved on main.** `scripts/lean-axiom-guard.py --print-modules` now lists 101 modules, and every one resolves to a `.lean` source under `folio/*/lean`. The row `…HyperbolicVolumeTranscendence.VolumeTowerDecomposition.tendstoZero` is gone, and its source now lives at `HyperbolicVolumeTranscendence/VolumeTowerDecompositionTendstoZero.lean`.
- **Item 4 (scorecard `--check`): the original failure is gone, but the check is still red for other reasons.** The stale `accuracy-headlines.witness.json` is no longer reported. Run with the exact stack (python-flint installed; without it the script refuses to run, rc 2), `--check` fails rc 1 for two reasons:
  1. `ACCURACY.md` is out of date. This is routine, and the merging agent regenerates it with `--write`.
  2. Two witnesses have no `computedAt`: `computations/probes/coulomb_lattice_strand_sum/lattice-strand-sum.witness.json` and `computations/probes/coulomb_site_sum_all_mirror/site-sum-all-mirror.witness.json`. Both are written via `q0_stamped`, whose `_setdefault_provenance` does not fill `computedAt`. Handed to the I14 thread (qou-7aum owner, "Finish library ingests and translations") rather than edited here, because that code is in flight there.
  There are also 11 import-cone staleness warnings (qou_substrate `_witness_io.py` and `_constants_mp.py` changed 12-19). These are warnings, not failures.
- Items 1–3, 6 and 7 are unchanged and need the owner or their own run. The bean stays open.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-xip2` by the owner-approved 2026-11-22 rule (orphans get a topical epic): review-of-main follow-ups; epic "Continuous Repo Backlog Drain". Old parent: none.

## 2026-12-23 — claimed

Claimed by thread "Prove the photon–electron spectral duality" (session https://claude.ai/code/session_01Qmmkt5rQBsdk5N7WYx8fWh): check every open item against current main and gather what is left for the owner. No math, no paper text and no scored value is changed.

## 2026-12-23 — every item re-checked on main at 0581a9b2f1

| Item | State | Evidence |
|---|---|---|
| 1. N64 to N67 | Settled | Owner card 12-17 17:47Z "Accept + re-check retirements", and "Ratify N64/N66" the same day (owner-rulings.md). Re-check: N67 passes, N65 merged into N64 (PR #15431, cf2c943e28). `named-choices-ratchet.py --check`: 16 counted, 18 active, N64 and N66 among them. |
| 2. Stage-T2 wave audit | Settled | Fit audit PR #15434 (merged f649b6e7b6) and Conditional-rows audit PR #15419 (merged 2ff1e359cb). 57 rows relabelled Selected; on 12-17 the owner took only "Inherited → Selected". Of the 51 rows the fit audit listed, main now shows 28 Selected, 20 Conditional, 1 Reading, 1 Derived, 1 Fit (matched by row text, first match). The best-of-several and measured-input options were on that card and were not chosen, so those rows stay as they are. Leftover: the source list in `generate-accuracy-scorecard.py` still calls the Type-B muon witness "[Derived]". |
| 3. "substrate" in prose | One new use | Reworded by PR #15421 (b2ac8b8874, 40 blocks) and PR #15417 (cf4aa0b94b). One block written later uses it again, in its title and first sentence: `observations/substrate-parameter-locality` (0b691cf71a, PR #17245). Other `.md` hits outside the generated indexes are labels, equation names or file names. Paper text: on the owner card. |
| 4. Scorecard `--check` | Red for a new reason | The witness this item named is no longer reported, and the two missing `computedAt` were fixed in PR #15893 (8b5c25af35). The one failure now: `computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json` is older than its producer, last changed in d441a3772d (PR #17765, qou-sdx10). It needs a rerun of the producer. Not done here, because it is a scored-value computation. |
| 5. Axiom-guard registry | Settled | 100 modules listed, every one has a source on main. The source moved to `VolumeTowerDecompositionTendstoZero.lean`. |
| 6. The two audits that did not finish | Settled: both ran | `strangler-ratchet-diff.py`: exit 0 on PR #18429 against 27cb4a9c83. `transcendental-per-theorem-audit.py --check` takes 5 min 8 s and is red on main: debt 2841 against a baseline of 2214, 63 modules grew, 36 of them in `MathlibExt/BostConnes`, whose drain is qou-bcdrlsnx. I did not trace the other 27 to a work item. |
| 7. N51 to N54 | Three of four gone from the production code | N51 and N54 derived (8d08bea337, PR #17162). The N53 cap was dropped (PR #14521, ca480f9aa2; producer line 599). N52, `a_ref_ln = 150`, is still in the producer (line 449); open question qou-nq52. qou-nk52 is marked completed, but PR #15237 proved a scaling reduction and did not remove the constant. |

Out-of-date paper and scorecard text found on item 7: the N53 row of `intro-named-choices.md`, the 12-22 ruling row, and the production-arm comment and label in `generate-accuracy-scorecard.py` still name N53 as a selected constant of the production arm. The code dropped it on 12-15.

Limits: the axiom-guard check was that sources exist, not a Lean run. The 20 Conditional rows were not audited again.

## 2026-12-24 — items 3 and 7 closed by PR #18600

Merged 07:26:46Z (issue #18599; owner card tap 00:40:23Z, "Fix both"). `observations/substrate-parameter-locality` says "aether parameter", and the N53 row, the scorecard text and its generator say the cap is dropped. The N52 constant stays under qou-nq52.

Left open: item 4 only. `scripts/generate-accuracy-scorecard.py --check` still reports `computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json` as older than its producer (seen on 2026-12-24 at de09db14d9). Rerunning that producer can change a scored value, so it needs the owner.


## 2026-12-27T14:12:00Z — claimed by thread "Drain stability epic, fourth sibling"

Owner 2026-12-27 14:07Z: one agent per epic in qou-5vkl. This thread owns epics qou-5bkr, qou-xip2, qou-nu9d. Re-measuring on main 801f7d798f before working.


## 2026-12-27T14:45:00Z — thread "Drain stability epic, fourth sibling"

Item 4 re-measured on main 801f7d798f. The nine-strand witness it named is no longer reported. --check is now red on two other SELF-stale witnesses: weinberg-two-stage-chiral-threshold (re-run gives an identical payload; refreshed in PR #20804) and dn2m-stage20-ln-fp (producer gained only an env-gated DN2M_GAP=surface arm; regeneration needs the stage-19 precompute, left to the dn2m arc), plus the routine ACCURACY.md --write. Issue #20803. Once #20804 merges, every item of this digest is settled; the check going red for new witnesses is ongoing hygiene, not this bean.

## 2026-12-27T22:44:51Z — thread "Drain stability epic, fourth sibling"

Item 4 re-measured after merging main: --check red on three SELF-stale witnesses (k4-colour-tower-slots-k2, dn2m-stage8, dn2m-stage20). All three producers changed only in d512712e70 (strict mpf JSON encoder), which cannot change the output. k4 was re-run with the full environment, payload identical (PR #20804, 1c94239a65). The two dn2m witnesses need the stage-19 precompute, so they are left to the dn2m arc. The digest items are settled once #20804 merges. A red --check from new witnesses is ongoing hygiene, not this bean.

## 2026-12-28T05:31:23Z — completed (thread "Drain public release and backlog epics")
PR #20804 merged 2026-12-28 05:30Z with the weinberg and k4 refreshes. The two dn2m stage witnesses stay with the dn2m arc (need the stage-19 precompute); nothing else in this digest is open here.
