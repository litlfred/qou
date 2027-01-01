---
# qou-cfn1
$schema: bean/1.0.0
title: 'Area law for quantum group weights at q ≠ 1 (observables do not commute)'
status: completed
type: task
priority: normal
tags:
    - sm-8fold-open
created_at: 2026-12-26T16:40:00Z
updated_at: 2026-12-27T03:54:33Z
parent: qou-f2xg
---

`PeelingAreaBound.CentreModel` asks for a commutative ordered algebra of observables. For a quantum gauge group at q ≠ 1 the link observables do not commute, so the area law does not apply yet.

Done when: a version of `CentreModel` with a positive functional on a noncommutative algebra is stated and the peeling argument is proved for it, or the step that needs commutativity is shown to fail with an example.

Owner thread: "Prove confinement beyond strong coupling". Note: docs/audits/2026-12-26-confinement-volume-uniform-area-law.md. Rules: no fitting, no measured values, literature first.

- 2026-12-27: proved in Lean at strong coupling, `noncommuting_area_law_dim_four`, on branch claude/confinement-noncommuting-2026-12-27. Positivity of products fails for operators; locality and small weights replace it. Instance in Lean: group rings of nonabelian groups. SU_q(3) satisfies the hypotheses on paper only. Note: docs/audits/2026-12-27-confinement-noncommuting-observables.md. Complete when merged.
- 2027-01-01: merged in PR 21480. The case of SU_q(3) is in the same PR (its Haar functional at 0 < q < 1).
