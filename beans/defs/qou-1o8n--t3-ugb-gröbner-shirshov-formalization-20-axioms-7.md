---
# qou-1o8n
$schema: bean/1.0.0
title: 'T3: UGB Gröbner-Shirshov formalization (20 axioms + 7 sorries)'
status: completed
type: epic
priority: normal
created_at: 2026-08-03T15:06:36Z
updated_at: 2026-12-22T23:35:00Z
parent: qou-rtxm
---


## Reorganisation 2026-10-04

Now the epic for P3.GS under Lean / Mathlib foundations.


## Round 58 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8276 (`1909a7bd3bec6ebbdc594cc42f836c8a59fb6451`)
- **Module:** `QOU.Foundations.IsotypicBlockSpolyLaurentHolonomy` (`folio/quantum-observable-universe/lean/QOU/Foundations/IsotypicBlockSpolyLaurentHolonomy.lean`), wired into `QOU.lean`.
- **Theorem:** `overlap_spolynomial_assoc_and_joinable` — proves overlap S-polynomial `f · w - u · g` vanishing under associative reduction rules `u · v = f`, `v · w = g` and normal-form joinability over generic `CommRingCarrier R`, verified at 80 dps in `isotypic-block-spoly-laurent-holonomy.witness.json`.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.

- Round 78 (`lane-e667`): Formalized `qou-pan0`, `qou-tgci`, `qou-ykt7`, `qou-bq5e`, `qou-ch3j` in `QOU.Foundations.FilteredDifferentialSquareIdempotentBlockDecompositionIsometryTransportFinitePresentationDiamondConfluence` with 80-dps `mpmath` 2-commit witness stamp (`0869f3f0f137dac72b436e92a747c174449acb33` -> `8147a3388c97af1335cf6c164bd3eb4c9b4bd78a`, `scriptHash=f8a29b2aeceb36b8f640091b101ca03046313573b1d604a9e680784ae71f9af4`) in PR `litlfred/qou#8422` (`status: in-progress`).

- Round 79 (`lane-e667`): Formalized `qou-ix9e`, `qou-lncp`, `qou-ulfe`, `qou-znz5`, `qou-pso0` in `QOU.Foundations.MonicRewritingRuleOrientationOverlapCriticalPairResolutionFormalGroupLawDistributionConfluenceSpecializationFlatness` with 80-dps `mpmath` 2-commit witness stamp (`0e73e1d84b41af22cbe0a7adb5792bfd6ad829c7` -> `f1e0c5f0a53084f645586bcab55a711f50415015`, `scriptHash=6f730a2d7a28822fd4184de185390b3fa00ae1e8c3c649430e85284ae55ef0da`) in PR `litlfred/qou#8430` (`status: in-progress`).

## 2026-11-22: input from the GS-citation review thread (recorded by hecke-schur-weyl-lean drain)
Not yet verified in Lean here. Exact sympy check (see /mnt/project-files/gs-braid-citations/review.md, h_n_gs_check.py): in convention D with deg-lex s1<s2, heckeRewritingSystem 3 is already a GS basis (5 overlaps reduce to 0 over Q(q); 6 standard words), so a sorry-free n=3 GS theorem is a small target. At n=4 the uncompleted system has one bad composition (on s3 s2 s3 s1), matching hecke_not_gs_basis_four; with the Bokut-Shiao family added all compositions close at n=4,5. Citation gap: the q-deformed type-A completion is Kang-Lee 2000 (J. Algebra 232) Ex. 1.11, not Bokut-Shiao 2001 (q=1); neither is held, upload requested by that thread.

## 2026-11-22 correction to the note above (relayed from the GS-citation thread, not re-verified here)
General-n completeness is already on main: UGB/GrobnerShirshov/HeckeCompletion.lean states heckeCompleted_isGrobnerShirshovBasis for every n. What is missing is the primary-source citation (Kang-Lee 2000 / Kang-Lee-Lee-Oh 2002). The GS-citation thread is adding UGB/GrobnerShirshov/HeckeGSThree.lean (transfer lemma, uncompleted system GS at n=3, six irreducible words) on branch claude/hecke-gs-three-2026-11-22.

- 2026-11-22 (thread "Review Gröbner–Shirshov and braid-presentation citations"): `UGB/GrobnerShirshov/HeckeGSThree.lean` on branch `claude/hecke-gs-three-2026-11-22` (commit 9ca060901, not yet merged). Sorry-free, axioms `[propext, Classical.choice, Quot.sound]`. It proves: `IsGrobnerShirshovBasis.of_proxy` (dropping a rule that is a scalar multiple of a kept rule on the same lm preserves GS); `heckeRewritingSystem_isGrobnerShirshovBasis_iff` (the UNCOMPLETED defining relations are GS iff n ≤ 2; the refutation now covers every n ≥ 3, on σ₂σ₁σ₂σ₀); `heckeTwo_irreducible_iff` (the irreducible words of H₃ are exactly 1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀); and unique normal forms for H₃. Primary source for the q-deformed type-A GS basis: Kang–Lee 2000 (J. Algebra 232) Example 1.11 and Kang–Lee–Lee–Oh 2002. Neither is held yet; see qou-qspu.

2026-11-23 (WS2 consolidation): READY PR https://github.com/litlfred/qou/pull/9199 (a6ba03c5a7b) adds Kang-Lee-Lee-Oh 2002 Prop. 4.3 citation to UGB/GrobnerShirshov/HeckeCompletion.lean (verified clean with lean -DautoImplicit=false -s 65536 against rebuilt UGB cone).


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Epic status in-progress -> todo. Epic itself not updated since before 2026-11-25, and after this drain it has no in-progress child (qou-n4r9's only one, qou-kb8t, was closed in the same drain). Its open children are unchanged and still open. Set back to in-progress when someone picks the epic up.

## 2026-12-22
Claimed by thread "Prove cited formal-group results in Lean" (session_01Qmmkt822gyrRKyTarTKy9o).

2026-12-22 check: the library has no `axiom` and no `sorry` left; the remaining text matches are docstrings. Open children: qou-iehn (Prop. 6.2.13 proved in Lean, waits for the owner's card) and qou-sfpq (another lane). Close this epic when those two close. Theorem 2 stays linked to `theorem2_free` (owner ruling 2026-12-19).

2026-12-22 23:35Z: completed. All eleven children are completed, and the library has no `axiom` and no `sorry`.
