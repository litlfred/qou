---
# qou-339r
$schema: bean/1.0.0
title: Rees algebra of an ideal filtration as Gm-graded subalgebra of Laurent polynomials (ln filtration, option 2)
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:16Z
updated_at: 2026-12-22T13:15:00Z
parent: qou-rtxm
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/12026 (#12026). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## Claimed 2026-12-22 (Bragg/FCC thread)

PR #12027 (merged 2026-12-05) landed `QOU/Core/ReesFiltration.lean`: `IdealFiltration`, `rees` as a subalgebra of R[T;T⁻¹], `monomial_mem_rees`, `T_mem_rees`. Missing for the title: the grading statement itself (Rees is spanned by its homogeneous pieces F(-k)·T^k). Adding that lemma, then the issue can close.

## Completed 2026-12-22: PR #17257 merged (mem_rees_iff_components, rees_eq_sum_components, rees_degree_piece); issue #12026 closed by it.
