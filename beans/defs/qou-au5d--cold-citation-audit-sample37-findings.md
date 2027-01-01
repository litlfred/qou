---
# qou-au5d
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 37 ([4263:4383]) findings: 120/120 sampled occurrences supported; wenzl1990 wrong-paper DOI repaired in PR #21990"
status: todo
type: bug
priority: low
created_at: 2026-12-30T19:54:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg3
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 37 (`[4263:4383]` of `4,709` live external `\cite` occurrences on `origin/main @ 4ec73ad17ac0`, SHA-256 slice `e66088efb25050f0 .. ed8275bec3cc5910`, continuing seamlessly from `[4262] = e65f52e14d5594bb`; Wave 28 / Sample 38 continues right after `[4382] = ed8275bec3cc5910`, with only `326` occurrences `[4383:4709]` remaining to `100%`)**:

- **Slice composition:** `120` occurrences (`111` QOU across `folio/meqou-*/`, `9` Speculations across `folio/speculative-open-problems/`, `105` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`crampe-poulain-dandecy2020` `library/arxiv-2001.11372v1/` Thm. 4.4; `crew2023` `library/arxiv-2304.07001v3/` Thm. 1.2 & Cor. 1.5; `bohm-nill-szlachanyi1999-weak-hopf` `library/arxiv-math-9805116v3/`; `halverson_ram_1998` `library/9511222v1/` eq. (2.3) & Thm. 2.4; `dubois-yamaguchi2012` `library/arxiv-0906.1500v4/` Thm. 14 eqs. (32)–(33) & §6.3 eq. (29) Whitehead link; `benard2018` `library/2018sorus020/` Ch. 2 §§2.3.1, 2.4; `klein1884ikosaeder` `library/klein1884-ikosaeder/` II.3 §10; `wenzl1988` `library/wenzl1988/` Prop. 2.10 faithful $C^*$-representation for real $q > 0$) and publisher records (`costantino2007` Thm. 1.2; `kassel1995` §XIV.3; `local-aether-q-comparison.md:1` verified against upstream `prop:local-aether-q` in `local-substrate-q.md:1` which explicitly states that it evaluates the on-hold alternative muon pin).
- **Wrong-paper DOI repaired on `wenzl1990.json` (`[4289]`):** `folio/references/wenzl1990.json` carried `"DOI": "10.1007/BF02097372"`, which resolves in Crossref to A. Alekseev and S. Shatashvili (1990), *"Quantum groups and WZNW models"*, *Commun. Math. Phys.* **133**(2), 353–368; repaired in Ready PR **[`#21990`](https://github.com/litlfred/qou/pull/21990)** (`Closes #21984`, `6a3a3204641d07860a240cb25b1f8a179ccfbfcb`) to live Crossref-verified `"DOI": "10.1007/BF02097374"` (Hans Wenzl 1990, *"Quantum groups and subfactors of type B, C, and D"*, *Commun. Math. Phys.* **133**(2), 383–432), alongside 31 additional disjoint CSL-JSON metadata enrichments.
- **Library stub hygiene note:** `costantino2007.json` (`[4312]`, `library/arxiv-math-0611399v4/`) carries a `"library"` block whose directory currently holds only `candidates.json`, `licence.json`, `manifest.jsonld`, and `referenced.json` (`0` full-text/section files).

## Done When

- [x] `wenzl1990.json` wrong-paper DOI repaired (`10.1007/BF02097372 -> 10.1007/BF02097374`) in Ready PR `#21990`.
- [ ] Reviewed during final `qou-au9r` close-out once Ready PR `#21990` lands on `main`.
