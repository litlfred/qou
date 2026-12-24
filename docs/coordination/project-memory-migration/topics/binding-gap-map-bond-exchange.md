---
name: binding-gap-map-bond-exchange
description: 2026-12-03 binding-gap map + bond-letter comparison (PR #11078, issue #11077); V(2)^3 anti-exchange; sign forced only on junction alphabet; 14C T3 gap x2.37
metadata:
  type: project
---
- PR #11078 (issue #11077), branch claude/project-thread-sdw9r6. Audits docs/audits/2026-12-03-binding-gap-map-and-bond-exchange-sign.md and 2026-12-03-bond-letter-comparison.md.
- V(2)^3: 1 − r_T = h³·r_T^{q=1}(σ₂)+O(h⁴) → wrong isospin sign. γγ + reading 3 + fewest vertices gives V(2)^3 (only k=3,6 pass in V(2)^k).
- Physical sign forced only if bond words use junction vertices {V(1),V(2)} (A4, 12 elements, none wrong). Full alphabet: 198/408 Phase-A passers wrong sign; cheapest V2V3 wrong. No principle forces an h⁰ exchange.
- B10 and reverse fail reading 3 at q=1; σ₂ passes at q₀ and q=1 but is not a γγ word.
- 14C: T3 Möbius ladder (21 bonds) gap 0.5838 vs chain 0.2462 (x2.37); #11063 chain understates split.
- Owner options in audit §6: keep V(2)^3 / junction-only ruling / reverse γγ-for-bonds (σ₂) / move 14C to T3.

- Owner chose junction-only (option 2) + 14C on T3; card 'search 7-8': no non-trivial junction word up to 8 vertices passes reading 3 on (1,q0]; B10 family shortest pin-only passers. Lean Conditional class QOU/Nuclear/JunctionBondSelection.lean (no instance, compiles). Owner chose keep V(2)^3 + search 9-10: none up to 10 vertices passes on (1,q0] (PR #11078 audit §9). PR #11078 merged 2026-12-03 ~22:03Z. Lean 4.24.0 installs from GitHub release via python zstandard; cache restore via throwaway repo works.

**Why:** handover. **How to apply:** start from the audits. See [[nuclear-qbeta-binding-pieces]].
