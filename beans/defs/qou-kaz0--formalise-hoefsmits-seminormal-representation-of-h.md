---
# qou-kaz0
$schema: bean/1.0.0
title: 'Formalise Hoefsmit''s seminormal representation of H_n(q) in Lean (prop:hoefsmit-seminormal-form, provedIn hoefsmit1974)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:39Z
updated_at: 2026-12-15T13:23:00Z
parent: qou-pcit
---

prop:hoefsmit-seminormal-form is case (c): provedIn hoefsmit1974 Thm 2.2.14 (also wenzl1988 §2). Its lean.ref QOU.BraidsAndKnots.hoefsmit_seminormal_form reads the matrix-entry case split off the context class HoefsmitSeminormalContext; it is a wrapper and does not prove that the Hoefsmit matrices satisfy the Hecke and braid relations. Ring-first: work over a ring with the needed q-integers invertible, not over ℝ.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/braids-and-knots/hoefsmit-seminormal-form.

## Done when

Lean defines the Hoefsmit matrices on SYT(λ) and proves the quadratic and braid relations (so they define an H_n(q)-representation), without a context class carrying the conclusion; lean.ref points at it.

## 2026-12-15: PR #14674

The relations were already on main (SeminormalGeneral.gen_sq/gen_braid/gen_comm, no context class). PR #14674 packages them as the representation `hoefsmit_seminormal_form_rep` (algebra map H_n(q) →ₐ End_R(R^SYT) on QOU.SchurWeyl.Hecke, Hoefsmit's formula on v_T), ring-first, axioms clean; block lean.ref repointed. Issue #14672. Closes when #14674 merges.

## 2026-12-15 13:22Z: done

PR #14674 merged.
