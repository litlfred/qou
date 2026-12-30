---
# qou-lwk2
$schema: bean/1.0.0
title: 'Restate Milnor K₂ (QOU/Core/MilnorK) below the pre-transcription stage and drain its temporary admits'
status: in-progress
type: task
tags:
    - strangler
    - filed-2026-12-23
created_at: 2026-12-23T02:45:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-rtxm
---

The Li–Wang Prop. 3.2 proof (issue #17740, bean qou-lwr3) adds ten files under `QOU/Core/MilnorK` (Basic, BraidSymbol, CentralExtension, DegreeFiltration, FiniteExtension, PluckerTameSymbol, RationalResidue, SL2Cocycle, SymbolTorsion at stage T4; FunctionRealisation at T3). Owner card tap 2026-12-23T01:50:08Z admitted them to `docs/audits/pre-transcription-baseline.json`, with nine `docs/audits/base-ring-exceptions.json` entries, as temporary admits (owner ruling 2026-12-19: admits are temporary).

## Done when

The ten entries are gone from the pre-transcription baseline and the nine base-ring exceptions are gone, because K₂, the tame symbol, the SL₂ cocycle and the residue are restated over a commutative ring without fields or tensor products (for example via the Steinberg presentation on generators), and the Li–Wang proof still builds with only the standard axioms.

- 2026-12-23: branch claude/lane3-k2-ring-1797994699 (337d2e8ac9, on PR 17944): K3 and the function realisation presented by generators, no tensor products; FunctionRealisation T3 -> T2 drained; cone 182/0 errors. The other nine are field theorems (residue, Milnor sequence for K(t), norm, tame symbol, SL2 cocycle); owner card asks whether they stay as field-bound entries.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-lwr3` to nearest legal ancestor `qou-rtxm` (`task` cannot have a `task` parent).
