---
# qou-jyax
$schema: bean/1.0.0
title: Formalise in Lean the cited result prop:hoefsmit-seminormal-form (provedIn hoefsmit1974)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T12:54:26Z
parent: qou-pcit
---

Block `prop:hoefsmit-seminormal-form` (folio/quantum-observable-universe/braids-and-knots/hoefsmit-seminormal-form.ts) is provedIn `hoefsmit1974` (Ch. 2, Thm. 2.2.14 (seminormal matrix representation of Iwahori–Hecke algebras of type A on standard Young tableaux; see also wenzl1988, §2)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-jyax"]`.

The block's lean.ref today is `qou:QOU.BraidsAndKnots.hoefsmit_seminormal_form`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.


2026-12-14: claimed by thread 'Add more sibling to proof drain' on branch claude/formalize-cited-1214 (owner: "Do the formalizations").


2026-12-14: Hecke, braid and far-commutation relations of the seminormal form proved for every λ (QOU/BraidsAndKnots/SeminormalGeneral.lean). Remaining: irreducibility, pairwise non-isomorphism and completeness (Ram 1997 Thm 3.23).


- 2026-12-22: re-claimed by the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR). Branch claude/formalize-cited-1214 has nothing left to land. Draft: BraidKnotOctonion/SeminormalIrreducibles.lean, `seminormal_irreducibles` (ring form). It covers irreducibility (each ρ_λ onto End V_λ), pairwise non-isomorphism, and completeness (H_{n+1}(q) ≅ ∏_λ End V_λ). It builds; axioms propext/choice/Quot.sound; strangler diff clean. Branch claude/qou-jyax-ram-irreducibles; owner card posted before PR.


## Closed 2026-12-22 (drum thread)
Owner card 2026-12-22, "Add it and close the item". The proof is PR #17274: `QOU.SchurWeyl.seminormal_irreducibles` (BraidKnotOctonion/SeminormalIrreducibles.lean). Each ρ_λ is onto End V_λ, separated blocks are inequivalent, and H_{n+1}(q) ≅ ∏_λ End V_λ. Ring form; axioms propext/choice/Quot.sound. Author notes added on prop:hoefsmit-seminormal-form and prop:chirality-writhe-ribbon-derivation.
