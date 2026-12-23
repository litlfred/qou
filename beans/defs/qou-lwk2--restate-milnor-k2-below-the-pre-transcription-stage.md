---
# qou-lwk2
$schema: bean/1.0.0
title: 'Restate Milnor K₂ (QOU/Core/MilnorK) below the pre-transcription stage and drain its temporary admits'
status: todo
type: task
tags:
    - strangler
    - filed-2026-12-23
created_at: 2026-12-23T02:45:00Z
updated_at: 2026-12-23T02:45:00Z
parent: qou-lwr3
---

The Li–Wang Prop. 3.2 proof (issue #17740, bean qou-lwr3) adds ten files under `QOU/Core/MilnorK` (Basic, BraidSymbol, CentralExtension, DegreeFiltration, FiniteExtension, PluckerTameSymbol, RationalResidue, SL2Cocycle, SymbolTorsion at stage T4; FunctionRealisation at T3). Owner card tap 2026-12-23T01:50:08Z admitted them to `docs/audits/pre-transcription-baseline.json`, with nine `docs/audits/base-ring-exceptions.json` entries, as temporary admits (owner ruling 2026-12-19: admits are temporary).

## Done when

The ten entries are gone from the pre-transcription baseline and the nine base-ring exceptions are gone, because K₂, the tame symbol, the SL₂ cocycle and the residue are restated over a commutative ring without fields or tensor products (for example via the Steinberg presentation on generators), and the Li–Wang proof still builds with only the standard axioms.
