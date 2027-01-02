# Quantum Observable Universe

[![Site](https://github.com/litlfred/qou/actions/workflows/site-publish.yml/badge.svg?branch=main)](https://github.com/litlfred/qou/actions/workflows/site-publish.yml)
[![Paper PDF](https://github.com/litlfred/qou/actions/workflows/paper-pdf.yml/badge.svg?branch=main)](https://github.com/litlfred/qou/actions/workflows/paper-pdf.yml)

A formal mathematics paper exploring the Quantum Observable Universe (QOU)
with machine-checked **Lean 4** formalization, **content-object architecture**
(TypeScript + Markdown + Lean triples), and an interactive **Folio Assistant**
platform for browsing, reviewing, and exploring the work.

> **This is a work in progress.** Meaningful contributions are welcome.
> Start with the [Authors' Note](folio/meqou-foundations/authors-note/authors-note-status.md),
> which says where the open problems are and how the model's numbers compare
> with experiment, then read [CONTRIBUTING.md](CONTRIBUTING.md).

## Read the work

| | |
|---|---|
| **Web view** | [litlfred.github.io/qou](https://litlfred.github.io/qou/) |
| **Build & verify** | [How to Build & Independently Verify](docs/HOW-TO-BUILD.md) (Lean 4, PDFs, site, 80-dps witnesses — no AI agent required; web view: [litlfred.github.io/qou/how-to-build/](https://litlfred.github.io/qou/how-to-build/), companion `MathlibContrib`: [litlfred.github.io/mathlib4/how-to-build/](https://litlfred.github.io/mathlib4/how-to-build/)) |
| **PDF** | [Complete 5-volume monograph (`meqou-complete.pdf`)](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-complete/meqou-complete.pdf) (per-volume & per-chapter PDFs in [Contents](#contents)) · [build status](https://litlfred.github.io/qou/papers/status.html): which commit each PDF is from, and whether the latest build failed |
| **Lean library** | [Rendered declarations and source](https://litlfred.github.io/qou/en/lean/) |
| **QA reports** | [`qa-reports` branch](https://github.com/litlfred/qou/tree/cat/cat-harness/qa-reports), one report per commit |
| **Workplan** | [Plans and work](https://litlfred.github.io/qou/en/beans/): the open work items, rendered (source: the [`cat/cat-harness/beans`](../../tree/cat/cat-harness/beans) branch) |
| **Status and accuracy** | [Authors' Note: a work in progress](folio/meqou-foundations/authors-note/authors-note-status.md) |
| **How to contribute** | [CONTRIBUTING.md](CONTRIBUTING.md) · [Contributors](CONTRIBUTORS.md) |
| **License** | [CC BY 4.0](LICENSE) |
| **Observational scorecard** | [ACCURACY.md](ACCURACY.md) (`1 ppQ` floor & CODATA / PDG / AME2020 comparison) |

The PDF is rebuilt from `main` every hour when the paper changed; when a build
fails, the last good PDF stays published and the
[build status page](https://litlfred.github.io/qou/papers/status.html) says
which commit it is from. The source in this repository is current.

## Content-Object Architecture

Content is organized as **atomic knowledge units** — each definition,
theorem, remark, or proof is a self-contained file triple:

```
folio/<paper>/<chapter>/
  <block>.ts    ← Typed manifest (kind, label, dependencies, metadata)
  <block>.md    ← Narrative content (Markdown + TeX snippets)
  <block>.lean  ← Lean 4 formalization (when required by block kind)
```

The pipeline validates content objects against Zod schemas, checks
cross-references, renders LaTeX, and runs AST validation before
producing the LaTeX chapters. LaTeX is a **rendering target**,
not the source of truth.

## Contents

One section per paper in the folio.  The **Source** column links to the
content objects; the **PDF** column links to the published standalone build,
and shows `—` for a chapter that has not been published.

<!-- Generated — `.github/workflows/readme-sync.yml` regenerates every
     marked section after each paper build. By hand: `bun run cat readme:sync`.  Edits between any `folio:*:begin` /
     `folio:*:end` pair in this file are lost; everything else is authored
     prose and is never touched. -->

<!-- folio:toc:begin -->

### Models and Empirics of Quantum Observable Universes, Volume 0: Foundations

[`folio/meqou-foundations/`](folio/meqou-foundations/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/meqou-foundations.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Introduction | [`introduction/`](folio/meqou-foundations/introduction/) | [introduction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/introduction.pdf) |
| 1 | Author's Note | [`authors-note/`](folio/meqou-foundations/authors-note/) | [authors-note.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/authors-note.pdf) |
| 2 | Quantum Universes | [`quantum-universes/`](folio/meqou-foundations/quantum-universes/) | [quantum-universes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/quantum-universes.pdf) |
| 3 | Dynamics of the Vacuum | [`dynamics-of-the-vacuum/`](folio/meqou-foundations/dynamics-of-the-vacuum/) | [dynamics-of-the-vacuum.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/dynamics-of-the-vacuum.pdf) |
| 4 | Quantum Observable Universes | [`quantum-observable-universes/`](folio/meqou-foundations/quantum-observable-universes/) | [quantum-observable-universes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/quantum-observable-universes.pdf) |
| 5 | One Strand of Any Degree | [`one-strand-of-any-degree/`](folio/meqou-foundations/one-strand-of-any-degree/) | — |
| 6 | Models of QOUs | [`models-of-qous/`](folio/meqou-foundations/models-of-qous/) | [models-of-qous.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/models-of-qous.pdf) |
| 7 | Lifting and Descent | [`lifting-and-descent/`](folio/meqou-foundations/lifting-and-descent/) | [lifting-and-descent.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/lifting-and-descent.pdf) |
| 8 | Braids and Knots | [`braids-and-knots/`](folio/meqou-foundations/braids-and-knots/) | [braids-and-knots.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/braids-and-knots.pdf) |
| 9 | Quantum Networks and Entanglement | [`quantum-networks-and-entanglement/`](folio/meqou-foundations/quantum-networks-and-entanglement/) | [quantum-networks-and-entanglement.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-foundations/chapters/quantum-networks-and-entanglement.pdf) |
| 10 | Non-Archimedean Valuations, Surreal Gradings, and Period Algebra | [`surreal-and-period-foundations/`](folio/meqou-foundations/surreal-and-period-foundations/) | — |
| 11 | Measurement and Observation | [`measurement-observation/`](folio/meqou-foundations/measurement-observation/) | — |

### Models and Empirics of Quantum Observable Universes, Volume 1: Geometry and Mass

[`folio/meqou-geometry-and-mass/`](folio/meqou-geometry-and-mass/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/meqou-geometry-and-mass.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | $q$-Geometry | [`q-geometry/`](folio/meqou-geometry-and-mass/q-geometry/) | [q-geometry.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/chapters/q-geometry.pdf) |
| 1 | The $q$-Series Stokes Data of $4_1$ and $5_2$ | [`knot-stokes-data/`](folio/meqou-geometry-and-mass/knot-stokes-data/) | — |
| 2 | Bring's Surface | [`brings-surface/`](folio/meqou-geometry-and-mass/brings-surface/) | [brings-surface.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/chapters/brings-surface.pdf) |
| 3 | The Mass Endomorphism | [`mass-endomorphism/`](folio/meqou-geometry-and-mass/mass-endomorphism/) | [mass-endomorphism.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/chapters/mass-endomorphism.pdf) |
| 4 | q-Hyperbolic Geometry | [`climax-volume-mass/`](folio/meqou-geometry-and-mass/climax-volume-mass/) | [climax-volume-mass.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/chapters/climax-volume-mass.pdf) |
| 5 | Mechanics of the Aether | [`mechanics-of-the-aether/`](folio/meqou-geometry-and-mass/mechanics-of-the-aether/) | [mechanics-of-the-aether.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/chapters/mechanics-of-the-aether.pdf) |
| 6 | Fluid Dynamics of the Brane | [`fluid-dynamics/`](folio/meqou-geometry-and-mass/fluid-dynamics/) | [fluid-dynamics.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-geometry-and-mass/chapters/fluid-dynamics.pdf) |

### Models and Empirics of Quantum Observable Universes, Volume 2: The Standard Model and Matter

[`folio/meqou-standard-model/`](folio/meqou-standard-model/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/meqou-standard-model.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Particles | [`particles-defined/`](folio/meqou-standard-model/particles-defined/) | [particles-defined.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/particles-defined.pdf) |
| 1 | Observation: a Particle and a Photon | [`photon-observation/`](folio/meqou-standard-model/photon-observation/) | [photon-observation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/photon-observation.pdf) |
| 2 | Two Photons Make a Particle Pair | [`pair-production/`](folio/meqou-standard-model/pair-production/) | — |
| 3 | Forces and Charges | [`sm-forces-and-charges/`](folio/meqou-standard-model/sm-forces-and-charges/) | [sm-forces-and-charges.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/sm-forces-and-charges.pdf) |
| 4 | QED | [`sm-qed/`](folio/meqou-standard-model/sm-qed/) | [sm-qed.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/sm-qed.pdf) |
| 5 | QCD | [`sm-qcd/`](folio/meqou-standard-model/sm-qcd/) | [sm-qcd.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/sm-qcd.pdf) |
| 6 | The Weak Force | [`sm-weak-force/`](folio/meqou-standard-model/sm-weak-force/) | [sm-weak-force.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/sm-weak-force.pdf) |
| 7 | One Generation | [`sm-one-generation/`](folio/meqou-standard-model/sm-one-generation/) | [sm-one-generation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/sm-one-generation.pdf) |
| 8 | The Pieces, for V, W and L | [`sm-pieces/`](folio/meqou-standard-model/sm-pieces/) | — |
| 9 | Knots, Particles, and Confinement | [`knots-particles-confinement/`](folio/meqou-standard-model/knots-particles-confinement/) | [knots-particles-confinement.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/knots-particles-confinement.pdf) |
| 10 | The Eightfold Way and Flavor Structure | [`eightfold-way/`](folio/meqou-standard-model/eightfold-way/) | [eightfold-way.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/eightfold-way.pdf) |
| 11 | Mass Analysis | [`mass-theory/`](folio/meqou-standard-model/mass-theory/) | [mass-theory.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/mass-theory.pdf) |
| 12 | Habiro Completion, Plancherel–Wenzl Measure and the Crystal Tower | [`mass-habiro-plancherel/`](folio/meqou-standard-model/mass-habiro-plancherel/) | [mass-habiro-plancherel.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/mass-habiro-plancherel.pdf) |
| 13 | Post-Wall Archimedean Period and Three-Calibration Realisation | [`mass-archimedean-realisation/`](folio/meqou-standard-model/mass-archimedean-realisation/) | [mass-archimedean-realisation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/mass-archimedean-realisation.pdf) |
| 14 | Nuclear Interactions and Binding | [`nuclear-interactions/`](folio/meqou-standard-model/nuclear-interactions/) | [nuclear-interactions.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/nuclear-interactions.pdf) |
| 15 | Molecular Construction from Nucleon Braids | [`molecular-construction/`](folio/meqou-standard-model/molecular-construction/) | [molecular-construction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/molecular-construction.pdf) |
| 16 | Organic Chemistry from Hopf Chains | [`organic-chemistry/`](folio/meqou-standard-model/organic-chemistry/) | [organic-chemistry.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/organic-chemistry.pdf) |
| 17 | Gravity and Spacetime Emergence | [`gravity-spacetime/`](folio/meqou-standard-model/gravity-spacetime/) | [gravity-spacetime.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/gravity-spacetime.pdf) |
| 18 | Stochastic Mechanics | [`stochastic-mechanics/`](folio/meqou-standard-model/stochastic-mechanics/) | [stochastic-mechanics.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/stochastic-mechanics.pdf) |
| 19 | Information-Theoretic Perspectives | [`information-theory/`](folio/meqou-standard-model/information-theory/) | [information-theory.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-standard-model/chapters/information-theory.pdf) |

### Models and Empirics of Quantum Observable Universes, Volume 3: Empirics

[`folio/meqou-empirics/`](folio/meqou-empirics/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-empirics/meqou-empirics.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Predicted Particle Spectra | [`predicted-spectra/`](folio/meqou-empirics/predicted-spectra/) | [predicted-spectra.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-empirics/chapters/predicted-spectra.pdf) |
| 1 | Physical Observations | [`observations/`](folio/meqou-empirics/observations/) | [observations.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-empirics/chapters/observations.pdf) |
| 2 | Standard Model Comparisons | [`standard-model-comparisons/`](folio/meqou-empirics/standard-model-comparisons/) | — |
| 3 | Pre-Registered Predictions and Falsifiers | [`predictions-and-falsifiers/`](folio/meqou-empirics/predictions-and-falsifiers/) | [predictions-and-falsifiers.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-empirics/chapters/predictions-and-falsifiers.pdf) |

### Models and Empirics of Quantum Observable Universes, Annexes

[`folio/meqou-annexes/`](folio/meqou-annexes/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/meqou-annexes.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| App | Master Braid-Operator, Particle, Nuclear, and Molecular Reference Atlas | [`appendix-knot-periodic-table/`](folio/meqou-annexes/appendix-knot-periodic-table/) | [appendix-knot-periodic-table.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-knot-periodic-table.pdf) |
| App | Computational and Dual-Certificate Algorithms | [`appendix-mass-binding-algorithms/`](folio/meqou-annexes/appendix-mass-binding-algorithms/) | [appendix-mass-binding-algorithms.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-mass-binding-algorithms.pdf) |
| App | Standard Model Interface, Gauge Anomalies, and 26-Parameter Register | [`appendix-standard-model/`](folio/meqou-annexes/appendix-standard-model/) | [appendix-standard-model.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-standard-model.pdf) |
| App | Non-Archimedean Extensions, Divided-Power Series, and Surreal Valuations | [`appendix-surreals/`](folio/meqou-annexes/appendix-surreals/) | [appendix-surreals.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-surreals.pdf) |
| App | Formal Verification Architecture, MathlibExt, and Reservoir Libraries | [`appendix-formalisation-notes/`](folio/meqou-annexes/appendix-formalisation-notes/) | [appendix-formalisation-notes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-formalisation-notes.pdf) |
| 0 | Notation Register, Categorical Glossary, and Index of Definitions | [`notation/`](folio/meqou-annexes/notation/) | [notation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/notation.pdf) |
| App | Classical Results Used by Reference | [`appendix-classical-results/`](folio/meqou-annexes/appendix-classical-results/) | [appendix-classical-results.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-classical-results.pdf) |
| App | The $q$-Series Stokes Data of $4_1$ and $5_2$ | [`appendix-knot-stokes-data/`](folio/meqou-annexes/appendix-knot-stokes-data/) | [appendix-knot-stokes-data.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-knot-stokes-data.pdf) |
| App | Finite Duality over Ordered Rings | [`appendix-finite-duality/`](folio/meqou-annexes/appendix-finite-duality/) | [appendix-finite-duality.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-finite-duality.pdf) |
| App | Transfer Matrices, Interaction Matrices and Pauli Witnesses | [`appendix-transfer-matrices/`](folio/meqou-annexes/appendix-transfer-matrices/) | [appendix-transfer-matrices.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-transfer-matrices.pdf) |
| App | Index of Closed-Access References | [`appendix-closed-access-index/`](folio/meqou-annexes/appendix-closed-access-index/) | [appendix-closed-access-index.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/appendix-closed-access-index.pdf) |

### Speculative Formulations of Classical Open Problems in the Quantum Observable Universe

[`folio/speculative-open-problems/`](folio/speculative-open-problems/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/speculative-open-problems.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Introduction and the Causal--Logical Horizon Root (Rung 0) | [`introduction/`](folio/speculative-open-problems/introduction/) | [introduction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/introduction.pdf) |
| 1 | Collatz Problem Framing (Rung 1a) | [`collatz-framing/`](folio/speculative-open-problems/collatz-framing/) | [collatz-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/collatz-framing.pdf) |
| 2 | P versus NP Framing (Rung 1b) | [`p-vs-np-framing/`](folio/speculative-open-problems/p-vs-np-framing/) | [p-vs-np-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/p-vs-np-framing.pdf) |
| 3 | Riemann Hypothesis Framing (Rung 2a) | [`riemann-hypothesis-framing/`](folio/speculative-open-problems/riemann-hypothesis-framing/) | [riemann-hypothesis-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/riemann-hypothesis-framing.pdf) |
| 4 | Birch and Swinnerton-Dyer Framing (Rung 2b) | [`birch-swinnerton-dyer-framing/`](folio/speculative-open-problems/birch-swinnerton-dyer-framing/) | [birch-swinnerton-dyer-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/birch-swinnerton-dyer-framing.pdf) |
| 5 | Transcendence of the Figure-Eight Volume | [`vol41-transcendence-framing/`](folio/speculative-open-problems/vol41-transcendence-framing/) | [vol41-transcendence-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/vol41-transcendence-framing.pdf) |
| 6 | $q$-Geometric Langlands Correspondence | [`q-geometric-langlands/`](folio/speculative-open-problems/q-geometric-langlands/) | [q-geometric-langlands.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/q-geometric-langlands.pdf) |
| 7 | Interactions on the Exceptional Divisor | [`exceptional-divisor-framing/`](folio/speculative-open-problems/exceptional-divisor-framing/) | — |
| 8 | Yang--Mills Mass Gap Framing (Rung 3a) | [`yang-mills-framing/`](folio/speculative-open-problems/yang-mills-framing/) | [yang-mills-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/yang-mills-framing.pdf) |
| 9 | Solitons on the Cone over Bring's Surface | [`solitons-framing/`](folio/speculative-open-problems/solitons-framing/) | — |
| 10 | For Which Values of $q$ a Particle Stays Bound | [`confinement-phases/`](folio/speculative-open-problems/confinement-phases/) | — |
| 11 | Open Questions on Nuclei | [`nuclear-questions/`](folio/speculative-open-problems/nuclear-questions/) | — |
| 12 | Open Questions on a Dark Sector | [`dark-sector-questions/`](folio/speculative-open-problems/dark-sector-questions/) | — |
| 13 | Bring's Surface and the Curve $y^2 = x^5 - 1$ | [`genus-two-quintic/`](folio/speculative-open-problems/genus-two-quintic/) | — |
| 14 | The Six-Rung Relational Obstruction Hierarchy and Continuum Bridge (Rung 3b & Capstone) | [`cross-problem-unification/`](folio/speculative-open-problems/cross-problem-unification/) | [cross-problem-unification.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/cross-problem-unification.pdf) |

### Unital Gröbner Bases over Arbitrary Commutative Ground Rings

[`folio/unital-groebner-bases/`](folio/unital-groebner-bases/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/unital-groebner-bases/unital-groebner-bases.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Introduction | [`introduction/`](folio/unital-groebner-bases/introduction/) | [introduction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/unital-groebner-bases/chapters/introduction.pdf) |
| 1 | Unital Gröbner Bases | [`unital-groebner-bases-chapter/`](folio/unital-groebner-bases/unital-groebner-bases-chapter/) | [unital-groebner-bases-chapter.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/unital-groebner-bases/chapters/unital-groebner-bases-chapter.pdf) |

### Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic

[`folio/leitner2005-formal-groups/`](folio/leitner2005-formal-groups/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/leitner2005-formal-groups.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Introduction | [`introduction/`](folio/leitner2005-formal-groups/introduction/) | [introduction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/introduction.pdf) |
| 1 | Deformation Theory | [`deformation-theory/`](folio/leitner2005-formal-groups/deformation-theory/) | [deformation-theory.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/deformation-theory.pdf) |
| 2 | Gröbner–Shirshov Bases | [`groebner-shirshov-bases/`](folio/leitner2005-formal-groups/groebner-shirshov-bases/) | [groebner-shirshov-bases.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/groebner-shirshov-bases.pdf) |
| 3 | Formal Groups | [`formal-groups/`](folio/leitner2005-formal-groups/formal-groups/) | [formal-groups.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/formal-groups.pdf) |
| 4 | Deformations and $\mathbb{G}_a^n$ | [`deformations-and-ga/`](folio/leitner2005-formal-groups/deformations-and-ga/) | [deformations-and-ga.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/deformations-and-ga.pdf) |
| 5 | Commutative Approximation | [`commutative-approximation/`](folio/leitner2005-formal-groups/commutative-approximation/) | [commutative-approximation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/commutative-approximation.pdf) |
| 6 | Concluding Remarks | [`concluding-remarks/`](folio/leitner2005-formal-groups/concluding-remarks/) | [concluding-remarks.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/concluding-remarks.pdf) |
| 7 | Errata | [`errata/`](folio/leitner2005-formal-groups/errata/) | [errata.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/leitner2005-formal-groups/chapters/errata.pdf) |

### Geometry of Four-Vector Fields on Quaternionic Flag Manifolds

[`folio/fothleitner2003-quaternionic-flags/`](folio/fothleitner2003-quaternionic-flags/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/fothleitner2003-quaternionic-flags.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Introduction | [`introduction/`](folio/fothleitner2003-quaternionic-flags/introduction/) | [introduction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/introduction.pdf) |
| 1 | Quaternionic matrices and flags | [`quaternionic-matrices/`](folio/fothleitner2003-quaternionic-flags/quaternionic-matrices/) | [quaternionic-matrices.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/quaternionic-matrices.pdf) |
| 2 | Quatrisson and tetraplectic structures | [`quatrisson-structures/`](folio/fothleitner2003-quaternionic-flags/quatrisson-structures/) | [quatrisson-structures.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/quatrisson-structures.pdf) |
| 3 | Quatrisson structures on $\mathbb{HP}^1$ | [`hp1/`](folio/fothleitner2003-quaternionic-flags/hp1/) | [hp1.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/hp1.pdf) |
| 4 | Quatrisson structures on flag manifolds | [`flag-manifolds/`](folio/fothleitner2003-quaternionic-flags/flag-manifolds/) | [flag-manifolds.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/flag-manifolds.pdf) |
| 5 | Quatrisson action and intrinsic derivative | [`quatrisson-action/`](folio/fothleitner2003-quaternionic-flags/quatrisson-action/) | [quatrisson-action.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/quatrisson-action.pdf) |
| 6 | Dressing action | [`dressing-action/`](folio/fothleitner2003-quaternionic-flags/dressing-action/) | [dressing-action.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/dressing-action.pdf) |
| 7 | Further remarks | [`further-remarks/`](folio/fothleitner2003-quaternionic-flags/further-remarks/) | [further-remarks.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/further-remarks.pdf) |
| 8 | Errata | [`errata/`](folio/fothleitner2003-quaternionic-flags/errata/) | [errata.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/fothleitner2003-quaternionic-flags/chapters/errata.pdf) |

### QOU Visualizer

[`folio/visualizer/`](folio/visualizer/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/visualizer/visualizer.pdf)

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| 0 | Overview | [`overview/`](folio/visualizer/overview/) | [overview.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/visualizer/chapters/overview.pdf) |

> PDF links point at the published build on the `gh-pages` branch through github.com, so they resolve for anyone with access to this repository — public or private — and GitHub renders them inline. A chapter with no published PDF shows `—`.

<!-- folio:toc:end -->


## Lean 4 Formalization

The Lean 4 formalization lives in `folio/quantum-observable-universe/lean/`
and covers the key mathematical structures, mass-parameter derivations,
knot theory, and categorical constructions from the manuscript.

### Coverage


Live snapshot from `scripts/lean-coverage.ts`, refreshed by `readme_sync`.
Covers every paper in the folio that carries Lean sources — the figures below
had drifted badly while this table was maintained by hand.

<!-- folio:lean-coverage:begin -->

| Paper | Block kind | Total | With Lean sibling | Fully formalized |
|-------|------------|------:|------------------:|-----------------:|
| Unital Gröbner Bases over Arbitrary Commutative Ground Rings | Provable claims | 7 | 6 | **6 sorry-free (85.7%)** |
| | Conjectures (open) | 0 | 0 | **0 class-axiomatised (0%)** |
| | Definitions | 12 | 12 | — |
| Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic | Provable claims | 23 | 20 | **20 sorry-free (87%)** |
| | Conjectures (open) | 0 | 0 | **0 class-axiomatised (0%)** |
| | Definitions | 21 | 21 | — |
| Geometry of Four-Vector Fields on Quaternionic Flag Manifolds | Provable claims | 9 | 9 | **9 sorry-free (100%)** |
| | Conjectures (open) | 1 | 0 | **0 class-axiomatised (0%)** |
| | Definitions | 6 | 0 | — |

<!-- folio:lean-coverage:end -->

Class-axiomatised conjectures follow the conditional-class convention
(AGENTS.md §3b): the conjecture is encoded as a Lean `class` with
explicit field axioms, and downstream theorems carry the class as an
`[Instance]` hypothesis — so dependent results are fully verified
by Lean modulo a single, named, axiomatised input.

### Modules

<!-- folio:lean-modules:begin -->

**Unital Gröbner Bases over Arbitrary Commutative Ground Rings**

| Module | Source |
|--------|--------|
| `UGB.GrobnerShirshov` | `GrobnerShirshov.lean` |
| `UGB.UnitalGroebner` | `UnitalGroebner.lean` |
| `UGB.GrobnerShirshov.*` | `11 files` |
| `UGB.UnitalGroebner.*` | `9 files` |

**Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic**

| Module | Source |
|--------|--------|
| `Leitner2005.Algebra.*` | `0 files` |
| `Leitner2005.HAdic.*` | `2 files` |
| `Leitner2005.RingTheory.*` | `0 files` |
| `Leitner2005.Thesis.*` | `31 files` |

**Geometry of Four-Vector Fields on Quaternionic Flag Manifolds**

| Module | Source |
|--------|--------|
| `FothLeitner2003.Bruhat` | `Bruhat.lean` |
| `FothLeitner2003.BruhatField` | `BruhatField.lean` |
| `FothLeitner2003.BruhatLeaves` | `BruhatLeaves.lean` |
| `FothLeitner2003.BruhatQuatrisson` | `BruhatQuatrisson.lean` |
| `FothLeitner2003.BruhatQuatrissonBlocks` | `BruhatQuatrissonBlocks.lean` |
| `FothLeitner2003.BruhatQuatrissonBlocksAsPrinted` | `BruhatQuatrissonBlocksAsPrinted.lean` |
| `FothLeitner2003.Cited` | `Cited.lean` |
| `FothLeitner2003.FlagBracket` | `FlagBracket.lean` |
| `FothLeitner2003.FlagManifold` | `FlagManifold.lean` |
| `FothLeitner2003.GradedDerivation` | `GradedDerivation.lean` |
| `FothLeitner2003.HomogeneousAction` | `HomogeneousAction.lean` |
| `FothLeitner2003.HomogeneousRepresentative` | `HomogeneousRepresentative.lean` |
| `FothLeitner2003.HP1` | `HP1.lean` |
| `FothLeitner2003.HP1Field` | `HP1Field.lean` |
| `FothLeitner2003.HP1LieGroup` | `HP1LieGroup.lean` |
| `FothLeitner2003.InvariantBracket` | `InvariantBracket.lean` |
| `FothLeitner2003.InvariantFields` | `InvariantFields.lean` |
| `FothLeitner2003.Iwasawa` | `Iwasawa.lean` |
| `FothLeitner2003.KappaMultiplicative` | `KappaMultiplicative.lean` |
| `FothLeitner2003.LeafRank` | `LeafRank.lean` |
| `FothLeitner2003.LeafRankAsPrinted` | `LeafRankAsPrinted.lean` |
| `FothLeitner2003.LeavesErratum` | `LeavesErratum.lean` |
| `FothLeitner2003.OneParameterSubgroup` | `OneParameterSubgroup.lean` |
| `FothLeitner2003.QuaternionicMatrices` | `QuaternionicMatrices.lean` |
| `FothLeitner2003.QuatrissonAction` | `QuatrissonAction.lean` |
| `FothLeitner2003.QuatrissonActionSmooth` | `QuatrissonActionSmooth.lean` |
| `FothLeitner2003.QuotientManifold` | `QuotientManifold.lean` |
| `FothLeitner2003.RankClassification` | `RankClassification.lean` |
| `FothLeitner2003.RankCorrected` | `RankCorrected.lean` |
| `FothLeitner2003.RankDomain` | `RankDomain.lean` |
| `FothLeitner2003.RankErratum` | `RankErratum.lean` |
| `FothLeitner2003.RankErratumAsPrinted` | `RankErratumAsPrinted.lean` |
| `FothLeitner2003.RelatedFields` | `RelatedFields.lean` |
| `FothLeitner2003.SchoutenJacobi` | `SchoutenJacobi.lean` |
| `FothLeitner2003.SchoutenLie` | `SchoutenLie.lean` |
| `FothLeitner2003.SchoutenRinehart` | `SchoutenRinehart.lean` |
| `FothLeitner2003.Sp2Basis` | `Sp2Basis.lean` |
| `FothLeitner2003.SpLieGroup` | `SpLieGroup.lean` |
| `FothLeitner2003.UnitaryLieGroup` | `UnitaryLieGroup.lean` |
| `FothLeitner2003.UnitarySlice` | `UnitarySlice.lean` |
| `FothLeitner2003.VectorFieldBracket` | `VectorFieldBracket.lean` |
| `FothLeitner2003.VectorFieldRinehart` | `VectorFieldRinehart.lean` |

<!-- folio:lean-modules:end -->

### Particles as braids

Generated from the [particle catalogue](crates/qou-particles/catalogue.json),
which the paper, the Lean formalisation and the Python and Rust packages share.
A quark is a single strand with a weight, so it has no word of its own.

<!-- qou:particles:begin -->

| Particle | Braid word or element | Closure | Status | Defined in |
|---|---|---|---|---|
| electron e⁻ | σ₀σ₁σ₀ ∈ B₃ | Hopf link T(2,2) | Ruled | [`def:electron-knot`](folio/meqou-standard-model/particles-defined/electron-knot.md) |
| positron e⁺ | σ₀⁻¹σ₁⁻¹σ₀⁻¹ ∈ B₃ | Hopf link T(2,2), mirror image | Ruled | [`def:positron-knot`](folio/meqou-standard-model/particles-defined/positron-knot.md) |
| muon μ⁻ | σ₀⁴σ₁⁻¹ ∈ B₃ | T(2,4) | Ruled | [`def:muon`](folio/meqou-standard-model/particles-defined/muon.md) |
| tau lepton τ⁻ | σ₀⁶σ₁⁻¹ ∈ B₃ | T(2,6) | Ruled | [`def:tau-lepton`](folio/meqou-standard-model/particles-defined/tau-lepton.md) |
| neutrino ν | σ₀ ∈ B₂ | unknot | Ruled | [`def:neutrino-knot`](folio/meqou-standard-model/particles-defined/neutrino-knot.md) |
| antineutrino ν̄ | σ₀⁻¹ ∈ B₂ | unknot | Ruled | [`def:antineutrino-knot`](folio/meqou-standard-model/particles-defined/antineutrino-knot.md) |
| photon γ | 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹ | — | Ruled | [`def:photon`](folio/meqou-standard-model/particles-defined/photon.md) |
| W boson W⁺ | σ₀⁴ ∈ B₂ | T(2,4) | Conditional | [`def:w-boson`](folio/meqou-standard-model/particles-defined/w-boson.md) |
| W⁻ boson | σ₀⁻⁴ ∈ B₂ | T(2,4), mirror image | Conditional | [`def:w-boson`](folio/meqou-standard-model/particles-defined/w-boson.md) |
| Z boson | σ₀⁶ ∈ B₂ | T(2,6) | Conditional | [`def:z-boson`](folio/meqou-standard-model/particles-defined/z-boson.md) |
| Higgs doublet | σ₀⁸ ∈ B₂ | T(2,8) | Open | [`def:higgs-boson`](folio/meqou-standard-model/particles-defined/higgs-boson.md) |
| Higgs mass mechanism 𝔎_H | σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ | figure-eight 4₁ | Open | [`def:higgs-field`](folio/meqou-standard-model/particles-defined/higgs-field.md) |
| pion π⁺ | σ₀² ∈ B₂ | Hopf link T(2,2) | Ruled | [`def:categorical-meson`](folio/meqou-standard-model/particles-defined/categorical-meson.md) |
| pion π⁻ | σ₀⁻² ∈ B₂ | Hopf link T(2,2), mirror image | Ruled | [`def:categorical-meson`](folio/meqou-standard-model/particles-defined/categorical-meson.md) |
| proton | σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ | Borromean rings | Ruled | [`def:categorical-proton`](folio/meqou-standard-model/particles-defined/categorical-proton.md) |
| neutron | σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ | Borromean rings | Defined | [`def:categorical-neutron`](folio/meqou-standard-model/particles-defined/categorical-neutron.md) |
| antimuon μ⁺ | σ₀⁻⁴σ₁ ∈ B₃ | T(2,4), mirror image | Ruled | [`def:antiparticle`](folio/meqou-standard-model/particles-defined/antiparticle.md) |
| antitau τ⁺ | σ₀⁻⁶σ₁ ∈ B₃ | T(2,6), mirror image | Ruled | [`def:antiparticle`](folio/meqou-standard-model/particles-defined/antiparticle.md) |
| antiproton p̄ | σ₀⁻¹σ₁σ₀⁻¹σ₁σ₀⁻¹σ₁ ∈ B₃ | Borromean rings | Ruled | [`def:antiparticle`](folio/meqou-standard-model/particles-defined/antiparticle.md) |
| antineutron n̄ | σ₀⁻¹σ₁σ₀⁻¹σ₁σ₀⁻¹σ₁ ∈ B₃ | Borromean rings | Ruled | [`def:antiparticle`](folio/meqou-standard-model/particles-defined/antiparticle.md) |
| gluon octet | a common ad-eigenvector of the Jucys–Murphy elements on the (3,1) block of H₄(q) | — | Open | [`def:gluon`](folio/meqou-standard-model/particles-defined/gluon.md) |
| graviton G | — | — | Open | [`def:graviton`](folio/meqou-standard-model/knots-particles-confinement/graviton.md) |

Status: **Ruled**, an owner ruling (a working conjecture); **Defined**, a definition block of the paper; **Conditional**, on a named conjecture or choice; **Open**, not identified.

<!-- qou:particles:end -->

Every `sorry` in the Lean source is preceded by a `-- Ref: [key] url` comment
linking to the foundational reference that would resolve the gap.

## Folio Assistant

The **Folio Assistant** (`folio-assistant/`) is the platform layer providing:

- **MCP Server** — Model Context Protocol server for AI-assisted editing
- **Viewer** — Web-based paper viewer with paper/visualizer toggle
- **Chat UI** — Assistant interface with role-based access (reader/collaborator/owner)
- **Simulators** — Interactive WebGL/HTML visualizations
- **Feedback** — User feedback collection (committed to main)
- **Auth** — Dual OAuth (Google viewers + GitHub collaborators)

### Interactive Simulators

On the published site, the pages under `simulators/` run at [litlfred.github.io/qou/simulators/](https://litlfred.github.io/qou/simulators/) (from the next site build).

To build on the simulators (embed them, drive them from Node or a shell, read the computed values behind a figure, call the mesh engine directly), see [`simulators/README.md`](simulators/README.md); the machine-readable list is [`simulators/index.json`](simulators/index.json).

<!-- folio:simulators:begin -->

| Simulator | File |
|-----------|------|
| Affine Causal Cone | [`simulators/affine_causal_cone.html`](simulators/affine_causal_cone.html) |
| Beta Decay Braid | [`simulators/beta_decay_braid.html`](simulators/beta_decay_braid.html) |
| Beta Decay Halflife | [`simulators/beta_decay_halflife.html`](simulators/beta_decay_halflife.html) |
| Braid Closure | [`simulators/braid_closure.html`](simulators/braid_closure.html) |
| Braid Ribbons | [`simulators/braid_ribbons.html`](simulators/braid_ribbons.html) |
| Bring Braids 3d | [`simulators/bring_braids_3d.html`](simulators/bring_braids_3d.html) |
| Bring Branch Point | [`simulators/bring_branch_point.html`](simulators/bring_branch_point.html) |
| Brings Surface | [`simulators/brings_surface.html`](simulators/brings_surface.html) |
| Double Slit Simulator | [`simulators/double_slit_simulator.html`](simulators/double_slit_simulator.html) |
| Facet Split Net | [`simulators/facet_split_net.html`](simulators/facet_split_net.html) |
| Folded Ribbons | [`simulators/folded_ribbons.html`](simulators/folded_ribbons.html) |
| Gs Graph Moves | [`simulators/gs_graph_moves.html`](simulators/gs_graph_moves.html) |
| Hadron Fold Stepper | [`simulators/hadron_fold_stepper.html`](simulators/hadron_fold_stepper.html) |
| Jet Tower | [`simulators/jet_tower.html`](simulators/jet_tower.html) |
| Knot Atom Diagrams | [`simulators/knot_atom_diagrams.html`](simulators/knot_atom_diagrams.html) |
| Knot Exceptional Divisor | [`simulators/knot_exceptional_divisor.html`](simulators/knot_exceptional_divisor.html) |
| Knot Periodic Table | [`simulators/knot_periodic_table.html`](simulators/knot_periodic_table.html) |
| Lrd Throat | [`simulators/lrd_throat.html`](simulators/lrd_throat.html) |
| Q Double Slit | [`simulators/q_double_slit.html`](simulators/q_double_slit.html) |
| Q Double Slit Pattern | [`simulators/q_double_slit_pattern.html`](simulators/q_double_slit_pattern.html) |
| Q Parallel Transport | [`simulators/q_parallel_transport.html`](simulators/q_parallel_transport.html) |
| Q Tetrahedra | [`simulators/q_tetrahedra.html`](simulators/q_tetrahedra.html) |
| Q Triangle Orbit | [`simulators/q_triangle_orbit.html`](simulators/q_triangle_orbit.html) |
| Qou Ring Mesh | [`simulators/qou_ring_mesh.html`](simulators/qou_ring_mesh.html) |
| Quantum Brings Surface | [`simulators/quantum_brings_surface.html`](simulators/quantum_brings_surface.html) |
| Torus At Q | [`simulators/torus_at_q.html`](simulators/torus_at_q.html) |
| Valley Stability | [`simulators/valley_stability.html`](simulators/valley_stability.html) |

<!-- folio:simulators:end -->

## Published Artefacts

Every artefact below is committed to the **`gh-pages` branch of this
repository**, and the link column resolves for anyone with repository access
— whether or not the Pages site is public — because these are `github.com`
blob/tree URLs rather than `litlfred.github.io` ones.  GitHub renders PDFs,
SVGs and JSON inline.

The same branch is served as the site,
[litlfred.github.io/qou](https://litlfred.github.io/qou/), which
`site-publish.yml` and `paper-pdf.yml` rebuild from `main` every hour when it
changed.

| Artefact | On `gh-pages` (any collaborator) |
|----------|----------------------------------|
| Folio landing page | [index.html](https://github.com/litlfred/qou/blob/gh-pages/index.html) |
| How to build & verify (HTML) | [how-to-build/index.html](https://github.com/litlfred/qou/blob/gh-pages/how-to-build/index.html) ([web view](https://litlfred.github.io/qou/how-to-build/)) |
| Complete 5-volume monograph (PDF) | [meqou-complete.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-complete/meqou-complete.pdf) |
| Papers: per-volume PDFs, per-chapter PDFs, flattened LaTeX | [papers/](https://github.com/litlfred/qou/tree/gh-pages/papers) |
| PDF build status | [papers/status.json](https://github.com/litlfred/qou/blob/gh-pages/papers/status.json) |
| Annexes & Glossary (PDF) | [meqou-annexes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/meqou-annexes.pdf) · [notation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/meqou-annexes/chapters/notation.pdf) |
| Lean library | [en/lean/](https://github.com/litlfred/qou/tree/gh-pages/en/lean) |
| Python API docs | [en/python-api/](https://github.com/litlfred/qou/tree/gh-pages/en/python-api) |
| Rust API docs | [en/rust-api/](https://github.com/litlfred/qou/tree/gh-pages/en/rust-api) |
| Accuracy pages | [en/accuracy/](https://github.com/litlfred/qou/tree/gh-pages/en/accuracy) |
| Simulators | [simulators/](https://github.com/litlfred/qou/tree/gh-pages/simulators) |
| Previews of open pull requests | [branches/](https://github.com/litlfred/qou/tree/gh-pages/branches) |

## Libraries

The compute pipeline is layered into reusable packages so external researchers can run their own explorations without cloning the paper repository. See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full layered diagram + library coherence status.

### Python (PyPI)

| Package | Source | Role |
|---|---|---|
| [`qou-substrate`](tools/qou-substrate/) | `tools/qou-substrate/` | Substrate parameter `q_0`, mpmath 50-dps precision discipline, `WitnessBuilder`. The 1.1k-LOC foundation — 7 in-repo direct importers (≈67 % transitive, via `pyhecke`). |
| [`pyhecke`](tools/pyhecke/) | `tools/pyhecke/` | Hecke algebra, Gram matrix, Markov trace, tower binding. Primary domain library — 19 in-repo direct importers. |
| [`pyhecke-native`](crates/pyhecke-native/) | `crates/pyhecke-native/` | PyO3 bindings into `hecke-engine` for Rust-accelerated Markov trace. 15 in-repo direct importers. |
| [`qou-mass`](qou-mass/) | `qou-mass/` | High-level facade: `predict("4He")`, `compute_tr_M(Z, N)`, `canonical_braid(Z, N)`. Ships vendored per-Z shards; alpha (`v0.1.0a1`). Canonical wiring example: [`computations/qou_mass_canonical_wiring_example.py`](computations/qou_mass_canonical_wiring_example.py). |
| [`witness-schema`](schemas/witness-schema/) | `schemas/witness-schema/` | Pydantic v2 models for the `*.witness.json` interchange format (Python). Also JSON Schema + Zod (TypeScript). |

### TypeScript / npm

| Package | Source | Role |
|---|---|---|
| `@litlfred/witness-schema` | `schemas/witness-schema/js/` | Zod schemas + JSON Schema for `*.witness.json` (Node, Deno, Bun, browser). |
| `@litlfred/hecke-engine-node` | `crates/hecke-engine-node/` | napi-rs native bindings into `hecke-engine` (Node.js, server-side). |
| `@litlfred/hecke-engine-wasm` | `crates/hecke-engine-wasm/` | wasm-bindgen build of `hecke-engine` for in-browser symbolic compute. |

### Rust (crates)

| Crate | Source | Role |
|---|---|---|
| `hecke-engine` | `crates/hecke-engine/` | Gröbner-Shirshov reducer, Gram matrix, Hoefsmit seminormal, Markov-trace, Wenzl LR, Clarabel SDP backend (opt-in). Currently path-only (not on crates.io due to Clarabel fork + MPFR system deps). |
| `pyhecke-native` | `crates/pyhecke-native/` | PyO3 binding crate (built into the `pyhecke-native` PyPI wheel). |
| `hecke-engine-wasm` | `crates/hecke-engine-wasm/` | WASM-bindgen crate, MPFR-free surface. |

## Project Structure

| Path | Description |
|------|-------------|
| `folio/<paper>/` | **Authoritative content objects** (`.ts` + `.md` + `.lean` triples) |
| `folio/schema/` | Type system, Zod schemas, builder functions |
| `folio/pipeline/` | Folio-specific audits; validation, rendering and build pipelines come from the platform |
| `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/` | Five MEQOU monograph volumes (Volumes 0–3 and Annexes A–K), assembled as one book by `folio/compilations/meqou-complete.ts` |
| `folio/quantum-observable-universe/lean/` | Shared Lean 4 formalization (`lakefile.toml`, `QOU/` + 8 reservoir libraries, requiring `MathlibContrib` from [`litlfred/mathlib4`](https://github.com/litlfred/mathlib4/tree/main/MathlibContrib)) |
| `folio-assistant/` | Platform: MCP server, auth, viewer, chat UI |
| `fsh-guts/deprecated/` | PARKED pre-Skills/Tools client-side rendering: the 11 interactive HTML/WebGL simulators and `ruby-3d-viewer.html`. Moved 2026-09-26 on owner ruling (static just-the-docs render instead); kept, not deleted — "we can pull out later if we need". |
| `computations/` | Python compute scripts + `*.witness.json` (in-repo Layer 3) |
| `qou-mass/` | `qou-mass` PyPI package — external-researcher facade (Layer 3 alt.) |
| `tools/qou-substrate/` | `qou-substrate` PyPI package — q₀, precision, WitnessBuilder (Layer 2a) |
| `tools/pyhecke/` | `pyhecke` PyPI package — Hecke/Gram/trace (Layer 2b) |
| `crates/pyhecke-native/` | `pyhecke-native` PyPI wheel — PyO3 → hecke-engine |
| `crates/hecke-engine/` | `hecke-engine` Rust crate — canonical compute core (Layer 1) |
| `crates/hecke-engine-{wasm,node,jvm,c}/`, `tools/hecke-engine-r/` | Multi-language bindings of `hecke-engine` |
| `schemas/witness-schema/` | `witness-schema` PyPI + npm — cross-language `*.witness.json` schemas |
| `blueprint/src/` | LeanBlueprint source (dependency graph) |
| `deploy/` | Only the two owner-protected OAuth whitelists; the Hetzner deployment was retired 2026-11-29 to `fsh-guts/deprecated/hetzner-deploy/` |
| `.github/workflows/` | CI/CD: Lean build, publish, blueprint, deploy |
| `.claude/skills/` | AI skill definitions (local + synced packages) |
| `scripts/` | Build, setup, and utility scripts |
| `main.tex` | LaTeX preamble (rendering target, not source of truth) |
| `references.bib` | Auto-generated BibTeX (source: `folio/schema/references.ts`) |
| `home_page/` | Jekyll landing page for GitHub Pages |

## CI/CD Workflows

<!-- folio:workflows:begin -->

| Workflow | Purpose |
|----------|---------|
| `accuracy-scorecard-sync.yml` | Accuracy scorecard sync |
| `atomic-mass-gen-check.yml` | Atomic-mass generated-file drift |
| `build-lean-mcp.yml` | Build Paper Assistant Image |
| `build.yml` | build |
| `compute-libs.yml` | compute-libs |
| `compute-qa.yml` | QA publish (declared writers, to qa-reports) |
| `discussions-maintain.yml` | Maintain discussion archive |
| `issue-policy.yml` | issue-policy |
| `kg-vocabulary-gate.yml` | kg-vocabulary-gate |
| `lake-cache-refresh.yml` | Lake cache refresh (orphan-branch family) |
| `lean-axiom-guard.yml` | lean-axiom-guard |
| `lean-content-siblings.yml` | lean-content-siblings |
| `lean-orphan-gate.yml` | lean-orphan-gate |
| `lint-report.yml` | lint-report |
| `lp-dual-gate.yml` | lp-dual-gate |
| `notation-index-sync.yml` | Notation index sync |
| `paper-builder-image.yml` | Build paper-builder Docker image |
| `paper-pdf.yml` | Paper PDF |
| `paper-preflight.yml` | Paper preflight |
| `preview-index.yml` | Preview index |
| `preview-on-label.yml` | Preview on label |
| `probe-float64-gate.yml` | probe-float64-gate |
| `publish-health.yml` | Publish health |
| `pyhecke-native-wheel.yml` | pyhecke-native-wheel |
| `pyhecke-native-wheels.yml` | pyhecke-native wheels |
| `pyhecke-pypi-publish.yml` | Publish pyhecke to PyPI |
| `pyhecke.yml` | pyhecke |
| `ratchet-shrink.yml` | ratchet-shrink |
| `readme-sync.yml` | README sync |
| `site-publish.yml` | Site publish |
| `witness-refresh.yml` | Witness refresh (commit-back to main) |
| `witness-staleness.yml` | witness-staleness |
| `word-provenance-gate.yml` | word-provenance-gate |

<!-- folio:workflows:end -->

## Building & Independent Verification

Complete, copy-pasteable instructions to reproduce and verify every Lean 4 proof (fast cached or cold zero-trust from source), 80-decimal-place numerical witness, typeset PDF (`meqou-complete.pdf` and standalone volumes), and interactive HTML/WebGL page on a clean machine **with no AI tooling required** live in **[`docs/HOW-TO-BUILD.md`](docs/HOW-TO-BUILD.md)** (published at **[litlfred.github.io/qou/how-to-build/](https://litlfred.github.io/qou/how-to-build/)**, alongside the companion `MathlibContrib` guide at **[litlfred.github.io/mathlib4/how-to-build/](https://litlfred.github.io/mathlib4/how-to-build/)** / **[`litlfred/mathlib4/docs/HOW-TO-BUILD.md`](https://github.com/litlfred/mathlib4/blob/main/docs/HOW-TO-BUILD.md)**).

### Quickstart: platform bootstrap, content validation, and PDF build

```bash
bash scripts/setup-folio-assistant.sh                                      # Mount pinned platform layers (index.lock.json) + bun install
bash scripts/kg-update-check.sh --check                                    # Verify JSON-LD Knowledge Graph nodes + CompositePublication
bun run scripts/run-validate.ts folio/meqou-foundations                    # Validate content objects (meqou-foundations .. meqou-annexes)
bash scripts/build-paper-pdf.sh --composite meqou-complete --out-dir build/pdf/meqou-complete
bash scripts/build-paper-pdf.sh --paper meqou-foundations --out-dir build/pdf/meqou-foundations
```

### Lean 4 formalization (`leanprover/lean4:v4.35.0`)

```bash
python3 scripts/gen-lean-blocks-shadow.py --write                          # Generate block/audit shadow symlinks
lake exe cache get                                                         # Download upstream Mathlib v4.35.0 .olean cache
lake build QOU                                                             # Build core QOU libraries (or pass $(python3 scripts/lean-build-coverage.py --targets) for all 18 libraries)
```

### 80-dps witnesses, observational scorecard, and static site

```bash
python3 scripts/generate-accuracy-scorecard.py --self-test                 # Run 80-dps algebraic & metrology self-tests
python3 scripts/generate-accuracy-scorecard.py --check                     # Verify ACCURACY.md against all upstream witnesses
QOU_PDF_CONCURRENT=0 bash scripts/build-site.sh                            # Build complete interactive site into _site/
```

### Schema documentation

The schema reference is generated by the platform (`cat-harness-tools/scripts/gen-schema-docs.ts`)
and published with its docs. qou's own TypeDoc build was retired on 2026-10-04: it
re-documented the platform's schemas from inside qou. Its config is kept at
`fsh-guts/deprecated/docs-site/typedoc.json`.

## License

[![CC BY 4.0](https://licensebuttons.net/l/by/4.0/88x31.png)](https://creativecommons.org/licenses/by/4.0/)

This work is licensed under a
[Creative Commons Attribution 4.0 International License](https://creativecommons.org/licenses/by/4.0/).

You are free to share and adapt this material for any purpose, provided
appropriate credit is given, a link to the license is provided, and any
changes made are indicated.

The license covers the **whole repository**: the paper text, the Lean
formalisation, the Python and Rust code, and the data and witnesses. Third-party
material keeps the notice that ships beside it. Contributions are accepted under
the same license; see [`CONTRIBUTING.md`](CONTRIBUTING.md) for the contribution
policy and how a merged pull request earns authorship.
