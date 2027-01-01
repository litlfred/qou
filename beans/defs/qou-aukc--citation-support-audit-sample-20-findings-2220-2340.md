---
# qou-aukc
$schema: bean/1.0.0
title: "Citation-support audit Sample 20 ([2220:2340]) findings: dimofte-gukov2010 §3.2->§3.3.1 locator, intro-particles-as-knots 'Joel Avrin'->Jack S. Avrin, universal-braid-branching retired muon pin, and adjacent Kang-Lee-Lee-Oh coauthor names"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T17:27:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg2
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 20 (`[2220:2340]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ 50ff25cfb8c8`, bit-for-bit identical external `\cite` stream to `cb9556410d7b`; verified continuity `[2219] = 78871f6386de47b5`, `[2220] = 789acd48586bc9d8` .. `[2339] = 7ece36afa4ba35f0`, `QOU = 110`, `Spec = 10`, `unique_keys = 110`).

**Verdict:** **`117 / 120` sampled occurrences (`97.50%`) clean / supported** against held `library/` primary sources (`thurston` `library/thurston/`; `komendarczyk2008` `library/arxiv-0808.1533v3/` §6 eq. (6.6); `todorov2018` `library/arxiv-1806.09450v1/`; `borsanyi-et-al-2015` `library/arxiv-1406.4088v2/`; `baseilhac-benedetti-fibred` `library/4geo-dedi-rev/` §1; `jones1985` `library/s0273-0979-1985-15304-2/` Thm. 14 p. 5; `dimofte-gaiotto-gukov2013` `library/arxiv-1112.5179v1/`; `jacoby-lawrence2004` `library/04procbryden/` §4.2 p. 64 & §4.3 p. 65; `ramis-sauloy-zhang2013` `library/arxiv-0903.0853v3/`; `sauloy2000` `library/aif-2000-50-4-1021-0/`; `kauffman1987` `library/1-s20-0040938387900097-main/` §2; `kontsevich-2003` `library/arxiv-q-alg-9709040v1/` Thm. 4.6.2 & §7; `kleinkreisler1996` `library/arxiv-hep-ph-9612303v1/`; `baez-huerta2010` `library/arxiv-0904.1556v2/`; `broda2002` `library/arxiv-math-ph-0012035v3/` §2.3.1) and publisher records.

## Actionable Prose / Locator / Calibration Findings (Requires Content Card Before Editing `folio/**/*.md`)

1. **`[2222]` (`folio/meqou-standard-model/stochastic-mechanics/phi-q-aj-machinery-identification.md:13`, `\cite[§3.2]{dimofte-gukov2010}` — section-locator slip `§3.2` vs `§3.3.1`):**
   - Line 13 writes: *"Dimofte and Gukov extend the leading term to the full expansion in $\hbar = i\pi/k$ `\cite[§2.2, eqs. (2.15)--(2.17)]{dimofte-gukov2010}` and treat $\hat A_K$ as the quantisation of the A-polynomial `\cite[§3.2]{dimofte-gukov2010}`."*
   - In the held source `library/arxiv-1003.4808v2/`, **Section 3.2** (`sections/sec-008-32-quantization.md` .. `sec-010-322-simple-examples.md`, pp. 17–23) presents general symplectic quantization of a Lagrangian submanifold $f_i = 0 \leadsto \mathcal{O}_{f_i}\cdot Z = 0$ (1D harmonic oscillator and punctured plane) and never mentions $\widehat{A}_K$ or the A-polynomial. The specialization to Chern–Simons theory where the A-polynomial $A_j(\ell,m)=0$ is quantized to $\widehat{A}_j(\widehat{\ell},\widehat{m},q)\,Z = 0$ (the AJ conjecture) is in **Section 3.3.1** (`sections/sec-012-331-quantization-of-chern-simons-theory.md`, pp. 24–27, *"Quantization of Chern-Simons theory"*).
   - **Fix:** Update `\cite[§3.2]{dimofte-gukov2010}` to `\cite[§3.3.1]{dimofte-gukov2010}` (or `\cite[§§3.2--3.3.1]{dimofte-gukov2010}`).

2. **`[2248]` (`folio/meqou-foundations/introduction/intro-particles-as-knots.md:46-48`, `\cite{avrin-2012}` — prose author-given-name misattribution `"Joel Avrin"` vs Jack S. Avrin):**
   - Lines 46–48 write: *"...and in **Joel Avrin's** band model, where the unknot and the trefoil bound the surfaces that model the elementary fermions `\cite{avrin-2012}`."*
   - As verified on `library/symmetry-04-00039-v3/ocr/page-001.txt:11` and `folio/references/avrin-2012.json`, the author is **Jack S. Avrin** (*Symmetry* **4**(1), 39–115, 2012), not *"Joel Avrin"* (companion second occurrence to `knotted-particles-history.md:46-48` recorded in `qou-auic` Item 1).

3. **`[2267]` (`folio/meqou-standard-model/mass-habiro-plancherel/universal-braid-branching-comparison.md:19-21`, `\cite{codata2022}` — retired muon-pin calibration prose drift):**
   - Lines 19–21 state unqualifiedly: *"The precision floor is set by the aether deformation parameter uncertainty $\delta q \approx 1.4 \times 10^{-9}$ (from CODATA `\cite{codata2022}` $m_\mu/m_e$), giving $\delta M/M \sim 10^{-7}\%$, reached at $k \approx 13$."*
   - Under the active three-calibration discipline ($\mathrm{Cal}_q = m_p/m_e$, with $m_\mu/m_e$ retired/on hold; CODATA 2022 $m_p/m_e$ carries relative uncertainty $1.7 \times 10^{-11}$, two orders of magnitude tighter than $m_\mu/m_e$'s $2.2 \times 10^{-8}$), stating unqualifiedly that the precision floor of $q$ is set by CODATA $m_\mu/m_e$ is retired-muon-pin prose lag (companion to `qou-au2c` Item 4 and `qou-au7c` Item 1).

4. **Adjacent-Context Prose Attribution & Typo Catches Observed in Sample 20 Context Windows:**
   - **Adjacent line 7 of `[2318]` (`folio/meqou-standard-model/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md:7`, also seen in Sample 21 `[2389]`):** Line 7 writes `following **Leonid A. Bokut** \cite{bokut2001} and **Seok-Jin Kang**, **Kyu-Hwan Lee**, **Kyungyong Lee**, and **Hee Oh** \cite{kangleeleeoh2002}`. While `[2318]` itself samples `\cite{graver1975}` on line 8 (supported), line 7 misnames two of the four coauthors of `kangleeleeoh2002` (*J. Algebra* **252** (2002), 258–292: the authors are **Seok-Jin Kang, In-Sok Lee, Kyu-Hwan Lee, and Hyekyung Oh**, NOT *"Kyungyong Lee"* and *"Hee Oh"*, who are two distinct mathematicians!) and omits coauthor **L.-S. Shiao** on `bokut2001` (contrast `hecke-gs-monotone-transfer.md:1`, which states all six names accurately).
   - **Duplicate unit typo on line 4 of `[2276]` (`folio/meqou-annexes/appendix-standard-model/two-stage-weinberg-chiral-threshold-conjecture.md:4`, also seen in Sample 21 `[2418]`):** `...\;\text{s}\;\mathrm{s} strictly between...` prints `s s` twice.

## Referenced-Only `library/` Pointers Observed in Sample 20 (`public_exists = False`)

- `edgar2010.json` (`library/arxiv-0801.4877v5`), `letzter2001.json` (`library/arxiv-math-0103228v2`), `bilson-thompson-hackett-kauffman2009.json` (`library/arxiv-0903.1376v1`), and `wenzl1988.json` (`library/wenzl1988`).
- Disjoint CSL-JSON enrichments from Sample 20 (`baader-blair-kjuchukova2021`, `broda2002`, `carlitz1935`, `dimofte-gukov2010`, `edgar2010`, `gogoladze-mimura-nandi2003`, `kleinkreisler1996`, `letzter2001`, `lim2020`, `morton1995`, `neshveyev-tuset2014-cqg`, `raychev1998`, `rogers1907`, `sauloy2000`, `uzan2011`, `virelizier2003-kirby-elements`) are packaged in Ready PR **`#21844`** (`Closes #21843`).

Done when:
- items 1–4 above are resolved in `folio/meqou-*/**/*.md` once an owner prose-hygiene card is approved.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
