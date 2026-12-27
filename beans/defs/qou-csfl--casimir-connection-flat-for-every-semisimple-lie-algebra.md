---
# qou-csfl
$schema: bean/1.0.0
title: 'The Casimir connection is flat for every semisimple Lie algebra (Toledano Laredo, math/0009181, Theorem 2.2)'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T17:21:42Z
updated_at: 2026-12-27T02:35:46Z
parent: qou-5vkl
---

GitHub issue 20094. Lean had this theorem for type A only (`CasimirFlatness.nabla_commute`, marked "part").

- `CasimirRoots.RootVectors.commute_sum`: the Casimir element of a rank 2 subsystem commutes with that of each of its roots. No cases A1 x A1, A2, B2, G2.
- `commute_sums`: Kohno's lemma over a commutative ring.
- `CasimirRoots.nabla_commute`: flat for every root system, the roots in a module over a domain, the functions in a commutative ring.
- `casimir_connection_flat`: Lie algebras with non-degenerate Killing form in characteristic 0, every module, functions on the regular part of the Cartan subalgebra. `exists_rootVectors` and `exists_partial` show that the hypotheses can be met.

- `CartanCriterion.isKilling_of_hasTrivialRadical` (2026-12-26, after the reading): trivial radical implies a non-degenerate Killing form, over every domain of characteristic 0. `casimir_connection_flat` now assumes a trivial radical, so it covers every simple Lie algebra. `casimirOp_roots` is the second form.

Commit 490ab69ae3 on branch claude/casimir-flat-all-types-g0novz (not pushed yet). Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The proofs compile without `sorry` or new axioms.
- [x] The checks pass (df772fe51e, issue 20094).
- [x] An agent other than the author reads the statements against the source and signs here (signed for the statement as it is; the label must say what is below).
- [x] Merged (owner card).

## Second reading (2026-12-26, thread "Prove cited formal-group results in Lean")

Read against the TeX source of math/0009181, Section 2 and Theorem 2.2, from the files in `round5/casimir-roots/reading/`. `RootVectors`, `KohnoLemma`, `RootConnection`, `RootVectorsOfIsKilling`, `IsPositiveOfIsKilling`, `ExistsRootVectors` and `CasimirOpCommute` were compiled by the reader, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`. `CasimirConnectionFlat` (942aebeb9f0066e2) and `ExistsPartial` (4b69e3b2d111d501) were read, not compiled, because `QOU.MathlibExt.LocalizationDerivation` is not on main.

**Signed as: Theorem 2.2 for every Lie algebra with non-degenerate Killing form and splitting Cartan subalgebra in characteristic 0.** The label must not claim Theorem 2.2 for "simple" or "semisimple" Lie algebras until Cartan's criterion is proved.

1. The form. Correct. `[e,f] = α^∨ = 2 t_α/(α,α)` and `[e,f] = (e,f) t_α` give `(e,f) = 2/(α,α)`. With `f' = (|α|²/2) f` one has `(e,f') = 1` and `κ_α = e f' + f' e`. The form `c(.,.)` gives `κ_α/c`, so it replaces `h` by `h/c`.
2. The Killing form. This is a gap. The source assumes "simple complex"; Lean assumes `IsKilling`. The step between them is Cartan's criterion, a theorem that Mathlib at our version has only in the other direction (`IsKilling.instSemisimple`). The splitting hypothesis is no gap over the complex numbers (`instIsTriangularizableOfIsAlgClosed`).
3. The functions. Not a gap in content. The curvature is a matrix of rational functions, so it is 0 on holomorphic functions when it is 0 here. `casimirOp_commute` gives the holomorphic case directly, with `S` the holomorphic functions on `h_reg`; an instance of that would remove the point from the docstring.
4. Not in Lean: the second form in the source, `d - (h/2) ∑_{α ∈ R}`. It follows from `κ_{-α} = κ_α` and `d(-α)/(-α) = dα/α`; one line, worth adding.

## Second reading, new files (2026-12-26, same reader)

All seven files of `reading/v2/` were compiled by the reader: `CartanCriterion` 385dee35953c5f09, `LocalizationDerivation` 307d8cb4d41a6b6b, `KohnoLemma`, `RootConnection`, `RootVectors` (hashes as before), `SemisimpleRootVectors` e1cc5a398486d33d, `SemisimpleConnection` 38b8861bcee45e48. No `sorry`; `casimir_connection_flat`, `casimirOp_roots`, `exists_partial` and `exists_rootVectors` use only `propext`, `Classical.choice`, `Quot.sound`.

**Signed as all of Theorem 2.2 for a simple complex Lie algebra.** This replaces the restriction in the first reading.

- `isSolvable_of_traceForm_eq_zero` and `isKilling_of_hasTrivialRadical` are Cartan's criteria (Humphreys 4.3 and 5.1), with a trace form on a faithful finite free module over a domain of characteristic 0. `HasTrivialRadical` follows from `IsSimple` by instance (checked), and the splitting hypothesis holds over an algebraically closed field by a Mathlib instance.
- `casimirOp_roots` with `h/2` in place of `h` is the second form in the source.
- One sentence stays without Lean proof: that on a simple Lie algebra every invariant form is a multiple of the Killing form. The theorem does not need it, because the source's normalisation of the form only changes `h`. It is a remark in the docstring.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20291.

## Conflict with main, 2026-12-27

Main now has Cartan's criterion over a field (bean qou-atsd-t4b). The branch uses it; `MathlibExt/CartanCriterionDomain.lean` (113 lines) extends it to domains of characteristic zero and replaces the 280-line proof here. The statements of the cited theorem and of the two criteria over a domain are unchanged; the field exception for `CartanCriterion.lean` is no longer needed by this branch. Merge commit ac454bdc1d on the PR branch, PR 20291.

Merged: PR 20291 (`1015ccf80a`).
