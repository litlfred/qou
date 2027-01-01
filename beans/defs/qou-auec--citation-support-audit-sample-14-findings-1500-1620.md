---
# qou-auec
$schema: bean/1.0.0
title: "Citation-support audit Sample 14 ([1500:1620]) findings: bokut2001 coauthor/q=1 scope blur, garoufalidis-zagier2021 duplicate key, and mario2023 typoed key"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T13:11:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg2
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 14 (`[1500:1620]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total; verified continuous from `[1499] = 521725f1bba3a19f`; `[1500] = 5222d8170f15c30c` .. `[1619] = 582ff4eebfecd3de`, `QOU = 111`, `Spec = 9`, `unique_keys = 105`).

**Verdict:** **`119 / 120` occurrences (`99.17%`) substantively supported** against held `library/` primary sources and publisher records (including direct verification of `garoufalidis-wheeler-modular` `library/modularqholonomicmodules/` §1.3 Def. 1.1 & Thms. 1.2(a), 1.4, 1.5–1.7; `arxiv-2302.08363v2` §2 eqs. (2.5)–(2.8); `arxiv-2304.12545v1` §3 Goette–Zickert extended Bloch group; `mario2023` `library/arxiv-2312.00624v1/` §3.2 singularity cancellation & §6 Conclusions open BPS-counting problem; `murakami2006` `library/arxiv-math-0603217v3/` §2 Conjecture 2.1, eq. (2.3), & p. 3 Gukov polarization; `hodgson2012` `library/arxiv-1203.6551v1/` Thm. 8.5 p. 22; `kattan2024` `library/arxiv-2402.08782v1/` §3 `{5,4}` regular map $30 - 60 + 24 = -6$).

Disjoint CSL-JSON metadata defects discovered in Samples 14 & 15 (`23` files, including `mario2023.json`, `arxiv-2304.12545v1.json`, `kattan2024.json`, `chanowitz-ellis-gaillard1977.json`, `gasser-hoferichter-leutwyler-rusetsky-2020.json`, `lee-yang-1956.json`, and `dirac1928.json`) were fixed immediately in Ready Non-Math PR **`#21763`** (`Closes #21762`).

## Remaining Prose / Key Hygiene Items

1. **`[1595]` (`folio/meqou-standard-model/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md:7`, `\cite{bokut2001}`, verdict `narrow` — 1 narrowed site):**
   - Prose writes: *"Confluent Gröbner--Shirshov reduction in $H_n(q) \twoheadrightarrow TL_n(q)$, following **Leonid A. Bokut** \cite{bokut2001} and **Seok-Jin Kang**, **Kyu-Hwan Lee**, **Kyungyong Lee**, and **Hee Oh** \cite{kangleeleeoh2002}"*.
   - Defect: every other paper in the paragraph names all coauthors in full, whereas `bokut2001` is jointly authored by **L. A. Bokut and L.-S. Shiao** (*Commun. Algebra* **29**(9) (2001), 4305–4319); moreover, per `bokut2001.json`'s own `note`, Bokut & Shiao treat finite Coxeter groups at $q = 1$, whereas Kang, Lee, Lee & Oh (`kangleeleeoh2002`, §4, Prop. 4.3) give the $q$-deformed Iwahori–Hecke Gröbner–Shirshov basis for $H_n(q)$.
   - Fix: credit **Leonid A. Bokut and L.-S. Shiao** for the $q = 1$ Coxeter completion family and **Kang, Lee, Lee, and Oh** for $H_n(q)$ (matching `folio/meqou-foundations/braids-and-knots/hecke-normal-form.md:7`).

2. **`[1542]` (`folio/speculative-open-problems/vol41-transcendence-framing/vol41-linear-form-gap.md:11`, `\cite{garoufalidis-zagier2021}` vs `\cite{garoufalidis-zagier-2024}` — duplicate bibliography entry):**
   - Both `folio/references/garoufalidis-zagier2021.json` and `folio/references/garoufalidis-zagier-2024.json` register the exact same published paper (Stavros Garoufalidis and Don Zagier, *"Knots, Perturbative Series and Quantum Modularity"*, *SIGMA* **20** (2024), `055`, DOI `10.3842/SIGMA.2024.055`, `arXiv:2111.06645`; `garoufalidis-zagier-2024.json` holds the `library/arxiv-2111.06645v3` link).
   - Fix (when `folio/schema/references.ts` is unlocked): repoint `\cite{garoufalidis-zagier2021}` sites to `garoufalidis-zagier-2024` and retire `folio/references/garoufalidis-zagier2021.json` via `scripts/retire-to-fsh-guts.sh`.

3. **`[1566]` (`folio/meqou-standard-model/mass-archimedean-realisation/stokes-dt-bps-bridge.md:41`, `\cite[§3.2, §6]{mario2023}` — author-typoed key):**
   - Key `mario2023` drops `ñ` (`Mariño` -> `mario`) and omits coauthor Claudia Rella (*SIGMA* **22** (2026), `002`, `arXiv:2312.00624`; missing `"issued"` year and journal metadata resolved in PR `#21763`). Optional key normalization to `marino-rella2023` / `marino-rella2026` when `folio/schema/references.ts` unlocks.

4. **`[1531]` (`folio/meqou-empirics/observations/lipkin-nogami-shared-core-qbeta-qalpha-comparison.md:5`, `\cite{thomas1927-tf}`):**
   - Companion occurrence of *"Hartree--TFSD atomic electron rearrangement \cite{thomas1927-tf}"* naming TFSD (`Thomas--Fermi--Scott--Dirac`) while citing only `thomas1927-tf` (companion to `qou-au2c` Item 2 and `qou-auac` Item 2; co-cite `fermi1927`, `dirac1930-exchange`, `scott1952`).

## Done when

- [ ] `nuclear-regimes-shadow-price-kinks-prior-art.md:7` credits L.-S. Shiao alongside L. A. Bokut and distinguishes $q = 1$ Coxeter vs $H_n(q)$ GS reduction.
- [ ] Duplicate pair `garoufalidis-zagier2021` / `garoufalidis-zagier-2024` is consolidated via `scripts/retire-to-fsh-guts.sh`, and `lipkin-nogami-shared-core-qbeta-qalpha-comparison.md:5` co-cites Fermi/Dirac/Scott alongside `thomas1927-tf`.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
