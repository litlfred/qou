---
# qou-au7d
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 39 ([4503:4623]) findings: 120/120 supported; enciso2017 extracted from references.ts + nekrasov2002/negadi1992 enriched in PR #22027"
status: todo
type: bug
priority: low
created_at: 2026-12-30T20:14:00Z
updated_at: 2026-12-30T20:14:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 39 (`[4503:4623]` of `4,709` live external `\cite` occurrences on `origin/main @ 5184043d46fb`, SHA-256 slice `f377a93260188e01 .. fb026e9c49d4f3b9`, continuing seamlessly right after `[4502] = f373d378d5158955`; Sample 40 concludes the entire monograph at `[4623:4709]`)**:

- **Slice composition:** `120` occurrences (`114` QOU across `folio/meqou-*/`, `6` Speculations across `folio/speculative-open-problems/`, `110` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) primary-source supported.**
- **Primary-source locator verifications in Sample 39:**
  - `[4505]` & `[4515]` (`st-is-median-resummation.md:29,31`, `\cite[§3.2]{mcspirit-rolen2025}` and `\cite[§§1--2]{arxiv-2302.08363v2}`): verified in `library/arxiv-2505.00799v2/sections/sec-001-11-statement-of-main-results.md` (Subsection 3.2 median resummation of Types 1–6) and `library/arxiv-2302.08363v2`.
  - `[4509]` (`wenzl-positivity-implies-substrate-positivity.md:17`, `\cite[Definition 2.14, Theorem 3.2, Remark 2.18]{carpi-gaudio-giorgetti-hillier2023}`): verified against Carpi, Gaudio, Giorgetti & Hillier (2023), *Comm. Math. Phys.* 402, 169–212 (`arXiv:2211.12790`).
  - `[4510]` (`skew-poisson-integration-proof.md:17`, `\cite{leitner2005}, Lemma 6.2.6`): verified verbatim in `library/leitner2005-thesis/sections/sec-016-62-constructing-formal-groups.md` (Lemma 6.2.6 bi-derivation extension $\tilde{\pi}_<$ on ordered words).
  - `[4522]` (`q-tetrahedron-algebra-leonard-hinge-bridge.md:15`, `\cite[Prop.~9.2, Lem.~9.4]{ito-rosengren-terwilliger2014}`): verified against Ito, Rosengren & Terwilliger (2014), *Linear Algebra Appl.* 451, 107–168 (`arXiv:1308.3480`).
  - `[4528]` (`q-laplacian-spectral-tower-proof.md:13`, `kazhdan-lusztig1993-tensor-i`): live-verified unusual AMS DOI `10.1090/S0894-0347-1993-99999-X` via `doi.org` CSL content negotiation — confirmed genuine official AMS Crossref registration for Kazhdan & Lusztig (1993), *J. Amer. Math. Soc.* **6**(4), 905–947.
  - `[4532]` (`affine-hecke-homology-prior-art.md:5`, `\cite[Abstract]{solleveld2022}`): verified in `library/arxiv-1108.5286v3/sections/sec-008-21-positive-parameters.md` (`Correction (2021)` notes and Theorem 2).
  - `[4546]` (`garoufalidis-wheeler-modularity-on-generators.md:21`, `garoufalidis-wheeler-modular` Thm. 1.2(a),(c)): verified verbatim in `library/modularqholonomicmodules/sections/sec-003-13-definition-and-properties.md` & `sec-010-24-the-slash-operator-and-proof-of-theorem-12.md`.
  - `[4552]` (`helicity-physical.md:5`, `\cite[§13, Thm. 7]{deturck-gluck2008}`): verified verbatim in `library/0406276v1/sections/sec-012-13-upper-bounds-for-helicity-in-r3-s3-and-h3.md` (Theorem 7, $N(R) = \sinh R$ on $H^3$).
  - `[4580]` (`complex-volume-character-variety-path.md:19`, `\cite[Thm. 1.4]{murakami-h2011}`): verified in `library/arxiv-1102.3530v1/sections/sec-005-42-reidemeister-torsion.md`.
  - `[4585]` (`vortex-reconnection.md:1`, `\cite{enciso2017}`): primary claim supported by Enciso, Lucà & Peralta-Salas (2017), *Adv. Math.* **309**, 452–486 (`10.1016/j.aim.2017.01.025`, Thm. 1.1), and its inline `ref({...})` slot in `folio/schema/references.ts:876` is extracted to standalone `folio/references/enciso2017.json` in Ready PR `#22027`.
  - `[4619]` (`state-integral-residue-holomorphic-blocks-proof.md:1`, `\cite[§2.1]{garoufalidis-kashaev2017}`): verified in `library/arxiv-1304.2705v1/sections/sec-005-21-a-residue-computation.md` (§2.1 *"A residue computation"* and §3.1 *"Proof of Corollary 1.7"*).

Done when:
- Ready PR `#22027` (`8fb258cc2c829e33bcab57703a0c183c5539f655`, extracting `enciso2017.json` and enriching `nekrasov2002.json`, `negadi1992.json`, `walker-loud-2019.json`, etc.) merges onto `main`.
