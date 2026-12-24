---
# pusy
$schema: bean/1.0.0
title: 'Lean: ζ₄ character-parity prune (generic R) — even-power monomials not faithful'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-06T11:48:04Z
updated_at: 2026-12-22T16:51:34Z
parent: qou-59vq
---

## Round 87 Formalization (`litlfred/qou#8469`)
- Formalized in `QOU.Foundations.VacuityLedgerStalenessCuspedDualityAntiLaunderingCharacterParityPruneJetAlgebraicDependenceAutoImplicitHygiene` (`folio/quantum-observable-universe/lean/QOU/Foundations/VacuityLedgerStalenessCuspedDualityAntiLaunderingCharacterParityPruneJetAlgebraicDependenceAutoImplicitHygiene.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`5ba819e89853dd16d98b7a750bedb3288386e5e6` -> `c6ba78e1f151ade6d4ae42cccb2d5eab6465b42f`, `scriptHash = scriptSha256 = af1cbee43424d4e7536db47834cc2df1049ef3dcaa3bf27b824e4d7f5424ee91`).
- PR: https://github.com/litlfred/qou/pull/8469



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 — scrapped, reopenable (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
The bean is a title only ("even-power monomials not faithful"), with no statement, no source in the corpus and no citing block; its only PR (#8469, July batch) was closed as vacuous. The one reading it supports is the two-line ring fact ζ² = −1 ⇒ ζ^(2k) = (−1)^k. Scrapped on the coordinator's call (owner card withdrawn; the coordinator reports it to the owner). Nothing deleted. Reopen by setting status back to todo with a statement of what the prune is for.
Checked against qou `main` at `8e2a805994`.

## 2026-12-22 closed: already on main (verified)
Thread "Complete the universe chapter, blocks A–M", main 63191e01e9. `QOU/Core/QbetaFmapPowerClassPrune.lean:107` `pow_even_faithful_four_mul_zero`: over any commutative ring, if ζ² = −1, A is a ζ-eigenfunction and m is even, then ζ₄-faithfulness of A^m forces 4·A^m = 0. Compiled today: no error, axioms propext, Classical.choice, Quot.sound. The complex consequence (A^m = 0) is `pow_even_isZeta4Faithful_eq_zero` in QOU/Transcendental/MassTheory/QbetaFmapPowerClassPrune/ (no `sorry` in the file; not recompiled today). PR #8469, named above, was never merged; its integer-table version is not needed.
