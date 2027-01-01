---
# qou-ausc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 28 ([3183:3303]) findings: 120/120 sampled occurrences supported; referenced-only library pointers and externalized Boyd-Vandenberghe locator"
status: todo
type: bug
priority: low
created_at: 2026-12-30T18:47:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg3
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 28 (`[3183:3303]` of `4,709` live external `\cite` occurrences on `origin/main @ 6cdefd2602a5`, SHA-256 slice `ac78271efb5251db .. b32b86b2f497da73`, continuing seamlessly right after Wave-22 anchor `[3182] = ac543930b128d800` with zero skipped or duplicated citations)**:

- **Slice composition:** `120` occurrences (`113` QOU across `folio/meqou-*/`, `7` Speculations across `folio/speculative-open-problems/`, `107` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`fortierbourque2023` `library/arxiv-2302.02540v3/` §8.2 genus-4 LP bound `2.173806†` vs Yang–Yau `2.000000` and Cook `1.91556`; `garoufalidis-le-2011` `library/arxiv-math-0508100v6/` §6 Thm. 1 Borromean rings volume conjecture; `arxiv-hep-th-0306165v1` §3.1, §5.2 eq. (5.12), & §5.3; `garoufalidis-wheeler-modular` `library/modularqholonomicmodules/` Thm. 1.4 & §1.5 Thms. 1.5–1.7; `mellor-melvin2003` `library/0110001v3/` Thm. p. 561 & Cochran reduction p. 562; `bichon-derijdt-vaes2006` `library/arxiv-math-0502018v2/`; `khesin2003` `library/helicity03mmj/` Thm. 2.5; `andre-baldassarri2002` `library/arxiv-math-0203194v1/` §1.5 & Ch. 2; `brown-motivic-p1-three-points` `library/motivicperiodsandp1minus3pointsv3/` §1; `divizio-ramis-sauloy-zhang` `library/equations-aux-q-differences/` Rem. 4.12, eq. (4.12.1), & Thm. 4.13; `garoufalidis-yoon-2024` `library/arxiv-2411.03801v2/` Thm. 1.1) and publisher records (`frenkel-reshetikhin1998` §4.1 verbatim remark on non-simply-laced $\mathcal{W}_{q,t}(\mathfrak{g}) \not\simeq \mathcal{W}_{t,q}({}^L\mathfrak{g})$; `ahlfors1979` Ch. 4 §5.1; `boyd-vandenberghe-2004` §§5.2, 5.9).
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21911`](https://github.com/litlfred/qou/pull/21911)** (`Closes #21910`, `a1e4b853e805a624a46582e7d87cfffcc1ae2aa5`, 29 disjoint `folio/references/*.json` records).

## Minor Hygiene Notes (Requires Content Card / Library Ingestion Before Editing)

1. **Externalized LaTeX Locator Parentheses (`[3268]`, `folio/meqou-standard-model/mass-habiro-plancherel/confinement-sdp-remarks.md:1`):**
   - Writes `\cite{boyd-vandenberghe-2004} (§5.2 for Slater's condition and strong duality, §5.9 for conic constraints)` with the section locators outside `\cite[...]{boyd-vandenberghe-2004}` (optional prose polish).
2. **Referenced-Only `library` Stage Pointers (`[3275]` `kashaev1996-heisenberg-double.json` -> `library/arxiv-q-alg-9503005v1`, `[3213]` `gangl2016-weight4.json` -> `library/arxiv-1609.05557v1`):**
   - Both carry `"stage": "referenced"` metadata stubs in `library/` without ingested `sections/*.md` full text (`gangl2016-weight4` also tracked in `qou-aufc`).

## Done When
- [ ] Optional LaTeX locator polish / `stage: "referenced"` full-text ingestion reviewed during next `qou-au9r` consolidation pass.

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
