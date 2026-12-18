---
# qou-z2lc
$schema: bean/1.0.0
title: 'Formalise the Gröbner–Shirshov basis of H_n(q) (kangleeleeoh2002 Prop. 4.3) in Lean (prop:shell-closure-normal-form, provedIn)'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T20:00:00Z
updated_at: 2026-12-15T16:00:00Z
---

prop:shell-closure-normal-form (folio/quantum-observable-universe/predicted-spectra/shell-closure-normal-form.ts) is provedIn kangleeleeoh2002, §4, Prop. 4.3 (pp. 275–276): the quadratic relation, far commutation and the family T_{i+1,j}T_{i+1} − T_i T_{i+1,j} form a Gröbner–Shirshov basis of the type-A Iwahori–Hecke algebra, with n! standard monomials. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The locator comes from the reference record (read from the author's copy 2026-11-23); the rc-drain worker did not hold the text. The old Lean in shell-closure-normal-form.lean (`division_terminates_unique`, `sequential_build_always_normal_form`, `hecke_basis_size`) is vacuous (empty support / empty basis), see also qou-n2un, and was dropped as lean.ref.

## Done when

Lean defines the rewriting system on words in σ_1..σ_{n-1} (convention σ² = (q − q⁻¹)σ + 1, i.e. T = Qσ, q = Q²), proves that every element of H_n(q) reduces to a combination of normal words, that the normal words are exactly n! (in bijection with S_n), and that the remainder is unique; lean.ref of prop:shell-closure-normal-form points at it.

2026-12-11 (owner card "Cite + Lean bean", class-C apply): also tracks prop:nuclear-groebner-reduction (folio/quantum-observable-universe/nuclear-interactions/nuclear-groebner-reduction), now provedIn kangleeleeoh2002 §4 Prop. 4.3 (in place of bokut2001, which treats Coxeter groups at q = 1). Its lean.ref QOU.Archimedean.nuclear_groebner_reduction is a Prop naming existence of a bounded reduced form and is relabelled a wrapper.

## Fill-lean 2026-12-11 (qou PR #13692, branch claude/fill-lean-D2-2026-12-11)

Formalised: QOU.SchurWeyl.HeckeGS.normalWords_basis_card (HeckeTemperleyLieb/HeckeGroebnerShirshovNormalWords.lean, any CommRing): standard monomials, (m+1)! of them, a basis of H_{m+1}(q); rules hold in the algebra. Completeness side: heckeCompleted_isGrobnerShirshovBasis. provedIn dropped, citation kept as attribution.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
