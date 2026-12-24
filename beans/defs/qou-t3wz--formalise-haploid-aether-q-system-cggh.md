---
# qou-t3wz
$schema: bean/1.0.0
title: Formalise the cited haploid-aether Q-system result and decide the Reeb identification
status: completed
type: task
priority: normal
tags:
    - braid-pullback-t3
    - cited-result-formalisation
created_at: 2026-12-15T19:00:00Z
updated_at: 2026-12-22T18:45:59Z
parent: qou-pcit
---

prop:haploid-aether-q-system cites Carpi-Gaudio-Giorgetti-Hillier 2023, Theorem 3.2 (a haploid algebra in a C*-tensor category with simple unit is rigid iff it is equivalent to a Q-system) and Remark 3.3 (rigid iff a Frobenius structure exists), applied in Rep SU_q(2) at real q > 0 (Woronowicz 1988).

Also: whether Giorgetti-Yuan-Zhao 2024 (separable algebras in multitensor C*-categories are unitarizable) covers Rep SU_q(2), which would replace haploidy by separability.

Done when: (1) the statement is a Lean theorem with the CGGH result as a named hypothesis class, or the missing Mathlib piece (C*-tensor categories) is named; (2) whether the aether is haploid at q0 is decided or recorded as the open input; (3) whether the transported Q-system form agrees with the Reeb-reflection form of conj:os-reflection-positivity-from-reeb is decided or recorded open.

Issue #14939; owner card tap 17:27:31Z 2026-12-15 (card 19, "Cite unitarizability").

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-pcit` by the owner-approved 2026-11-22 rule (orphans get a topical epic): formalise a cited result. Old parent: none.

## 2026-12-22, claimed (round 5, lane N7)

Claimed by thread "Prove cited information and knot results in Lean" (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

## 2026-12-22, the cited theorem is proved in Lean on branch claude/project-thread-g0novz (not merged)

(1) `QOU.OperatorAlgebra.haploid_exists_isQSystem` (`QOU/Transcendental/OperatorAlgebra/HaploidQSystem.lean`): CGGH 2023, Theorem 3.2, rigid implies equivalent to a Q-system, proved and not assumed. Setting: a C*-tensor category with simple unit (`DaggerMonoidal`, `CStarCategory`) and an algebra with finite-dimensional endomorphisms. The isomorphism is positive, the unit is an isometry, and the Frobenius relation is included. Axioms: propext, Classical.choice, Quot.sound. Not formalised: standardness (Longo-Roberts), the converse direction, and that Rep SU_q(2) is an instance.

(2) Haploidy of the aether: does not follow from def:frobenius-hopf-aether. Pen-and-paper counterexample, not in Lean: A = 1 + 1 with pointwise product, S = id, form a + b, comultiplication e_i -> e_i (x) e_i satisfies the algebra, coalgebra, Frobenius, non-degeneracy and antipode axioms, and Hom(1, A) is two-dimensional. So haploidy stays an input on the particular aether, at q_0 as elsewhere.

(3) Reeb identification: open, narrowed. If A is haploid then Hom(A, 1) is one-dimensional, so the Q-system pairing pulled back to A is a scalar multiple of the aether's own Frobenius pairing. What stays open is that the reflection theta is the antilinear involution given by the adjoint, and the sign of the scalar.

Giorgetti-Yuan-Zhao (arXiv:2312.12019v2), Theorem 4.13: an algebra in a multitensor C*-category is isomorphic to a special C*-Frobenius algebra if and only if it is separable. Their Section 2 asks for an abelian rigid monoidal C*-category with finite-dimensional End(1) and unitary constraints. Rep SU_q(2) at real q > 0 has these properties, so it is covered, and separability can replace haploidy. The sentence "not settled here" in the block (PR 14979) can be updated.

Next: point the block's lean.ref at the theorem once both PR 14979 and this branch are on main.

- 2026-12-22 18:1xZ: PR litlfred/qou#17454 (issue 17453, head bdeb8197ae) carries this result with its Lean proof. Owner card tap 17:51:12Z, "Open it, merge when checks pass". KG check, 14 ratchets and paper preflight pass; handed to the merge steward. Close on merge.

- 2026-12-22 18:33Z: merged to main in PR litlfred/qou#17454 (63ede02c94). Done.
