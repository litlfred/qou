---
# qou-pv2m
$schema: bean/1.0.0
title: Full-site previews are refused over 200 MB; most of a preview is data its branch did not change
status: in-progress
type: bug
priority: high
tags:
    - site
    - previews
created_at: 2026-12-22T20:25:00Z
updated_at: 2026-12-23T10:44:46Z
parent: qou-ufju
---

Issue #17614. Every full-site preview fails after more than an hour of runner time: `stage-local.ts` (cat-harness-tools) refuses a preview over 200 MB and they store 224 to 244 MB (runs 51132758757, 51137690795, 51137667719, 51134495764). Two slim previews on gh-pages already measure 189 MB and 195 MB.

## qou side (thread "Clear the stabilization platform chores", in PR #17535)
`scripts/site-preview-trim.py` with `scripts/site-preview-borrow.txt`, called from the final step `site:deploy-exclude`: a preview leaves out the work plan, bibliography, glossary, API docs, realisations and Word/PDF exports unless the branch changes their sources and the live site has the file. The main site is untouched.

## Platform side (cat-harness-tools, with the cross-repository items; needs the owner to add that repository)
1. `staging-share.ts`: do not count `_build-record.json` (30 MB) against the cap, or compress it.
2. `staging-share.ts`: compare .json/.jsonld with the `staging` stamp set aside, as `normalisePreviewHtml` does for pages (about 5,500 files, 12 to 15 MB).
3. `stage-local.ts`: check the size before the slow steps where it can.

## Done when
A full-site preview of a qou content PR publishes again, well under 200 MB.

## 2026-12-22 — PR #17535 merged (85ab5dc3e1; thread "Clear the stabilization platform chores", lane R5-N4)
The qou-side fix is on main. A branch gets it by merging main. Waiting for the real preview build 51161128633 to confirm the size.

## 2026-12-22 — confirmed on a real build (thread "Clear the stabilization platform chores")
Run 51161128633 published branches/claude-project-thread-8unp5j at 147.6 MB (the refused previews stored 224 to 244 MB). The trim left 407 MB of the build to the live site. 373 links are unresolved inside the preview, against 73 in the refused run read before; they are reported, not gated, and the live copy serves the pages left out. The three platform improvements above are with the cross-repository items; they are extra headroom, not needed for this fix.

## 2026-12-23 — over the limit again (issue #17890, PR #17891)
Branches containing 1f70d40258 (#17675) store about 362 MB: the kg search index builds now, so en/cat-harness (124 MB) and assets/navbar (33 MB) differ from the live site until main publishes. Without it previews were already at 182 to 207 MB. PR #17891 trims the platform pages and v0/references, trims the bibliography per entry, and drops unused navigation files. Its own preview is the test.

## 2026-12-23 — first preview with the new rules
Run 51221332215 published at 175.9 MB (old rules just before: 191.8 MB). It lost the qou index page under en/cat-harness library, tools and translation-status; fixed in 252ec6f51f. PR #17891 is with the merge steward. Complete this once a preview at that head publishes with coverage clean.

## 2026-12-23 — second preview did not publish
Run 51238660893 (head 252ec6f51f) failed in site:realisations before publishing, so size and the three restored index pages are still unconfirmed there. Cause: three library entries with provenance.arxiv as text; repaired on main by #17996 (d3496620f9). Any preview whose branch contains both 7476ed35c8 and d3496620f9 can confirm this bean.

2026-12-23 08:16Z, third preview did not publish: run 51258088349 (branch 6o5ijh, which contains the trim rules of PR #17891) stored 220.6 MB, over the 200 MB limit. The live site was last built at 04:15Z, so everything main merged since counts as this branch's own. Largest parts kept: v0/papers 37.2 MB (2,730 files), en/cat-harness-tools 29.5 MB (659, mostly qa-attestations and document pages), _build-record.json 24.0, blocks 22.9, en/lean 13.7. Next steps: (1) rules in scripts/site-preview-borrow.txt for en/cat-harness-tools/* (sources test/attestations/*, index.lock.json) and v0/papers (one page per block, named by label, not by file name, so the ~ rule needs a label lookup); (2) publish main more often than the 7 to 8 hours a run now waits (51265574611, queued 06:25Z, building since 07:15Z).

2026-12-23: rules for the check-record, footnote and block pages are written and self-tested (issue #17614, patch lane-R5-N4-pending/preview-borrow.patch). On the failed run's sizes they take off up to 29.5 MB for any branch, and up to 37 MB more when the branch changes no Lean file. Opens as a PR after #18096.

2026-12-23 08:57Z: main's site run 51265574611 succeeded (published 08:19Z) and the index pages under library, tools and translation-status are live. Two previews published since (08:35Z, 08:38Z). The further trim rules (issue #17614) open in the tooling PR after #18163 and the re-pin.

2026-12-23 10:50Z: preview of PR #18084 (run 51290867720) refused at 214.1 MB; en/cat-harness-tools is 36.8 MB of it, v0/papers 22.0. The rules in the pending tooling PR leave about 178 MB for that branch (it changes Lean, so v0/papers stays).

2026-12-23 10:57Z: preview of PR #18195 (run 51297040244) refused at 268.2 MB: en/cat-harness 49.8, en/cat-harness-tools 37.7, v0/papers 26.8, blocks 24.3, _build-record.json 24.3.

2026-12-29: preview of PR #21460 (run 52422158226) refused at 203.2 MB. Cause found: the `attestation` rule borrows 0 files because `site-preview-trim.py` runs in the deploy-exclude step (03:15:17Z), before the graph export writes `attestation/block-qa/**` (present in the 03:17:02Z size report); 4,822 files, 6.7 MB, are then stored. Next step: in cat-harness-tools, run the trim (or the deploy-exclude step) after the graph export, or trim again just before `sharePreview`.
