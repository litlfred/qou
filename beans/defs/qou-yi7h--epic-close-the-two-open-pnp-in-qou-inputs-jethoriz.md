---
# qou-yi7h
$schema: bean/1.0.0
title: 'The conjectural step from counting to decision in the QOU P versus NP argument (JetHorizonTransfer.transfer)'
status: todo
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T03:29:22Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-b1je
---

**State on main 636d864766 (2026-12-27).**

**Input 1, `JetHorizonTransfer.transfer`: assumed, open.** `QOU/InformationTheory/JetHorizonTransfer.lean` has a class with three fields (`degreeZeroBlocked`, `opacity_of_obstruction`, `transfer`) and no instance. `qou_p_neq_np_of_jetHorizon` is conditional on it. `JetHorizonScaffold.lean` reduces it to the class `ComplexityDictionary`, which has no instance either; its field `separation_of_blocked` is the same step under another name. The class `QouPNeqNp` (`QouPNeqNp.lean`) has no instance either. Proved without any of these: the counting separation (`counting_family_pNeqNpInQOU_of_physical_point`).

**Input 2, `det(Gram) = [n]_q!`: not needed, and false as an identity.** It occurs only as the hypothesis `hdet` of `isSemisimpleRing_of_gram_det_eq_qFactorial` (`HeckeTemperleyLieb/HeckeGramFactorial.lean`), for the Gram determinant of the regular trace in the basis `T_w`.
- n = 2: the determinant is `[2]_q^2` (`h2GramMatrix_det`, proved).
- n = 3: it is `-16 q^2 [2]_q^2 [3]_q^6`, where `[3]_q! = [2]_q [3]_q` (exact symbolic computation on 2026-12-27 with `T_s^2 = (q-1) T_s + q`; not in Lean).
- The lemma allows any nonzero scalar `c` in `det = c [n]_q!`. At a generic `q` that only says `det ≠ 0`.
- Its purpose, semisimplicity, is proved without it for every n: `HeckeSemisimpleCriterion.isSemisimpleRing_hecke_iff`, `HeckeSplittingUniform.isSemisimpleRing_hecke_iff_uniform`, `HeckeSemisimpleReal.isSemisimpleRing_hecke`, `HeckeSemisimpleGeneral.isSemisimpleRing_hecke_generic`.

**What is open.** Only input 1. It is not yet a precise mathematical statement: `decisionCost : M → ℕ → ℕ` is an arbitrary parameter and `degreeZeroBlocked` is an arbitrary proposition. For some choices of `decisionCost` the conclusion is false, so no instance can exist for all of them.

**Done when**
1. the decision cost family is defined from the model, and `degreeZeroBlocked` is a defined statement about sections; and
2. the step from the blocked degree-zero answer to the separation is proved or refuted for that family.

**Bookkeeping.** The Gram determinant half can be dropped from this item. Optional: reword the docstrings in `HeckeGramFactorial.lean` that call the identity the remaining input.

## Earlier description and history (superseded by the text above)

Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: close the two open P≠NP-in-QOU inputs — JetHorizonTransfer.transfer instance + det(Gram)=[n]_q!

## Round 71 Update (PR #8483)
- De-vacuified and extended in PR `litlfred/qou#8483` (`claude/round71-devacuify-6qbv-b9cj`, HEAD `ccf4b5dbe70005deb5de8ba21a4dcf809c5178db`, C1 `7580772c921dba1792c7df67cfdeb7db65a5b8f8`), compiled with Lean 4.24.0 (`0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 major, 0 advisory` across all 6 directory-mode static audit scripts) and verified with 80-dps `mpmath` witness `computations/probes/round71-devacuify-6qbv-b9cj.witness.json`.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Both inputs still open. #8483 open, unmerged.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qou-b1je` (P≠NP-in-QOU) per owner Option B (2027-01-01); key technical summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
