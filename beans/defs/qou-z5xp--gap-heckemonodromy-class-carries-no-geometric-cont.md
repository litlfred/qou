---
# qou-z5xp
$schema: bean/1.0.0
title: 'GAP: HeckeMonodromy class carries no geometric content'
status: todo
type: task
priority: high
created_at: 2026-12-04T07:53:54Z
updated_at: 2026-12-04T18:30:00Z
---

lean/HeckeTemperleyLieb/HeckeMonodromy.lean:74 fields = Hecke presentation + eps(q)=1; instance shadow is trivial character; docstring overclaims Picard-Lefschetz. Real open statement KZPullbackGeneratorsKZ (qou-d0qq). kz_conj_jimbo now kernel-checked (257f1b446), so docstring l.33 and qou-9634 are stale. Report A.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (26aa450ca, PR #11213): KZMonodromyTower class (geometric fields) => HeckeMonodromy, Derived; no instance. Negative (b): scalar/trivial monodromy connections cannot satisfy KZPullbackGeneratorsKZ (kzGen3_not_scalar). OPEN: aether connection is KZ (P1-P3 / n=3 instance, qou-d0qq); instance of KZMonodromyTower (Hecke colimit at generic coupling); geometric shadow needs a family over kappa. Audit docs/audits/2026-12-04-gg-gap-geometry-hecke.md. Note: kz_conj_jimbo is standard-axiom; qou-9634 and HeckeMonodromy.lean:33 are stale on that.

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Not closable yet: the fixes cited above (26aa450ca KZMonodromyTower, 34813797f docstring, 257f1b446 kz_conj_jimbo) are on PR #11213, which is still OPEN and has merge conflicts (mergeable_state dirty, last push 08:33Z). KZMonodromyTower is not on main. Close when #11213 lands; the research remainder is qou-d0qq.
