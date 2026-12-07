---
name: strand-level-audit-zero-point
description: 2026-12-03 strand-level audit (#10984 merged): binding table now uses bond-free-word zero point; full-word A=3,4 is diagnostic only
metadata:
  type: project
  modified: 2026-12-03T15:06:07.313Z
---
- PR #10984 (issue #10983) merged 2026-12-03 ~15:06Z. Audit note: docs/audits/2026-12-03-strand-level-audit.md.
- Slot-1 binding functional is not additive: zero point must be the same 3A strands with no bond letters (split union). Markov R factorises exactly on the split union.
- Owner cards: first chose full word at A=3,4 (option B); it took Q_α to 0/1051 exothermic (⁴He seam). Final: "Zero point only, word as note".
- Scored now: b_pair 2.2838 MeV, like/pn 1.152; 2542-row mean 4.48 %; ³H +17.7 %, ⁴He +1.8 %; Q_α 233/1051; fusion 11/12; Casimir arm worse (7.60 %).
- Full-word ³H 7.21 / ³He 7.05 / ⁴He 15.00 MeV under witness key fullword_a34_diagnostic; `--fullword-a34` reproduces B.
- Not touched: the /3 in nuclear β⁻ `_tm_qbare_mev_at` rows (one strand per nucleon).

**Why:** don't mix one-level and full-word values across the A=4/5 seam.
**How to apply:** score full-word A=3,4 only when A≥5 uses the full word too. See [[c9-lambda-scale]].
