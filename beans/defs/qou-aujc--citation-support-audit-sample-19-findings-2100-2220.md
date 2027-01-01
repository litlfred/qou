---
# qou-aujc
$schema: bean/1.0.0
title: "Citation-support audit Sample 19 ([2100:2220]) findings: 120/120 supported, quantum-universe-model.md:8 locator syntax, and referenced-only library pointers"
status: todo
type: task
priority: normal
created_at: 2026-12-30T13:50:00Z
updated_at: 2026-12-30T13:50:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 19 (`[2100:2220]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ cb9556410d7b`; `[2100] = 72b0acb0718c8ba6` .. `[2219] = 78871f6386de47b5`, `QOU = 108`, `Spec = 12`, `unique_keys = 106`).

**Verdict:** **`120 / 120` sampled occurrences (`100.0%`) substantively supported** against held `library/` primary sources (`kegel2024` `library/arxiv-2402.04839v2/` §§1–2 `[2101]`; `zagier-dilogarithm` `library/zagier-the-dilogarithm-function/` `[2109]`; `mcspirit-rolen2025` `library/arxiv-2505.00799v2/` §1.1 Thm. 1.5 & Cor. 1.6 `[2121]`; `barrett1993` `library/arxiv-hep-th-9310164v2/` `[2124]`; `garoufalidis-thurston-zickert2011` `library/arxiv-1111.2828v2/` `[2128]`; `geer-patureau-mirand-turaev-2009` `library/modified-quantum-dimensions-and-re-normalized-link-invariant/` `[2131]`; `bettin-drappeau2019` `library/arxiv-1905.02045v3/` `[2134, 2135]`; `garoufalidis-gu-marino2021` `library/arxiv-2007.10190v2/` §5.3 eqs. (100a)–(100b) `[2136, 2143]`; `bokutchenli2011` `library/arxiv-1101.1563v1/` Thm. 4.4 `[2153]`; `yekutieli2014-descent` `library/arxiv-1109.1919v3/` `[2154]`; `futer-gueritaud-angled` `library/angled-survey/` `[2157]`; `aiston-morton-1997` `library/hecidem/` `[2196]`; `gasser-leutwyler-1985` `library/np-b250-1985-465/` `[2201]`; `faddeev-kashaev-volkov2000` `library/arxiv-hep-th-0006156v1/` §6.2 eqs. (21)–(22) `[2211]`; `yekutieli2010` `library/arxiv-0801.0083v4/` §4 Def. 4.15 `[2212]`; and `arxiv-2304.12545v1` §3 `[2213]`) and publisher records (including Johnstone *Sketches of an Elephant* Vol. 2 §C2.1 *Sites and coverages* `[2114]`, Birch 1963 unique positive toric equilibrium `[2148]`, Bourbaki 1968 Ch. V §4 Tits fundamental-domain theorem `[2192]`, and Ratcliffe 2019 Theorem 3.5.5 hyperbolic triangle area defect $\mathrm{Area}(T) = \pi - (\alpha + \beta + \gamma)$ `[2217]`).

Disjoint CSL-JSON metadata defects discovered across Samples 18 & 19 (`24` files, including Sample-19 records `bichon-derijdt-vaes2006.json`, `bokutchenli2011.json` -> *Operads and Universal Algebra*, Nankai Ser. **9** (2012) 1–23, `cheng1976.json`, `feng-rowell-ming2022-braided-su-n-k.json` -> *J. Algebra* **635** (2023) 436–458, `gasser-leutwyler-1985.json`, `lebed2013-braided-systems.json` -> *Homology Homotopy Appl.* **19**(2) (2017) 141–174, `leutwyler1996-ratios.json` -> *Phys. Lett. B* **378**(1–4) (1996) 313–318, `lyons-peres2016.json`, `mckay1980graphs.json` -> *Proc. Sympos. Pure Math.* **37** (1980) 183–186, `pak2014-catalan.json` -> *Catalan Numbers* App. B (2015) 177–190, `sagan2001.json`, `willand2013.json` -> *J. Chem. Phys.* **138**(10) (2013) 104109, and `yekutieli2014-descent.json` -> *J. Noncommut. Geom.* **8**(4) (2014) 1083–1099) were fixed immediately in Ready Non-Math PR **`#21788`** (`Closes #21787`, `953b4a886ccc4b49dbfd8ecaab5f49eb377a680e`).

## Companion Hygiene & Library-Pointer Notes

1. **Inline Locator Formatting at `[2114]` (`folio/meqou-foundations/quantum-universes/quantum-universe-model.md:8`):**
   - Line 8 writes `([causal site](#prop:trace-prefix-causal-site), \cite{birkhoff1937}, \cite{johnstone2002}, C2.1)` with the section locator `C2.1` outside `\cite[§C2.1]{johnstone2002}`; fold into `\cite[§C2.1]{johnstone2002}` during content hygiene.
2. **Unpopulated Public `library/` Pointers Surfaced in Sample 19 (`[2129]` `blitvic2012-clt.json`, `[2141]` `doyle-snell1984.json`, `[2174]` `turaev2010.json`, `[2182]` `bichon-derijdt-vaes2006.json`, `[2194]` `kuperberg1996.json`):**
   - These five entries declare `"library"` directories absent from the public `library/` tree (held in `litlfred/qou-private` or fair-use withheld; companion to `qou-aufc` Item 2, `qou-augc` Item 1, and `qou-auic` Item 2). Preserved byte-for-byte untouched in CSL-only PR `#21788`; reconcile with the referenced-source manifest sweep.

## Done when

- [ ] `folio/meqou-foundations/quantum-universes/quantum-universe-model.md:8` folds trailing `, C2.1` into `\cite[§C2.1]{johnstone2002}`.
- [ ] Public `library/` directory pointers on `blitvic2012-clt.json`, `doyle-snell1984.json`, `turaev2010.json`, `bichon-derijdt-vaes2006.json`, and `kuperberg1996.json` are reconciled with the referenced-source manifest.

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
