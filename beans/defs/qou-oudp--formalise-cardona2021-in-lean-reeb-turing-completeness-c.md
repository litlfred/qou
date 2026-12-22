---
# qou-oudp
$schema: bean/1.0.0
title: 'Formalise cardona2021 in Lean (prop:reeb-turing-completeness-classical, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T18:45:59Z
parent: qou-pcit
---

`prop:reeb-turing-completeness-classical` (`folio/quantum-observable-universe/information-theory/reeb-turing-completeness-classical.ts`) is provedIn **cardona2021**: main theorem (Turing-complete Reeb flow on a closed contact 3-manifold with undecidable trajectory reachability); Riemannian 3-sphere steady-Euler realization in cardona2023.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Information.ReebTuringClassical`

Beans the block already names: qou-d4kh (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement cardona2021 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22, claimed (round 5, lane N7)

Claimed by thread "Prove cited information and knot results in Lean" (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

## 2026-12-22, proved in Lean on branch claude/project-thread-g0novz (not merged)

- `QOU.InformationTheory.turing_complete_flow` (`QOU/Transcendental/InformationTheory/TuringSuspensionReal.lean`): a continuous flow on the suspension of a universal reversible machine, with a clopen target region, whose reachability problem is not computable. The ring-first layer is in `QOU/InformationTheory/` (UniversalTuringMachine, ReversibleHistoryMap, SuspensionFlow, TuringSuspension).
- `IsRotationalBeltrami.reeb`, `.wedge_eq` (`QOU/InformationTheory/BeltramiReeb.lean`): one direction of cardona2021 Theorem 3.2, on a frame over a commutative ring.
- Block: statement corrected to rotational Beltrami fields and a reparametrisation; lean.ref added.

Out of reach, and said in the block caveat: realising the flow as a Reeb flow on a closed contact 3-manifold (Theorems 4.1, 6.2, 7.1) and the converse of Theorem 3.2.

Checked: every module compiles, axioms propext, Classical.choice, Quot.sound only; KG check PASS; paper preflight pass. Opening the PR waits on the owner's card in thread "Prove cited information and knot results in Lean".

- 2026-12-22 18:1xZ: PR litlfred/qou#17454 (issue 17453, head bdeb8197ae) carries this result with its Lean proof. Owner card tap 17:51:12Z, "Open it, merge when checks pass". KG check, 14 ratchets and paper preflight pass; handed to the merge steward. Close on merge.

- 2026-12-22 18:33Z: merged to main in PR litlfred/qou#17454 (63ede02c94). Done.
