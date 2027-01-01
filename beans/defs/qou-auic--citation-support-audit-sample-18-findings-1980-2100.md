---
# qou-auic
$schema: bean/1.0.0
title: "Citation-support audit Sample 18 ([1980:2100]) findings: knotted-particles-history.md:46-48 prose author-name misattribution ('Joel Avrin' vs Jack S. Avrin) and referenced-only library pointers"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T13:50:00Z
updated_at: 2026-12-30T13:50:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 18 (`[1980:2100]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ cb9556410d7b`; verified continuity `[1979] = 6c9d949efb9e2033`, `[1980] = 6c9fd4b66a24e1fd` .. `[2099] = 729a025f26bbb353`, `QOU = 115`, `Spec = 5`, `unique_keys = 113`).

**Verdict:** **`119 / 120` sampled occurrences (`99.17%`) clean / supported** (`120 / 120` mathematical and physical claims supported against held `library/` primary sources — including `habiro2004cyclotomic` `library/arxiv-math-0209324v1/`, `caldararu-willerton-2010` `library/arxiv-0707.2052v1/`, `mathas1999` `library/hecke-alg/` Thm. 3.18 p. 30, `riera-rodriguez-1992` `library/pjm-v154-n1-p09-s/`, `gueritaud2006` `library/0406242v4/`, `cherednik1991` `library/cherednik1991-kz-dunkl/`, `braden-disney-hogg-2022` `library/s40879-023-00706-0/` §4.1 Prop. 4.1, `walker-loud-carlson-miller-2012` `library/arxiv-1210.7777v1/` §2 $\delta M_\gamma = 1.30(03)(47)\;\mathrm{MeV}$, `arxiv-1803.04009v2` §§2.3, 3, 4.1, `nest-tsygan-1995` `library/download-3/` Appendix 2 Thm. A2.1, `komendarczyk2008` `library/arxiv-0808.1533v3/` §6 eqs. (6.1)/(6.6) & §7 Thm. 7.1 eqs. (7.6)–(7.8), `yekutieli-zhang1999-auslander-dualizing` `library/arxiv-math-9804005v3/`, `avrin-2012` `library/symmetry-04-00039-v3/`, `garoufalidis-kashaev2015` `library/arxiv-1411.6062v2/`, and `garoufalidis-wheeler-modular` `library/modularqholonomicmodules/` §1 & Thm. 1.5 — with `1` prose author-given-name misattribution below).

Disjoint CSL-JSON metadata defects discovered across Samples 18 & 19 (`24` files, including Sample-18 records `arxiv-1803.04009v2.json` -> *JHEP* **2018**(7) 145, `baranovsky-ginzburg1996.json`, `bhowmick-mukhopadhyay2019.json` -> *J. Algebra* **563** (2020) 198–250, `bloch2000.json`, `cherednik1991.json`, `goodman-delaharpe-jones1989.json`, `gromov1982.json`, `koornwinder1990.json`, `kragh2002vortexatom.json`, `morishita2002.json`, and `walton-wang2016.json`) were fixed immediately in Ready Non-Math PR **`#21788`** (`Closes #21787`, `953b4a886ccc4b49dbfd8ecaab5f49eb377a680e`).

## Findings

1. **Prose Author-Given-Name Misattribution at `[2081]` (`folio/meqou-standard-model/knots-particles-confinement/knotted-particles-history.md:46-48`, `\cite{avrin-2012}`):**
   - **Current prose (`knotted-particles-history.md:46-48`):**
     > *"Closest to this chapter, **Joel Avrin** modelled the elementary fermions by twisted bands whose boundaries are the unknot and the trefoil, an independent knot-to-particle dictionary \cite{avrin-2012}."*
   - **Defect:** Verified directly against page 1 of the held primary source `library/symmetry-04-00039-v3/ocr/page-001.txt:11` (and `folio/references/avrin-2012.json`), the author of *"Knots on a Torus: A Model of the Elementary Particles"* (*Symmetry* **4**(1) (2012), 39–115, DOI `10.3390/sym4010039`) is **Jack S. Avrin**, not Joel Avrin (Joel D. Avrin is a different mathematician in partial differential equations).
   - **Fix:** Replace `Joel Avrin` with `Jack S. Avrin` in `folio/meqou-standard-model/knots-particles-confinement/knotted-particles-history.md:46`.

2. **Unpopulated Public `library/` Pointers & Raw arXiv Key Notes:**
   - `folio/references/ram1997.json` (`[2045]`, `"dir": "library/arxiv-math-9511223v1"`), `folio/references/garbaczewski-kondrat-olkiewicz1997.json` (`[2078]`, `"dir": "library/arxiv-cond-mat-9802013v1"`), and `folio/references/le-murakami1996.json` (`[2099]`, `"dir": "library/le-murakami-1996-universal-vassiliev-kontsevich"`) carry `"library"` directory pointers absent from the public `library/` tree (companion to `qou-aufc` Item 2 and `qou-augc` Item 1; preserved untouched in `#21788`).
   - `[2039]` `arxiv-1803.04009v2`: upgraded to `"article-journal"` (*JHEP* **2018**(7), `145`, DOI `10.1007/JHEP07(2018)145`) in `#21788`; evaluate key-name normalization (`gang-yonekura2018`) when `folio/schema/references.ts` unlocks.

## Done when

- [ ] `folio/meqou-standard-model/knots-particles-confinement/knotted-particles-history.md:46` corrects `Joel Avrin` -> `Jack S. Avrin`.
- [ ] Public `library/` directory pointers on `ram1997.json`, `garbaczewski-kondrat-olkiewicz1997.json`, and `le-murakami1996.json` are reconciled with the referenced-source manifest.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
