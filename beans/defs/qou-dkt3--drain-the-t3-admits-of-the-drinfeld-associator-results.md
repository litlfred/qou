---
# qou-dkt3
$schema: bean/1.0.0
title: 'Drain the pre-transcription admits of the Drinfeld associator results'
status: todo
type: task
priority: normal
tags:
    - strangler
    - lean-formalisation
created_at: 2026-12-23T05:30:00Z
updated_at: 2026-12-23T05:30:00Z
parent: qou-stm0
---

Requested by the thread "Restate the Drinfeld associator laws" (beans qou-tnz5, qou-kzjb, qou-3fdg; issue 12853). The 18 files below use modules, linear maps or tensor products, so `scripts/pre-transcription-audit.py` classifies them at T3. The admits are temporary (owner, 2026-12-19) and count only once litlfred approves them on the card.

Under `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/`:

- `AssociatorLaws/StrandWordsCap.lean`
- `HAdicDrinfeld/`: `ConjugacyAllLevels`, `FormCasimir`, `FormComparison`, `JimboComparison`, `LieCasimir`, `StrandReverse`, `VectorConjugacy`, `VectorKernel`, `VectorLevelTen`, `VectorLoop`, `VectorSpan`, `VectorWords`, `WeightForm`, `WeightWords`
- `RationalAssociator/`: `FormalSeries`, `NilAssociator`, `NilOfAssociator`

Routes, to be tried in this order:

1. `RationalAssociator/*`: replace spans of words by two-sided ideals and their powers, and `F2 ⊗ F2` by a ring with two commuting algebra maps, so that only `[CommRing k] [Ring E] [Algebra k E]` is used.
2. The conjugacy argument (`VectorConjugacy`, `VectorKernel`, `VectorSpan`, `StrandWordsCap`): state it for two families in a `k`-algebra, and keep the tensor powers for the last step only.
3. The files about the vector representation itself (`FormCasimir`, `FormComparison`, `LieCasimir`, `JimboComparison`, `WeightForm`, `WeightWords`, `VectorLoop`, `VectorWords`, `StrandReverse`, `ConjugacyAllLevels`, `VectorLevelTen`) speak about representations. If no categorical statement replaces them, ask litlfred whether they are a permanent T3 home, and say so here.

## Done when

`python3 scripts/pre-transcription-audit.py --check` runs with none of these files in `docs/audits/pre-transcription-baseline.json`, or litlfred has ruled which of them stay at T3.
