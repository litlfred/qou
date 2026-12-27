---
# qou-bun3
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.BraidsAndKnots (326 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-12-26T22:10:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.BraidsAndKnots` with no block in the paper: 326 need a block, 58 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.BraidsAndKnots`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 22:10Z claimed
Claimed by thread "Drain work items on epics" (Carl 22:07Z "Keep draining"). Plan as for qou-whlc: shard triage, blocks for clean unblocked theorems only, independent review, one card before PR.

## 2026-12-26 23:xxZ
657 uncovered (not 326). Triage: /mnt/project-files/kg-backfill-2026-12-25/braids-shard{1,2,3,4}-triage.md. 13 blocks on claude/braids-kg-backfill-2026-12-26 (21fab1c8b0): drinfeld-theorem-a, associator-depth-one-bernoulli, formal-drinfeld-kohno-vector-representation, cup-algebra-hilbert-series-koszul, casimir-connection-type-a-flat, strong-aj-figure-eight, homogeneous-braid-genus, hecke-pure-braid-first-order-linking, jones-closures-not-exchange-form, jones-braid-index-corollaries, murakami-murakami-kashaev-coloured-jones, artin-pure-braid-generators, strange-and-fine-identities-root-of-unity.
Held for owner: B3 braids inverting σ0σ1⁻¹ (photon docstrings first), shaped 2-3 move (block vs edge), TranCables partial, SkeinNormalisation finding (AGENTS (H) skein vs (J) skein in 8 blocks are different relations — content inconsistency), retire candidates (see triages).
After PR 20129 merges: add uses prop:drinfeld-rational-associator to drinfeld-theorem-a and formal-drinfeld-kohno; jones-braid-index-corollaries can cite the Thm 8 block.
Follow-ups: relinks in triages; docs/audits/lean-kg-coverage.json ledger stale (10k vs 25k modules); bib: toledano-laredo2000 lacks Duke data, BOPR lacks DOI.

## 2026-12-27 03:3xZ
PR 20273 open (13 blocks, Carl tap 23:24Z). Now: relinks from the four triages (blocks naming a module with no lean edge), branch claude/braids-relinks-2026-12-27; card before PR.
