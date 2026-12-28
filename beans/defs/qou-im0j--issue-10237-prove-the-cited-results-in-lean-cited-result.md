---
# qou-im0j
$schema: bean/1.0.0
title: 'Issue #10237: Prove the cited results in Lean (cited-result escalation)'
status: todo
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-27T14:15:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10237 (no bean was named in it).
Merged PRs that reference it: #10238.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner rule (2026-11-28): a cited result is not left as a citation. Each one is stated in Lean, never with `sorry` or `axiom`, and is proved where possible. The declaration carries `Cited result: <id>` in its doc comment.

Scope: the 50 results extracted by `folio-assistant-sci/scripts/cited-result-audit.py`. They split as follows:
- proved now
- can be proved directly
- the citation points at the wrong node and needs repointing
- need topology infrastructure (coordinated with PR #10156)
- need new foundations, which the owner has chosen to build

No empirical values are used in any proof.

Work branch: `claude/cited-results-lean-2026-11-28`.
Session: https://claude.ai/code/session_01Qmmkt4iE3CahLg8FmbeuUL

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. #10238 proved Bring, Masbaum, Mathas, Garoufalidis-Wheeler, Kirillov. Open: Halverson-Ram Thm 2.4 (r=1), Garoufalidis-Gu-Marino Thm 9, Nguyen-Tran Lemma 2.1, repoint 10 wrong-node citations, foundations for 20 blocked results; the audit misses theorem:I ids.

## 2026-12-15 — re-checked against merged PRs (milestone drain, batch D)
The issue was already checked against its merged PRs in the 2026-12-05 triage (comment on the issue), and its open items still stand. No PR merged since then settles them. Stays todo; the issue stays open.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math/content. Verdict: open; math or content, owned elsewhere or too large for this round; no card. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.



## 2026-12-23 claim (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed 17:15Z for the stabilization drain (owner: "Try all that you can").


## 2026-12-23 re-check against merged PRs (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Three of the named open items have since landed: Halverson–Ram Thm 2.4 (#17907, every split), Garoufalidis–Gu–Mariño Thm 9 (#17789, #18058) and Nguyen–Tran Lemma 2.1 (#17912). Further cited-result PRs merged 2026-12-22/23: #17382, #17695, #17711, #17803, #17834, #17837, #17915, #18038, #18279, #18374.

The issue is still not settled. Running folio-assistant-sci/scripts/cited-result-audit.py on origin/main 25f7442672 (--references folio/references --library library --scan folio) gives: proved 136, stated 34 (named hypotheses with no proof), extracted 120 (no Lean statement yet), not-extracted 142, paper-only 339, not-held 1138, unknown-reference 248, defect 0. The 34 stated results come from, among others, Lam–Pylyavskyy 2015 (3), Garoufalidis–Wheeler (modular, 2), van der Put–Reversat 2007, Shoji 2019, Reyes-Carocca 2022, Neumann (cusp paper), McSpirit–Rolen 2025, Kuniba–Okado–Yamada 2013, Khesin 2003, Johansson 2001, Butruille 2010, Biane 2000, Beck–Robins 2015 and Andersen–Mistegård 2020; two have no reference key. Not re-measured here: the 10 wrong-node repoints and the 20 results blocked on foundations from the 2026-12-05 triage. Full output: /mnt/project-files/milestone-drain-2026-12-22/round5/lane3-bookkeeping/cited-result-audit-2026-12-23.json. The bean stays open (back to todo) and the issue stays open.

## 2026-12-27 14:15Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" (unparented qou-5vkl beans, third fifth by id), session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-27 re-measure (thread "Drain stability beans, slice 3 of 5")
`python3 scripts/library-claim-citation-audit.py --json` on origin/main 801f7d798f: proved 307 (was 136 on 12-23), partial 13, stated 8 (was 34), extracted 50 (was 120), not-extracted 90 (was 142), paper-only 357, not-held 1233, unknown-reference 495, defect 0. The eight still only stated: cspaper Thm 1 (Neumann), leitner2005-thesis Def 4.1.1, arXiv 1909.06744 Thm 2.1 (Springer), 2211.08164 Thm 2 (Reyes-Carocca), 1609.05557 Prop 1 and Thm 17 (Gangl), 2302.02540 Lemma 9.2, math/0612655 Thm 1 (Butruille). Umbrella stays open; the proofs belong to the live "Prove cited ... in Lean" threads, so the claim is released back to todo.

## 2026-12-28 22:2xZ (thread "Drain work items on epics")
`library-claim-citation-audit.py --json` on main 223b7a7fc0: proved 371, partial 5, stated 6, extracted 48. Three of the six "stated" were already proved in Lean, with the `Cited result:` line only on the named hypothesis: Gangl Prop 1 (`MathlibExt.Polylog.Gangl.prop1`), Gangl Thm 17 (`…thm17`), Reyes-Carocca Thm 2 (`CompactSurface.reyesCaroccaThm2`). litlfred/qou#21433 adds the line to the theorems (doc comments only): stated 6 -> 3, proved 371 -> 374. Still stated: Shoji Thm 2.1 (needs etale cohomology, qou-tits), Fortier Bourque Lemma 9.2 (needs Courant's nodal theorem, qou-eezr), Leitner Def 4.1.1 (a definition: nothing to prove; the audit rung is a tooling question). Partial: Deligne-Goncharov bound in weight >= 2 at general level (open research), Dubois-Yamaguchi Thm 14 beyond link exteriors (qou-aue6, claimed), Khesin Thm 2.5 with boundary (qou-uw6b, claimed), Garoufalidis 1-loop = torsion (2411.03801), Bring Jacobian as period quotient (needs Abel-Jacobi).
