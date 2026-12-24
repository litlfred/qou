---
# qou-bch8
$schema: bean/1.0.0
title: 'Prove Bost-Connes Prop. 18 for the rational Hecke algebra, the named Prop BostConnesProp18'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-22T21:00:00Z
updated_at: 2026-12-23T00:30:00Z
---

Self-serve pool line "cited-proof BostConnesProp18". Construct the Hecke algebra of (P_Q^+, P_Z^+), prove the relations, and show the reduced monomials are a basis.

## Done when

BostConnesProp18 is a theorem for the Hecke algebra of the rational ax+b group, with the three standard axioms, on main.

Claimed 2026-12-22 by thread "Prove cited descent and Bring results in Lean", session https://claude.ai/code/session_01Qmmkt5SFscHwDpFEuB2awc

2026-12-22: proved, `BostConnes.bostConnesProp18_heckeQ` (standard axioms only), local branch claude/bost-connes-prop18-1766438 on top of PR #17597, patch /mnt/project-files/milestone-drain-2026-12-22/round5/bost-connes-prop18/. `rowEquiv`, `row_mul_eq_sum`, `row_star` identify the algebra with finitely supported functions on the double cosets under convolution, with the inversion twisted by the modular character (this replaces the factor n^{-1/2} in mu_n, so no real numbers are used). Waits for the owner's card.

2026-12-22: owner card 22:07Z "Open it, merge when checks pass". PR #17696 (issue #17694), with the merge steward. Close when it merges.

2026-12-23: closed. PR #17696 merged (2ec66caf8f): BostConnes.bostConnesProp18_heckeQ is on main.
