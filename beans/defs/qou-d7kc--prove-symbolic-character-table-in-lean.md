---
# qou-d7kc
$schema: bean/1.0.0
title: 'Prove the symbolic single-generator and pair Hecke character table (conj:symbolic-character-table)'
status: completed
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:32:11Z
updated_at: 2026-12-15T16:00:00Z
---

Restated from prop:symbolic-character-table under the result-completeness standing rule (1) (owner 2026-12-11, "Yes, standing rule (Recommended)"). Claim: for every partition λ of n ≤ 7, χ_λ(σ) = c_λ h with c_λ ∈ Q(q²); c_λ = f^λ/2 for the self-conjugate shapes [2,1], [3,1,1], [3,2,1], [4,1,1,1]; and the [3,1,1] pair and triple characters h², h² − 2, −h. Lean today: only the tableau counts (QOU.BraidKnot.ClambdaColumn). Argument: rem:symbolic-character-table-argument (Hoefsmit seminormal form, diagonal count, exact computation).

## Done when

Lean proof that χ_λ(σ_1) = r_λ q − k_λ q⁻¹ on the seminormal module (r_λ, k_λ the row/column tableau counts), the self-conjugate corollary, and the [3,1,1] matrices with their traces; then restate as a proposition. Or a counterexample and retirement with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

Proved: QOU.BraidKnot.SeminormalCharacterTable.symbolic_character_table_hecke over a commutative ring (q a unit, GenericUnits), on seminormalRepOf. Block restored to prop:symbolic-character-table.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
