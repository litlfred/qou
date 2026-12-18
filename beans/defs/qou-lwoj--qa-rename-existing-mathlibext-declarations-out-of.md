---
# qou-lwoj
$schema: bean/1.0.0
title: 'QA: rename existing MathlibExt declarations out of QOU.* namespaces into Mathlib''s own'
status: completed
type: task
priority: normal
tags:
    - lean
    - qa
created_at: 2026-11-29T17:23:58Z
updated_at: 2026-12-14T23:46:29Z
parent: qou-g48s
---

Owner 2026-11-29 (card "How should part B handle MathlibExt declaration names?", chose "A. Rule for new files only"; then verbatim "add QA for later to do renames"). Ruling row in docs/coordination/owner-rulings.md; issue #10383.

Rule: new MathlibExt files use the namespace Mathlib itself would use (MvPolynomial, PowerSeries, ...), never a QOU. prefix. Existing files are renamed later, under this bean.

Baseline measured 2026-11-29 on main 93a39fff974: across MathlibExt/, QOU/MathlibExt/ and QOU/Transcendental/MathlibExt/, 342 files and 5615 declarations; 285 files open with a QOU.* namespace (3955 declarations); 43 already use a Mathlib-style namespace; 11 use MathlibExt.*; 3 have none.

Done when:
1. A drain-only QA check (baseline file, like scripts/transcendental-boundary-audit.py) lists every MathlibExt-tree file whose namespace starts with QOU., fails on a NEW one, and asks for a GONE one to be dropped.
2. Files are renamed in batches into their upstream Mathlib namespace, each declaration keeping a @[deprecated] alias at the old name, and content-block lean.ref values updated (4 refs point into QOU.MathlibExt / QOU.Mathlib at baseline).
3. Each batch is Lean-checked (lean-direct on the cone, no sorry), one PR per batch.

## 2026-12-03 progress (session_0151ZZJy1AVkFZ7kVUxgipSw)
Item 1 is done in PR #10945: `scripts/mathlibext-namespace-audit.py` (`--write` / `--check`, drain-only) and the baseline `docs/audits/mathlibext-namespace-baseline.json`. Measured on main 6e85159db: 300 of 397 files declare a QOU namespace; by first namespace, QOU 300, MathlibExt 49, Mathlib-style 45, none 3. The check is listed in post-merge-rebuild.md. Items 2 and 3 (the renames) are not started.

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Done when is met. scripts/mathlibext-namespace-audit.py --check on main bef0c2941: "MathlibExt files with a QOU namespace: 0 (baseline 0)"; the baseline docs/audits/mathlibext-namespace-baseline.json lists 0 files. Renames landed in batches: #10389, #10394, #11375, #11391, #11405, #11442, #11447, #11595, #11600 (all merged).
