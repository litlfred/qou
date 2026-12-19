---
# qou-mr17
$schema: bean/1.0.0
title: Review of main 2026-12-01 to 12-17 — follow-ups from the digest
status: todo
type: task
priority: normal
tags:
    - needs-owner
    - post-merge-review
created_at: 2026-12-17T13:25:32Z
updated_at: 2026-12-19T03:40:00Z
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
