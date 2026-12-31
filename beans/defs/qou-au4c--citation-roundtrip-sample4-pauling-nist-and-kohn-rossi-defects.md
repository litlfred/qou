---
# qou-au4c
$schema: bean/1.0.0
title: 'Citation round-trip Sample 4 ([300:420]): fix Pauling 1931 vs NIST thermochemistry misattribution, Kohn-Rossi n=1 CR vacuity, and takata2004 metadata'
status: in-progress
type: bug
priority: normal
tags:
  - citations
  - stabilization
created_at: 2026-12-30T02:45:00Z
updated_at: 2026-12-31T23:41:47Z
parent: qou-5vkl
---

Cold round-trip citation verification Sample 4 (`[300:420]` of `4,709` external `\cite` occurrences across QOU and Speculations in deterministic `sha256` order, audited under `qou-au9r` Item 1 on `origin/main` @ `6e5cfaac6633ef78351df2c6806714e3587112ec`; zero `folio/` prose edits while PR `#21664` is open) verified **`118 / 120` (`98.3%`)** occurrences as supported and uncovered **2** citation-support / scope defects plus **1** reference-metadata defect:

## 1. `[317]` `pauling1931` (`folio/quantum-observable-universe/introduction/accuracy-dashboard.md:34`) — Misattributed NIST Gas-Phase Thermochemistry Reference (`misattributed`)

- **Current text (`accuracy-dashboard.md:34`, Experimental Reference column):**
  `| Organic C-C/C=C/C≡C bond energies & homologous CH2 increment (kJ/mol) | 378.07 / 718.67 / 968.45 (CH2: -20.49) | 377 / 728 / 965 (-20.6 ± 0.3) \cite{pauling1931} | ...`
- **Defect:** `pauling1931` (Linus Pauling, *"The Nature of the Chemical Bond. Application of Results Obtained from the Quantum Mechanics and from a Theory of Paramagnetic Susceptibility to the Structure of Molecules"*, J. Am. Chem. Soc. **53** (1931), 1367–1400) derives the directional $sp^3 / dsp^2 / d^2sp^3$ hybridisation amplitude $\sqrt{f_s} + \sqrt{3(1 - f_s)}$ and magnetic moments; it contains neither modern SI gas-phase bond dissociation energies $D_{298}^\circ(\mathrm{C{-}C} / \mathrm{C{=}C} / \mathrm{C{\equiv}C}) = 377 / 728 / 965\;\mathrm{kJ/mol}$ (ethane, ethylene, acetylene) nor the homologous $n$-alkane formation-enthalpy increment $\Delta_f H^\circ(\mathrm{CH_2}) = -20.6 \pm 0.3\;\mathrm{kJ/mol}$. In the producer `computations/chemistry/organic_toolbox_95dps.py:55-68`, those numbers are explicitly documented as `NIST_GAS_PHASE_COMPARATORS` (`B1_D298_CC_ethane_kJmol = "377"`, `B1_D298_CC_ethylene_kJmol = "728"`, `B1_D298_CC_acetylene_kJmol = "965"`, `B2_dfH_CH2_increment_kJmol = "-20.6"`).
- **Companion site (`[376]`):** `folio/quantum-observable-universe/observations/organic-gb-confinement-toolbox-comparison.md:1-12` tabulates all eight gas-phase benchmark tracks (`B1`–`B8`, including `377, 728, 965`, `1.535, 1.339, 1.203`, and `-20.6 ± 0.3`) under *"standard reference thermochemistry and spectroscopy"* without citing a gas-phase thermochemistry/spectroscopy dataset key.
- **Fix (after `#21664` lands):** Replace `\cite{pauling1931}` in the Experimental Reference cell of `accuracy-dashboard.md:34` (and cite on `organic-gb-confinement-toolbox-comparison.md:1`) with the authoritative NIST Chemistry WebBook / CRC / Blanksby–Ellison (2003, Acc. Chem. Res. **36**, 255, DOI `10.1021/ar020230d`) gas-phase bond-dissociation and formation-enthalpy reference(s) matching `NIST_GAS_PHASE_COMPARATORS` (keeping `pauling1931` only where hybridisation prior art is discussed, as in `organic-gb-confinement-toolbox-conjecture.md`).

## 2. `[350]` `kohn-rossi1965` (`folio/quantum-observable-universe/quantum-observable-universes/levi-generalisation.md:2`) — Boundary-of-Manifold vs Abstract CR Attribution & $n = 1$ Dimension Vacuity (`narrow`)

- **Current text (`levi-generalisation.md:1-2`):**
  > *"The QOU framework relies on Levi non-degeneracy over strict pseudoconvexity, requiring three conditions:*
  > *1. **Kohn--Rossi finite-dimensionality:** On a compact strictly pseudoconvex CR manifold of real dimension $2n+1$, the tangential CR complex has finite-dimensional cohomology in degrees $0 < j < n$ `\cite{kohn-rossi1965, dragomir-tomassini2006}`, securing analytic control over $q$-harmonic forms in those degrees."*
- **Defects:**
  1. **Primary-source scope:** Kohn and Rossi (`kohn-rossi1965`, Ann. of Math. **81** (1965), 451–472) prove $\bar\partial$-Neumann boundary regularity and holomorphic extension for the **boundary $bM$ of a finite complex manifold $M$** ($\dim_{\mathbb{C}} M = n + 1 \ge 2$); intrinsic tangential $\bar\partial_b$ subellipticity and finite-dimensionality of $H^{p,j}_b$ for $0 < j < n$ on an abstract compact strictly pseudoconvex CR $(2n+1)$-manifold ($n \ge 2$) is J. J. Kohn's companion 1965 paper (*"Boundaries of complex manifolds"*, Proc. Conf. Complex Analysis, Minneapolis 1964, Springer, pp. 81–94, expounded in `dragomir-tomassini2006` Ch. 5).
  2. **Dimension vacuity against `ex:c-quantum-observable-universe` (`n = 1` vs `n >= 2`, companion to `qou-au3c` Item 1):** Every explicit CR QOU model in the paper (`q-geometry/brings-qou-4tuple.md:13`, `models-of-qous/ale.md:3`, `models-of-qous/calabi-yau.md:3`) has **real dimension $2n + 1 = 3$ ($n = 1$)**, for which the integer range **$0 < j < n$ ($0 < j < 1$) is empty** (and $H^{0,0}_b, H^{0,1}_b$ on a compact $3$-dimensional strictly pseudoconvex CR manifold are infinite-dimensional). Stating $0 < j < n$ finite-dimensionality as Condition 1 required by *"The QOU framework"* silently presupposes $n \ge 2$ ($\dim_{\mathbb{R}} \ge 5$).
- **Fix (after `#21664` lands):** State explicitly that $0 < j < n$ applies only in CR codimension-one real dimension $2n + 1 \ge 5$ ($n \ge 2$, Kohn 1965 / Dragomir–Tomassini 2006 Ch. 5, or boundaries $bM$ of complex $(n+1)$-manifolds in `kohn-rossi1965`), while on the $3$-dimensional ($n = 1$) CR models of `ex:c-quantum-observable-universe` analytic control enters instead through the closed range of $\bar\partial_b$ / Szegő projection (Boutet de Monvel–Sjöstrand / Burns–Epstein when embeddable) or elliptic Hodge–de Rham theory on the contact Riemannian metric.

## 3. `[358]` `takata2004` (`folio/references/takata2004.json`) — Missing `issued` Year & Raw PDF ALL-CAPS Author/Title

- `folio/references/takata2004.json` lacks `"issued": {"date-parts": [[2004]]}` and retains raw PDF header uppercase `"author": [{"family": "TAKATA", "given": "TOSHIE"}]` and `"title": "THE COLORED JONES POLYNOMIAL AND THE A-POLYNOMIAL FOR TWIST KNOTS"` (`arXiv:math/0401068`, Jan 2004). Normalize author/title casing and add `"issued"` (together with `hikami2001.json` and `tong-sm-lectures.json` tracked in `qou-au3c` Item 4).

## Done when
- `accuracy-dashboard.md:34` and `organic-gb-confinement-toolbox-comparison.md` cite the gas-phase thermochemistry reference backing `NIST_GAS_PHASE_COMPARATORS` rather than `pauling1931`;
- `levi-generalisation.md:2` distinguishes $n \ge 2$ ($2n + 1 \ge 5$) intrinsic Kohn $\bar\partial_b$ finite-dimensionality ($0 < j < n$) from the $n = 1$ ($3$-dimensional) CR models of `ex:c-quantum-observable-universe`;
- `folio/references/takata2004.json` carries `"issued": {"date-parts": [[2004]]}` and normalized author/title casing (**queued in Ready PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711) @ `bd4543ac254b`**).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

## Claimed 2026-12-31T15:46:50Z (editor session_01EucfRqm6G9mfzrAwgFGDgH, swarm qou-sw31)
Every item re-read on `origin/main` @ `8238b4b1a4` (paths under `folio/`; the paper now lives in the five `meqou-*` folders). External DOIs and page numbers were not re-verified.
- Item 1 (Pauling 1931 vs thermochemistry source): OPEN, `meqou-foundations/introduction/accuracy-dashboard.md:34`; companion `organic-gb-confinement-toolbox-comparison.md` has no thermochemistry key. The dashboard block is produced by `scripts/generate-accuracy-scorecard.py`, so the fix may belong in the generator.
- Item 2 (Kohn–Rossi n = 1 vacuity): OPEN, `meqou-foundations/quantum-observable-universes/levi-generalisation.md:2`.
- Item 3 (`takata2004.json`): fixed (`85452f008b`).

## PR opened 2026-12-31T17:19:27Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Draft PR #22240 (@ `48cadaaf9c76`) covers item 2 (Kohn–Rossi range empty at n = 1). Item 1 (Pauling 1931 on the accuracy dashboard and the organic comparison block) stays OPEN: it needs a choice of thermochemistry source and a change to `scripts/generate-accuracy-scorecard.py`; the owner's answer kept it out of this PR. This bean stays in-progress for item 1 only.

## Update 2026-12-31T17:50:06Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22240 merged as `0e086a0953`: item 2 (Kohn–Rossi, n = 1) is on main. Item 3 was fixed earlier. Still open: item 1 only (bond energies cited to Pauling 1931 on the accuracy dashboard and the organic comparison block); waiting on a card for the source and a change to `scripts/generate-accuracy-scorecard.py`.

## Update 2026-12-31T23:41:47Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Item 1 (bond-energy source) was not offered on the 23:30Z card; still open, unchanged.
