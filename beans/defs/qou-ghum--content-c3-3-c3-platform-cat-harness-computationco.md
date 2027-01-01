---
# qou-ghum
$schema: bean/1.0.0
title: '[CONTENT C3] (platform, cat-harness): computation.consumers, and nested unknown-field reporting'
status: in-progress
type: feature
priority: normal
tags:
    - migration
    - content
    - upstream-fa
created_at: 2026-10-04T16:35:55Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-n4r9
---

From the CONTENT migration analysis (2026-10-04), story C3. Full report: docs/audits/2026-10-04-workplan-and-migration/CONTENT_report.md.

3. C3 (platform, cat-harness): `computation.consumers`, and nested unknown-field reporting (S; none). - Done when: `tsc` over qou shows 0 TS2353; a test shows a nested unknown field is warned about; P-C holds with 0 qou edits.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20 fix up (tooling lane, session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7)
cat-harness-tools PR 2705 (issue 2704) declares `computation.consumers` and makes the validator report nested unknown fields with their paths. Across qou the nested check adds 0 warnings. P-C holds: no qou edits. Close when it merges and qou re-pins.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 status
cat-harness-tools PR 2705 is still open and waits for the owner's merge. After it merges, qou needs its cat-harness-tools pin moved (qou main and PR 17315 both pin 7349210).

## 2026-12-23 claimed (thread "Clear the stabilization platform chores")
cat-harness-tools PR 2705 is green and on a merge card to the owner. Then the qou re-pin.

2026-12-23 08:15Z: the owner tapped 'Merge all three' at 08:01Z; cat-harness-tools PRs 2722 and 2705 and folio-assistant-sci PR 340 are merged. The re-pin of qou is ready (issue #18147) and goes up after PR #18096 and the neutron-mass PR (#18133). Close this bean when it merges.

2026-12-23: the three pyhecke workflows come to qou in PR #18216; then folio-assistant #3244 removes the old copies (owner merge).

2026-12-23: re-pin merged (PR #18216), so nested unknown fields are reported. Not closed: `tsc -p folio` on main 722ebdae79f still gives 115 TS2353: renamedFrom on Section 46, proofs on ConjectureBlock 34, tracking on six block types 32, others 3. Next: declare these fields in the platform types.

cat-harness-tools #2730 and folio-assistant-sci #350 merged (owner card 2026-12-23 12:51Z "Merge both"). Compiler TS2353 on qou content goes 115 -> 3 once qou is re-pinned; left: `lean` on intro-worked-miniature.ts, `interprets` on the optimal-normal-form-valley-coefficients conjecture, `authorNotes` in collision-network-class-figure.ts. The re-pin branch is prepared and follows #18277 and the #18209 package fix; the core pin waits on an owner card.

## 2026-12-27 claimed (thread "Drain stability epic, third sibling", owner of the migration epics in qou-5vkl)

Working what can be done without an owner call; re-measured on main 801f7d798f.

2026-12-27 (thread "Drain stability epic, third sibling"): tsc -p folio on main 801f7d798f gives 3 TS2353. PR https://github.com/litlfred/qou/pull/20778 (issue 20777) fixes one: generatedFigure() dropped authorNotes on fig:collision-network-class. Left, both owner calls asked on a card: lean on the prose block prose:intro-worked-miniature (ProseBlock has no lean field), and interprets on conj:optimal-normal-form-valley-coefficients (conjectures have no interprets; the .jsonld still carries the edge, so removing it deletes a KG edge).

2026-12-27 14:44Z: PR 20778 merged. Left: the two owner calls (prose lean, conjecture interprets).


## 2026-12-27 (thread Drain stability epic, third sibling)
Owner said "Show both" on the platform-types card. Opened cat-harness-tools#2750 (prose `lean`) and folio-assistant-sci#373 (conjecture `interprets`). With both patches mounted in qou, tsc TS2353 is 0 apart from the collision figure, which main already fixed (#20778). Next: repin qou after both merge, re-run tsc, then close.
