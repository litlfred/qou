---
# qou-k41h
$schema: bean/1.0.0
title: 'Drain the 41 per-theorem entries of the Khesin Theorem 2.5 helper files (KhesinClosed)'
status: todo
type: task
priority: normal
tags:
    - lean-strangler
    - per-theorem
created_at: 2026-12-27T02:56:36Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

The proof of Khesin's Theorem 2.5 (qou-uw6v, issue 18485, branch `claude/khesin-suitable-paths-179835`) has one statement per file. `scripts/transcendental-per-theorem-audit.py` first counted 105 of these files as elementary. 62 were moved to `MathlibExt/CurvePieces/` and 2 unused ones were dropped. 41 remain, each with debt 1.

**21 the audit misreads.** The statement is about measurable or measure-preserving functions, integrability, a dense set or a closure, and `DEBT` has no such word. A trial with `Measurable*`, `AEStronglyMeasurable`, `MeasurePreserving`, `Integrable*`, `Measure`, `Dense` and `closure` added clears all 21, makes no other module grow and lowers the total by 21.

Cones/{MeasurableIndicatorChart, MeasurableSetChartPreimage}, EndLoops/{MeasurableJnPrime, MeasurableMid}, Fill/DenseOffCurves, GeodesicLimit/AesmOrbitSum, KernelSpread/{MeasurableKap, MeasurableSetChartCBall}, Legs/{ExistsIndex, MeasurableGlue}, LinkMeasurable/IccSubsetClosureRatTimes, MeanErgodicMap/IntegrableBav, MiddlePoint/MeasurableChord, OffPoint/{MeasurableDbl, MeasurableKap4}, PlanarIntegrals/MeasurableMajor, RandomPolygon/MapPair, RandomVertex/MeasurableCoo, Rungs/MeasurableChartComp, Traces/MeasCrv, TwoCurves/MeasurePreservingLine

**20 short facts about definitions of the analytic files** (the Euclidean norm `nrm`, charts, the angle on the circle, the net of charts).

Cones/{NrmAddLe, NrmSegmentLe}, EndLoops/{NrmEnd, NrmMid, NrmTip}, FlatPotential/CdensMem, FluxIntegral/CdensEqZero, Gauge/NrmSmul, LegQuad/BdNonneg, LineIntegral/VelAffine, LinkMeasurable/CountableRatTimes, Punctures/DirAdd, RandomPolygon/{EpsD, PolGrid, RhoZero}, RandomVertex/{CooOfMem, NrmCoo}, SplitOne/MemTrc, Traces/ApartMidPath, Winding/SlitOfNe

## Done when

- the audit's words for analysis include the measure-theoretic ones, with fixtures in `--selftest` (owner's choice), or the 21 are drained otherwise;
- each of the 20 is restated for an abstract gauge, a set of times or a chart-free map and moved out of `QOU/Transcendental/`, or merged into the one file that uses it.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-brw5` to nearest legal ancestor `qou-pcit` (`task` cannot have a `task` parent).
