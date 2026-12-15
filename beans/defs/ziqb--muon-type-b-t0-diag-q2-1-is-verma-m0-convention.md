---
# ziqb
$schema: bean/1.0.0
title: 'Muon type-B block: T0 = diag(q^2, 1) is the Verma M(0) K-matrix value, not any finite-dimensional core'
status: todo
type: task
priority: normal
created_at: 2026-12-10T18:49:54Z
updated_at: 2026-12-14T23:39:01Z
parent: qou-mfx1
---

Owner card 2026-12-10, verbatim option: "Yes, open an item (Recommended)".

Block: `thm:type-b-muon-equipartition-discharge` (folio/quantum-observable-universe/mass-theory/type-b-muon-equipartition-discharge.md, with -comparison.md). Lean: folio/quantum-observable-universe/lean/QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean, defs `typeBSpinorT0` = diag(q^2, 1) and `typeBReflectionDefectTrace` = tr(I2 - T0^{-1}) = 1 - q^{-2}.

Finding (B1 of the BZBJ analysis):
- For the fundamental V of U_q(sl2), the double braiding (K-matrix) on V ⊗ V_k acts on V_{k+1} and V_{k-1} by q^k and q^{-k-2}. Its eigenvalue ratio is q^{2k+2}, from the twist formula θ_c/(θ_a θ_b) with θ_j = q^{j(j+2)/2}. For k = 1 this is consistent with D1 = σ0^2, which has eigenvalues q^2, q^{-2} in the Hecke scaling (`poleD1_typeB_quadratic`, QOU/Nuclear/TypeBHiggsPoleSplit.lean).
- diag(q^2, 1) has ratio q^2. For a finite-dimensional core V_k (k ≥ 1) the ratio is q^{2k+2} ≥ q^4, so it matches none. The ratio q^2 = q^{2λ+2} needs λ = 0, i.e. the Verma module M(0) as the core.
- Related: the paper's own Verma core M(-ρ) (λ = -1) gives ratio 1, a degenerate parameter. There V ⊗ M(-1) is indecomposable and its Casimir has a Jordan block on the weight-(-2) space (sympy check, 2026-12-10).

Task: decide and state the convention in the block, either "T0 is the K-matrix of the Verma core M(0)" or a different, derived normalisation. Check the two Lean files agree (σ0^2 against diag(q^2, 1)). Use no new free parameter (no fitting except CAL-1/2/3). Reader prose must not use the label "Type-B" (SM-36 naming, #13366). Any content change needs an owner card.

Source: /home/claude/coord/bzbj-analysis.md §2 claim 17, §5 B1/B3.
