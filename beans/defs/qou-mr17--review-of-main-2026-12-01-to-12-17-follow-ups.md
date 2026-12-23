---
# qou-mr17
$schema: bean/1.0.0
title: Review of main 2026-12-01 to 12-17 — follow-ups from the digest
status: in-progress
type: task
priority: normal
tags:
    - needs-owner
    - post-merge-review
created_at: 2026-12-17T13:25:32Z
updated_at: 2026-12-23T17:40:00Z
parent: qou-xip2
---

Digest: docs/audits/2026-12-17-main-review-2026-12-01-to-12-17.md (PR #15413, draft).
Window: 55458534b..90c5f8bb7, 2,894 merged PRs. Review only; nothing changed.

Open follow-ups (each needs an owner call or a follow-up PR):

- [ ] N64 to N67 were added to the named-choices register in #14091 with no
      recorded owner card (the PR body said adding them waits for the owner).
      N64 and N66 are active. Owner to confirm or retire.
- [ ] Stage-T2 wave of 12-08 to 12-10 (#13253 to #13357, 71 feat(...) PRs):
      three scorecard rows were relabelled Selected only after the owner asked.
      Audit every other row the wave introduced for selected ingredients.
- [ ] "substrate" is in 45 QOU prose blocks (5 at the window start); ruling
      2026-11-27 says aether. Rewording is content: ask the owner first.
- [ ] scripts/generate-accuracy-scorecard.py --check fails on main:
      computations/accuracy/accuracy-headlines.witness.json is stale.
- [ ] Axiom guard registry names a module with no source:
      QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.VolumeTowerDecomposition.tendstoZero
- [ ] transcendental-per-theorem audit and strangler-ratchet-diff did not
      finish inside 100 s in the review container; re-run where Lean is built.
- [ ] N51 to N54 (production nuclear arm constants) are labelled fits or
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
