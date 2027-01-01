---
# qou-auzc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 35 ([4023:4143]) findings: 118/120 supported; missing constantin1993 & beiraodaveiga2002 JSONs (plus complete 4-key corpus census)"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T19:39:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg3
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 35 (`[4023:4143]` of `4,709` live external `\cite` occurrences on `origin/main @ 8dcaf0ce2213`, SHA-256 slice `d8c975d6926cac27 .. dfceeb15326e1919`, continuing seamlessly from `[4022] = d892920eb90c60e4`; Sample 36 / Wave 27 continues right after `[4142] = dfceeb15326e1919`)**:

- **Slice composition:** `120` occurrences (`115` QOU across `folio/meqou-*/`, `5` Speculations across `folio/speculative-open-problems/`, `107` unique bibliography keys).
- **Support verdict:** **`118 / 120` (`98.33%`) sampled occurrences resolved and supported** against held `library/` primary sources (`ram1991` `library/ram1991-frobenius-formula/`; `milnor1982` `library/milnor-1982-hyperbolic-geometry-the-first-150-years/`; `dgkmsv2013` `library/arxiv-1101.3374v1/`; `vanderput-reversat2007` `library/afst-2007-6-16-3-665-0/` Intro §2; `yekutieli2015` `library/arxiv-1007.1250v4/` Ch. 4–6; `murakami-murakami2001` `library/arxiv-math-9905075v2/` Thm. 4.9; `squier1984` `library/squier-burau-unitary-1984/` Thm. p. 199; `donagi1997` `library/arxiv-alg-geom-9705010v1/` §2; `solleveld2022` `library/arxiv-1108.5286v3/` Thm. 2 pp. 3–4, §3.2 & 2021 gap note on pp. 16, 18, 19, 22; `bridgeland2016` `library/arxiv-1611.03697v5/` §§2, 3.2, 4; `wenzl1988` `library/wenzl1988/` Lemma 2.1 & §3; `bujack2022` `library/bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-co/` Table 1 $R^2 = 0.556, F(3,60) = 25.00, \beta_{\bar d} = -0.005, t(60) = -5.566, 75{,}896$ trials, Eq. (18) & Discussion; `dgkmsv2009` `library/deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin/` Thm. A §4; `neumann2004` `library/0307092v2/` §1) and publisher records (`stanley1999` Cor. 7.21.5; `carpi-gaudio-giorgetti-hillier2023` Examples 3.11 & 3.12; `ito-terwilliger2007` Def. 6.1; `ben-zvi-brochier-jordan2018-integrating` Thms. 1.5 & 1.7; `bonzom-dupuis-girelli-livine2014` Eq. (106)).

## Defects 1 & 2 — Missing `constantin1993.json` (`[4062]`) and `beiraodaveiga2002.json` (`[4109]`), Plus Full 4-Key Corpus Census

1. **`[4062]` (`sha16 = db0799a16cb46493`, `folio/meqou-geometry-and-mass/brings-surface/core-levi-form.md:51`, `occ = 1`, `\cite{constantin1993}`; also cited at `levi-degeneracy-conjecture.md:5`):**
   - `folio/references/constantin1993.json` is missing and unregistered in `folio/schema/references.ts` `ORDER`.
   - Verified primary source: Peter Constantin and Charles Fefferman (1993), *"Direction of vorticity and the problem of global regularity for the Navier–Stokes equations"*, *Indiana University Mathematics Journal* **42**(3), 775–789 (1993), `DOI: 10.1512/iumj.1993.42.42034`.
2. **`[4109]` (`sha16 = de27f7ff102b7a38`, `folio/meqou-geometry-and-mass/brings-surface/levi-degeneracy-conjecture.md:17`, `occ = 3`, `\cite{beiraodaveiga2002}`; also cited at `core-levi-form.md:51`, `core-levi-interpretation.md:10`, `levi-degeneracy-conjecture.md:5`):**
   - `folio/references/beiraodaveiga2002.json` is missing and unregistered in `folio/schema/references.ts` `ORDER`.
   - Verified primary source: Hugo Beirão da Veiga and Luigi C. Berselli (2002), *"On the regularizing effect of the vorticity direction in incompressible viscous flows"*, *Differential and Integral Equations* **15**(3), 345–356 (2002), Crossref-verified `DOI: 10.57262/die/1356060864`.
3. **Complete corpus-wide census across all `4,709` external `\cite` occurrences:**
   - Aside from `enciso2017` (`qou-auyc`, 2 sites), `constantin1993` (2 sites), and `beiraodaveiga2002` (4 sites), the **only** other unresolved external prose `\cite` key in the entire `meqou-*` + `speculative-open-problems` corpus is **`ebin-marsden1970`** (`1` site at `folio/meqou-geometry-and-mass/mechanics-of-the-aether/reeb-beltrami-regular-flow.md:17`: David G. Ebin and Jerrold Marsden 1970, *"Groups of Diffeomorphisms and the Motion of an Incompressible Fluid"*, *Annals of Mathematics* **92**(1), 102–163, Crossref-verified `DOI: 10.2307/1970699`). Adding those 4 `.json` files + 4 `{ id: ... }` lines in `folio/schema/references.ts` `ORDER` drains `100%` (`9 / 9` sites) of dangling prose bibliography keys repo-wide.

## Hygiene Note 3 — Unpopulated `library/` Metadata Stubs

- `bonzom-dupuis-girelli-livine2014.json` (`[4116]`, `library/arxiv-14022323v1/`) and `ito-terwilliger2007.json` (`[4125]`, `library/ito-terwilliger2007/`) carry `"library"` blocks whose directories contain only `candidates.json`, `licence.json`, `manifest.jsonld`, and `referenced.json` (`0` full-text/section files).

## Disjoint CSL-JSON Cleanups Shipped

- Ready PR **[`#21973`](https://github.com/litlfred/qou/pull/21973)** (`Closes #21958`, `0c38f80b6457a83963467f3182fdd0325b92baa7`, 32 strictly disjoint `folio/references/*.json` records across Samples 34 & 35).

## Done When

- [ ] `constantin1993.json`, `beiraodaveiga2002.json`, and `ebin-marsden1970.json` (plus `enciso2017.json` from `qou-auyc`) added to `folio/references/` and registered in `folio/schema/references.ts` `ORDER`.


## Wave-28 Measurement Correction & Resolution in Ready PR `#22027` (`8fb258cc2c829e33bcab57703a0c183c5539f655`)

- **Correction of earlier Wave-26 claim (`AGENTS.md` Trigger 1):** In Wave 26 (`qou-auyc`, `qou-auzc`, and the Wave-26 progress line of `qou-au9r`), we asserted that `enciso2017`, `constantin1993`, `beiraodaveiga2002`, and `ebin-marsden1970` (`9` prose `\cite` sites across the corpus) were missing from the bibliography because `folio/references/<key>.json` did not exist on disk. Running `assemble(ORDER)` in `folio/schema/references.ts:276-278` during Wave 28 proved that all `4` entries were **already defined inline as `ref({...})` objects inside `folio/schema/references.ts`** (`lines 876–910` and `1642–1674`), so `referenceMap` and `scripts/check-citation-keys.py` already resolved all `9` prose `\cite` sites (`0` broken citations, and all primary claims are supported!). The real defect was an architectural `qou-l7pj` violation: those `4` entries were the *only* static `ref({...})` objects left inline in `folio/schema/references.ts` (`folio/schema/references.ts:53-58` requires `leitner2026` to be the sole code-computed `ref({...})` and every static entry to live in `folio/references/<id>.json`), making them invisible to `folio/references/*.json` directory scanners (`qou.json` `references` graph typology and `scripts/lib/references_dir.py`).
- **Contamination check:** Checked all beans, PR bodies, audit docs, and content blocks; the `"missing bibliography"` wording appeared **only** in `qou-auyc`, `qou-auzc`, and the Wave-26/27 progress lines of `qou-au9r` (`0` merged PRs, `0` content blocks, `0` `docs/audits/*.md`).
- **Resolution:** Ready PR **`#22027`** (`Closes #22013`, `8fb258cc2c829e33bcab57703a0c183c5539f655`) extracts all `4` inline `ref({...})` entries in `folio/schema/references.ts` to standalone `folio/references/{enciso2017,ebin-marsden1970,constantin1993,beiraodaveiga2002}.json` files (adding Crossref DOI `10.57262/die/1356060864` to `beiraodaveiga2002` and publishers across all 4) while keeping `ORDER` unchanged in place.
