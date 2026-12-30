---
# qou-auac
$schema: bean/1.0.0
title: 'Citation round-trip Sample 10 ([1020:1140]): Walton-Wang AS-regularity conflation, TFS Scott/Roberts cites, and 7 CSL-JSON cleanups (#21730)'
status: in-progress
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T11:54:00Z
updated_at: 2026-12-30T11:54:00Z
parent: qou-tcvs
blocking:
    - qou-au9r
---

## Summary (`qou-au9r` Cold Round-Trip Sample 10 `[1020:1140]` on `origin/main @ 1416b836a58`)

- **Slice:** Occurrences `[1020:1140]` (`120` occurrences: `QOU = 112`, `Speculations = 8`, `98` distinct keys; deterministic SHA-256 continuity `[1019] = 388594d53018f28d`, `[1020] = 3897b58711f6ff66` .. `[1139] = 3e87262b708312a2`).
- **Verdict:** **`118 / 120` (`98.3%`) supported** (including direct primary-source verification in `/Users/litlfred/space_cats/qou/library/` on `bilsonthompson2007` §V `[1051]`, `birkhoff1913` §18 p. 561 `[1057]`, `borsanyi-et-al-2015` `[1064]`, `kirillov1995` §2.5 Theorem I eq. `(2.60)` p. 82 `[1075]`, `yekutieli2010` Thm. 4.17 `[1105]`, `dimofte-gaiotto-gukov2013` `[1096, 1117]`, `balsam2010` `[1132]`, and `hales-etal2010` `[1138]`) and **`2 / 120` (`1.7%`) in-slice `narrow` defects + `2` context-prose notes + `7` `folio/references/*.json` metadata cleanups**.

## 1. `[1039]` `walton-wang2016` (`folio/meqou-foundations/quantum-observable-universes/qou-axioms-notes.md:7`, companion to `qou-au2c` Item 1 — `narrow / Artin-Schelter-regularity-misstatement`)

- **Text:** *"For a non-degenerate $\tau(\eta)$ in rank $n \ge 2$ its degree-$t$ ranks grow polynomially exactly when $n = 2$ ([rank two](#prop:transcription-fibre-rank-two)); over a field these are the Artin–Schelter regular algebras of global dimension two \cite{zhang1998} \cite{walton-wang2016}."*
- **Defect:** By definition, an **Artin–Schelter regular** algebra has polynomial growth (finite Gelfand–Kirillov dimension), which holds *only* at $n = 2$ (`zhang1998`). For $n \ge 3$, $k\langle V\rangle/(\tau(\eta))$ has global dimension $2$ and is Gorenstein (Zhang-regular) with exponential growth $(1 - n t + t^2)^{-1}$ — Walton and Wang (2016) title these *"non-Noetherian regular algebras of dimension 2"* (not Artin–Schelter regular) and prove in Theorem 0.3 that the universal coacting quantum group has finite GK-dimension iff $n = 2$. Pairing `\cite{zhang1998} \cite{walton-wang2016}` on *"these are the Artin–Schelter regular algebras of global dimension two"* conflates the two classes.

## 2. `[1084]` `thomas1927-tf` (`folio/meqou-standard-model/nuclear-interactions/isobaric-qbeta-wigner-tfs-conjecture.md:3`, companion to `qou-au2c` Item 2 & `qou-au9c` Item 2 — `narrow`)

- **Text:** *"...together with the neutral-atom Thomas--Fermi--Scott electron-shell binding $B_e^{\mathrm{TFS}}(Z) = E_h(q_0)\bigl(c_{\mathrm{TF}}^{\mathrm{var}} Z^{7/3} - \tfrac{1}{2} Z^2\bigr)$ at Hartree scale $E_h(q_0) = m_e c^2\,\alpha_{\mathrm{EM}}(q_0)^2$ and variational Thomas--Fermi constant $c_{\mathrm{TF}}^{\mathrm{var}} = \frac{1225}{144(12\pi)^{2/3}}$ ($144\,c_{\mathrm{num}} = 1225\,c_{\mathrm{den}}$) \cite{thomas1927-tf}."*
- **Defect:** Explicitly names *"Thomas--Fermi--Scott"* and uses Scott's $-\tfrac{1}{2} Z^2$ inner-shell correction and Roberts's (1968) rational variational constant $\tfrac{1225}{144(12\pi)^{2/3}}$ while citing `\cite{thomas1927-tf}` alone, omitting `\cite{scott1952}` (already registered in `folio/references/scott1952.json`) and R. E. Roberts (*Phys. Rev.* **170**, 8–11, 1968).
- **Context-window companion (`[1122]` context, `folio/meqou-empirics/observations/lipkin-nogami-shared-core-qbeta-qalpha-comparison.md:5`):** Likewise writes *"zero-parameter Hartree--TFSD atomic electron rearrangement \cite{thomas1927-tf}"* without `\cite{scott1952,schwinger1981}`.

## 3. Context-Prose Note Surfaced at `[1119]` (`folio/meqou-empirics/observations/epistemic-status-of-calibrations.md:1`, companion to `qou-au2c` Item 4)

- Line 1 writes *"The three-calibration discipline ([Three-calibration discipline ($m_e$, $m_\mu$, $m_\pi$) aligned to (co)homological data](#meqou-standard-model:def:three-calibration-discipline)) uses $m_e$, $m_\mu/m_e$, and $m_\pi$ as CODATA \cite{codata2022}/PDG \cite{pdg2024} inputs"*, retaining the retired muon-ratio pin $m_\mu/m_e$ in the opening sentence and link label even though line 3 notes *"active evaluations pin it on $m_p/m_e$"*.

## 4. `folio/references/*.json` Metadata Cleanups Surfaced in `[1020:1140]` (Packaged in Ready PR `#21730`)

All 7 disjoint CSL-JSON cleanups surfaced in Sample 10 are packaged and verified (`9/9 PASS` on `merge-guard.ts`) in Ready PR **[`#21730`](https://github.com/litlfred/qou/pull/21730)** (`Closes #21729`, `claude/bibliography-csl-hygiene-batch2-2026-12-30` @ `b219828f7c4741d4baa469f82642607de61838e7`):
1. `balsam2010.json` (`[1132]`): normalized ALL-CAPS OCR title & author names and supplied missing `issued: 2010` (`arXiv:1004.1533`).
2. `borsanyi-et-al-2015.json` (`[1064]`): supplied *Science* **347**(6229) (2015), 1452–1455, DOI `10.1126/science.1257050` and author diacritics.
3. `carpi-gaudio-giorgetti-hillier2023.json` (`[1056]`): supplied `type: "article-journal"`, `volume: "402"`, `issue: "1"`, `page: "169-212"`.
4. `hales-etal2010.json` (`[1138]`): supplied Springer DOI `10.1007/s00454-009-9148-4`.
5. `kirillov-ostrik2002.json` (`[1062]`): supplied Elsevier DOI `10.1006/aima.2002.2072`.
6. `nelson1984-naturally-weak-cp.json` (`[1061]`): supplied `issue: "5-6"` and DOI `10.1016/0370-2693(84)92025-2`.
7. `codata2022.json` (`[1070, 1077, 1098, 1135]`): fixed missing space `"recorded. DOI added"` in `note`.

## Done when
- Ready PR `#21730` merges (closing the 7 CSL-JSON metadata items);
- `qou-axioms-notes.md:7` separates the $n = 2$ Artin–Schelter regular case (`zhang1998`) from the $n \ge 3$ non-Noetherian global-dimension-2 case (`walton-wang2016`, tracked with `qou-au2c` Item 1);
- `isobaric-qbeta-wigner-tfs-conjecture.md:3` (and `lipkin-nogami-shared-core-qbeta-qalpha-comparison.md:5`) cite `scott1952` / `schwinger1981` / Roberts (1968) alongside `thomas1927-tf`;
- `epistemic-status-of-calibrations.md:1` updates the opening link text and sentence from $m_\mu/m_e$ to the active proton pin $m_{\mathfrak{p}}/m_e$.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
