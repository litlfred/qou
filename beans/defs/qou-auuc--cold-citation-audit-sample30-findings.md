---
# qou-auuc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 30 ([3423:3543]) findings: 120/120 sampled occurrences supported; 3 referenced-only library stubs"
status: todo
type: bug
priority: low
created_at: 2026-12-30T19:03:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg3
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 30 (`[3423:3543]` of `4,709` live external `\cite` occurrences on `origin/main @ ab7393d790e4`, SHA-256 slice `ba75ec65ce879a3e .. c07a452ada656059`, continuing seamlessly right after Wave-23 continuity anchor `[3422] = ba3fa8fcef1a4dbb`)**:

- **Slice composition:** `120` occurrences (`112` QOU across `folio/meqou-*/`, `8` Speculations across `folio/speculative-open-problems/`, `106` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`arxiv-1803.04009v2` §3 topological criterion for $U(1) \to \mathrm{SU}(2)/\mathrm{SO}(3)$ enhancement in $T^{\mathrm{DGG}}[N]$; `kleinkreisler1996` `library/arxiv-hep-ph-9612303v1/` §§1, 4 single-$q$ isospin model vs charged-neutral pion mass splitting; `deturck-gluck-electrodynamics2008` `library/0510388v1/` §§1, 3, 5 decaying $H^3$ Green's kernel $\phi_0(\alpha) = -(4\pi)^{-1}(\coth\alpha - 1)$ and Biot--Savart operator; `gueritaud2006` `library/0406242v4/` `thm-sec-025-01` $2n v_3 \le \mathrm{Vol}(V_\varphi) < 2n v_8$; `habiro2000` `library/1172-3/` figure-eight cyclotomic element $\sum_{n\ge 0}(q;q)_n(q^{-1};q^{-1})_n$; `turaev1988` `library/turaev1988/`; `yekutieli2015` `library/arxiv-1007.1250v4/`) and publisher/arXiv records (`carey-rennie-tong2008` Prop. 1 & Prop. 3 eq. (2) Haar weights $1/(1+Q^2), Q^2/(1+Q^2)$; `przytycki1999` Thm. 3.1 skein module basis; `kassel2008` Ch. 4; `hall-harigaya2018` eq. (38); `ito-terwilliger2007` Prop. 8.3).
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21929`](https://github.com/litlfred/qou/pull/21929)** (`Closes #21928`, `b0e72c59e16281d8aa9bf589b2978b40b7e85e81`, 32 disjoint `folio/references/*.json` records including upgrading `antusch-king-spinrath2013`, `carey-rennie-tong2008`, `frenkel2020`, `heckenberger-schmudgen1997`, and `heinemeyer-mondragon-tracas-zoupanos2019` to Crossref-verified published journal records).

## Minor Library Hygiene Notes (No Prose Overclaim)

1. **Unpopulated / `candidates`-without-blocks `library/` directories (`3` keys):**
   - `folio/references/gorbounov-talalaev2019.json` (`[3535]`, `library/arxiv-1905.03522v1`), `folio/references/dubois-violette2007-multilinear.json` (`[3460, 3470]`, `library/arxiv-math-0604279v4`, DOI `10.1016/j.jalgebra.2007.02.007` added in `#21929`), and `folio/references/ito-terwilliger2007.json` (`[3484]`, `library/ito-terwilliger2007`) carry metadata stubs in `library/` on public `origin/main` without ingested `sections/*.md` full text.

## Done When
- [ ] Unpopulated `library/` metadata stubs reviewed during `qou-au9r` library-ingestion consolidation pass.
