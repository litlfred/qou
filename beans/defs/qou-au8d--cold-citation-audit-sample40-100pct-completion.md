---
# qou-au8d
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 40 ([4623:4709], 100.00% completion!) findings: 86/86 supported; gromov1982 wrong-paper DOI & ebin-marsden1970 extraction repaired in PR #22027"
status: todo
type: bug
priority: low
created_at: 2026-12-30T20:14:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg3
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 40 (`[4623:4709]` of `4,709` live external `\cite` occurrences on `origin/main @ 5184043d46fb`, SHA-256 slice `fb0f21f28e523579 .. ffee9bf40b8c947e`, continuing seamlessly right after `[4622] = fb026e9c49d4f3b9` to reach `4,709 / 4,709 = 100.00%` cold primary-source audit completion across the entire 5-volume QOU monograph and Speculations!)**:

- **Slice composition:** `86` occurrences (`81` QOU across `folio/meqou-*/`, `5` Speculations across `folio/speculative-open-problems/`, `75` unique bibliography keys), plus verification via `git archive 6e5cfaac6633` vs `origin/main` that `0` external citations were missed across the Wave-6-to-Wave-28 `4,706 -> 4,709` boundary (`4,707` non-self citations identical by basename; the `+3` index delta came purely from `2` self-citation `leitner2026` occurrences + `1` `-notes.md` occurrence).
- **Support verdict:** **`86 / 86` (`100.00%`) primary-source supported.**
- **Primary-source locator verifications in Sample 40:**
  - `[4623]` (`derived-mass-formula-light-isotopes-comparison.md:2`, `\cite{codata2018}`): supported for the historical CODATA-2018 baseline explicitly scoped in companion block `derived-mass-formula-light-isotopes-context.md:1` (*"CODATA-2018 `\cite{codata2018}` muon pin, per a deprecated computation record"*); see non-blocking prose-consistency note below.
  - `[4634]` (`vol41-perturbative-tower-no-transcendence.md:1`, `\cite[§1.4]{dimofte-garoufalidis-2013}`): verified in `library/arxiv-1202.6268v2/sections/sec-001-1-introduction.md` (Conjecture 1.8 in §1.4 and Remark 1.10).
  - `[4654]` (`exterior-square-borromean.md:8`, `\cite[Ex. 4.6]{fulton-harris1991}`): verified against Fulton & Harris (1991), Exercise 4.6 ($\Lambda^k V_{\mathrm{std}}$ hook Specht modules).
  - `[4659]` (`tl-braiding-quadratic.md:9`, `\cite{kauffman1987} (Prop. 2.5 and p. 405)`): verified verbatim in `library/1-s20-0040938387900097-main/sections/page-004.md` (`PROPOSITION 2.5`: $B = A^{-1}, d = -A^2 - A^{-2}$).
  - `[4675]` (`kashaev-volume-conjecture.md:25`, `\cite[Cor. 1.4]{chen-zhu-twist-knots-ii-2023}`): verified verbatim in `library/arxiv-2307.13670v1/sections/sec-000-1-introduction.md` (`Corollary 1.4`: Volume Conjecture proved for twist knots $\mathcal{K}_p$ with $p \ge 6$).
  - `[4688]` (`borromean-bloch-group-element-significance.md:43`, `\cite[§1, §14]{neumann2004}` and `\cite[§§3.4, 7]{thurston1978}`): verified in `library/0307092v2` (§14 cusped manifolds & Thm. 14.5) and `library/thurston` (§3.4 Borromean rings complement).
  - `[4692]` (`reeb-beltrami-regular-flow.md:17`, `\cite{ebin-marsden1970}`): supported by Ebin & Marsden (1970), *Ann. of Math.* **92**(1), 102–163 (`10.2307/1970699`), and its inline `ref({...})` slot in `folio/schema/references.ts:896` is extracted to standalone `folio/references/ebin-marsden1970.json` in Ready PR `#22027`.
  - `[4702]` (`gb-depth-period-correspondence.md:49`, `\cite[§1.1, §3.1, Prop. 1]{gangl2016-weight4}`): verified against Gangl (2016, `arXiv:1609.05557v1`), Proposition 1 (explicit reduction of $\mathrm{Li}_{2,1}(x,y)$ and $\mathrm{Li}_{1,1,1}(x,y,z)$ to $\mathrm{Li}_3$).

## CSL-JSON Integrity Catch (Repaired in Ready PR `#22027` @ `8fb258cc2c829e33bcab57703a0c183c5539f655`) & Non-Blocking Prose Notes

1. **`[4672]` `folio/references/gromov1982.json` — WRONG-PAPER DOI (`10.1007/BF02698693`):**
   - Carried `"DOI": "10.1007/BF02698693"`, which resolves to César Camacho and Alcides Lins Neto (1982), *"The topology of integrable differential forms near a singularity"*, *Publ. Math. IHÉS* **55**, 5–35!
   - **Repaired in Ready PR `#22027`:** Updated to live-verified `"10.5802/pmihes.3"` (Mikhail Gromov 1982, *"Volume and bounded cohomology"*, *Publications mathématiques de l'IHÉS* **56**, 5–99).
2. **Non-blocking duplicate citation in a single `\cite{...}` (`[4636]`, `folio/meqou-empirics/observations/cottingham-np-split-comparison.md:8`):**
   - Line 8 writes `\cite{walker-loud-carlson-miller2012,walker-loud-carlson-miller-2012}`; both keys point to the identical paper (*Phys. Rev. Lett.* **108**, 232301, 2012, `DOI: 10.1103/PhysRevLett.108.232301`).
3. **Non-blocking prose-consistency note on `[4623]` (`folio/meqou-empirics/observations/derived-mass-formula-light-isotopes-comparison.md:1-4`):**
   - Companion block `derived-mass-formula-light-isotopes-context.md:1` explicitly marks the evaluation `"per a deprecated computation record"` (CODATA-2018 muon pin), whereas `derived-mass-formula-light-isotopes-comparison.md:1-4` states `q_0 = 1.1099785955541805..., the value of q fixed by the CODATA-2018 muon mass` without repeating that deprecation caveat (and `derived-mass-formula-light-isotopes-table1-data.md:1` headers the measured column `CODATA \cite{codata2022}`).

Done when:
- Ready PR `#22027` merges onto `main`, and the optional duplicate-key / deprecation-caveat polish above is folded into a future prose-hygiene batch.
