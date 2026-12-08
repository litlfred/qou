---
# qou-zspc
$schema: bean/1.0.0
title: 'Base-ring ratchet: restate HeckeDiracCovarianceObstructions over a ring where division is not needed'
status: completed
type: task
created_at: 2026-11-30T18:27:34Z
updated_at: 2026-12-03T14:30:00Z
parent: qou-s028
---

Post-merge QA after #10496 (merge 42452b18f2b): base-ring-audit --check flags QOU/Core/HeckeDiracCovarianceObstructions.lean NEW field-class 0->6, field-tactic 0->7. Division is needed by the c_q and photon-vertex lemmas; the F2/F5/F6 lemmas could go over CommRing. Follow-up PR; not a pre-merge gate. Related: qou-2k68.


## 2026-12-03 — done on branch claude/stability-hygiene-2026-12-03 (commit 10e40a78a), awaiting merge (session https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw, issue #10921)

Moved `IsCovariant`, F2 (`reeb_eq_zero_of_horizontal_eq_zero`, `not_covariant_of_nabla_eq_zero`), F5 (`leibniz_map_one`, `reeb_eval_eq_zero_of_leibniz`, `stokes_eval_trace_eq_zero_of_covariant`, `covariant_eval_leibniz_degenerate`) and F6 (`adLin`, `adLin_eq_zero_of_central`, `reeb_trace_eq_zero_of_central_ad`) into a `CommRing` section. Statements unchanged except the base-ring binder. `tracedSq`, `covariant_iff`, `covariant_iff'` in `BoostCovarianceRigidity` moved to `CommRing` too (division-free); `covariant_at_two_speeds_trivial` stays over `Field`.

`scripts/base-ring-audit.py --check`, this file: field-class 6 -> 2, field-tactic 7 -> 7. The remaining 2 + 7 are F1, F3, F4, M1, M2 and the c_q lemma, which divide or cancel. The file is still reported `NEW` because it has no baseline row; admitting it at 2/7 is a baseline decision, not made here.

Verified with lean-direct (`lean -DautoImplicit=false -s 65536`, Mathlib oleans from the restored cache, QOU.Core cone built into a shadow dir): exit 0 on ReebWorldlineSignature, BoostCovarianceRigidity, HeckeDiracCovarianceObstructions, PhotonConeSpeed. `#print axioms` on the moved lemmas: `[propext, Quot.sound]`. Completes on merge.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Closed as completed. The bean says "Completes on merge"; the work merged in https://github.com/litlfred/qou/pull/10925 on 2026-12-03T13:42:16Z (merge commit 0e1cd2ee2ba). The base-ring baseline row for HeckeDiracCovarianceObstructions (admit at 2/7) was recorded in the bean as a separate baseline decision, not part of this task.
