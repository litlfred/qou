---
# qou-auyc
title: "Cold citation-support audit Sample 34 ([3903:4023]) findings: 119/120 supported; missing folio/references/enciso2017.json + duplicate garoufalidis2013/garoufalidis-kashaev2017"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T19:39:00Z
updated_at: 2026-12-30T19:39:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 34 (`[3903:4023]` of `4,709` live external `\cite` occurrences on `origin/main @ 8dcaf0ce2213`, SHA-256 slice `d21813c675527b3d .. d892920eb90c60e4`, continuing seamlessly after Wave-25 anchor `[3902] = d214d098de8c3f2d`; Sample 35 continues at `[4023:4143]`)**:

- **Slice composition:** `120` occurrences (`115` QOU across `folio/meqou-*/`, `5` Speculations across `folio/speculative-open-problems/`, `100` unique bibliography keys).
- **Support verdict:** **`119 / 120` (`99.17%`) sampled occurrences resolved and supported** against held `library/` primary sources (`garoufalidis2004` `library/characteristic/` §2.2; `garoufalidis-kashaev2017` & `garoufalidis2013` `library/arxiv-1304.2705v1/` §1.3, §2.1 & Cor. 1.7; `morita2012` `library/arxiv-1203.3404v1/` eq. (4) p. 3 & Thms. pp. 4, 6; `etingof-nikshych-ostrik2002` `library/arxiv-math-0203060v11/` §2.4; `garoufalidis-le-2005` `library/0309214v3/` Thm. 1; `woronowicz1987-twisted-su2` `library/woronowicz1987-twisted-su2/` Table 6 p. 149; `ariki-terasoma-yamada1993` `library/arxiv-hep-th-9310078v1/` §1; `blitvic2012-clt` `library/arxiv-1205.4003v1/` Thm. 2 eqs. (10)–(12)) and publisher records (`johnstone2002` Thm. C2.2.3 Comparison Lemma; `kangleeleeoh2002` §4 Prop. 4.3; `weibel1994` Thms. 5.4.1 & 5.5.1).

## Defect 1 — Missing `folio/references/enciso2017.json` (`[3909]`)

- **Site:** `[3909]` (`sha16 = d25b69fbf3d6fc97`), `folio/meqou-geometry-and-mass/fluid-dynamics/helicity-physical.md:1` (`occ = 2`, `\cite{enciso2017}`), plus companion occurrence at `folio/meqou-geometry-and-mass/fluid-dynamics/vortex-reconnection.md:1`.
- **Finding:** `folio/references/enciso2017.json` does **not** exist in the repository and `enciso2017` is absent from `ORDER` in `folio/schema/references.ts`.
- **Verified primary source to wire:** Alberto Enciso, Renato Lucà, and Daniel Peralta-Salas (2017), *"Vortex reconnection in the three dimensional Navier–Stokes equations"*, *Advances in Mathematics* **309**, 452–486 (2017), Crossref-verified `DOI: 10.1016/j.aim.2017.01.025` (`arXiv:1504.07564`), which proves smooth Navier–Stokes vortex-line reconnection of any knot or link type for $\nu > 0$ (matching the mathematical claim in `helicity-physical.md:1` and `vortex-reconnection.md:1`).

## Hygiene Note 2 — Duplicate Bibliography Keys for Garoufalidis & Kashaev (`arXiv:1304.2705`)

- `[3956]` cites `\cite[§2.1]{garoufalidis-kashaev2017}` / `\cite[Cor.~1.7]{garoufalidis-kashaev2017}` while `[3992]` cites `\cite[§1.3]{garoufalidis2013}`; both `folio/references/garoufalidis2013.json` and `folio/references/garoufalidis-kashaev2017.json` refer to the same paper (Stavros Garoufalidis and Rinat Kashaev, *"From state integrals to $q$-series"*, *Mathematical Research Letters* **24**(3), 781–801, 2017; `arXiv:1304.2705v1`, held at `library/arxiv-1304.2705v1/`).

## Disjoint CSL-JSON Cleanups Shipped

- Ready PR **[`#21973`](https://github.com/litlfred/qou/pull/21973)** (`Closes #21958`, `0c38f80b6457a83963467f3182fdd0325b92baa7`, 32 strictly disjoint `folio/references/*.json` records across Samples 34 & 35).

## Done When

- [ ] `folio/references/enciso2017.json` added and registered in `folio/schema/references.ts` `ORDER` (together with the 3 companion missing fluid-dynamics keys documented in `qou-auzc`).
- [ ] Optional bibliography deduplication of `garoufalidis2013` into `garoufalidis-kashaev2017` evaluated during post-audit cleanup.
