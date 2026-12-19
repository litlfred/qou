---
# qou-xlwq
$schema: bean/1.0.0
title: Restate the Markov-trace layer over a commutative ring
status: in-progress
type: task
priority: normal
tags:
    - base-ring
    - strangler
created_at: 2026-12-11T20:18:04Z
updated_at: 2026-12-19T14:40:00Z
parent: qou-stm1
---

Owner card tap 2026-12-11, verbatim option "Re-admit, tied to a bean (Recommended)" (docs/coordination/owner-rulings.md, row 2026-12-11 base-ring). The files built on the field-only Markov-trace / seminormal layer are re-admitted as base-ring exceptions in docs/audits/base-ring-exceptions.json, each naming this work item; the entries drain when this work item lands.

Field-only layer to restate over [CommRing R] (units where it divides; ring first, qou-lean-rules §7c):
- BraidKnotOctonion/MarkovTraceInstance: SeminormalRep.wtrace, ocneanuMarkovTrace, eq_wtrace_of_markov (Hoefsmit seminormal entries 1/[c]_q)
- BraidKnotOctonion/WenzlMarkovTraceInstance, BraidKnotOctonion/OcneanuMarkovTraceEveryZ (ocneanuMarkovTraceEveryZ, eq_ocneanuWtrace_of_markov, wtraceW)
- HeckeTemperleyLieb/MarkovTraceQuotient TraceQuot; BraidKnotOctonion/TraceQuotGeneric; TLKernelEquality
- HeckeTemperleyLieb/QJucysMurphyEigen barSymJMSum_block_eigenvalue_of_pos
- HeckeTemperleyLieb/WenzlWeightLevelR wenzlWeight (Field section)
- QOU/BraidsAndKnots/JonesMarkovWenzl wenzlClosedForm (inverse hook q-integers)

Exceptions tied to this work item (2026-12-11): MarkovQuotientCounit, OcneanuWeightRowColumn (wenzlWeight_row), QHeatKernelRate, QOU/BraidsAndKnots/MarkovTrace, HeckeRadicalIsTlKernel, KnotFactorSpectralDerivation, WenzlQmnSynergy, YLambdaClosedFormWenzlBridge. Done when the layer is over a ring and these entries shrink away (python3 scripts/base-ring-audit.py --shrink).


## 2026-12-13 claim
Claimed by the framed-trace thread (session 0151ZZJwte43x8L1kFZma3fr). Plan: one file per PR, JonesMarkovWenzl first, lean-direct verified.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-stm1` by the owner-approved 2026-11-22 rule (orphans get a topical epic): restate over a commutative ring; milestone base ring. Old parent: none.
