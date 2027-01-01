---
# qou-au4d
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 36 ([4143:4263]) findings: 120/120 sampled occurrences supported; Batch-15 CSL-JSON enrichments shipped in PR #21990"
status: todo
type: bug
priority: low
created_at: 2026-12-30T19:54:00Z
updated_at: 2026-12-30T19:54:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 36 (`[4143:4263]` of `4,709` live external `\cite` occurrences on `origin/main @ 4ec73ad17ac0`, SHA-256 slice `dfe3b814ce6e58ca .. e65f52e14d5594bb`, continuing seamlessly right after Wave-26 anchor `[4142] = dfceeb15326e1919`; Sample 37 continues at `[4263:4383]`)**:

- **Slice composition:** `120` occurrences (`114` QOU across `folio/meqou-*/`, `6` Speculations across `folio/speculative-open-problems/`, `105` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`yekutieli2010` `library/arxiv-0801.0083v4/` Thm. 4.17; `kuniba-maruyama-okado2016-multispecies-totally` `library/arxiv-1602.04574v2/`; `baez-huerta2010` `library/arxiv-0904.1556v2/` $\Lambda\mathbb{C}^5$ & $\mathbb{Z}_6$ compatibility; `feng-tsygan-1991` `library/1104248094/`; `reyescarocca2022` `library/arxiv-2211.08164v2/` Thm. 2; `donagi1997` `library/arxiv-alg-geom-9705010v1/` §3 spectral curves & Prym; `leitner2006` `library/arxiv-math-0602138v1/` Thm. 3.7; `1172-4` Hikami 2000 `library/1172-4/` §4 eq. (4.10) & §6 eq. (6.7); `deturck-gluck2008` `library/0406276v1/` Thm. 1(3), Thm. 2(3), §7 & §13 Thm. 7) and publisher records (`orlov1997` paired with `cf. \cite{bondal-vandenbergh2003}` at `fourier-mukai-and-orlov.md:3`; `forster1981` Thm. 10.21; `ratcliffe` Thm. 3.5.5; `zagier1990` §1).
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21990`](https://github.com/litlfred/qou/pull/21990)** (`Closes #21984`, `6a3a3204641d07860a240cb25b1f8a179ccfbfcb`, 32 strictly disjoint `folio/references/*.json` records across Samples 36 & 37).

## Done When

- [x] `120 / 120` Sample-36 occurrences verified cold against primary sources and disjoint CSL-JSON metadata enrichments shipped in Ready PR `#21990`.
- [ ] Reviewed during final `qou-au9r` close-out once Ready PR `#21990` lands on `main`.
