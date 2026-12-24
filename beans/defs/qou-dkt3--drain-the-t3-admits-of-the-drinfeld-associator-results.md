---
# qou-dkt3
title: Drain the pre-transcription admits of the Drinfeld associator results
status: in-progress
type: task
priority: normal
tags:
    - strangler
    - lean-formalisation
created_at: 2026-12-23T05:30:00Z
updated_at: 2026-12-24T03:25:01Z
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

**2026-12-23, PR #18138 (issue #18137).** The 18 files that this bean drains are admitted in it (owner card tap 2026-12-23 07:22:39Z, DR-2236). Not yet on main: it merges after the Kohno B, C, D branch `claude/kohno-bcd-7rv0kw`. Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq

**2026-12-23, PR #18138 merged** (12:19Z, merge commit `5844ef16e2`). On main now, so the 18 admits are in the baseline and this drain can start. Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq



## 2026-12-24 03:25Z claimed
Claimed by 'Derive electric charge from braid writhe'. PRs go in batches.
