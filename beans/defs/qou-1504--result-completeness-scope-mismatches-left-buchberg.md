---
# qou-1504
$schema: bean/1.0.0
title: 'Result-completeness scope mismatches left: buchberger, skewed-biderivation, integration, cohomologous, rank-divisible-by-four, q-gl-obstruction-calc, q-hecke-eigenvalue'
status: completed
type: task
parent: qou-lpep
priority: normal
created_at: 2026-12-12T02:44:18Z
updated_at: 2026-12-31T16:25:00Z
targets:
    - 'thm:buchberger'
    - 'prop:integration'
---

Owner chose narrow-and-track 2026-12-12. Evidence and fix options in PR 13708 body and .qa.json entries.

Status after PR 13708 (2026-12-12): narrowed jacobi-gs, pbw, pbw-corollary, ugb-main-theorem-statement, q-gl-obstruction-calc, q-hecke-eigenvalue; Lemma 3.6 retired to remark; Prop 2.2.5 demoted to conj:cohomologous (bean qou-1fyi); skewed-biderivation fixed Lean-side. STILL OPEN: thm:buchberger (Lean proves GS<->NF-basis, not the S-polynomial criterion) and prop:integration (Lean is preprint Thm 3.7, different hypotheses; many dependents so relabelling needs care). Vol III-VI: all 41 QOU findings are touched by open PRs 13403-13419 and 13646 and drain when those merge and are reviewed.

## Filed 2026-12-15

Filed under milestone qou-lpep (Exposition & paper) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-31 — Verified Closed

Both remaining targets are resolved and verified `validation: "leanok"` on `origin/main` (`3e204429f3da`): `thm:buchberger-criterion` (`folio/leitner2005-formal-groups/groebner-shirshov-bases/buchberger.ts`, proved in merged PR `#18761`, 2026-12-24) and `prop:integration` (`folio/leitner2005-formal-groups/commutative-approximation/integration.ts`, proved completely in merged PR `#21370`, 2026-12-28). `docs/audits/result-completeness-baseline.json` is at `{"structural": 0, "agreement": 0}`.
