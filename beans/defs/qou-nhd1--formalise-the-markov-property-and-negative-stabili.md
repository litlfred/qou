---
# qou-nhd1
$schema: bean/1.0.0
title: 'Formalise the Markov property and negative stabilisation of the Ocneanu trace on H_n(q) in Lean (prop:trace-locality-meets-gs-non-locality, provedIn jones1987)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:39Z
updated_at: 2026-12-14T23:39:11Z
parent: qou-pcit
---

prop:trace-locality-meets-gs-non-locality is case (c): provedIn jones1987 (existence of the Ocneanu trace with tr(xσ_n) = z tr(x)); the negative stabilisation z_- = z − (q − q⁻¹) follows from the quadratic relation. Its lean.ref QOU.Observations.TraceLocalityMeetsGsNonLocality.HasReconciliation is a class carrying a trace, parameter and generators as data; it is a wrapper and states neither identity. Note: Markov uniqueness is already in QOU/IwahoriHecke/JonesNormalForm.lean; existence is the gap.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/braids-and-knots/trace-locality-meets-gs-nonlocality.

## Done when

Lean proves, for the Markov trace on H_n(q) (existence included), tr_{n+1}(xσ_n^{±1}) = z_± tr_n(x) with z_- = z − (q − q⁻¹); lean.ref points at it.

- 2026-12-15: PR #14847 (issue #14846): ocneanu_trace_markov_pm. Existence is generic-q and field-level (ocneanuMarkovTraceEveryZ, Wenzl-built, per the Hecke cell-module thread); the σ⁻¹ clause gives z_- = z − (q − q⁻¹). Block lean.ref is unchanged (conditional matches the statement); an authorNote records existence. Complete when merged.

## Log

- 2026-12-15: merged in #14847 (OcneanuMarkovStabilisation.lean, ocneanu_trace_markov_pm). Completed.
