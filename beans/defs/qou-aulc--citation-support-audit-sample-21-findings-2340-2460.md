---
# qou-aulc
$schema: bean/1.0.0
title: "Citation-support audit Sample 21 ([2340:2460]) findings: 120/120 sampled occurrences supported, referenced-only library pointers, and cross-ref to nuclear-regimes-shadow-price-kinks-prior-art.md:7"
status: todo
type: task
priority: low
created_at: 2026-12-30T17:27:00Z
updated_at: 2026-12-30T17:27:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 21 (`[2340:2460]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ 50ff25cfb8c8`, crossing **50%** cumulative coverage at `2,460 / 4,706` = **`52.27%`**; `[2340] = 7ed2d36397ebfb07` .. `[2459] = 856f752ba0809650`, `QOU = 114`, `Spec = 6`, `unique_keys = 104`).

**Verdict:** **`120 / 120` sampled occurrences (`100.0%`) substantively supported** against held `library/` primary sources (`kohno1987` `library/kohno1987-aif/` Thm. 1.2.8; `thurston1978` `library/thurston/` §4.2; `habiro2004cyclotomic` `library/arxiv-math-0209324v1/`; `birkhoff1913` `library/birkhoff-generalizedriemannproblem-1913/`; `garoufalidis-wheeler-modular` `library/modularqholonomicmodules/` §1.5 eq. (28), Thm. 1.7, and §§5.1–5.8; `furey2018` `library/furey-2018-epjc-78-375/`; `baez-huerta2010` `library/arxiv-0904.1556v2/`; `shoji2019` `library/arxiv-1909.06744v1/` §6 eq. (6.3) $n(\lambda) = \sum_{i=1}^k (i-1)\lambda_i$; `gueritaud2006` `library/0406242v4/`; `schlesinger2001` `library/arxiv-math-0111022v1/` §2 Lemma 2 & Cor. 3; `reyescarocca2022` `library/arxiv-2211.08164v2/` §§1, 3, 4; `reshetikhin-turaev1990` `library/reshetikhin-turaev/`; `yekutieli2015` `library/arxiv-1007.1250v4/`; `yekutieli2014-descent` `library/arxiv-1109.1919v3/` §1; `habiro2008` `library/arxiv-math-0605314v1/` §1.2; `habiro2000` `library/1172-3/` §3 p. 37 & Prop. 7.1 p. 41; `platter2005tjon` `library/arxiv-nucl-th-0409040v2/`; `hammer2007fourbody` `library/arxiv-nucl-th-0610105v2/`; `bokutchenli2011` `library/arxiv-1101.1563v1/` Thm. 4.4) and publisher records (`kangleeleeoh2002` §4 Prop. 4.3, `gorbounov-talalaev2019` Thm. 3.6, `jones1987` Note 4.6, `klute2020-mit-8701` Ch. 3).

## Notes & Cross-References

1. **Adjacent-context cross-references (`qou-aukc` Item 4):**
   - `[2389]` (`nuclear-regimes-shadow-price-kinks-prior-art.md:8`, sampling `\cite{billera-gelfand-sturmfels1990}`, supported) shares the adjacent line-7 coauthor-name defect on `\cite{kangleeleeoh2002}` / `\cite{bokut2001}` already tracked in `qou-aukc` Item 4.
   - `[2418]` (`two-stage-weinberg-chiral-threshold-conjecture.md:3`, sampling `\cite{amaldi-deboer-furstenau1991}`, supported) shares the adjacent line-4 duplicate `\;\text{s}\;\mathrm{s}` unit typo tracked in `qou-aukc` Item 4.
   - Trailing locator syntax `\cite{kangleeleeoh2002}, §4` at `[2359]` (`shell-closure-normal-form-proof.md:36`) and `\cite{bokutchenli2011}, Thm. 4.4` at `[2451]` (`gs-diamond-lemma.md:22`) are accurate in substance (stylistic optional-argument `\cite[...]{...}` candidates, same class as `qou-aujc` Item 1).
2. **Referenced-only `"library"` pointers observed in Sample 21 (`public_exists = False`):**
   - `ito-terwilliger2007.json` (`library/ito-terwilliger2007`), `turaev1994.json` (`library/turaev2010`), `wenzl1988.json` (`library/wenzl1988`), `vojta2007.json` (`library/arxiv-math-0407113v3`), and `gorbounov-talalaev2019.json` (`library/arxiv-1905.03522v1`).
3. **Disjoint CSL-JSON enrichments packaged in Ready PR `#21844` (`Closes #21843`):**
   - Sample 21 entries `cochran1985`, `elias-hogancamp-full-twists`, `elliott1953`, `gorbounov-talalaev2019`, `osipov2024-cubic`, `ponce2016`, `reyescarocca2022`, `schlesinger2001` (plus 16 Sample-20 entries and 11 Dec-30 Koszul/Lean-suite entries = `35` disjoint CSL-JSON records total).

Done when:
- the referenced-only `"library"` pointer convention across `ito-terwilliger2007.json`, `turaev1994.json`, `wenzl1988.json`, `vojta2007.json`, and `gorbounov-talalaev2019.json` is reconciled with the corpus private-library policy, and PR `#21844` merges.

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
