---
# qou-au6d
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 38 ([4383:4503]) findings: 120/120 supported; nicolaescu2005 wrong-paper DOI & squier1987 dead-404 DOI repaired in PR #22027"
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

Cold primary-source round-trip citation audit **Sample 38 (`[4383:4503]` of `4,709` live external `\cite` occurrences on `origin/main @ 5184043d46fb`, SHA-256 slice `ed911503d0ee5c9f .. f373d378d5158955`, continuing seamlessly right after Wave-27 anchor `[4382] = ed8275bec3cc5910`; Sample 39 continues at `[4503:4623]`)**:

- **Slice composition:** `120` occurrences (`111` QOU across `folio/meqou-*/`, `9` Speculations across `folio/speculative-open-problems/`, `104` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) primary-source supported.**
- **Primary-source locator verifications in Sample 38:**
  - `[4391]` (`ramanujan-equation-connection-prior-art.md:5`, `\cite[eq. (4), p. 3]{morita2012}`): verified in `library/arxiv-1203.3404v1/sections/sec-003-31-the-ramanujan-function-aqx.md` ($u(x) = \theta_q(x)\, {}_2\varphi_0(0,0;-;q,-x/q)$).
  - `[4393]` (`ecalle-borel-transseries.md:12`, `\cite[eq. (2.8)]{arxiv-2302.08363v2}`): verified in `library/arxiv-2302.08363v2/sections/sec-001-trans-series-and-their-structure.md` ($a_{n,\ell} \sim \ell^{-b_n} R^{-\ell}$, common radius $R$).
  - `[4395]` (`faddeev-kashaev-pentagon-quantum-plane-proof.md:3`, `\cite[§2.5, Thm. I]{kirillov1995}`): verified in `library/arxiv-hep-th-9408113v2/blocks/lem-sec-010-03.md` & `thm-sec-010-05.md` (eqs. (2.57)–(2.60) and Theorem I pentagon identity).
  - `[4427]` (`hecke-semisimple-criterion.md:11`, `Theorem 2.2 of Wenzl \cite{wenzl1988}`): verified in `library/wenzl1988/sections/page-017.md` (Theorem 2.2, $n$-regular semisimplicity of $H_n(q)$).
  - `[4431]` (`helicity-physical.md:5`, `\cite[Rem. 2.3]{komendarczyk2008}`): verified in `library/arxiv-0808.1533v3/source/files/unlinked-tubes.tex` (`\label{rem:anti-symmetry}`, Remark 2.3 total antisymmetry of $\bar{\mu}_{123}$).
  - `[4435]` (`rem-ohtsuki-tower-bar-parity.md:18`, `\cite[Thm. 2, §2]{andersen-mistegard2020}`): verified in `library/arxiv-1811.05376v4/sections/sec-front-matter.md` (Theorem 2: $\mathrm{CS}_{\mathbb{C}}(X)$ coincides with poles of Borel transform of $Z_0(X)$, proved in §2).
  - `[4450]` (`cusp-shape-bar-parity.md:19`, `\cite[§1, §3]{dang-purcell}`): verified in `library/cuspshapes`.
  - `[4467]` (`triangle-surface-one-dimensional-representations.md:7`, `Lemma 9.2 of \cite{fortierbourque2023}`): verified verbatim in `library/arxiv-2302.02540v3/sections/sec-024-92-low-genus.md` (area $\ge 6\pi r(1 - 1/p - 1/q - 1/r)$ excludes $1$-dimensional real representations of $\mathrm{Isom}^+(M)$ in $\lambda_1(M)$).
  - `[4470]` (`q-plancherel-asymptotic-skeleton.md:27`, `\cite[Theorem 2]{feray-meliot2012}`): verified in `library/arxiv-1001.2180v2/sections/sec-002-12-results.md` (Gaussian fluctuations of $q$-Plancherel row lengths).
  - `[4499]` (`borromean-octahedral-tiling.md:23`, `\cite[§3.4]{thurston1978}`): verified in `library/thurston/sections/page-005.md` (§3.4 *"The Borromean rings complement"*, two regular ideal octahedra).

## CSL-JSON Integrity Catches (Repaired in Ready PR `#22027` @ `8fb258cc2c829e33bcab57703a0c183c5539f655`)

1. **`[4491]` `folio/references/nicolaescu2005.json` — WRONG-PAPER DOI (`10.1016/j.difgeo.2005.01.004`):**
   - Carried `"DOI": "10.1016/j.difgeo.2005.01.004"`, which resolves to Gianluca Gorni and Gaetano Zampieri (2005), *"Analytic-non-integrability of an integrable analytic Hamiltonian system"*, *Diff. Geom. Appl.* **22**(3), 287–296.
   - **Repaired in Ready PR `#22027`:** Updated to `"10.1016/j.difgeo.2005.03.008"` (Liviu I. Nicolaescu 2005, *"Geometric connections and geometric Dirac operators on contact manifolds"*, *Differential Geometry and its Applications* **22**(3), 355–378, Elsevier).
2. **`[4437]` `folio/references/squier1987.json` — DEAD 404 DOI (`10.1016/0022-4049(87)90130-1`):**
   - Carried `"DOI": "10.1016/0022-4049(87)90130-1"` (HTTP 404 at `doi.org`, off-by-one check-digit error).
   - **Repaired in Ready PR `#22027`:** Updated to live-verified `"10.1016/0022-4049(87)90129-0"` (Craig C. Squier 1987, *Journal of Pure and Applied Algebra* **49**(1–2), 201–217, Elsevier).
3. **Non-blocking duplicate bibliography key note:** `[4456]` `etingof-gelaki-nikshych-ostrik2015-tensor-categories` duplicates `[4413]` `egno2015` (both *Tensor Categories*, AMS Math. Surveys Monogr. 205, `DOI: 10.1090/surv/205`).

Done when:
- Ready PR `#22027` merges onto `main`, and duplicate key `etingof-gelaki-nikshych-ostrik2015-tensor-categories` vs `egno2015` is optionally consolidated in a future key-dedup sweep.
