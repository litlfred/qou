---
# qou-j0w1
title: Backfill KG nodes for Lean topic QOU.Transcendental (392 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:26Z
updated_at: 2026-12-05T10:10:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.Transcendental` with no block in the paper: 392 need a block, 11 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Transcendental`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-05 batch 1 (thread "Backfill the KG for Transcendental modules")
- Re-measured: 917 need a block, 54 covered (the topic grew from 392).
- PR https://github.com/litlfred/qou/pull/11793: six blocks for the figure-eight volume cluster (FigureEightVolume, ...Saddle, ...Squeeze, FigureEightTriangulation, FigureEightComplexVolume, FigureEightQuarticCoefficient); FigureEightKashaevHabiroReading marked internal (alias module). Now 910 need a block.
- Process per batch: read Lean, write block, gen-block-jsonld, run-validate, qa-sweep, then a blind round-trip QA by a separate agent (batch 1: 12 defects found and fixed).
- Known false positive: term-linking wants "ideal" (ideal tetrahedron) linked to the ring-ideal glossary entry.
- Left for later: FigureEightDeformedMeridianWindingReal (its generic parent BraidKnotOctonion.FigureEightDeformedMeridianWinding also needs a block, in another topic).
