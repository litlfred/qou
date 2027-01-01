---
# qou-aumc
$schema: bean/1.0.0
title: "Citation-support audit Sample 22 ([2460:2580]) findings: hartshorne-1977 Ch. I Ex. 7.2(b) arithmetic-vs-geometric genus locator narrowing and adjacent raw Witten-Veneziano citation"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T17:49:00Z
updated_at: 2026-12-30T17:49:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 22 (`[2460:2580]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ 690f6fe66fe1`, bit-for-bit identical external `\cite` stream to `50ff25cfb8c8`; verified continuity `[2459] = 856f752ba0809650`, `[2460] = 85a0d9b7d97942ee` .. `[2579] = 8b849f3c00afa28a`, `QOU = 105`, `Spec = 15`, `unique_keys = 109`).

**Verdict:** **`119 / 120` sampled occurrences (`99.17%`) clean / supported** against held `library/` primary sources (`arxiv-1204.4824v2` `library/arxiv-1204.4824v2/` §§10.1, 10.3; `gelca-nagasato` `library/gn2/`; `kegel2024` `library/arxiv-2402.04839v2/` §5 *Covers and branched covers* citing Hilden–Lozano–Montesinos Borromean universality; `zhao2010-standard-relations` `library/zhao-standard-2010/` §§7.3–7.4, §9 Table 2 p. 30 $\mathrm{SR}(3,5)=22$, and Conj. 9.2; `li-wang2006` `library/arxiv-math-0604057v2/` Thm. 3.3(ii); `neumann2004` `library/0307092v2/` §§1, 14; `garoufalidis-kashaev-descendants2023` `library/descendants-colored-jones/` §2.2 eqs. (2)–(4) & §3; `boutillier-detiliere-raschel2017` `library/arxiv-1504.00792v2/`; `hodgson2012` `library/arxiv-1203.6551v1/`) and publisher records.

## Actionable Locator / Prose Findings (Requires Content Card Before Editing `folio/**/*.md`)

1. **`[2546]` (`folio/meqou-geometry-and-mass/brings-surface/color-elliptic-proof.md:13`, `\cite[Ch.~I, Ex.~7.2(b)]{hartshorne-1977}` — arithmetic genus $p_a$ vs geometric genus $g$ locator narrowing):**
   - Line 13 writes: *"The curve 50a1 has $c_4=25$ and discriminant $\Delta=-1250\neq 0$, so it is non-singular, and a non-singular plane cubic has genus $1$ by the degree-genus formula $g=(3-1)(3-2)/2$ `\cite[Ch.~I, Ex.~7.2(b)]{hartshorne-1977}`."*
   - In Robin Hartshorne, *Algebraic Geometry* (GTM 52, 1977), **Chapter I, Exercise 7.2(b)** computes only the **arithmetic genus** $p_a(Y) := (-1)^r(P_Y(0) - 1) = (d-1)(d-2)/2$ of *any* (possibly singular) projective plane curve of degree $d$ from its Hilbert polynomial; differentials, canonical sheaves, and geometric genus $g = h^0(X, \omega_X)$ are not yet defined in Chapter I. That a *non-singular* plane curve of degree $d$ has *geometric* genus $g = p_a = (d-1)(d-2)/2$ (used immediately alongside *"smooth plane cubic of genus $1$"* and *"smooth curve of genus $1$"* in Item 2) requires **Ch. II, Example 8.20.3** ($\omega_Y \cong \mathcal{O}_Y(d-3)$) and **Ch. IV, §1.1** ($g = p_a$ for non-singular projective curves).
   - **Fix:** Expand the locator to `\cite[Ch.~I, Ex.~7.2(b); Ch.~II, Ex.~8.20.3; Ch.~IV, §1]{hartshorne-1977}`.

2. **Adjacent-Context Raw Inline Citation (`[2578]` / `[2692]`, `folio/meqou-standard-model/eightfold-way/chiral-relations-leave-pion-decay-constant-free.md:16`):**
   - While `[2578]` (`\cite{weinberg1967-sum-rules}`) and `[2692]` (`\cite{gellmannoakesrenner1968}`) on line 16 are both supported, the same sentence contains a raw un-keyed inline journal citation: *"the Witten–Veneziano relation `(Witten, Nucl. Phys. B 156 (1979) 269; Veneziano, Nucl. Phys. B 159 (1979) 213)`"* rather than bibliography keys `\cite{witten1979-current-algebra,veneziano1979-u1}` (neither `witten1979*` nor `veneziano1979*` is currently registered in `folio/references/`).

## Disjoint CSL-JSON Cleanups Drained in Ready PR `#21854`

- Enriched strictly disjoint Sample-22 `folio/references/*.json` records in Ready PR `#21854` (`Closes #21853`, `9/9 PASS` on `merge-guard.ts`), including `gelca-nagasato.json` (2006 year, *JKTR* **15**(8), 1095–1106, DOI `10.1142/S0218216506004968`), `zhao2010-standard-relations.json` (*Doc. Math.* **15**, 1–34, DOI `10.4171/dm/291`), `frenkel2007.json` (`type: "chapter"`, ISBN), `hodgson2012.json` (*Contemp. Math.* **597**, 295–320, DOI `10.1090/conm/597/11767`), `inoue-kabaya2010.json` (*Geom. Dedicata* **171**(1), 265–292, DOI `10.1007/s10711-013-9898-2`), `garoufalidis-kashaev-descendants2023.json` (DOI `10.4310/PAMQ.2023.v19.n5.a2`), `hain1994.json` (DOI `10.1090/pspum/055.2/1265550`), `boutillier-detiliere-raschel2017.json`, `muger2000-galois.json`, `viro2001.json`, `bohr-wheeler1939.json`, `hafstad-teller1938.json`, `neumann2004.json`, `weinberg1967-sum-rules.json`, `wu1957parity.json`, `gasser-leutwyler-rusetsky-2020-epjc.json`, `lewin1981.json`, `macdonald1995.json`, and `hartshorne-1977.json`.

## Done when

- [ ] `folio/meqou-geometry-and-mass/brings-surface/color-elliptic-proof.md:13` updates its Hartshorne locator to include `Ch.~II, Ex.~8.20.3` / `Ch.~IV, §1` (or qualifies $p_a$ vs $g$) under an owner-approved content card.
- [ ] `folio/meqou-standard-model/eightfold-way/chiral-relations-leave-pion-decay-constant-free.md:16` replaces the raw Witten (1979) and Veneziano (1979) parenthetical journal string with registered `\cite{...}` keys.
