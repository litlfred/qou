# N18: slot-level additivity and the log-determinant reading are one premise (2026-12-19)

Owner card tap 01:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4iC897XxmwWDg1QpDabpLz, option "PR: one premise, reword both".

Before this change the mass chapter named two assumptions on the slot:

1. N18 / assumed principles item 2: the levels of a slot are independent (the slot cost is additive over them).
2. rem:mtower-radial-trace-log-premise, last paragraph: the radial factor is a K-normalised log-determinant over a Verma module.

They are equivalent on the derived levels K_m = q^{-(2m+1)}:

- (2) ⇒ (1). A log-determinant of 1 + xK with K diagonal on its weight spaces is additive over any splitting of the levels: det(1 + x(K₁ ⊕ K₂)) = det(1 + xK₁)·det(1 + xK₂) (Lean `SlotFockTrace.det_one_add_prodMap`), and a cost that is a homomorphism of the Fock trace is additive over disjoint level sets (`SlotFockTrace.cost_union`, `cost_eq_sum`).
- (1) ⇒ (2), when the cost of a set of levels is one function of their joint factor (clause added 2026-12-23; without it the implication fails, `QOU.PreTranscription.T2SlotLevelExtensivity.sqCost_not_additive`). Additive levels make the slot a sum of one function over the levels; the formal-group lemma forces that function to be h·log(1 + ·) (`QOU.MassTheory.SlotLogUniqueness.primitive_coeff_cleared`), so the slot is h Σ_m ln(1 + x K_m) = Tr ln(1 + xK)/Tr K (prop:mtower-radial-trace-log item 3; prop:mtower-verma-origin).

Edits: N18 row of the register, item 2 of rem:mtower-assumed-principles, and the closing paragraph of rem:mtower-radial-trace-log-premise now name the premise once and cite both directions. No new Lean (all lemmas are on main, PR 15605 and earlier). The named-choice count is unchanged (14): N18 keeps the premise, now stated once.
