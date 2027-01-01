---
# qou-autc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 29 ([3303:3423]) findings: Forster (1981) German-edition p. 204 vs p. 229 locator and wrong Kang-Lee-Lee-Oh / Bokut-Shiao author names in prose"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T18:47:00Z
updated_at: 2026-12-30T18:47:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 29 (`[3303:3423]` of `4,709` live external `\cite` occurrences on `origin/main @ 6cdefd2602a5`, SHA-256 slice `b358ddb216c2eeb8 .. ba3fa8fcef1a4dbb`, continuing seamlessly from `[3302] = b32b86b2f497da73`; Sample 30 continues after `[3422] = ba3fa8fcef1a4dbb`)**:

- **Slice composition:** `120` occurrences (`114` QOU across `folio/meqou-*/`, `6` Speculations across `folio/speculative-open-problems/`, `109` unique bibliography keys).
- **Support verdict:** **`118 / 120` (`98.33%`) supported** against held `library/` primary sources (`domagala-lewandowski-2004` `library/arxiv-gr-qc-0407051v2/` §1; `murakami2004a` `library/arxiv-math-0405126v1/` §§1–2; `blitvic2012-clt` `library/arxiv-1205.4003v1/` §1.1 Thm. 2 & eqs. (10)–(12); `vanderput2006` `library/arxiv-math-0612592v1/`; `francaviglia2003` `library/arxiv-math-0305275v1/` §6 *Rigidity of representations*; `hadfield-krahmer-2005` `library/arxiv-math-0405249v5/`; `mcphail-snyder-reshetikhin2025` `library/arxiv-2509.02354v2/` §4.3 Thm. 4.5 eq. (4.19) & §4.4 Thm. 4.7; `gasser-leutwyler-rusetsky2021-plb` `library/arxiv-2003.13612v3/`; `fantini-wheeler2024` `library/arxiv-2410.20973v1/` §1; `bujack2022` Results Table 1; `murakami2006` `library/arxiv-math-0603217v3/` §2 pp. 2–3; `arxiv-1803.04009v2` §2.3; `futer-gueritaud-angled` `library/angled-survey/` Prop. 2.5; `birkhoff1913` `library/birkhoff-generalizedriemannproblem-1913/` §§18, 20–21 pp. 559, 561, 565–566) and publisher records (`arora2009` Ch. 17; `kassel1995` §VI.4; `loday-1998` §5.1); **`2` concrete locator / author-attribution defects** documented below.
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21911`](https://github.com/litlfred/qou/pull/21911)** (`Closes #21910`, `a1e4b853e805a624a46582e7d87cfffcc1ae2aa5`, 29 disjoint `folio/references/*.json` records).

## Primary-Source Locator & Author-Attribution Defects (2 — Require Content Card Before Editing `folio/**/*.md`)

1. **`[3303]` (`b358ddb216c2eeb8`) — `folio/speculative-open-problems/q-geometric-langlands/q-local-system-remark.md:1` (`occ_idx=1`, `\cite[Thm.~30.4, p.~204]{forster1981}`):**
   - **Prose claim:** *"Conversely, every holomorphic vector bundle on $E_q$ arises this way, because its pullback to the non-compact Riemann surface $\mathbb{C}^\times$ is holomorphically trivial `\cite[Thm.~30.4, p.~204]{forster1981}`."*
   - **Primary-source check:** `folio/references/forster1981.json` cites the 1981 English edition (Otto Forster, *Lectures on Riemann Surfaces*, translated by Bruce Gilligan, Graduate Texts in Mathematics Vol. 81, Springer-Verlag, 1981, `DOI: 10.1007/978-1-4612-5961-9`). In that edition, page `204` lies inside **§26 (*Runge's Approximation Theorem*)**, whereas **§30 (*The Triviality of Vector Bundles*)** spans **pp. 228–230** and **Theorem 30.4** (*"Every holomorphic vector bundle $E$ on a non-compact Riemann surface $X$ is holomorphically trivial"*) is on **pp. 229–230** (`p. 204` was the page number of Satz 30.4 in the 1977 Vieweg German edition *Riemannsche Flächen*).
   - **Required fix:** Update `\cite[Thm.~30.4, p.~204]{forster1981}` at `q-local-system-remark.md:1` to `\cite[§30, Thm.~30.4, pp.~229--230]{forster1981}`.

2. **`[3359]` (`b69e82aaa6efcc34`) — `folio/meqou-standard-model/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md:7` (`occ_idx=2`, `\cite{kangleeleeoh2002}`, plus adjacent `occ_idx=1` `\cite{bokut2001}` on the same line):**
   - **Prose claim:** *"Confluent Gröbner--Shirshov reduction in $H_n(q) \twoheadrightarrow TL_n(q)$, following **Leonid A. Bokut** `\cite{bokut2001}` and **Seok-Jin Kang**, **Kyu-Hwan Lee**, **Kyungyong Lee**, and **Hee Oh** `\cite{kangleeleeoh2002}`, evaluates the exact rational trace polynomials..."*
   - **Primary-source check:** `kangleeleeoh2002` (*"Hecke algebras, Specht modules and Gröbner–Shirshov bases"*, *Journal of Algebra* **252**(2) (2002), 258–292, `DOI: 10.1016/S0021-8693(02)00071-6`) is authored by **Seok-Jin Kang**, **In-Sok Lee**, **Kyu-Hwan Lee**, and **Hyekyung Oh** — NOT **Kyungyong Lee** and **Hee Oh** (two unrelated mathematicians; cf. the correct author attribution in `folio/meqou-annexes/appendix-mass-binding-algorithms/hecke-permutahedron-sweep.md:3`). On the same sentence, `bokut2001` (*"Gröbner-Shirshov bases for Coxeter groups"*, *Communications in Algebra* **29**(9) (2001), 4301–4319, `DOI: 10.1081/AGB-100106002`) is coauthored by **Leonid A. Bokut** and **L.-S. Shiao**, and prose omits **L.-S. Shiao**.
   - **Required fix:** Replace `following **Leonid A. Bokut** \cite{bokut2001} and **Seok-Jin Kang**, **Kyu-Hwan Lee**, **Kyungyong Lee**, and **Hee Oh** \cite{kangleeleeoh2002}` at `nuclear-regimes-shadow-price-kinks-prior-art.md:7` with `following **Leonid A. Bokut** and **L.-S. Shiao** \cite{bokut2001} and **Seok-Jin Kang**, **In-Sok Lee**, **Kyu-Hwan Lee**, and **Hyekyung Oh** \cite{kangleeleeoh2002}`.

## Adjacent Prose / Library Hygiene Notes

- **Adjacent duplicate-unit typo (`[3399]`, `folio/meqou-annexes/appendix-standard-model/two-stage-weinberg-chiral-threshold-conjecture.md:4`):** Prints `\;\text{s}\;\mathrm{s}` (`s s`) after `tau_n_star_3x3_qcg_s_85dps`.
- **Referenced-only `library` stage pointer (`[3407]`, `folio/references/charles-livine2015.json`):** `library/arxiv-1501.00855v1` is at `"stage": "referenced"` without ingested `sections/*.md` full text (journal metadata upgraded to *Class. Quantum Grav.* **32**(13), `135003` in Ready PR `#21911`).

## Done When
- [ ] `q-local-system-remark.md:1` page locator updated from `p.~204` to `§30, Thm.~30.4, pp.~229--230`.
- [ ] `nuclear-regimes-shadow-price-kinks-prior-art.md:7` author names corrected to `Leonid A. Bokut and L.-S. Shiao` and `Seok-Jin Kang, In-Sok Lee, Kyu-Hwan Lee, and Hyekyung Oh` (and duplicate `\;\text{s}\;\mathrm{s}` cleaned at `two-stage-weinberg-chiral-threshold-conjecture.md:4`).

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
