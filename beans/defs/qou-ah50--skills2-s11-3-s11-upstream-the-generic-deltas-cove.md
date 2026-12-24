---
# qou-ah50
$schema: bean/1.0.0
title: '[SKILLS2 S11] Upstream the generic deltas'
status: completed
type: feature
priority: normal
tags:
    - migration
    - skills2
    - upstream-fa
created_at: 2026-10-04T16:35:51Z
updated_at: 2026-12-24T07:32:19Z
parent: qou-7vh1
---

From the SKILLS2 migration analysis (2026-10-04), story S11. Full report: docs/audits/2026-10-04-workplan-and-migration/SKILLS2_report.md.

3. S11 Upstream the generic deltas. Covers 8 diverged skills, 3 missing skills and `lean-infra-rule`; PRs go to ch, core and sci. Done when: every hunk is either upstreamed or listed as qou residue, and nothing of the qou residue is lost (diff parity). Size L. Depends on S9.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-23 claimed (thread "Clear the stabilization platform chores"; owner approved the platform items by card, 07:07Z)
About 60 files in skills/local/ still repeat a platform skill. Issue #18104. 11 are rewritten as overlays (category-theory, content-block-review, proof-conciseness, proof-editor, proof-exposition-review, build-docs, lean-substantive-pass, proof-gap-audit, proof-integration-watcher, proof-simplifier, remark-audit), each compared line by line with the old copy. Waiting for a free branch; patches in /mnt/project-files/milestone-drain-2026-12-22/lane-R5-N4-pending/.

2026-12-23 07:52Z, thread 'Clear the stabilization platform chores' (R5-N4), issue #18104. 26 local skills are now overlays that keep only what is qou's (842 lines added, 6,066 removed in all), local only until PR #18096 merges; backup /mnt/project-files/milestone-drain-2026-12-22/lane-R5-N4-pending/overlays-26.patch. Measured on the rest: of the files that share a name with a platform skill, about nine still repeat platform text in part (lean-witness-audit, witnessed-values, md-authoring, markdown-render-check, verify-local-substrate, critical-path-analysis, bib-qa, document-intake, lean-proof-vacuity-audit). In the others, 80% or more of the lines are qou's own, so they are not copies. Not yet done: the Recycle Bin copies of the old text.

2026-12-23: 28 of the repeated skills are now overlays (issue #18104, branch waits for PR #18096 to merge; 6,300 lines out, 880 in). Old texts are in the Recycle Bin under retired-skills/platform-overlays-2026-12-23 (54714b673e0). Seven more share a name with a platform skill but are 50 to 80 percent qou's own text (lean-witness-audit, witnessed-values, md-authoring, markdown-render-check, verify-local-substrate, critical-path-analysis, lean-proof-vacuity-audit), measured section by section: no whole block to drop, so they stay.

2026-12-23: the overlays merged with #18277. Still open: three generic skills that the platform lacks (sandbox-egress, language-trap-agent-audit, paper-relevance-triage) and .agents/rules/lean-infra-rule.md are still only in qou. Next: move the generic part of each to its platform layer.

2026-12-23: general versions written and committed locally (patches lane-R5-N4-pending/{sci,core}-general-skills.patch, on top of the build-tool commits; they wait for core #1013 and sci #356): paper-relevance-triage to core; language-trap-agent-audit to science, where its scanner is; the refused-host route table as a section of remote-data-access; the one rule of lean-infra-rule.md that lean-discipline lacked (write missing Mathlib support yourself). After the next re-pin the four qou files become short overlays with the qou-only parts (q0 pins, braid words, the PDG and NUMDAM cases, history).

2026-12-23: general skills merged (sci #360, core #1017). Left: after the re-pin, turn the four qou files into overlays.

2026-12-24: PR https://github.com/litlfred/qou/pull/18601 (issue 18554) carries the retirement and guidance changes; draft until the ratchets finish, then to the merge steward.

2026-12-24 07:35Z: PR 18601 merged 07:25Z. The four qou files (sandbox-egress, language-trap-agent-audit, paper-relevance-triage, lean-infra-rule) are now short overlays that point at the platform skills and keep only the qou parts; the eight diverged skills merged with #18277. Every hunk is upstreamed or kept as qou residue, which is the done condition. Closed.
