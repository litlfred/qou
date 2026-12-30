# Quantum Observable Universe

[![Site](https://github.com/litlfred/qou/actions/workflows/site-publish.yml/badge.svg?branch=main)](https://github.com/litlfred/qou/actions/workflows/site-publish.yml)
[![Paper PDF](https://github.com/litlfred/qou/actions/workflows/paper-pdf.yml/badge.svg?branch=main)](https://github.com/litlfred/qou/actions/workflows/paper-pdf.yml)

A formal mathematics paper exploring the Quantum Observable Universe (QOU)
with machine-checked **Lean 4** formalization, **content-object architecture**
(TypeScript + Markdown + Lean triples), and an interactive **Folio Assistant**
platform for browsing, reviewing, and exploring the work.

> **This is a work in progress.** Meaningful contributions are welcome.
> Start with the [Authors' Note](folio/quantum-observable-universe/authors-note/authors-note-status.md),
> which says where the open problems are and how the model's numbers compare
> with experiment, then read [CONTRIBUTING.md](CONTRIBUTING.md).

## Read the work

| | |
|---|---|
| **Web view** | [litlfred.github.io/qou](https://litlfred.github.io/qou/) |
| **PDF** | [Full paper](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/quantum-observable-universe.pdf) (per-chapter PDFs in [Contents](#contents)) · [build status](https://litlfred.github.io/qou/papers/status.html): which commit each PDF is from, and whether the latest build failed |
| **Lean library** | [Rendered declarations and source](https://litlfred.github.io/qou/en/lean/) |
| **QA reports** | [`qa-reports` branch](https://github.com/litlfred/qou/tree/cat/cat-harness/qa-reports), one report per commit |
| **Workplan** | [Plans and work](https://litlfred.github.io/qou/en/beans/): the open work items, rendered (source: the [`cat/cat-harness/beans`](../../tree/cat/cat-harness/beans) branch) |
| **Status and accuracy** | [Authors' Note: a work in progress](folio/quantum-observable-universe/authors-note/authors-note-status.md) |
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

### Models and Empirics of Quantum Observable Universes

[`folio/quantum-observable-universe/`](folio/quantum-observable-universe/) · [full PDF](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/quantum-observable-universe.pdf)

#### Vol 0 · Front matter

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| — | Introduction | [`introduction/`](folio/quantum-observable-universe/introduction/) | [introduction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/introduction.pdf) |
| — | Author's Note | [`authors-note/`](folio/quantum-observable-universe/authors-note/) | [authors-note.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/authors-note.pdf) |

#### Vol I · Mechanics

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| I.1 | Quantum Universes | [`quantum-universes/`](folio/quantum-observable-universe/quantum-universes/) | [quantum-universes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/quantum-universes.pdf) |
| I.2 | Dynamics of the Vacuum | [`dynamics-of-the-vacuum/`](folio/quantum-observable-universe/dynamics-of-the-vacuum/) | [dynamics-of-the-vacuum.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/dynamics-of-the-vacuum.pdf) |
| I.3 | Quantum Observable Universes | [`quantum-observable-universes/`](folio/quantum-observable-universe/quantum-observable-universes/) | [quantum-observable-universes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/quantum-observable-universes.pdf) |
| I.4 | Models of QOUs | [`models-of-qous/`](folio/quantum-observable-universe/models-of-qous/) | [models-of-qous.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/models-of-qous.pdf) |
| I.5 | Lifting and Descent | [`lifting-and-descent/`](folio/quantum-observable-universe/lifting-and-descent/) | [lifting-and-descent.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/lifting-and-descent.pdf) |
| I.6 | Braids and Knots | [`braids-and-knots/`](folio/quantum-observable-universe/braids-and-knots/) | [braids-and-knots.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/braids-and-knots.pdf) |
| I.7 | Quantum Networks and Entanglement | [`quantum-networks-and-entanglement/`](folio/quantum-observable-universe/quantum-networks-and-entanglement/) | [quantum-networks-and-entanglement.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/quantum-networks-and-entanglement.pdf) |
| I.8 | $q$-Geometry | [`q-geometry/`](folio/quantum-observable-universe/q-geometry/) | [q-geometry.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/q-geometry.pdf) |
| I.9 | Bring's Surface | [`brings-surface/`](folio/quantum-observable-universe/brings-surface/) | [brings-surface.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/brings-surface.pdf) |
| I.10 | The Mass Endomorphism | [`mass-endomorphism/`](folio/quantum-observable-universe/mass-endomorphism/) | [mass-endomorphism.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/mass-endomorphism.pdf) |
| I.11 | q-Hyperbolic Geometry | [`climax-volume-mass/`](folio/quantum-observable-universe/climax-volume-mass/) | [climax-volume-mass.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/climax-volume-mass.pdf) |
| I.12 | Mechanics of the Aether | [`mechanics-of-the-aether/`](folio/quantum-observable-universe/mechanics-of-the-aether/) | [mechanics-of-the-aether.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/mechanics-of-the-aether.pdf) |

#### Vol II · The Standard Model and Matter

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| II.1 | Particles | [`particles-defined/`](folio/quantum-observable-universe/particles-defined/) | [particles-defined.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/particles-defined.pdf) |
| II.2 | Forces and Charges | [`sm-forces-and-charges/`](folio/quantum-observable-universe/sm-forces-and-charges/) | [sm-forces-and-charges.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/sm-forces-and-charges.pdf) |
| II.3 | QED | [`sm-qed/`](folio/quantum-observable-universe/sm-qed/) | [sm-qed.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/sm-qed.pdf) |
| II.4 | QCD | [`sm-qcd/`](folio/quantum-observable-universe/sm-qcd/) | [sm-qcd.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/sm-qcd.pdf) |
| II.5 | The Weak Force | [`sm-weak-force/`](folio/quantum-observable-universe/sm-weak-force/) | [sm-weak-force.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/sm-weak-force.pdf) |
| II.6 | One Generation | [`sm-one-generation/`](folio/quantum-observable-universe/sm-one-generation/) | [sm-one-generation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/sm-one-generation.pdf) |
| II.7 | Knots, Particles, and Confinement | [`knots-particles-confinement/`](folio/quantum-observable-universe/knots-particles-confinement/) | [knots-particles-confinement.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/knots-particles-confinement.pdf) |
| II.8 | The Eightfold Way and Flavor Structure | [`eightfold-way/`](folio/quantum-observable-universe/eightfold-way/) | [eightfold-way.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/eightfold-way.pdf) |
| II.9 | Mass Analysis | [`mass-theory/`](folio/quantum-observable-universe/mass-theory/) | [mass-theory.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/mass-theory.pdf) |
| II.10 | Habiro Completion, Plancherel–Wenzl Measure and the Crystal Tower | [`mass-habiro-plancherel/`](folio/quantum-observable-universe/mass-habiro-plancherel/) | [mass-habiro-plancherel.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/mass-habiro-plancherel.pdf) |
| II.11 | Post-Wall Archimedean Period and Three-Calibration Realisation | [`mass-archimedean-realisation/`](folio/quantum-observable-universe/mass-archimedean-realisation/) | [mass-archimedean-realisation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/mass-archimedean-realisation.pdf) |
| II.12 | Nuclear Interactions and Binding | [`nuclear-interactions/`](folio/quantum-observable-universe/nuclear-interactions/) | [nuclear-interactions.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/nuclear-interactions.pdf) |
| II.13 | Molecular Construction from Nucleon Braids | [`molecular-construction/`](folio/quantum-observable-universe/molecular-construction/) | [molecular-construction.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/molecular-construction.pdf) |
| II.14 | Organic Chemistry from Hopf Chains | [`organic-chemistry/`](folio/quantum-observable-universe/organic-chemistry/) | [organic-chemistry.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/organic-chemistry.pdf) |
| II.15 | Gravity and Spacetime Emergence | [`gravity-spacetime/`](folio/quantum-observable-universe/gravity-spacetime/) | [gravity-spacetime.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/gravity-spacetime.pdf) |
| II.16 | Fluid Dynamics of the Brane | [`fluid-dynamics/`](folio/quantum-observable-universe/fluid-dynamics/) | [fluid-dynamics.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/fluid-dynamics.pdf) |
| II.17 | Stochastic Mechanics | [`stochastic-mechanics/`](folio/quantum-observable-universe/stochastic-mechanics/) | [stochastic-mechanics.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/stochastic-mechanics.pdf) |
| II.18 | Information-Theoretic Perspectives | [`information-theory/`](folio/quantum-observable-universe/information-theory/) | [information-theory.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/information-theory.pdf) |
| II.19 | Measurement and Observation | [`measurement-observation/`](folio/quantum-observable-universe/measurement-observation/) | [measurement-observation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/measurement-observation.pdf) |

#### Vol III · Empirics

| # | Chapter | Source | PDF |
|---|---------|--------|-----|
| III.1 | Predicted Particle Spectra | [`predicted-spectra/`](folio/quantum-observable-universe/predicted-spectra/) | [predicted-spectra.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/predicted-spectra.pdf) |
| III.2 | Physical Observations | [`observations/`](folio/quantum-observable-universe/observations/) | [observations.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/observations.pdf) |
| III.3 | Pre-Registered Predictions and Falsifiers | [`predictions-and-falsifiers/`](folio/quantum-observable-universe/predictions-and-falsifiers/) | [predictions-and-falsifiers.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/predictions-and-falsifiers.pdf) |
| A | Master Braid-Operator, Particle, Nuclear, and Molecular Reference Atlas | [`appendix-knot-periodic-table/`](folio/quantum-observable-universe/appendix-knot-periodic-table/) | [appendix-knot-periodic-table.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-knot-periodic-table.pdf) |
| B | Computational and Dual-Certificate Algorithms | [`appendix-mass-binding-algorithms/`](folio/quantum-observable-universe/appendix-mass-binding-algorithms/) | [appendix-mass-binding-algorithms.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-mass-binding-algorithms.pdf) |
| C | Standard Model Interface, Gauge Anomalies, and 26-Parameter Ledger | [`appendix-standard-model/`](folio/quantum-observable-universe/appendix-standard-model/) | [appendix-standard-model.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-standard-model.pdf) |
| D | Non-Archimedean Extensions, Divided-Power Series, and Surreal Valuations | [`appendix-surreals/`](folio/quantum-observable-universe/appendix-surreals/) | [appendix-surreals.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-surreals.pdf) |
| E | Formal Verification Architecture, MathlibExt, and Reservoir Libraries | [`appendix-formalisation-notes/`](folio/quantum-observable-universe/appendix-formalisation-notes/) | [appendix-formalisation-notes.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-formalisation-notes.pdf) |
| F | Notation Register, Categorical Glossary, and Index of Definitions | [`notation/`](folio/quantum-observable-universe/notation/) | [notation.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/notation.pdf) |
| G | Classical Results Used by Reference | [`appendix-classical-results/`](folio/quantum-observable-universe/appendix-classical-results/) | [appendix-classical-results.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-classical-results.pdf) |
| H | The $q$-Series Stokes Data of $4_1$ and $5_2$ | [`appendix-knot-stokes-data/`](folio/quantum-observable-universe/appendix-knot-stokes-data/) | [appendix-knot-stokes-data.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-knot-stokes-data.pdf) |
| I | Finite Duality over Ordered Rings | [`appendix-finite-duality/`](folio/quantum-observable-universe/appendix-finite-duality/) | [appendix-finite-duality.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-finite-duality.pdf) |
| J | Transfer Matrices, Interaction Matrices and Pauli Witnesses | [`appendix-transfer-matrices/`](folio/quantum-observable-universe/appendix-transfer-matrices/) | [appendix-transfer-matrices.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-transfer-matrices.pdf) |
| K | Index of Closed-Access References | [`appendix-closed-access-index/`](folio/quantum-observable-universe/appendix-closed-access-index/) | [appendix-closed-access-index.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/chapters/appendix-closed-access-index.pdf) |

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
| 7 | Yang--Mills Mass Gap Framing (Rung 3a) | [`yang-mills-framing/`](folio/speculative-open-problems/yang-mills-framing/) | [yang-mills-framing.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/yang-mills-framing.pdf) |
| 8 | The Six-Rung Relational Obstruction Hierarchy and Continuum Bridge (Rung 3b & Capstone) | [`cross-problem-unification/`](folio/speculative-open-problems/cross-problem-unification/) | [cross-problem-unification.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/speculative-open-problems/chapters/cross-problem-unification.pdf) |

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
| Models and Empirics of Quantum Observable Universes | Provable claims | 1784 | 1518 | **1518 sorry-free (85.1%)** |
| | Conjectures (open) | 254 | 189 | **138 class-axiomatised (54.3%)** |
| | Definitions | 395 | 360 | — |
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

**Models and Empirics of Quantum Observable Universes**

| Module | Source |
|--------|--------|
| `MathlibExt.A5OrbitBound` | `A5OrbitBound.lean` |
| `MathlibExt.AbelianHomologyGenerators` | `AbelianHomologyGenerators.lean` |
| `MathlibExt.AbelianPrimitives` | `AbelianPrimitives.lean` |
| `MathlibExt.AbelianSecondHomology` | `AbelianSecondHomology.lean` |
| `MathlibExt.AcyclicCover` | `AcyclicCover.lean` |
| `MathlibExt.AcyclicModels` | `AcyclicModels.lean` |
| `MathlibExt.AcyclicResolution` | `AcyclicResolution.lean` |
| `MathlibExt.AdaptedMetric` | `AdaptedMetric.lean` |
| `MathlibExt.AddMonoidAlgebraInvariant` | `AddMonoidAlgebraInvariant.lean` |
| `MathlibExt.AdicDeformation` | `AdicDeformation.lean` |
| `MathlibExt.AdicDeformationGauge` | `AdicDeformationGauge.lean` |
| `MathlibExt.AdicDeformationOneParameter` | `AdicDeformationOneParameter.lean` |
| `MathlibExt.AdjointQuantum` | `AdjointQuantum.lean` |
| `MathlibExt.AdjointUnitary` | `AdjointUnitary.lean` |
| `MathlibExt.AdjointUnits` | `AdjointUnits.lean` |
| `MathlibExt.AffineGroupPoints` | `AffineGroupPoints.lean` |
| `MathlibExt.AffineGroupTorsors` | `AffineGroupTorsors.lean` |
| `MathlibExt.AffineRelativeChains` | `AffineRelativeChains.lean` |
| `MathlibExt.AffineSimplicialEmbedding` | `AffineSimplicialEmbedding.lean` |
| `MathlibExt.AffineSimplicialSSet` | `AffineSimplicialSSet.lean` |
| `MathlibExt.AffineTower` | `AffineTower.lean` |
| `MathlibExt.AffineTowerStrands` | `AffineTowerStrands.lean` |
| `MathlibExt.AlexanderOneVariable` | `AlexanderOneVariable.lean` |
| `MathlibExt.AlexanderTorusStatements` | `AlexanderTorusStatements.lean` |
| `MathlibExt.AlexandrovConeSheaf` | `AlexandrovConeSheaf.lean` |
| `MathlibExt.AlgebraicKOne` | `AlgebraicKOne.lean` |
| `MathlibExt.AlgebraicKOneEuclidean` | `AlgebraicKOneEuclidean.lean` |
| `MathlibExt.AlgebraicKOneLocal` | `AlgebraicKOneLocal.lean` |
| `MathlibExt.AlgebraTowerColimit` | `AlgebraTowerColimit.lean` |
| `MathlibExt.AlienBridgeEquation` | `AlienBridgeEquation.lean` |
| `MathlibExt.AlienDerivation` | `AlienDerivation.lean` |
| `MathlibExt.AlternatingChains` | `AlternatingChains.lean` |
| `MathlibExt.AlternatingClasses` | `AlternatingClasses.lean` |
| `MathlibExt.AlternatingConfigurations` | `AlternatingConfigurations.lean` |
| `MathlibExt.AlternatingConvolution` | `AlternatingConvolution.lean` |
| `MathlibExt.AlternatingCoordinates` | `AlternatingCoordinates.lean` |
| `MathlibExt.AlternatingFiveTerm` | `AlternatingFiveTerm.lean` |
| `MathlibExt.AlternatingInsertion` | `AlternatingInsertion.lean` |
| `MathlibExt.AlternatingMapShift` | `AlternatingMapShift.lean` |
| `MathlibExt.AlternatingPairing` | `AlternatingPairing.lean` |
| `MathlibExt.AlternatingQuad` | `AlternatingQuad.lean` |
| `MathlibExt.AlternatingThree` | `AlternatingThree.lean` |
| `MathlibExt.AmalgamFirstLetter` | `AmalgamFirstLetter.lean` |
| `MathlibExt.AmalgamGates` | `AmalgamGates.lean` |
| `MathlibExt.AnnulusOneStrand` | `AnnulusOneStrand.lean` |
| `MathlibExt.AnnulusStrand` | `AnnulusStrand.lean` |
| `MathlibExt.AntiInvolutionPalindrome` | `AntiInvolutionPalindrome.lean` |
| `MathlibExt.ArrayThree` | `ArrayThree.lean` |
| `MathlibExt.AssociatedGradedAlgebra` | `AssociatedGradedAlgebra.lean` |
| `MathlibExt.AssociatorGammaRelations` | `AssociatorGammaRelations.lean` |
| `MathlibExt.AtomWordShadow` | `AtomWordShadow.lean` |
| `MathlibExt.AugmentedMassSplit` | `AugmentedMassSplit.lean` |
| `MathlibExt.AverageProjection` | `AverageProjection.lean` |
| `MathlibExt.AveragingCocycle` | `AveragingCocycle.lean` |
| `MathlibExt.AveragingZigzag` | `AveragingZigzag.lean` |
| `MathlibExt.BackwardRecursion` | `BackwardRecursion.lean` |
| `MathlibExt.BalancedFullTwist` | `BalancedFullTwist.lean` |
| `MathlibExt.BalancedPolarPart` | `BalancedPolarPart.lean` |
| `MathlibExt.BalancedQuantumTwist` | `BalancedQuantumTwist.lean` |
| `MathlibExt.BarGradedCollapse` | `BarGradedCollapse.lean` |
| `MathlibExt.BarParityCoupling` | `BarParityCoupling.lean` |
| `MathlibExt.BarParityZeta4Swap` | `BarParityZeta4Swap.lean` |
| `MathlibExt.BarycentricSubdivisionDiameter` | `BarycentricSubdivisionDiameter.lean` |
| `MathlibExt.BaseChangeCycles` | `BaseChangeCycles.lean` |
| `MathlibExt.BBorWeightTrace` | `BBorWeightTrace.lean` |
| `MathlibExt.BergmanDiamondLemma` | `BergmanDiamondLemma.lean` |
| `MathlibExt.BesselAiry` | `BesselAiry.lean` |
| `MathlibExt.BetaSystem` | `BetaSystem.lean` |
| `MathlibExt.BialgebraConvolution` | `BialgebraConvolution.lean` |
| `MathlibExt.BijectiveModMaximal` | `BijectiveModMaximal.lean` |
| `MathlibExt.BilinearFormHopf` | `BilinearFormHopf.lean` |
| `MathlibExt.BilinearTraceCyclicity` | `BilinearTraceCyclicity.lean` |
| `MathlibExt.BilinearTraceRepBasis` | `BilinearTraceRepBasis.lean` |
| `MathlibExt.BimoduleDerivationBraided` | `BimoduleDerivationBraided.lean` |
| `MathlibExt.BimoduleDerivationExtend` | `BimoduleDerivationExtend.lean` |
| `MathlibExt.BimoduleDerivationUnique` | `BimoduleDerivationUnique.lean` |
| `MathlibExt.BinaryIcosahedral` | `BinaryIcosahedral.lean` |
| `MathlibExt.BinaryIcosahedralSL` | `BinaryIcosahedralSL.lean` |
| `MathlibExt.BinaryIcosahedralTable` | `BinaryIcosahedralTable.lean` |
| `MathlibExt.BindingQHermiteOscillator` | `BindingQHermiteOscillator.lean` |
| `MathlibExt.BlochSuslinAndGoncharovB3` | `BlochSuslinAndGoncharovB3.lean` |
| `MathlibExt.BlockCentreScalar` | `BlockCentreScalar.lean` |
| `MathlibExt.BlockEmbedding` | `BlockEmbedding.lean` |
| `MathlibExt.BlockHomology` | `BlockHomology.lean` |
| `MathlibExt.BlockSchurDirichlet` | `BlockSchurDirichlet.lean` |
| `MathlibExt.BorelAssembly` | `BorelAssembly.lean` |
| `MathlibExt.BorelFreeHomology` | `BorelFreeHomology.lean` |
| `MathlibExt.BorelFreeStable` | `BorelFreeStable.lean` |
| `MathlibExt.BorelRank` | `BorelRank.lean` |
| `MathlibExt.BorelStableGenerators` | `BorelStableGenerators.lean` |
| `MathlibExt.BorelStateIntegralSummability` | `BorelStateIntegralSummability.lean` |
| `MathlibExt.BorelWatsonBoundary` | `BorelWatsonBoundary.lean` |
| `MathlibExt.BorelWatsonTransport` | `BorelWatsonTransport.lean` |
| `MathlibExt.BoseFromQSymmetric` | `BoseFromQSymmetric.lean` |
| `MathlibExt.BostConnesCited` | `BostConnesCited.lean` |
| `MathlibExt.BostConnesHecke` | `BostConnesHecke.lean` |
| `MathlibExt.BoundedOrderWronskian` | `BoundedOrderWronskian.lean` |
| `MathlibExt.BoxIsotopy` | `BoxIsotopy.lean` |
| `MathlibExt.BraidBlocks` | `BraidBlocks.lean` |
| `MathlibExt.BraidedComoduleFlip` | `BraidedComoduleFlip.lean` |
| `MathlibExt.BraidedEventJoin` | `BraidedEventJoin.lean` |
| `MathlibExt.BraidModular` | `BraidModular.lean` |
| `MathlibExt.BraidModularKernel` | `BraidModularKernel.lean` |
| `MathlibExt.BraidPeriodConjecture` | `BraidPeriodConjecture.lean` |
| `MathlibExt.BranchedCoverRiemannHurwitz` | `BranchedCoverRiemannHurwitz.lean` |
| `MathlibExt.BranchLocusSymmetry` | `BranchLocusSymmetry.lean` |
| `MathlibExt.BrickTiling` | `BrickTiling.lean` |
| `MathlibExt.BringCanonicalUniqueness` | `BringCanonicalUniqueness.lean` |
| `MathlibExt.BringContactOrder` | `BringContactOrder.lean` |
| `MathlibExt.BringCycleBasis` | `BringCycleBasis.lean` |
| `MathlibExt.BringCyclicFixedPoints` | `BringCyclicFixedPoints.lean` |
| `MathlibExt.BringEllipticQuotients` | `BringEllipticQuotients.lean` |
| `MathlibExt.BringHodgeSplitting` | `BringHodgeSplitting.lean` |
| `MathlibExt.BringJacobianIsogeny` | `BringJacobianIsogeny.lean` |
| `MathlibExt.BringJacobianProduct` | `BringJacobianProduct.lean` |
| `MathlibExt.BringLinearAutomorphisms` | `BringLinearAutomorphisms.lean` |
| `MathlibExt.BringLineStabilizer` | `BringLineStabilizer.lean` |
| `MathlibExt.BringMirrorCohomology` | `BringMirrorCohomology.lean` |
| `MathlibExt.BringOsculatingPlane` | `BringOsculatingPlane.lean` |
| `MathlibExt.BringOsculatingRoots` | `BringOsculatingRoots.lean` |
| `MathlibExt.BringPeriodMatrixLine` | `BringPeriodMatrixLine.lean` |
| `MathlibExt.BringPlaneFaceCentres` | `BringPlaneFaceCentres.lean` |
| `MathlibExt.BringPlaneSextic` | `BringPlaneSextic.lean` |
| `MathlibExt.BringPolarizationForm` | `BringPolarizationForm.lean` |
| `MathlibExt.BringQuarterTurn` | `BringQuarterTurn.lean` |
| `MathlibExt.BringResidueForm` | `BringResidueForm.lean` |
| `MathlibExt.BringSchottkyHalfPlane` | `BringSchottkyHalfPlane.lean` |
| `MathlibExt.BringSchottkyLine` | `BringSchottkyLine.lean` |
| `MathlibExt.BringSchottkyPolynomial` | `BringSchottkyPolynomial.lean` |
| `MathlibExt.BringSchottkyRelation` | `BringSchottkyRelation.lean` |
| `MathlibExt.BringSiegelFixedLine` | `BringSiegelFixedLine.lean` |
| `MathlibExt.BringSpinStructure` | `BringSpinStructure.lean` |
| `MathlibExt.BringSymmetricLocus` | `BringSymmetricLocus.lean` |
| `MathlibExt.BringSymmetricLocusPositivity` | `BringSymmetricLocusPositivity.lean` |
| `MathlibExt.BringTessellationCentres` | `BringTessellationCentres.lean` |
| `MathlibExt.BringTritangentOrbits` | `BringTritangentOrbits.lean` |
| `MathlibExt.BringTritangentPlanes` | `BringTritangentPlanes.lean` |
| `MathlibExt.BringWeierstrassPoints` | `BringWeierstrassPoints.lean` |
| `MathlibExt.BrionVertexCones` | `BrionVertexCones.lean` |
| `MathlibExt.CanonicalAnticommutation` | `CanonicalAnticommutation.lean` |
| `MathlibExt.CarrierCrossingQuantisation` | `CarrierCrossingQuantisation.lean` |
| `MathlibExt.CartanCriterion` | `CartanCriterion.lean` |
| `MathlibExt.CartanCriterionDomain` | `CartanCriterionDomain.lean` |
| `MathlibExt.CategoricalPolyJets` | `CategoricalPolyJets.lean` |
| `MathlibExt.CategoricalTime` | `CategoricalTime.lean` |
| `MathlibExt.CauchyBinet` | `CauchyBinet.lean` |
| `MathlibExt.CausalSite` | `CausalSite.lean` |
| `MathlibExt.CechAveragedCochain` | `CechAveragedCochain.lean` |
| `MathlibExt.CechCentralExtensionObstruction` | `CechCentralExtensionObstruction.lean` |
| `MathlibExt.CechChernClass` | `CechChernClass.lean` |
| `MathlibExt.CechColimit` | `CechColimit.lean` |
| `MathlibExt.CechColimitConverse` | `CechColimitConverse.lean` |
| `MathlibExt.CechDuality` | `CechDuality.lean` |
| `MathlibExt.CechGenus4Nerve` | `CechGenus4Nerve.lean` |
| `MathlibExt.CechGerbe` | `CechGerbe.lean` |
| `MathlibExt.CechGermBand` | `CechGermBand.lean` |
| `MathlibExt.CechGermClass` | `CechGermClass.lean` |
| `MathlibExt.CechGoodRefinement` | `CechGoodRefinement.lean` |
| `MathlibExt.CechH2ColimitAndBundleClassification` | `CechH2ColimitAndBundleClassification.lean` |
| `MathlibExt.CechNerveNormalize` | `CechNerveNormalize.lean` |
| `MathlibExt.CellChain` | `CellChain.lean` |
| `MathlibExt.CellDeformation` | `CellDeformation.lean` |
| `MathlibExt.CellSplit` | `CellSplit.lean` |
| `MathlibExt.CellularAlgebra` | `CellularAlgebra.lean` |
| `MathlibExt.CellularBlocks` | `CellularBlocks.lean` |
| `MathlibExt.CellularEulerFibration` | `CellularEulerFibration.lean` |
| `MathlibExt.CellularHodgeAndDolbeaultSplit` | `CellularHodgeAndDolbeaultSplit.lean` |
| `MathlibExt.CellularSimple` | `CellularSimple.lean` |
| `MathlibExt.CentralBinomialCoefficients` | `CentralBinomialCoefficients.lean` |
| `MathlibExt.CentralCornerRadical` | `CentralCornerRadical.lean` |
| `MathlibExt.CentralExtensionH2` | `CentralExtensionH2.lean` |
| `MathlibExt.CentralExtensionObstruction` | `CentralExtensionObstruction.lean` |
| `MathlibExt.CentralKill` | `CentralKill.lean` |
| `MathlibExt.CentralKillSemidirect` | `CentralKillSemidirect.lean` |
| `MathlibExt.CentreSelectionAreaBound` | `CentreSelectionAreaBound.lean` |
| `MathlibExt.ChainKunneth` | `ChainKunneth.lean` |
| `MathlibExt.ChainNaturality` | `ChainNaturality.lean` |
| `MathlibExt.ChainTensor` | `ChainTensor.lean` |
| `MathlibExt.ChainTensorSymm` | `ChainTensorSymm.lean` |
| `MathlibExt.ChannelExclusion` | `ChannelExclusion.lean` |
| `MathlibExt.ChapotonNewtonConjecture` | `ChapotonNewtonConjecture.lean` |
| `MathlibExt.CharacterSecondMoment` | `CharacterSecondMoment.lean` |
| `MathlibExt.ChartCell` | `ChartCell.lean` |
| `MathlibExt.ChartCellGood` | `ChartCellGood.lean` |
| `MathlibExt.ChartDenominator` | `ChartDenominator.lean` |
| `MathlibExt.ChebyshevSeq` | `ChebyshevSeq.lean` |
| `MathlibExt.CircleTraceBound` | `CircleTraceBound.lean` |
| `MathlibExt.CitedClusterDilog` | `CitedClusterDilog.lean` |
| `MathlibExt.CitedLatticeBonds` | `CitedLatticeBonds.lean` |
| `MathlibExt.CitedLatticeCounts` | `CitedLatticeCounts.lean` |
| `MathlibExt.CitedLatticeCubBonds` | `CitedLatticeCubBonds.lean` |
| `MathlibExt.CitedPBWCrystal` | `CitedPBWCrystal.lean` |
| `MathlibExt.ClassForm` | `ClassForm.lean` |
| `MathlibExt.ClassOfHomeomorph` | `ClassOfHomeomorph.lean` |
| `MathlibExt.ClosedSwelling` | `ClosedSwelling.lean` |
| `MathlibExt.CoactionOperator` | `CoactionOperator.lean` |
| `MathlibExt.CoalgebraExp` | `CoalgebraExp.lean` |
| `MathlibExt.CobdDuality` | `CobdDuality.lean` |
| `MathlibExt.CocycleTorsor` | `CocycleTorsor.lean` |
| `MathlibExt.CoefficientChange` | `CoefficientChange.lean` |
| `MathlibExt.ColorBialgebra` | `ColorBialgebra.lean` |
| `MathlibExt.ColourCubicDiscriminant` | `ColourCubicDiscriminant.lean` |
| `MathlibExt.ColourCubicHomogeneous` | `ColourCubicHomogeneous.lean` |
| `MathlibExt.ColouredBraidRetract` | `ColouredBraidRetract.lean` |
| `MathlibExt.CombinatorialMapEuler` | `CombinatorialMapEuler.lean` |
| `MathlibExt.CombinatorialMapQuotient` | `CombinatorialMapQuotient.lean` |
| `MathlibExt.CommensurableReduction` | `CommensurableReduction.lean` |
| `MathlibExt.CommutatorShift` | `CommutatorShift.lean` |
| `MathlibExt.CommutingInvolution` | `CommutingInvolution.lean` |
| `MathlibExt.CommutingUnitFamilies` | `CommutingUnitFamilies.lean` |
| `MathlibExt.CompactVanishing` | `CompactVanishing.lean` |
| `MathlibExt.CompleteHomogeneousSum` | `CompleteHomogeneousSum.lean` |
| `MathlibExt.ComplexHoms` | `ComplexHoms.lean` |
| `MathlibExt.ComplexIm` | `ComplexIm.lean` |
| `MathlibExt.ComplexSpan` | `ComplexSpan.lean` |
| `MathlibExt.CompositeBoost` | `CompositeBoost.lean` |
| `MathlibExt.ConcentratedColumnCollapse` | `ConcentratedColumnCollapse.lean` |
| `MathlibExt.ConeAcyclic` | `ConeAcyclic.lean` |
| `MathlibExt.ConeHalfOpenCover` | `ConeHalfOpenCover.lean` |
| `MathlibExt.ConeSubdivisionChains` | `ConeSubdivisionChains.lean` |
| `MathlibExt.ConeTransform` | `ConeTransform.lean` |
| `MathlibExt.ConfigurationBar` | `ConfigurationBar.lean` |
| `MathlibExt.ConfigurationClass` | `ConfigurationClass.lean` |
| `MathlibExt.ConfigurationComparison` | `ConfigurationComparison.lean` |
| `MathlibExt.ConfigurationMap` | `ConfigurationMap.lean` |
| `MathlibExt.ConfigurationNaturality` | `ConfigurationNaturality.lean` |
| `MathlibExt.ConfigurationSequence` | `ConfigurationSequence.lean` |
| `MathlibExt.ConfigurationValue` | `ConfigurationValue.lean` |
| `MathlibExt.ConnectedGroupoidGerbe` | `ConnectedGroupoidGerbe.lean` |
| `MathlibExt.ConsecutiveWord` | `ConsecutiveWord.lean` |
| `MathlibExt.ConstantGroupScheme` | `ConstantGroupScheme.lean` |
| `MathlibExt.ContactForms` | `ContactForms.lean` |
| `MathlibExt.ContMDiffChart` | `ContMDiffChart.lean` |
| `MathlibExt.ContravariantForm` | `ContravariantForm.lean` |
| `MathlibExt.ConvolutionAlgebra` | `ConvolutionAlgebra.lean` |
| `MathlibExt.CoordinateTransvections` | `CoordinateTransvections.lean` |
| `MathlibExt.CopiesChains` | `CopiesChains.lean` |
| `MathlibExt.CoproductDescent` | `CoproductDescent.lean` |
| `MathlibExt.Core` | `Core.lean` |
| `MathlibExt.CorepresentationDirection` | `CorepresentationDirection.lean` |
| `MathlibExt.CosetConeCount` | `CosetConeCount.lean` |
| `MathlibExt.CosimplicialIdentities` | `CosimplicialIdentities.lean` |
| `MathlibExt.CosimplicialTwistedCocycle` | `CosimplicialTwistedCocycle.lean` |
| `MathlibExt.CoveringCompHomeomorph` | `CoveringCompHomeomorph.lean` |
| `MathlibExt.CoveringMonodromy` | `CoveringMonodromy.lean` |
| `MathlibExt.CoveringVoltage` | `CoveringVoltage.lean` |
| `MathlibExt.CriticalPointAlgebra` | `CriticalPointAlgebra.lean` |
| `MathlibExt.CrossAutomorphism` | `CrossAutomorphism.lean` |
| `MathlibExt.CrossedGroupoid` | `CrossedGroupoid.lean` |
| `MathlibExt.CrossedGroupoidDefinitions` | `CrossedGroupoidDefinitions.lean` |
| `MathlibExt.CrossedGroupoidDescent` | `CrossedGroupoidDescent.lean` |
| `MathlibExt.CrossedGroupoidEquivalence` | `CrossedGroupoidEquivalence.lean` |
| `MathlibExt.CrossingChains` | `CrossingChains.lean` |
| `MathlibExt.CrossingChainsMoves` | `CrossingChainsMoves.lean` |
| `MathlibExt.CrossingChainsRuns` | `CrossingChainsRuns.lean` |
| `MathlibExt.CrossingChainsSum` | `CrossingChainsSum.lean` |
| `MathlibExt.CrossingChainsTransfer` | `CrossingChainsTransfer.lean` |
| `MathlibExt.CrossingChainsTwist` | `CrossingChainsTwist.lean` |
| `MathlibExt.CrossingModelPairLocality` | `CrossingModelPairLocality.lean` |
| `MathlibExt.CrossingMomentAlgebra` | `CrossingMomentAlgebra.lean` |
| `MathlibExt.CrossingMomentHankel` | `CrossingMomentHankel.lean` |
| `MathlibExt.CrossingMoments` | `CrossingMoments.lean` |
| `MathlibExt.CrossingSinglet` | `CrossingSinglet.lean` |
| `MathlibExt.CrossProduct` | `CrossProduct.lean` |
| `MathlibExt.CrossRatioAlternating` | `CrossRatioAlternating.lean` |
| `MathlibExt.CrossSeven` | `CrossSeven.lean` |
| `MathlibExt.CrossSevenAutomorphism` | `CrossSevenAutomorphism.lean` |
| `MathlibExt.CrossSevenIsotropy` | `CrossSevenIsotropy.lean` |
| `MathlibExt.CrossSquareUniqueness` | `CrossSquareUniqueness.lean` |
| `MathlibExt.CrystalBallReciprocity` | `CrystalBallReciprocity.lean` |
| `MathlibExt.CrystalBase` | `CrystalBase.lean` |
| `MathlibExt.CubicBound` | `CubicBound.lean` |
| `MathlibExt.CubicSplittingField` | `CubicSplittingField.lean` |
| `MathlibExt.CupAlgebraNoetherian` | `CupAlgebraNoetherian.lean` |
| `MathlibExt.CupAlgebraNotNoetherian` | `CupAlgebraNotNoetherian.lean` |
| `MathlibExt.CupAlgebraNotNoetherianAll` | `CupAlgebraNotNoetherianAll.lean` |
| `MathlibExt.CupEigenspace` | `CupEigenspace.lean` |
| `MathlibExt.CupKoszulAbstract` | `CupKoszulAbstract.lean` |
| `MathlibExt.CuspShapeBarParity` | `CuspShapeBarParity.lean` |
| `MathlibExt.CuspWindingLattice` | `CuspWindingLattice.lean` |
| `MathlibExt.CycleClass` | `CycleClass.lean` |
| `MathlibExt.CycleCountSwap` | `CycleCountSwap.lean` |
| `MathlibExt.CyclicPrism` | `CyclicPrism.lean` |
| `MathlibExt.CyclicQuantumDilog` | `CyclicQuantumDilog.lean` |
| `MathlibExt.CyclicRotationCharacter` | `CyclicRotationCharacter.lean` |
| `MathlibExt.CyclotomicDegree` | `CyclotomicDegree.lean` |
| `MathlibExt.CyclotomicDilogCollapse` | `CyclotomicDilogCollapse.lean` |
| `MathlibExt.CyclotomicUniformizer` | `CyclotomicUniformizer.lean` |
| `MathlibExt.CyclotomicValueTruncates` | `CyclotomicValueTruncates.lean` |
| `MathlibExt.DeckInvolution` | `DeckInvolution.lean` |
| `MathlibExt.DedekindApprox` | `DedekindApprox.lean` |
| `MathlibExt.DedekindGL` | `DedekindGL.lean` |
| `MathlibExt.DedekindLocalData` | `DedekindLocalData.lean` |
| `MathlibExt.DedekindStability` | `DedekindStability.lean` |
| `MathlibExt.DeligneGoncharovNumbers` | `DeligneGoncharovNumbers.lean` |
| `MathlibExt.DemazureOperator` | `DemazureOperator.lean` |
| `MathlibExt.DepthTwoModel` | `DepthTwoModel.lean` |
| `MathlibExt.DepthTwoPrimitive` | `DepthTwoPrimitive.lean` |
| `MathlibExt.DepthTwoRationalK` | `DepthTwoRationalK.lean` |
| `MathlibExt.DerivationConnection` | `DerivationConnection.lean` |
| `MathlibExt.DerivationFunctions` | `DerivationFunctions.lean` |
| `MathlibExt.DetFin` | `DetFin.lean` |
| `MathlibExt.DetOneAddMinors` | `DetOneAddMinors.lean` |
| `MathlibExt.DetPairSums` | `DetPairSums.lean` |
| `MathlibExt.DiagonalHomology` | `DiagonalHomology.lean` |
| `MathlibExt.DihedralPotential` | `DihedralPotential.lean` |
| `MathlibExt.DimensionZero` | `DimensionZero.lean` |
| `MathlibExt.DiracPropagator` | `DiracPropagator.lean` |
| `MathlibExt.DiracWeitzenbock` | `DiracWeitzenbock.lean` |
| `MathlibExt.DirectionalWronskian` | `DirectionalWronskian.lean` |
| `MathlibExt.DirectSumCancellation` | `DirectSumCancellation.lean` |
| `MathlibExt.DirichletApprox` | `DirichletApprox.lean` |
| `MathlibExt.DirichletInverseSystem` | `DirichletInverseSystem.lean` |
| `MathlibExt.DiscreteWronskian` | `DiscreteWronskian.lean` |
| `MathlibExt.DividedPowerBialgebra` | `DividedPowerBialgebra.lean` |
| `MathlibExt.DividedPowerHurwitzRing` | `DividedPowerHurwitzRing.lean` |
| `MathlibExt.DividedPowerSL2Tower` | `DividedPowerSL2Tower.lean` |
| `MathlibExt.DolbeaultTwist` | `DolbeaultTwist.lean` |
| `MathlibExt.DomainWallZeroMode` | `DomainWallZeroMode.lean` |
| `MathlibExt.DominantPermutation` | `DominantPermutation.lean` |
| `MathlibExt.DotCross` | `DotCross.lean` |
| `MathlibExt.DoubledDirac` | `DoubledDirac.lean` |
| `MathlibExt.DoublyPeriodicLiouville` | `DoublyPeriodicLiouville.lean` |
| `MathlibExt.DualFamily` | `DualFamily.lean` |
| `MathlibExt.DualizableFibre` | `DualizableFibre.lean` |
| `MathlibExt.DualSurjective` | `DualSurjective.lean` |
| `MathlibExt.DualTrace` | `DualTrace.lean` |
| `MathlibExt.DworkExp` | `DworkExp.lean` |
| `MathlibExt.EDCoherentLocality` | `EDCoherentLocality.lean` |
| `MathlibExt.EigenvalueRankShift` | `EigenvalueRankShift.lean` |
| `MathlibExt.EigenvectorSum` | `EigenvectorSum.lean` |
| `MathlibExt.EilenbergZilber` | `EilenbergZilber.lean` |
| `MathlibExt.ElementaryStrand` | `ElementaryStrand.lean` |
| `MathlibExt.EmbeddingLocalHomology` | `EmbeddingLocalHomology.lean` |
| `MathlibExt.EmodEqOfCastSub` | `EmodEqOfCastSub.lean` |
| `MathlibExt.EmptyPolytopeSpecialValue` | `EmptyPolytopeSpecialValue.lean` |
| `MathlibExt.EndBaseChange` | `EndBaseChange.lean` |
| `MathlibExt.EndCocycleTransfer` | `EndCocycleTransfer.lean` |
| `MathlibExt.EndDeterminant` | `EndDeterminant.lean` |
| `MathlibExt.EndEntries` | `EndEntries.lean` |
| `MathlibExt.EndMap` | `EndMap.lean` |
| `MathlibExt.EndomorphismCoefficient` | `EndomorphismCoefficient.lean` |
| `MathlibExt.EndPrincipalBlock` | `EndPrincipalBlock.lean` |
| `MathlibExt.EndSemisimpleGeneral` | `EndSemisimpleGeneral.lean` |
| `MathlibExt.EndTranspose` | `EndTranspose.lean` |
| `MathlibExt.EquivariantBijection` | `EquivariantBijection.lean` |
| `MathlibExt.EquivariantFormAdjoint` | `EquivariantFormAdjoint.lean` |
| `MathlibExt.EquivariantFormD` | `EquivariantFormD.lean` |
| `MathlibExt.EquivariantFreeMap` | `EquivariantFreeMap.lean` |
| `MathlibExt.EquivariantReducibleImages` | `EquivariantReducibleImages.lean` |
| `MathlibExt.EquivariantTubeHom` | `EquivariantTubeHom.lean` |
| `MathlibExt.EulerCharacteristic` | `EulerCharacteristic.lean` |
| `MathlibExt.EulerCharExactSequence` | `EulerCharExactSequence.lean` |
| `MathlibExt.EulerCharFinite` | `EulerCharFinite.lean` |
| `MathlibExt.EulerSeriesSquare` | `EulerSeriesSquare.lean` |
| `MathlibExt.ExactChain` | `ExactChain.lean` |
| `MathlibExt.ExistsMinOfFinite` | `ExistsMinOfFinite.lean` |
| `MathlibExt.ExpandHom` | `ExpandHom.lean` |
| `MathlibExt.ExpGridTerm` | `ExpGridTerm.lean` |
| `MathlibExt.ExtensionClass` | `ExtensionClass.lean` |
| `MathlibExt.ExteriorContactProjection` | `ExteriorContactProjection.lean` |
| `MathlibExt.ExteriorPairing` | `ExteriorPairing.lean` |
| `MathlibExt.ExteriorStates` | `ExteriorStates.lean` |
| `MathlibExt.ExteriorStatesOfASum` | `ExteriorStatesOfASum.lean` |
| `MathlibExt.ExteriorTop` | `ExteriorTop.lean` |
| `MathlibExt.ExteriorWedgeBasis` | `ExteriorWedgeBasis.lean` |
| `MathlibExt.FaceCount` | `FaceCount.lean` |
| `MathlibExt.FactorialMultiplication` | `FactorialMultiplication.lean` |
| `MathlibExt.FaddeevNotPole` | `FaddeevNotPole.lean` |
| `MathlibExt.FibonacciCurvature` | `FibonacciCurvature.lean` |
| `MathlibExt.FibreAlternating` | `FibreAlternating.lean` |
| `MathlibExt.FibreBraidingRankOne` | `FibreBraidingRankOne.lean` |
| `MathlibExt.FibreCoend` | `FibreCoend.lean` |
| `MathlibExt.FibreCoendAntipode` | `FibreCoendAntipode.lean` |
| `MathlibExt.FibreCoendBraided` | `FibreCoendBraided.lean` |
| `MathlibExt.FibreCoendChannels` | `FibreCoendChannels.lean` |
| `MathlibExt.FibreCoendFunctional` | `FibreCoendFunctional.lean` |
| `MathlibExt.FibreCoendFunctor` | `FibreCoendFunctor.lean` |
| `MathlibExt.FibreCoendTwist` | `FibreCoendTwist.lean` |
| `MathlibExt.FibredChains` | `FibredChains.lean` |
| `MathlibExt.FibredContraction` | `FibredContraction.lean` |
| `MathlibExt.FibredValue` | `FibredValue.lean` |
| `MathlibExt.FibreExact` | `FibreExact.lean` |
| `MathlibExt.FibreIsom` | `FibreIsom.lean` |
| `MathlibExt.FibreIsomClosed` | `FibreIsomClosed.lean` |
| `MathlibExt.FibreIsomFlat` | `FibreIsomFlat.lean` |
| `MathlibExt.FibreIsomFunctor` | `FibreIsomFunctor.lean` |
| `MathlibExt.FibreIsomGerbe` | `FibreIsomGerbe.lean` |
| `MathlibExt.FibreIsomPartial` | `FibreIsomPartial.lean` |
| `MathlibExt.FibreIsomPoints` | `FibreIsomPoints.lean` |
| `MathlibExt.FibreLoopScalar` | `FibreLoopScalar.lean` |
| `MathlibExt.FibrePowers` | `FibrePowers.lean` |
| `MathlibExt.FibreRank` | `FibreRank.lean` |
| `MathlibExt.FibreTorsionFree` | `FibreTorsionFree.lean` |
| `MathlibExt.FilterDvdEmod` | `FilterDvdEmod.lean` |
| `MathlibExt.FilteredComplexSpectralSequence` | `FilteredComplexSpectralSequence.lean` |
| `MathlibExt.FilteredGradedNoetherian` | `FilteredGradedNoetherian.lean` |
| `MathlibExt.FilteredReesNoetherian` | `FilteredReesNoetherian.lean` |
| `MathlibExt.FilteredSkewNoetherian` | `FilteredSkewNoetherian.lean` |
| `MathlibExt.FiniteGeneratingSubset` | `FiniteGeneratingSubset.lean` |
| `MathlibExt.FinitelyGeneratedConeClosed` | `FinitelyGeneratedConeClosed.lean` |
| `MathlibExt.FiniteOrderTrace` | `FiniteOrderTrace.lean` |
| `MathlibExt.FirstCoordinateShift` | `FirstCoordinateShift.lean` |
| `MathlibExt.FiveTermUnitCircle` | `FiveTermUnitCircle.lean` |
| `MathlibExt.FiveTwoCubicRational` | `FiveTwoCubicRational.lean` |
| `MathlibExt.FiveTwoCubicSignature` | `FiveTwoCubicSignature.lean` |
| `MathlibExt.FiveTwoFiveTermArguments` | `FiveTwoFiveTermArguments.lean` |
| `MathlibExt.FiveTwoLevelSevenLadder` | `FiveTwoLevelSevenLadder.lean` |
| `MathlibExt.FiveTwoRogersExtend` | `FiveTwoRogersExtend.lean` |
| `MathlibExt.FlagBasis` | `FlagBasis.lean` |
| `MathlibExt.FlagCycle` | `FlagCycle.lean` |
| `MathlibExt.FlagFrame` | `FlagFrame.lean` |
| `MathlibExt.FlagLinkSum` | `FlagLinkSum.lean` |
| `MathlibExt.FlagScale` | `FlagScale.lean` |
| `MathlibExt.FlagTetrahedron` | `FlagTetrahedron.lean` |
| `MathlibExt.FlagValue` | `FlagValue.lean` |
| `MathlibExt.FlatOfRegularComplete` | `FlatOfRegularComplete.lean` |
| `MathlibExt.FlipCommutator` | `FlipCommutator.lean` |
| `MathlibExt.ForceDegree` | `ForceDegree.lean` |
| `MathlibExt.ForceOfAStrand` | `ForceOfAStrand.lean` |
| `MathlibExt.ForceSector` | `ForceSector.lean` |
| `MathlibExt.FormalBorelDividedPower` | `FormalBorelDividedPower.lean` |
| `MathlibExt.FormalExtension` | `FormalExtension.lean` |
| `MathlibExt.FormalIntertwine` | `FormalIntertwine.lean` |
| `MathlibExt.FormalLaurentResidue` | `FormalLaurentResidue.lean` |
| `MathlibExt.FormalNatural` | `FormalNatural.lean` |
| `MathlibExt.FormalResidue` | `FormalResidue.lean` |
| `MathlibExt.FormalWeierstrassLaurentODE` | `FormalWeierstrassLaurentODE.lean` |
| `MathlibExt.FormChannels` | `FormChannels.lean` |
| `MathlibExt.FourStrandBlocks` | `FourStrandBlocks.lean` |
| `MathlibExt.FoxCalculusClosedBraid` | `FoxCalculusClosedBraid.lean` |
| `MathlibExt.FreeActionSection` | `FreeActionSection.lean` |
| `MathlibExt.FreeAlgebraTriangularOperators` | `FreeAlgebraTriangularOperators.lean` |
| `MathlibExt.FreeComoduleMaps` | `FreeComoduleMaps.lean` |
| `MathlibExt.FreedmanHeGenusHandleNeedsVanishingLinking` | `FreedmanHeGenusHandleNeedsVanishingLinking.lean` |
| `MathlibExt.FreeFiniteDual` | `FreeFiniteDual.lean` |
| `MathlibExt.FreeGradedCommutative` | `FreeGradedCommutative.lean` |
| `MathlibExt.FreeGroupHomology` | `FreeGroupHomology.lean` |
| `MathlibExt.FreeSubgroupFiniteIndex` | `FreeSubgroupFiniteIndex.lean` |
| `MathlibExt.FreshCone` | `FreshCone.lean` |
| `MathlibExt.FrobeniusAddChar` | `FrobeniusAddChar.lean` |
| `MathlibExt.FrobeniusPowerSums` | `FrobeniusPowerSums.lean` |
| `MathlibExt.FundamentalClass` | `FundamentalClass.lean` |
| `MathlibExt.FundamentalComoduleMaps` | `FundamentalComoduleMaps.lean` |
| `MathlibExt.FundamentalGroupProd` | `FundamentalGroupProd.lean` |
| `MathlibExt.FundamentalStrand` | `FundamentalStrand.lean` |
| `MathlibExt.GAlgebraNoetherian` | `GAlgebraNoetherian.lean` |
| `MathlibExt.GAlgebraTools` | `GAlgebraTools.lean` |
| `MathlibExt.GammaRationalRelations` | `GammaRationalRelations.lean` |
| `MathlibExt.GammaZeroFiveQuotient` | `GammaZeroFiveQuotient.lean` |
| `MathlibExt.GateChains` | `GateChains.lean` |
| `MathlibExt.GaugeSphere` | `GaugeSphere.lean` |
| `MathlibExt.GaugeTerminal` | `GaugeTerminal.lean` |
| `MathlibExt.GaussianWindowSum` | `GaussianWindowSum.lean` |
| `MathlibExt.GaussSumModFour` | `GaussSumModFour.lean` |
| `MathlibExt.GaussSumSpectralDual` | `GaussSumSpectralDual.lean` |
| `MathlibExt.GeneralizedWeylAlgebra` | `GeneralizedWeylAlgebra.lean` |
| `MathlibExt.GeneralLinearStability` | `GeneralLinearStability.lean` |
| `MathlibExt.GeneratedByStrands` | `GeneratedByStrands.lean` |
| `MathlibExt.GenericConeDecomposition` | `GenericConeDecomposition.lean` |
| `MathlibExt.GenericIntertwiner` | `GenericIntertwiner.lean` |
| `MathlibExt.GenericSolution` | `GenericSolution.lean` |
| `MathlibExt.GenusFourSignatures` | `GenusFourSignatures.lean` |
| `MathlibExt.GenWronskian` | `GenWronskian.lean` |
| `MathlibExt.GerbeCentralExtensionAndCocycleComparison` | `GerbeCentralExtensionAndCocycleComparison.lean` |
| `MathlibExt.GermStabiliserCyclic` | `GermStabiliserCyclic.lean` |
| `MathlibExt.GLTower` | `GLTower.lean` |
| `MathlibExt.GlueMatrixUnits` | `GlueMatrixUnits.lean` |
| `MathlibExt.GNSPreForm` | `GNSPreForm.lean` |
| `MathlibExt.GolodShafarevich` | `GolodShafarevich.lean` |
| `MathlibExt.GolodShafarevichDegree` | `GolodShafarevichDegree.lean` |
| `MathlibExt.GradedCommutativeSeries` | `GradedCommutativeSeries.lean` |
| `MathlibExt.GradedQuantumTorus` | `GradedQuantumTorus.lean` |
| `MathlibExt.GradingOfCoaction` | `GradingOfCoaction.lean` |
| `MathlibExt.GramNondegenerate` | `GramNondegenerate.lean` |
| `MathlibExt.GramRowExtend` | `GramRowExtend.lean` |
| `MathlibExt.GridLineCount` | `GridLineCount.lean` |
| `MathlibExt.GridNonabelianStokes` | `GridNonabelianStokes.lean` |
| `MathlibExt.GromovChains` | `GromovChains.lean` |
| `MathlibExt.GromovSingularChains` | `GromovSingularChains.lean` |
| `MathlibExt.GrossKoblitzAlgebra` | `GrossKoblitzAlgebra.lean` |
| `MathlibExt.GroundRingCore` | `GroundRingCore.lean` |
| `MathlibExt.GroupAlgebraCenter` | `GroupAlgebraCenter.lean` |
| `MathlibExt.GroupCohomologyDuality` | `GroupCohomologyDuality.lean` |
| `MathlibExt.GroupCohomologyNaturality` | `GroupCohomologyNaturality.lean` |
| `MathlibExt.GroupCohomologyResolution` | `GroupCohomologyResolution.lean` |
| `MathlibExt.GroupExtensionHomology` | `GroupExtensionHomology.lean` |
| `MathlibExt.GroupHomologyBaseChange` | `GroupHomologyBaseChange.lean` |
| `MathlibExt.GroupHomologyCoefficients` | `GroupHomologyCoefficients.lean` |
| `MathlibExt.GroupHomologyDirectedColimit` | `GroupHomologyDirectedColimit.lean` |
| `MathlibExt.GroupHomologyDirectedUnion` | `GroupHomologyDirectedUnion.lean` |
| `MathlibExt.GroupHomologyNormal` | `GroupHomologyNormal.lean` |
| `MathlibExt.GroupHomologyOrbit` | `GroupHomologyOrbit.lean` |
| `MathlibExt.GroupHomologyPermutation` | `GroupHomologyPermutation.lean` |
| `MathlibExt.GroupHomologyTransfer` | `GroupHomologyTransfer.lean` |
| `MathlibExt.GroupKunneth` | `GroupKunneth.lean` |
| `MathlibExt.GroupLikeQuantumPressure` | `GroupLikeQuantumPressure.lean` |
| `MathlibExt.GroupsOrder144And252` | `GroupsOrder144And252.lean` |
| `MathlibExt.H4VertexEnergy` | `H4VertexEnergy.lean` |
| `MathlibExt.HaagDualityModels` | `HaagDualityModels.lean` |
| `MathlibExt.HaagDualityRestriction` | `HaagDualityRestriction.lean` |
| `MathlibExt.HadamardRecurrence` | `HadamardRecurrence.lean` |
| `MathlibExt.HalfOpenSimplexCount` | `HalfOpenSimplexCount.lean` |
| `MathlibExt.HalfPlaneNorm` | `HalfPlaneNorm.lean` |
| `MathlibExt.HalfSimplex` | `HalfSimplex.lean` |
| `MathlibExt.HarmonicOfContactPair` | `HarmonicOfContactPair.lean` |
| `MathlibExt.HasseDavenportCharTwo` | `HasseDavenportCharTwo.lean` |
| `MathlibExt.HasseDavenportComplex` | `HasseDavenportComplex.lean` |
| `MathlibExt.HasseDavenportExact` | `HasseDavenportExact.lean` |
| `MathlibExt.HasseDavenportExactTwo` | `HasseDavenportExactTwo.lean` |
| `MathlibExt.HasseDavenportFactorial` | `HasseDavenportFactorial.lean` |
| `MathlibExt.HasseDavenportNorm` | `HasseDavenportNorm.lean` |
| `MathlibExt.HasseDavenportProductProof` | `HasseDavenportProductProof.lean` |
| `MathlibExt.HasseDavenportResidue` | `HasseDavenportResidue.lean` |
| `MathlibExt.HasseDavenportRootOfUnity` | `HasseDavenportRootOfUnity.lean` |
| `MathlibExt.HasseDavenportSign` | `HasseDavenportSign.lean` |
| `MathlibExt.HasseDavenportTwo` | `HasseDavenportTwo.lean` |
| `MathlibExt.HasseDividedPower` | `HasseDividedPower.lean` |
| `MathlibExt.HasseNewtonZeta` | `HasseNewtonZeta.lean` |
| `MathlibExt.HasseSchmidtAndQDividedPowerRMatrix` | `HasseSchmidtAndQDividedPowerRMatrix.lean` |
| `MathlibExt.HbarQCanonical` | `HbarQCanonical.lean` |
| `MathlibExt.HeckeBraidingSelfDual` | `HeckeBraidingSelfDual.lean` |
| `MathlibExt.HeckeFlip` | `HeckeFlip.lean` |
| `MathlibExt.HeckeLineDegree` | `HeckeLineDegree.lean` |
| `MathlibExt.HermiteFract` | `HermiteFract.lean` |
| `MathlibExt.HermitianPart` | `HermitianPart.lean` |
| `MathlibExt.HiddenCharge` | `HiddenCharge.lean` |
| `MathlibExt.HiggsZOrdering` | `HiggsZOrdering.lean` |
| `MathlibExt.HigherDerivation` | `HigherDerivation.lean` |
| `MathlibExt.HigherKGroup` | `HigherKGroup.lean` |
| `MathlibExt.HistoryLattice` | `HistoryLattice.lean` |
| `MathlibExt.HochschildChainComplexAndHKR` | `HochschildChainComplexAndHKR.lean` |
| `MathlibExt.HochschildCochainCupAndGerstenhaber` | `HochschildCochainCupAndGerstenhaber.lean` |
| `MathlibExt.HochschildSeparableHomology` | `HochschildSeparableHomology.lean` |
| `MathlibExt.HochschildSeparableVanishing` | `HochschildSeparableVanishing.lean` |
| `MathlibExt.HodgeGramLift` | `HodgeGramLift.lean` |
| `MathlibExt.HomogeneousCoordinates` | `HomogeneousCoordinates.lean` |
| `MathlibExt.HomogeneousRegular` | `HomogeneousRegular.lean` |
| `MathlibExt.HomogeneousRelationGrowth` | `HomogeneousRelationGrowth.lean` |
| `MathlibExt.HomologicalStability` | `HomologicalStability.lean` |
| `MathlibExt.HomologyBialgebra` | `HomologyBialgebra.lean` |
| `MathlibExt.HomologyCoalgebra` | `HomologyCoalgebra.lean` |
| `MathlibExt.HomologyConjugate` | `HomologyConjugate.lean` |
| `MathlibExt.HomologyCross` | `HomologyCross.lean` |
| `MathlibExt.HomologyEquivalence` | `HomologyEquivalence.lean` |
| `MathlibExt.HomologyOfCycles` | `HomologyOfCycles.lean` |
| `MathlibExt.HomotopyDescent` | `HomotopyDescent.lean` |
| `MathlibExt.HomotopyGroupFunctor` | `HomotopyGroupFunctor.lean` |
| `MathlibExt.HomotopyGroupTensor` | `HomotopyGroupTensor.lean` |
| `MathlibExt.HomotopyLifting` | `HomotopyLifting.lean` |
| `MathlibExt.HopfAntipodeAntimul` | `HopfAntipodeAntimul.lean` |
| `MathlibExt.HopfGroupLikeAntipode` | `HopfGroupLikeAntipode.lean` |
| `MathlibExt.HopfIntegralAntipode` | `HopfIntegralAntipode.lean` |
| `MathlibExt.HopfPointDerivation` | `HopfPointDerivation.lean` |
| `MathlibExt.HorizontalContour` | `HorizontalContour.lean` |
| `MathlibExt.HorizontalLineNeZero` | `HorizontalLineNeZero.lean` |
| `MathlibExt.HorizontalLineSubNeZero` | `HorizontalLineSubNeZero.lean` |
| `MathlibExt.HorizontalTrace` | `HorizontalTrace.lean` |
| `MathlibExt.HorizontalTraceMonoidal` | `HorizontalTraceMonoidal.lean` |
| `MathlibExt.HorizontalTraceSemilinear` | `HorizontalTraceSemilinear.lean` |
| `MathlibExt.HorizontalTraceTurn` | `HorizontalTraceTurn.lean` |
| `MathlibExt.HurewiczBaseChange` | `HurewiczBaseChange.lean` |
| `MathlibExt.HurewiczPrimitive` | `HurewiczPrimitive.lean` |
| `MathlibExt.HurwitzBessel` | `HurwitzBessel.lean` |
| `MathlibExt.HurwitzExpLog` | `HurwitzExpLog.lean` |
| `MathlibExt.HurwitzInversionMirror` | `HurwitzInversionMirror.lean` |
| `MathlibExt.HyperbolicDihedral` | `HyperbolicDihedral.lean` |
| `MathlibExt.HyperellipticOnePointRiemannRoch` | `HyperellipticOnePointRiemannRoch.lean` |
| `MathlibExt.HypermapEuler` | `HypermapEuler.lean` |
| `MathlibExt.IdemCorner` | `IdemCorner.lean` |
| `MathlibExt.IdemOrder` | `IdemOrder.lean` |
| `MathlibExt.IdempotentBaseChange` | `IdempotentBaseChange.lean` |
| `MathlibExt.IdempotentHom` | `IdempotentHom.lean` |
| `MathlibExt.IdempotentRank` | `IdempotentRank.lean` |
| `MathlibExt.IdempotentRankAtStalk` | `IdempotentRankAtStalk.lean` |
| `MathlibExt.ImaginarySquareRoot` | `ImaginarySquareRoot.lean` |
| `MathlibExt.IndecomposableRank` | `IndecomposableRank.lean` |
| `MathlibExt.IndependentDet` | `IndependentDet.lean` |
| `MathlibExt.IndiscreteChains` | `IndiscreteChains.lean` |
| `MathlibExt.InfluenceComparison` | `InfluenceComparison.lean` |
| `MathlibExt.InfluenceVariance` | `InfluenceVariance.lean` |
| `MathlibExt.InjectionMeasurable` | `InjectionMeasurable.lean` |
| `MathlibExt.InjectionPairs` | `InjectionPairs.lean` |
| `MathlibExt.InjectiveIntertwiner` | `InjectiveIntertwiner.lean` |
| `MathlibExt.InjectiveSquareRegular` | `InjectiveSquareRegular.lean` |
| `MathlibExt.IntegerGroup` | `IntegerGroup.lean` |
| `MathlibExt.IntegerLattice` | `IntegerLattice.lean` |
| `MathlibExt.IntegrableSerre` | `IntegrableSerre.lean` |
| `MathlibExt.IntegralEnd` | `IntegralEnd.lean` |
| `MathlibExt.IntegralMobius` | `IntegralMobius.lean` |
| `MathlibExt.InternalEndFrobenius` | `InternalEndFrobenius.lean` |
| `MathlibExt.Intertwiner` | `Intertwiner.lean` |
| `MathlibExt.IntervalComplex` | `IntervalComplex.lean` |
| `MathlibExt.InvariantComplex` | `InvariantComplex.lean` |
| `MathlibExt.InvariantsFromCharacter` | `InvariantsFromCharacter.lean` |
| `MathlibExt.InvariantTensor` | `InvariantTensor.lean` |
| `MathlibExt.InvariantTraceField` | `InvariantTraceField.lean` |
| `MathlibExt.InvariantTraceFieldFigureEight` | `InvariantTraceFieldFigureEight.lean` |
| `MathlibExt.InvariantTraceFieldFiveTwo` | `InvariantTraceFieldFiveTwo.lean` |
| `MathlibExt.InvariantTraceFieldStatements` | `InvariantTraceFieldStatements.lean` |
| `MathlibExt.InvariantTrilinearSchur` | `InvariantTrilinearSchur.lean` |
| `MathlibExt.InverseCosetFunction` | `InverseCosetFunction.lean` |
| `MathlibExt.InvMonomialDet` | `InvMonomialDet.lean` |
| `MathlibExt.InvolutionNumbers` | `InvolutionNumbers.lean` |
| `MathlibExt.InvolutionPairTrace` | `InvolutionPairTrace.lean` |
| `MathlibExt.IsometryMonomials` | `IsometryMonomials.lean` |
| `MathlibExt.JacobiTripleProduct` | `JacobiTripleProduct.lean` |
| `MathlibExt.JetModuleSplitting` | `JetModuleSplitting.lean` |
| `MathlibExt.JetProlongationTheorem` | `JetProlongationTheorem.lean` |
| `MathlibExt.JonesTLPositivity` | `JonesTLPositivity.lean` |
| `MathlibExt.KaehlerMaximalProlongation` | `KaehlerMaximalProlongation.lean` |
| `MathlibExt.KashiwaraOperators` | `KashiwaraOperators.lean` |
| `MathlibExt.KhesinHelicityInvariance` | `KhesinHelicityInvariance.lean` |
| `MathlibExt.KLCoordinateLaurent` | `KLCoordinateLaurent.lean` |
| `MathlibExt.KLDiagram` | `KLDiagram.lean` |
| `MathlibExt.KleinLinInjective` | `KleinLinInjective.lean` |
| `MathlibExt.KoszulTransfer` | `KoszulTransfer.lean` |
| `MathlibExt.KummerAdams` | `KummerAdams.lean` |
| `MathlibExt.KummerCongruence` | `KummerCongruence.lean` |
| `MathlibExt.KummerLevels` | `KummerLevels.lean` |
| `MathlibExt.KummerTower` | `KummerTower.lean` |
| `MathlibExt.KunnethUnit` | `KunnethUnit.lean` |
| `MathlibExt.LabelledCrossings` | `LabelledCrossings.lean` |
| `MathlibExt.LabelledSubdivision` | `LabelledSubdivision.lean` |
| `MathlibExt.LadderCyclotomic` | `LadderCyclotomic.lean` |
| `MathlibExt.LagrangeCoeffSum` | `LagrangeCoeffSum.lean` |
| `MathlibExt.LagrangeCornerNodeSum` | `LagrangeCornerNodeSum.lean` |
| `MathlibExt.LanternRelation` | `LanternRelation.lean` |
| `MathlibExt.LatticeComplex` | `LatticeComplex.lean` |
| `MathlibExt.LatticeConeCount` | `LatticeConeCount.lean` |
| `MathlibExt.LatticeConeReciprocity` | `LatticeConeReciprocity.lean` |
| `MathlibExt.LatticeCongruence` | `LatticeCongruence.lean` |
| `MathlibExt.LatticeCosetFinite` | `LatticeCosetFinite.lean` |
| `MathlibExt.LatticeFamily` | `LatticeFamily.lean` |
| `MathlibExt.LatticeFamilyInduction` | `LatticeFamilyInduction.lean` |
| `MathlibExt.LatticeFamilyUnion` | `LatticeFamilyUnion.lean` |
| `MathlibExt.LatticeFlags` | `LatticeFlags.lean` |
| `MathlibExt.LatticeFunctionTorsion` | `LatticeFunctionTorsion.lean` |
| `MathlibExt.LatticeGaugeShadow` | `LatticeGaugeShadow.lean` |
| `MathlibExt.LatticeOrbitArgument` | `LatticeOrbitArgument.lean` |
| `MathlibExt.LatticeOrbits` | `LatticeOrbits.lean` |
| `MathlibExt.LatticePairing` | `LatticePairing.lean` |
| `MathlibExt.LatticePolytopeQReciprocity` | `LatticePolytopeQReciprocity.lean` |
| `MathlibExt.LatticePolytopeVertexFormula` | `LatticePolytopeVertexFormula.lean` |
| `MathlibExt.LatticeSiegelFiniteness` | `LatticeSiegelFiniteness.lean` |
| `MathlibExt.LatticeSiegelGram` | `LatticeSiegelGram.lean` |
| `MathlibExt.LatticeSiegelReduction` | `LatticeSiegelReduction.lean` |
| `MathlibExt.LatticeSiegelSL` | `LatticeSiegelSL.lean` |
| `MathlibExt.LatticeStabilizer` | `LatticeStabilizer.lean` |
| `MathlibExt.LatticeWalkFrame` | `LatticeWalkFrame.lean` |
| `MathlibExt.LaurentCokernel` | `LaurentCokernel.lean` |
| `MathlibExt.LaurentGroupLike` | `LaurentGroupLike.lean` |
| `MathlibExt.LaurentReciprocalQuadratic` | `LaurentReciprocalQuadratic.lean` |
| `MathlibExt.LaurentSystem` | `LaurentSystem.lean` |
| `MathlibExt.LaurentTwoValuation` | `LaurentTwoValuation.lean` |
| `MathlibExt.LaurentUnits` | `LaurentUnits.lean` |
| `MathlibExt.LeftInvariantNearlyKahler` | `LeftInvariantNearlyKahler.lean` |
| `MathlibExt.LeftSteps` | `LeftSteps.lean` |
| `MathlibExt.LegendreConvolution` | `LegendreConvolution.lean` |
| `MathlibExt.LEnsembleRing` | `LEnsembleRing.lean` |
| `MathlibExt.LevelBlocks` | `LevelBlocks.lean` |
| `MathlibExt.LevelBlockSum` | `LevelBlockSum.lean` |
| `MathlibExt.LevelGLNaturality` | `LevelGLNaturality.lean` |
| `MathlibExt.LexMinimalCone` | `LexMinimalCone.lean` |
| `MathlibExt.LieRankBaseChange` | `LieRankBaseChange.lean` |
| `MathlibExt.LieRankOneRoots` | `LieRankOneRoots.lean` |
| `MathlibExt.LieRegularCartanAbelian` | `LieRegularCartanAbelian.lean` |
| `MathlibExt.LieValuedForms` | `LieValuedForms.lean` |
| `MathlibExt.LiftBaseChange` | `LiftBaseChange.lean` |
| `MathlibExt.LiftContractible` | `LiftContractible.lean` |
| `MathlibExt.LiftedIntertwiner` | `LiftedIntertwiner.lean` |
| `MathlibExt.LightConeForm` | `LightConeForm.lean` |
| `MathlibExt.LimitSection` | `LimitSection.lean` |
| `MathlibExt.LinearExtensionEquality` | `LinearExtensionEquality.lean` |
| `MathlibExt.LinearExtensionMajorIndex` | `LinearExtensionMajorIndex.lean` |
| `MathlibExt.LinearSimplices` | `LinearSimplices.lean` |
| `MathlibExt.LinearTensorCategory` | `LinearTensorCategory.lean` |
| `MathlibExt.LinearTensorFibre` | `LinearTensorFibre.lean` |
| `MathlibExt.LinearTensorUnit` | `LinearTensorUnit.lean` |
| `MathlibExt.LineBaseChange` | `LineBaseChange.lean` |
| `MathlibExt.LineConfiguration` | `LineConfiguration.lean` |
| `MathlibExt.LineDetection` | `LineDetection.lean` |
| `MathlibExt.LineFaces` | `LineFaces.lean` |
| `MathlibExt.LineGenerators` | `LineGenerators.lean` |
| `MathlibExt.LineHomology` | `LineHomology.lean` |
| `MathlibExt.LineInjectivity` | `LineInjectivity.lean` |
| `MathlibExt.LineInjectivityTwo` | `LineInjectivityTwo.lean` |
| `MathlibExt.LinePlanes` | `LinePlanes.lean` |
| `MathlibExt.LineRestriction` | `LineRestriction.lean` |
| `MathlibExt.LineStabilizer` | `LineStabilizer.lean` |
| `MathlibExt.LineTower` | `LineTower.lean` |
| `MathlibExt.LinIndepScalarMember` | `LinIndepScalarMember.lean` |
| `MathlibExt.LinkDiagramClosure` | `LinkDiagramClosure.lean` |
| `MathlibExt.LinkDiagramCode` | `LinkDiagramCode.lean` |
| `MathlibExt.LinkDiagramPlanar` | `LinkDiagramPlanar.lean` |
| `MathlibExt.LinkDiagramSl2` | `LinkDiagramSl2.lean` |
| `MathlibExt.LinkDiagramStateSum` | `LinkDiagramStateSum.lean` |
| `MathlibExt.LinkDiagramTurnSlide` | `LinkDiagramTurnSlide.lean` |
| `MathlibExt.LinkHolonomy` | `LinkHolonomy.lean` |
| `MathlibExt.LinkKernel` | `LinkKernel.lean` |
| `MathlibExt.LinkVolumeClass` | `LinkVolumeClass.lean` |
| `MathlibExt.LinkVolumeMoves` | `LinkVolumeMoves.lean` |
| `MathlibExt.LipschitzFlow` | `LipschitzFlow.lean` |
| `MathlibExt.LiShanlanIdentity` | `LiShanlanIdentity.lean` |
| `MathlibExt.ListComplex` | `ListComplex.lean` |
| `MathlibExt.ListPrism` | `ListPrism.lean` |
| `MathlibExt.ListProdPerturbation` | `ListProdPerturbation.lean` |
| `MathlibExt.LittlewoodRichardson` | `LittlewoodRichardson.lean` |
| `MathlibExt.LocalClassExtension` | `LocalClassExtension.lean` |
| `MathlibExt.LocalCohomologyPrincipal` | `LocalCohomologyPrincipal.lean` |
| `MathlibExt.LocalHomology` | `LocalHomology.lean` |
| `MathlibExt.LocalizationDerivation` | `LocalizationDerivation.lean` |
| `MathlibExt.LocalLatticeIndex` | `LocalLatticeIndex.lean` |
| `MathlibExt.LocalMayerVietoris` | `LocalMayerVietoris.lean` |
| `MathlibExt.LocalRingPerturbation` | `LocalRingPerturbation.lean` |
| `MathlibExt.LocalSections` | `LocalSections.lean` |
| `MathlibExt.LocalSmallChains` | `LocalSmallChains.lean` |
| `MathlibExt.LocalWeightRatio` | `LocalWeightRatio.lean` |
| `MathlibExt.LongExactSequence` | `LongExactSequence.lean` |
| `MathlibExt.LoopWeightRealSymmReduction` | `LoopWeightRealSymmReduction.lean` |
| `MathlibExt.LorentzBoostPhase` | `LorentzBoostPhase.lean` |
| `MathlibExt.MagicNumbers` | `MagicNumbers.lean` |
| `MathlibExt.MagnusChenAndAssociatorConjugation` | `MagnusChenAndAssociatorConjugation.lean` |
| `MathlibExt.MajStandardization` | `MajStandardization.lean` |
| `MathlibExt.ManifoldLocalHomology` | `ManifoldLocalHomology.lean` |
| `MathlibExt.ManifoldRestrictScalars` | `ManifoldRestrictScalars.lean` |
| `MathlibExt.ManyUnits` | `ManyUnits.lean` |
| `MathlibExt.MapGenusNonneg` | `MapGenusNonneg.lean` |
| `MathlibExt.MatrixCoefficientBialgebra` | `MatrixCoefficientBialgebra.lean` |
| `MathlibExt.MatrixSemisimple` | `MatrixSemisimple.lean` |
| `MathlibExt.MatrixSemisimpleGeneral` | `MatrixSemisimpleGeneral.lean` |
| `MathlibExt.MatrixSpecialization` | `MatrixSpecialization.lean` |
| `MathlibExt.MatrixUnitsDivide` | `MatrixUnitsDivide.lean` |
| `MathlibExt.MatrixUnitsOfCoordinates` | `MatrixUnitsOfCoordinates.lean` |
| `MathlibExt.MayerVietorisChains` | `MayerVietorisChains.lean` |
| `MathlibExt.MayerVietorisEuler` | `MayerVietorisEuler.lean` |
| `MathlibExt.MayerVietorisFinite` | `MayerVietorisFinite.lean` |
| `MathlibExt.Mean` | `Mean.lean` |
| `MathlibExt.MeasurableProducts` | `MeasurableProducts.lean` |
| `MathlibExt.MeridianCount` | `MeridianCount.lean` |
| `MathlibExt.MeridianDeterminant` | `MeridianDeterminant.lean` |
| `MathlibExt.MeromorphicPuncturedBounded` | `MeromorphicPuncturedBounded.lean` |
| `MathlibExt.MertensConvolutionBound` | `MertensConvolutionBound.lean` |
| `MathlibExt.MertensEpsZero` | `MertensEpsZero.lean` |
| `MathlibExt.MetastableEigenvalue` | `MetastableEigenvalue.lean` |
| `MathlibExt.MetastableExitCounterexample` | `MetastableExitCounterexample.lean` |
| `MathlibExt.MetastableExitTime` | `MetastableExitTime.lean` |
| `MathlibExt.MetastableExponentialLaw` | `MetastableExponentialLaw.lean` |
| `MathlibExt.MetastableSaddle` | `MetastableSaddle.lean` |
| `MathlibExt.MetricConnectionFrames` | `MetricConnectionFrames.lean` |
| `MathlibExt.MilnorMoore` | `MilnorMoore.lean` |
| `MathlibExt.MilnorMooreFree` | `MilnorMooreFree.lean` |
| `MathlibExt.MilnorSymbolQuotient` | `MilnorSymbolQuotient.lean` |
| `MathlibExt.MinimalVertexTriangulation` | `MinimalVertexTriangulation.lean` |
| `MathlibExt.MirrorComplex` | `MirrorComplex.lean` |
| `MathlibExt.MirrorLiftSqrtNegOne` | `MirrorLiftSqrtNegOne.lean` |
| `MathlibExt.MixedJacobiTrudi` | `MixedJacobiTrudi.lean` |
| `MathlibExt.MixedJacobiTrudiSpan` | `MixedJacobiTrudiSpan.lean` |
| `MathlibExt.MixedJacobiTrudiValue` | `MixedJacobiTrudiValue.lean` |
| `MathlibExt.MixedPartialRing` | `MixedPartialRing.lean` |
| `MathlibExt.MixedStar` | `MixedStar.lean` |
| `MathlibExt.MixingRephasing` | `MixingRephasing.lean` |
| `MathlibExt.MoebiusAtCusp` | `MoebiusAtCusp.lean` |
| `MathlibExt.MonoidalCalcVar` | `MonoidalCalcVar.lean` |
| `MathlibExt.MonoidalMeridian` | `MonoidalMeridian.lean` |
| `MathlibExt.MonomialBraidWitness` | `MonomialBraidWitness.lean` |
| `MathlibExt.MonopoleAlgebra` | `MonopoleAlgebra.lean` |
| `MathlibExt.MoritaGamma` | `MoritaGamma.lean` |
| `MathlibExt.MotivicPeriodFiltration` | `MotivicPeriodFiltration.lean` |
| `MathlibExt.MugerCentre` | `MugerCentre.lean` |
| `MathlibExt.MugerCentreExample` | `MugerCentreExample.lean` |
| `MathlibExt.MulOppositeSemisimple` | `MulOppositeSemisimple.lean` |
| `MathlibExt.MultilinearBundleCore` | `MultilinearBundleCore.lean` |
| `MathlibExt.MultilinearValues` | `MultilinearValues.lean` |
| `MathlibExt.MultipleZeta` | `MultipleZeta.lean` |
| `MathlibExt.MurphyPowerSumAlgebra` | `MurphyPowerSumAlgebra.lean` |
| `MathlibExt.MvGenWronskian` | `MvGenWronskian.lean` |
| `MathlibExt.MvPolynomialHeight` | `MvPolynomialHeight.lean` |
| `MathlibExt.MvPolynomialSubRegular` | `MvPolynomialSubRegular.lean` |
| `MathlibExt.NearestInteger` | `NearestInteger.lean` |
| `MathlibExt.NegativePolylogRational` | `NegativePolylogRational.lean` |
| `MathlibExt.NegligibleMorphisms` | `NegligibleMorphisms.lean` |
| `MathlibExt.NerveChains` | `NerveChains.lean` |
| `MathlibExt.NerveCover` | `NerveCover.lean` |
| `MathlibExt.NerveCoverChains` | `NerveCoverChains.lean` |
| `MathlibExt.NerveProduct` | `NerveProduct.lean` |
| `MathlibExt.NestedCommutatorExactOrder` | `NestedCommutatorExactOrder.lean` |
| `MathlibExt.NestedCommutatorTrace` | `NestedCommutatorTrace.lean` |
| `MathlibExt.NestedSums` | `NestedSums.lean` |
| `MathlibExt.NewtonEquivariance` | `NewtonEquivariance.lean` |
| `MathlibExt.NewtonPolynomialRing` | `NewtonPolynomialRing.lean` |
| `MathlibExt.NoetherAxioms` | `NoetherAxioms.lean` |
| `MathlibExt.NoetherianRetract` | `NoetherianRetract.lean` |
| `MathlibExt.NonAbelianStokes` | `NonAbelianStokes.lean` |
| `MathlibExt.NoncommMaximalProlongation` | `NoncommMaximalProlongation.lean` |
| `MathlibExt.NonnegativeQuadraticForm` | `NonnegativeQuadraticForm.lean` |
| `MathlibExt.NormalizerQuotient` | `NormalizerQuotient.lean` |
| `MathlibExt.NormBound` | `NormBound.lean` |
| `MathlibExt.NumberFieldReduction` | `NumberFieldReduction.lean` |
| `MathlibExt.NumberFieldSiegelFinite` | `NumberFieldSiegelFinite.lean` |
| `MathlibExt.NumberOrder` | `NumberOrder.lean` |
| `MathlibExt.NumberOrderCommensurable` | `NumberOrderCommensurable.lean` |
| `MathlibExt.OddDistribution` | `OddDistribution.lean` |
| `MathlibExt.OddGeometricKernel` | `OddGeometricKernel.lean` |
| `MathlibExt.OddProducts` | `OddProducts.lean` |
| `MathlibExt.OfModuleAsModule` | `OfModuleAsModule.lean` |
| `MathlibExt.OnePointInversion` | `OnePointInversion.lean` |
| `MathlibExt.OneSubPrimitiveRoot` | `OneSubPrimitiveRoot.lean` |
| `MathlibExt.OpenInduction` | `OpenInduction.lean` |
| `MathlibExt.OrbitArgument` | `OrbitArgument.lean` |
| `MathlibExt.OrbitChains` | `OrbitChains.lean` |
| `MathlibExt.OrbitChainsBaseChange` | `OrbitChainsBaseChange.lean` |
| `MathlibExt.OrbitChainsMatching` | `OrbitChainsMatching.lean` |
| `MathlibExt.OrbitChainsRel` | `OrbitChainsRel.lean` |
| `MathlibExt.OrbitChainsSum` | `OrbitChainsSum.lean` |
| `MathlibExt.OrbitCount` | `OrbitCount.lean` |
| `MathlibExt.OrbitCrossing` | `OrbitCrossing.lean` |
| `MathlibExt.OrbitQuotientCount` | `OrbitQuotientCount.lean` |
| `MathlibExt.OrbitSelect` | `OrbitSelect.lean` |
| `MathlibExt.OrbitStabiliserCount` | `OrbitStabiliserCount.lean` |
| `MathlibExt.OrderedCliqueComplex` | `OrderedCliqueComplex.lean` |
| `MathlibExt.OrderedConeCocycle` | `OrderedConeCocycle.lean` |
| `MathlibExt.OrderedConeCocyclePerm` | `OrderedConeCocyclePerm.lean` |
| `MathlibExt.OrderedConeCrossing` | `OrderedConeCrossing.lean` |
| `MathlibExt.OrderedConeFaces` | `OrderedConeFaces.lean` |
| `MathlibExt.OrderedConeProjective` | `OrderedConeProjective.lean` |
| `MathlibExt.OrderedOrthogonalPart` | `OrderedOrthogonalPart.lean` |
| `MathlibExt.OrderPolytopeLowestTerms` | `OrderPolytopeLowestTerms.lean` |
| `MathlibExt.OrderPolytopeNewtonPolygon` | `OrderPolytopeNewtonPolygon.lean` |
| `MathlibExt.OrderPolytopeQEhrhart` | `OrderPolytopeQEhrhart.lean` |
| `MathlibExt.OrderPolytopeQVolume` | `OrderPolytopeQVolume.lean` |
| `MathlibExt.OrdinalNaturalOps` | `OrdinalNaturalOps.lean` |
| `MathlibExt.OreExtensionNoetherian` | `OreExtensionNoetherian.lean` |
| `MathlibExt.Orientability` | `Orientability.lean` |
| `MathlibExt.OrientationOfSection` | `OrientationOfSection.lean` |
| `MathlibExt.OrthonormalExpansion` | `OrthonormalExpansion.lean` |
| `MathlibExt.OverlapCount` | `OverlapCount.lean` |
| `MathlibExt.PadicZetaKummer` | `PadicZetaKummer.lean` |
| `MathlibExt.PagedSpectralSequence` | `PagedSpectralSequence.lean` |
| `MathlibExt.PairedTraceStepBound` | `PairedTraceStepBound.lean` |
| `MathlibExt.PairPartitionWeight` | `PairPartitionWeight.lean` |
| `MathlibExt.PairPatternWeight` | `PairPatternWeight.lean` |
| `MathlibExt.PairPatternWords` | `PairPatternWords.lean` |
| `MathlibExt.PairTerms` | `PairTerms.lean` |
| `MathlibExt.PairwiseCumulantVanishing` | `PairwiseCumulantVanishing.lean` |
| `MathlibExt.PartialProducts` | `PartialProducts.lean` |
| `MathlibExt.PartialProductSum` | `PartialProductSum.lean` |
| `MathlibExt.PartialTheta` | `PartialTheta.lean` |
| `MathlibExt.PeelingAreaBound` | `PeelingAreaBound.lean` |
| `MathlibExt.PeriodicDense` | `PeriodicDense.lean` |
| `MathlibExt.PeriodicSummatory` | `PeriodicSummatory.lean` |
| `MathlibExt.PeriodLatticeBasis` | `PeriodLatticeBasis.lean` |
| `MathlibExt.PeriodPolynomialCocycle` | `PeriodPolynomialCocycle.lean` |
| `MathlibExt.PeriodPolynomialPairing` | `PeriodPolynomialPairing.lean` |
| `MathlibExt.PermCycleCountSign` | `PermCycleCountSign.lean` |
| `MathlibExt.PermCycleCountSplice` | `PermCycleCountSplice.lean` |
| `MathlibExt.PermFiveAutInner` | `PermFiveAutInner.lean` |
| `MathlibExt.PermFiveCode` | `PermFiveCode.lean` |
| `MathlibExt.PermFourSum` | `PermFourSum.lean` |
| `MathlibExt.PermFourWeight` | `PermFourWeight.lean` |
| `MathlibExt.PermInversion` | `PermInversion.lean` |
| `MathlibExt.PermRestrict` | `PermRestrict.lean` |
| `MathlibExt.PermSubdivision` | `PermSubdivision.lean` |
| `MathlibExt.PermSymmetriserRank` | `PermSymmetriserRank.lean` |
| `MathlibExt.PermutationEnumeration` | `PermutationEnumeration.lean` |
| `MathlibExt.PermutationLengthOverlap` | `PermutationLengthOverlap.lean` |
| `MathlibExt.PhaseClass` | `PhaseClass.lean` |
| `MathlibExt.PhiQPiece` | `PhiQPiece.lean` |
| `MathlibExt.PiExtendScalars` | `PiExtendScalars.lean` |
| `MathlibExt.PiTensorMonomialBasis` | `PiTensorMonomialBasis.lean` |
| `MathlibExt.PiTensorOfTensor` | `PiTensorOfTensor.lean` |
| `MathlibExt.PivotalCategory` | `PivotalCategory.lean` |
| `MathlibExt.PivotalDuality` | `PivotalDuality.lean` |
| `MathlibExt.PivotalTrace` | `PivotalTrace.lean` |
| `MathlibExt.PlaceApprox` | `PlaceApprox.lean` |
| `MathlibExt.PlaceField` | `PlaceField.lean` |
| `MathlibExt.PlaceNorm` | `PlaceNorm.lean` |
| `MathlibExt.PlaceReduction` | `PlaceReduction.lean` |
| `MathlibExt.PlaceSiegelFinite` | `PlaceSiegelFinite.lean` |
| `MathlibExt.PlaneBloch` | `PlaneBloch.lean` |
| `MathlibExt.PlaneBlochImage` | `PlaneBlochImage.lean` |
| `MathlibExt.PlaneBlochMap` | `PlaneBlochMap.lean` |
| `MathlibExt.PlaneConfiguration` | `PlaneConfiguration.lean` |
| `MathlibExt.PlaneCrossRatio` | `PlaneCrossRatio.lean` |
| `MathlibExt.PlaneFiveTerm` | `PlaneFiveTerm.lean` |
| `MathlibExt.PlaneForms` | `PlaneForms.lean` |
| `MathlibExt.PlaneFrames` | `PlaneFrames.lean` |
| `MathlibExt.PlaneLines` | `PlaneLines.lean` |
| `MathlibExt.PlaneTorus` | `PlaneTorus.lean` |
| `MathlibExt.PlusConstruction` | `PlusConstruction.lean` |
| `MathlibExt.PNeqNpEquivalence` | `PNeqNpEquivalence.lean` |
| `MathlibExt.Polylogarithm` | `Polylogarithm.lean` |
| `MathlibExt.PolylogWords` | `PolylogWords.lean` |
| `MathlibExt.PolynomialCompCMulX` | `PolynomialCompCMulX.lean` |
| `MathlibExt.PolynomialLtTwoPow` | `PolynomialLtTwoPow.lean` |
| `MathlibExt.PolytopeEdges` | `PolytopeEdges.lean` |
| `MathlibExt.PolytopeFaces` | `PolytopeFaces.lean` |
| `MathlibExt.PositiveBraidWord` | `PositiveBraidWord.lean` |
| `MathlibExt.PositiveLevel` | `PositiveLevel.lean` |
| `MathlibExt.PositiveSubspaceCount` | `PositiveSubspaceCount.lean` |
| `MathlibExt.PositiveTrace` | `PositiveTrace.lean` |
| `MathlibExt.PositiveTraceGns` | `PositiveTraceGns.lean` |
| `MathlibExt.PosSemidefDiagZero` | `PosSemidefDiagZero.lean` |
| `MathlibExt.PowerGrowth` | `PowerGrowth.lean` |
| `MathlibExt.PowerMapHomology` | `PowerMapHomology.lean` |
| `MathlibExt.PowerSeriesChainRule` | `PowerSeriesChainRule.lean` |
| `MathlibExt.PowerSeriesHensel` | `PowerSeriesHensel.lean` |
| `MathlibExt.PowerSeriesOperators` | `PowerSeriesOperators.lean` |
| `MathlibExt.PowerSeriesTruncation` | `PowerSeriesTruncation.lean` |
| `MathlibExt.PowerSumInjective` | `PowerSumInjective.lean` |
| `MathlibExt.PowersUpToTwist` | `PowersUpToTwist.lean` |
| `MathlibExt.PPartitionLinearExtension` | `PPartitionLinearExtension.lean` |
| `MathlibExt.PPartitionReciprocity` | `PPartitionReciprocity.lean` |
| `MathlibExt.PreconnectedClosedCover` | `PreconnectedClosedCover.lean` |
| `MathlibExt.PresheafCentralExtensionObstruction` | `PresheafCentralExtensionObstruction.lean` |
| `MathlibExt.PresheafLiftTwist` | `PresheafLiftTwist.lean` |
| `MathlibExt.PrimePowerIndependence` | `PrimePowerIndependence.lean` |
| `MathlibExt.PrimitiveAdditiveForm` | `PrimitiveAdditiveForm.lean` |
| `MathlibExt.PrimitiveDecomposable` | `PrimitiveDecomposable.lean` |
| `MathlibExt.PrimitiveElementary` | `PrimitiveElementary.lean` |
| `MathlibExt.PrimitiveExtension` | `PrimitiveExtension.lean` |
| `MathlibExt.PrimitiveHomologyUnion` | `PrimitiveHomologyUnion.lean` |
| `MathlibExt.PrimitiveLogarithm` | `PrimitiveLogarithm.lean` |
| `MathlibExt.PrimitiveProduct` | `PrimitiveProduct.lean` |
| `MathlibExt.PrimitiveTower` | `PrimitiveTower.lean` |
| `MathlibExt.PrimitiveTransfer` | `PrimitiveTransfer.lean` |
| `MathlibExt.PrincipalMinorRing` | `PrincipalMinorRing.lean` |
| `MathlibExt.PrismSum` | `PrismSum.lean` |
| `MathlibExt.ProdEndBlocks` | `ProdEndBlocks.lean` |
| `MathlibExt.ProductHomology` | `ProductHomology.lean` |
| `MathlibExt.ProductWeightVariance` | `ProductWeightVariance.lean` |
| `MathlibExt.ProjectiveFrame` | `ProjectiveFrame.lean` |
| `MathlibExt.PuncturedChains` | `PuncturedChains.lean` |
| `MathlibExt.PuncturedHomotopy` | `PuncturedHomotopy.lean` |
| `MathlibExt.QAlienBridgeEquation` | `QAlienBridgeEquation.lean` |
| `MathlibExt.QBesselContiguityRecurrence` | `QBesselContiguityRecurrence.lean` |
| `MathlibExt.QCharacter` | `QCharacter.lean` |
| `MathlibExt.QCommutationWord` | `QCommutationWord.lean` |
| `MathlibExt.QConnectionGauge` | `QConnectionGauge.lean` |
| `MathlibExt.QDifferenceDuality` | `QDifferenceDuality.lean` |
| `MathlibExt.QDiffGauge` | `QDiffGauge.lean` |
| `MathlibExt.QEhrhartPolynomial` | `QEhrhartPolynomial.lean` |
| `MathlibExt.QEhrhartQuasiPolynomial` | `QEhrhartQuasiPolynomial.lean` |
| `MathlibExt.QEhrhartRootsOfUnity` | `QEhrhartRootsOfUnity.lean` |
| `MathlibExt.QEhrhartSeries` | `QEhrhartSeries.lean` |
| `MathlibExt.QExponentialFormal` | `QExponentialFormal.lean` |
| `MathlibExt.QGevreyTaming` | `QGevreyTaming.lean` |
| `MathlibExt.QNsOrderedAlgebra` | `QNsOrderedAlgebra.lean` |
| `MathlibExt.QOper` | `QOper.lean` |
| `MathlibExt.QPairWord` | `QPairWord.lean` |
| `MathlibExt.QPochhammer` | `QPochhammer.lean` |
| `MathlibExt.QPolynomialSeries` | `QPolynomialSeries.lean` |
| `MathlibExt.QSerreIdentities` | `QSerreIdentities.lean` |
| `MathlibExt.QStep` | `QStep.lean` |
| `MathlibExt.QStepBasic` | `QStepBasic.lean` |
| `MathlibExt.QuadraticClassIndependence` | `QuadraticClassIndependence.lean` |
| `MathlibExt.QuadraticDualCup` | `QuadraticDualCup.lean` |
| `MathlibExt.QuadraticIrrationalBadlyApproximable` | `QuadraticIrrationalBadlyApproximable.lean` |
| `MathlibExt.QuadraticRootSheafTorsor` | `QuadraticRootSheafTorsor.lean` |
| `MathlibExt.QuadraticRootTorsor` | `QuadraticRootTorsor.lean` |
| `MathlibExt.QuantumAdjointModule` | `QuantumAdjointModule.lean` |
| `MathlibExt.QuantumAffinePBW` | `QuantumAffinePBW.lean` |
| `MathlibExt.QuantumAffineSpace` | `QuantumAffineSpace.lean` |
| `MathlibExt.QuantumCasimirEigenvalue` | `QuantumCasimirEigenvalue.lean` |
| `MathlibExt.QuantumClassification` | `QuantumClassification.lean` |
| `MathlibExt.QuantumColourCount` | `QuantumColourCount.lean` |
| `MathlibExt.QuantumDilogFunctionalEquation` | `QuantumDilogFunctionalEquation.lean` |
| `MathlibExt.QuantumDilogLemmas` | `QuantumDilogLemmas.lean` |
| `MathlibExt.QuantumExterior` | `QuantumExterior.lean` |
| `MathlibExt.QuantumFieldExtension` | `QuantumFieldExtension.lean` |
| `MathlibExt.QuantumFundamentalModules` | `QuantumFundamentalModules.lean` |
| `MathlibExt.QuantumGenericTypeA` | `QuantumGenericTypeA.lean` |
| `MathlibExt.QuantumMatrixNoetherian` | `QuantumMatrixNoetherian.lean` |
| `MathlibExt.QuantumMatrixTwoNoetherian` | `QuantumMatrixTwoNoetherian.lean` |
| `MathlibExt.QuantumModularCech` | `QuantumModularCech.lean` |
| `MathlibExt.QuantumModularCocycle` | `QuantumModularCocycle.lean` |
| `MathlibExt.QuantumModularTower` | `QuantumModularTower.lean` |
| `MathlibExt.QuantumModularTowerEnergy` | `QuantumModularTowerEnergy.lean` |
| `MathlibExt.QuantumOctetExchange` | `QuantumOctetExchange.lean` |
| `MathlibExt.QuantumOctetVertex` | `QuantumOctetVertex.lean` |
| `MathlibExt.QuantumPlaneIrreducible` | `QuantumPlaneIrreducible.lean` |
| `MathlibExt.QuantumPlaneKoszul` | `QuantumPlaneKoszul.lean` |
| `MathlibExt.QuantumPlaneNoetherian` | `QuantumPlaneNoetherian.lean` |
| `MathlibExt.QuantumPlaneOpposite` | `QuantumPlaneOpposite.lean` |
| `MathlibExt.QuantumPlanePBW` | `QuantumPlanePBW.lean` |
| `MathlibExt.QuantumSimplicity` | `QuantumSimplicity.lean` |
| `MathlibExt.QuantumSLTwoNoetherian` | `QuantumSLTwoNoetherian.lean` |
| `MathlibExt.QuantumSpaceNoetherian` | `QuantumSpaceNoetherian.lean` |
| `MathlibExt.QuantumStrings` | `QuantumStrings.lean` |
| `MathlibExt.QuantumTensorRule` | `QuantumTensorRule.lean` |
| `MathlibExt.QuantumThreeStrands` | `QuantumThreeStrands.lean` |
| `MathlibExt.QuantumTorus` | `QuantumTorus.lean` |
| `MathlibExt.QuantumTorusLocalization` | `QuantumTorusLocalization.lean` |
| `MathlibExt.QuantumVectorModule` | `QuantumVectorModule.lean` |
| `MathlibExt.QuantumWeightCounting` | `QuantumWeightCounting.lean` |
| `MathlibExt.QuantumWeightDual` | `QuantumWeightDual.lean` |
| `MathlibExt.QuantumWeightIntertwiner` | `QuantumWeightIntertwiner.lean` |
| `MathlibExt.QuantumWeightInvariant` | `QuantumWeightInvariant.lean` |
| `MathlibExt.QuantumWeightModule` | `QuantumWeightModule.lean` |
| `MathlibExt.QuantumWeightMultiplicity` | `QuantumWeightMultiplicity.lean` |
| `MathlibExt.QuantumWeightQuotient` | `QuantumWeightQuotient.lean` |
| `MathlibExt.QuantumWeightReducibility` | `QuantumWeightReducibility.lean` |
| `MathlibExt.QuantumWeightRelabel` | `QuantumWeightRelabel.lean` |
| `MathlibExt.QuantumWeightSplitting` | `QuantumWeightSplitting.lean` |
| `MathlibExt.QuantumWeightStability` | `QuantumWeightStability.lean` |
| `MathlibExt.QuantumWeightTensor` | `QuantumWeightTensor.lean` |
| `MathlibExt.QuasitriangularYangBaxter` | `QuasitriangularYangBaxter.lean` |
| `MathlibExt.RangeComplement` | `RangeComplement.lean` |
| `MathlibExt.RankMinor` | `RankMinor.lean` |
| `MathlibExt.RankTwoCrossing` | `RankTwoCrossing.lean` |
| `MathlibExt.RankTwoPairing` | `RankTwoPairing.lean` |
| `MathlibExt.RationalConvexHull` | `RationalConvexHull.lean` |
| `MathlibExt.RationalHomologyDescent` | `RationalHomologyDescent.lean` |
| `MathlibExt.RationalHurewicz` | `RationalHurewicz.lean` |
| `MathlibExt.RationalKFractionField` | `RationalKFractionField.lean` |
| `MathlibExt.RationalKGroup` | `RationalKGroup.lean` |
| `MathlibExt.RationalKIndecomposable` | `RationalKIndecomposable.lean` |
| `MathlibExt.RationalKProduct` | `RationalKProduct.lean` |
| `MathlibExt.RealKernelOperator` | `RealKernelOperator.lean` |
| `MathlibExt.RealRingHom` | `RealRingHom.lean` |
| `MathlibExt.ReebMachine` | `ReebMachine.lean` |
| `MathlibExt.ReebResidue` | `ReebResidue.lean` |
| `MathlibExt.ReebReturnMap` | `ReebReturnMap.lean` |
| `MathlibExt.ReebSphere` | `ReebSphere.lean` |
| `MathlibExt.ReebSpherePerturbed` | `ReebSpherePerturbed.lean` |
| `MathlibExt.ReebTuring` | `ReebTuring.lean` |
| `MathlibExt.ReebVector` | `ReebVector.lean` |
| `MathlibExt.RegTraceGram` | `RegTraceGram.lean` |
| `MathlibExt.RegTraceGramBasisChange` | `RegTraceGramBasisChange.lean` |
| `MathlibExt.RegTraceGramNondegenerate` | `RegTraceGramNondegenerate.lean` |
| `MathlibExt.RegTraceGramProduct` | `RegTraceGramProduct.lean` |
| `MathlibExt.RegTraceMatrix` | `RegTraceMatrix.lean` |
| `MathlibExt.RegularHom` | `RegularHom.lean` |
| `MathlibExt.RegularQuotient` | `RegularQuotient.lean` |
| `MathlibExt.RegularRank` | `RegularRank.lean` |
| `MathlibExt.RegularRootOfUnity` | `RegularRootOfUnity.lean` |
| `MathlibExt.RelativeChains` | `RelativeChains.lean` |
| `MathlibExt.RelativeCycleLift` | `RelativeCycleLift.lean` |
| `MathlibExt.RelativeCycles` | `RelativeCycles.lean` |
| `MathlibExt.RelativeMayerVietoris` | `RelativeMayerVietoris.lean` |
| `MathlibExt.RepExactSequence` | `RepExactSequence.lean` |
| `MathlibExt.RepresentationCharacter` | `RepresentationCharacter.lean` |
| `MathlibExt.ResolutionCocycle` | `ResolutionCocycle.lean` |
| `MathlibExt.ResolutionComparison` | `ResolutionComparison.lean` |
| `MathlibExt.ResolutionHomology` | `ResolutionHomology.lean` |
| `MathlibExt.RetractEndomorphisms` | `RetractEndomorphisms.lean` |
| `MathlibExt.ReversibleChainPotential` | `ReversibleChainPotential.lean` |
| `MathlibExt.ReversibleTapeMachine` | `ReversibleTapeMachine.lean` |
| `MathlibExt.Ribbon` | `Ribbon.lean` |
| `MathlibExt.RibbonClosure` | `RibbonClosure.lean` |
| `MathlibExt.RibbonGenusDimension` | `RibbonGenusDimension.lean` |
| `MathlibExt.RibbonHomRank` | `RibbonHomRank.lean` |
| `MathlibExt.RibbonHopfLink` | `RibbonHopfLink.lean` |
| `MathlibExt.RibbonModular` | `RibbonModular.lean` |
| `MathlibExt.RibbonModularRelations` | `RibbonModularRelations.lean` |
| `MathlibExt.RibbonPartialTrace` | `RibbonPartialTrace.lean` |
| `MathlibExt.RibbonScaledTwist` | `RibbonScaledTwist.lean` |
| `MathlibExt.RibbonSelfBraiding` | `RibbonSelfBraiding.lean` |
| `MathlibExt.RibbonStrandCircle` | `RibbonStrandCircle.lean` |
| `MathlibExt.RibbonTrace` | `RibbonTrace.lean` |
| `MathlibExt.RibbonVerlinde` | `RibbonVerlinde.lean` |
| `MathlibExt.RiemannHurwitzCount` | `RiemannHurwitzCount.lean` |
| `MathlibExt.RiemannRochRationalAndGlobalResidueZero` | `RiemannRochRationalAndGlobalResidueZero.lean` |
| `MathlibExt.RightDualIsoUnique` | `RightDualIsoUnique.lean` |
| `MathlibExt.RigidTensorDual` | `RigidTensorDual.lean` |
| `MathlibExt.RingConLiftAlgHom` | `RingConLiftAlgHom.lean` |
| `MathlibExt.RingInversePos` | `RingInversePos.lean` |
| `MathlibExt.RingInverseSupport` | `RingInverseSupport.lean` |
| `MathlibExt.RootLatticeGrowthA` | `RootLatticeGrowthA.lean` |
| `MathlibExt.RootOfUnityRealPart` | `RootOfUnityRealPart.lean` |
| `MathlibExt.RootsOfUnityProduct` | `RootsOfUnityProduct.lean` |
| `MathlibExt.RothAlgebraicInteger` | `RothAlgebraicInteger.lean` |
| `MathlibExt.RothAssembly` | `RothAssembly.lean` |
| `MathlibExt.RothAuxiliaryConstruction` | `RothAuxiliaryConstruction.lean` |
| `MathlibExt.RothAuxiliaryPolynomial` | `RothAuxiliaryPolynomial.lean` |
| `MathlibExt.RothBaseCase` | `RothBaseCase.lean` |
| `MathlibExt.RothGammaProducer` | `RothGammaProducer.lean` |
| `MathlibExt.RothHeightBound` | `RothHeightBound.lean` |
| `MathlibExt.RothHouseBound` | `RothHouseBound.lean` |
| `MathlibExt.RothIndex` | `RothIndex.lean` |
| `MathlibExt.RothInductionHypothesis` | `RothInductionHypothesis.lean` |
| `MathlibExt.RothInductionStep` | `RothInductionStep.lean` |
| `MathlibExt.RothLemmaStatement` | `RothLemmaStatement.lean` |
| `MathlibExt.RothOperatorFamily` | `RothOperatorFamily.lean` |
| `MathlibExt.RothRationalIndex` | `RothRationalIndex.lean` |
| `MathlibExt.RothRealLadder` | `RothRealLadder.lean` |
| `MathlibExt.RothRecursionArith` | `RothRecursionArith.lean` |
| `MathlibExt.RothSelection` | `RothSelection.lean` |
| `MathlibExt.RothTaylorBound` | `RothTaylorBound.lean` |
| `MathlibExt.RothVariableSplit` | `RothVariableSplit.lean` |
| `MathlibExt.RowCapObstruction` | `RowCapObstruction.lean` |
| `MathlibExt.RSZIsoformalInterface` | `RSZIsoformalInterface.lean` |
| `MathlibExt.RSZIsoformalInterfaceInstances` | `RSZIsoformalInterfaceInstances.lean` |
| `MathlibExt.SaturatedReduction` | `SaturatedReduction.lean` |
| `MathlibExt.SchenstedCascadeRightInverse` | `SchenstedCascadeRightInverse.lean` |
| `MathlibExt.SchenstedDescent` | `SchenstedDescent.lean` |
| `MathlibExt.SchenstedGrowth` | `SchenstedGrowth.lean` |
| `MathlibExt.SchenstedInsertion` | `SchenstedInsertion.lean` |
| `MathlibExt.SchenstedReadback` | `SchenstedReadback.lean` |
| `MathlibExt.SchenstedReadbackFold` | `SchenstedReadbackFold.lean` |
| `MathlibExt.SchenstedRecording` | `SchenstedRecording.lean` |
| `MathlibExt.SchenstedRecordingIndex` | `SchenstedRecordingIndex.lean` |
| `MathlibExt.SchenstedRestrict` | `SchenstedRestrict.lean` |
| `MathlibExt.SchenstedReverseCascade` | `SchenstedReverseCascade.lean` |
| `MathlibExt.SchenstedReverseRow` | `SchenstedReverseRow.lean` |
| `MathlibExt.SchenstedReverseRowIndex` | `SchenstedReverseRowIndex.lean` |
| `MathlibExt.SchenstedRowRightInverse` | `SchenstedRowRightInverse.lean` |
| `MathlibExt.SchenstedRSKInjective` | `SchenstedRSKInjective.lean` |
| `MathlibExt.SchenstedSymmetry` | `SchenstedSymmetry.lean` |
| `MathlibExt.SchenstedUninsertInvariants` | `SchenstedUninsertInvariants.lean` |
| `MathlibExt.SchenstedWordRecovery` | `SchenstedWordRecovery.lean` |
| `MathlibExt.SchlafliAlgebra` | `SchlafliAlgebra.lean` |
| `MathlibExt.SeifertVanKampen` | `SeifertVanKampen.lean` |
| `MathlibExt.SelfDualSES` | `SelfDualSES.lean` |
| `MathlibExt.SemilinearActionCenter` | `SemilinearActionCenter.lean` |
| `MathlibExt.SemilinearSemisimple` | `SemilinearSemisimple.lean` |
| `MathlibExt.SeparatedGauss` | `SeparatedGauss.lean` |
| `MathlibExt.SeparatedHeight` | `SeparatedHeight.lean` |
| `MathlibExt.SeparatedIndex` | `SeparatedIndex.lean` |
| `MathlibExt.SeparatedRepresentation` | `SeparatedRepresentation.lean` |
| `MathlibExt.SeparatedWronskian` | `SeparatedWronskian.lean` |
| `MathlibExt.SerreCriticalRing` | `SerreCriticalRing.lean` |
| `MathlibExt.SetAction` | `SetAction.lean` |
| `MathlibExt.SheafCohomologyVanishing` | `SheafCohomologyVanishing.lean` |
| `MathlibExt.ShiftedIntegerProducts` | `ShiftedIntegerProducts.lean` |
| `MathlibExt.ShiftRecurrence` | `ShiftRecurrence.lean` |
| `MathlibExt.SiegelSetGL` | `SiegelSetGL.lean` |
| `MathlibExt.SiegelUpperHalfSpace` | `SiegelUpperHalfSpace.lean` |
| `MathlibExt.Sigma235FalseThetaExponent` | `Sigma235FalseThetaExponent.lean` |
| `MathlibExt.SignedMatching` | `SignedMatching.lean` |
| `MathlibExt.SignedMonomialBasis` | `SignedMonomialBasis.lean` |
| `MathlibExt.SignedMonomialSeries` | `SignedMonomialSeries.lean` |
| `MathlibExt.SignFlipResidue` | `SignFlipResidue.lean` |
| `MathlibExt.SignProdComm` | `SignProdComm.lean` |
| `MathlibExt.SimplexCoordinates` | `SimplexCoordinates.lean` |
| `MathlibExt.SimplexLift` | `SimplexLift.lean` |
| `MathlibExt.SimplexQEhrhartSeries` | `SimplexQEhrhartSeries.lean` |
| `MathlibExt.SimplicialAttach` | `SimplicialAttach.lean` |
| `MathlibExt.SimplicialChains` | `SimplicialChains.lean` |
| `MathlibExt.SimplicialHodgeLaplacian` | `SimplicialHodgeLaplacian.lean` |
| `MathlibExt.SimplicialHomotopyChain` | `SimplicialHomotopyChain.lean` |
| `MathlibExt.SimplicialModuleHomology` | `SimplicialModuleHomology.lean` |
| `MathlibExt.SimplicialModuleHurewicz` | `SimplicialModuleHurewicz.lean` |
| `MathlibExt.SimplyConnectedCocycle` | `SimplyConnectedCocycle.lean` |
| `MathlibExt.SingleLinkHolonomy` | `SingleLinkHolonomy.lean` |
| `MathlibExt.SingularBaseChange` | `SingularBaseChange.lean` |
| `MathlibExt.SingularChains` | `SingularChains.lean` |
| `MathlibExt.SingularHomotopyInvariance` | `SingularHomotopyInvariance.lean` |
| `MathlibExt.SingularNaturality` | `SingularNaturality.lean` |
| `MathlibExt.SingularPairs` | `SingularPairs.lean` |
| `MathlibExt.SingularSet` | `SingularSet.lean` |
| `MathlibExt.SingularSphere` | `SingularSphere.lean` |
| `MathlibExt.SingularSphereBase` | `SingularSphereBase.lean` |
| `MathlibExt.SingularSubdivision` | `SingularSubdivision.lean` |
| `MathlibExt.SkewMonomialNoetherian` | `SkewMonomialNoetherian.lean` |
| `MathlibExt.SL2BinaryForms` | `SL2BinaryForms.lean` |
| `MathlibExt.SL2ChebyshevTrace` | `SL2ChebyshevTrace.lean` |
| `MathlibExt.Sl2Classification` | `Sl2Classification.lean` |
| `MathlibExt.Sl2LieClebschGordan` | `Sl2LieClebschGordan.lean` |
| `MathlibExt.SL2GroupClebschGordan` | `SL2GroupClebschGordan.lean` |
| `MathlibExt.Sl2HighestWeight` | `Sl2HighestWeight.lean` |
| `MathlibExt.Sl2Modules` | `Sl2Modules.lean` |
| `MathlibExt.Sl2SymSquareSpinOne` | `Sl2SymSquareSpinOne.lean` |
| `MathlibExt.SL2UnitaryIrreducible` | `SL2UnitaryIrreducible.lean` |
| `MathlibExt.Sl2WeightBound` | `Sl2WeightBound.lean` |
| `MathlibExt.Sl2WeightDecomposition` | `Sl2WeightDecomposition.lean` |
| `MathlibExt.SL2ZPositiveWords` | `SL2ZPositiveWords.lean` |
| `MathlibExt.SL2ZPresentation` | `SL2ZPresentation.lean` |
| `MathlibExt.SlicePerturbation` | `SlicePerturbation.lean` |
| `MathlibExt.SlotFockTrace` | `SlotFockTrace.lean` |
| `MathlibExt.SlotLevelSkewExterior` | `SlotLevelSkewExterior.lean` |
| `MathlibExt.SLTwoEntries` | `SLTwoEntries.lean` |
| `MathlibExt.SlTwoTripleComplement` | `SlTwoTripleComplement.lean` |
| `MathlibExt.SlTwoTripleDimensionSeven` | `SlTwoTripleDimensionSeven.lean` |
| `MathlibExt.SlTwoTripleDimensionSix` | `SlTwoTripleDimensionSix.lean` |
| `MathlibExt.SlTwoTripleExists` | `SlTwoTripleExists.lean` |
| `MathlibExt.SlTwoTripleMorozov` | `SlTwoTripleMorozov.lean` |
| `MathlibExt.SlTwoTripleRoot` | `SlTwoTripleRoot.lean` |
| `MathlibExt.SlTwoTripleSum` | `SlTwoTripleSum.lean` |
| `MathlibExt.SlTwoTripleWeightTwo` | `SlTwoTripleWeightTwo.lean` |
| `MathlibExt.SmallCentredSimplex` | `SmallCentredSimplex.lean` |
| `MathlibExt.SmallChainsRetraction` | `SmallChainsRetraction.lean` |
| `MathlibExt.SmallSingularChains` | `SmallSingularChains.lean` |
| `MathlibExt.SmoothnessOrder` | `SmoothnessOrder.lean` |
| `MathlibExt.SolutionTorsor` | `SolutionTorsor.lean` |
| `MathlibExt.SolutionTorsorMathlib` | `SolutionTorsorMathlib.lean` |
| `MathlibExt.SpectralAsymmetry` | `SpectralAsymmetry.lean` |
| `MathlibExt.SpectralAsymmetryNeg` | `SpectralAsymmetryNeg.lean` |
| `MathlibExt.SpectralCollapseCriteria` | `SpectralCollapseCriteria.lean` |
| `MathlibExt.SpectralSequence` | `SpectralSequence.lean` |
| `MathlibExt.SphereFaceCount` | `SphereFaceCount.lean` |
| `MathlibExt.SpinLabelsClassification` | `SpinLabelsClassification.lean` |
| `MathlibExt.SplayPoisson` | `SplayPoisson.lean` |
| `MathlibExt.SplitAlgebraInvolution` | `SplitAlgebraInvolution.lean` |
| `MathlibExt.SplitAlgebraPairing` | `SplitAlgebraPairing.lean` |
| `MathlibExt.SplitBicommutant` | `SplitBicommutant.lean` |
| `MathlibExt.SplitChains` | `SplitChains.lean` |
| `MathlibExt.SplitFrames` | `SplitFrames.lean` |
| `MathlibExt.SplitIsotypic` | `SplitIsotypic.lean` |
| `MathlibExt.SplitRestriction` | `SplitRestriction.lean` |
| `MathlibExt.SplitSphereCover` | `SplitSphereCover.lean` |
| `MathlibExt.SplitSphereEssential` | `SplitSphereEssential.lean` |
| `MathlibExt.SquarefreeDiscriminant` | `SquarefreeDiscriminant.lean` |
| `MathlibExt.SquareNearlyKahler` | `SquareNearlyKahler.lean` |
| `MathlibExt.SquareZeroCommuting` | `SquareZeroCommuting.lean` |
| `MathlibExt.StableBlochMap` | `StableBlochMap.lean` |
| `MathlibExt.StableGLBaseChange` | `StableGLBaseChange.lean` |
| `MathlibExt.StableGLFunctor` | `StableGLFunctor.lean` |
| `MathlibExt.StableProjection` | `StableProjection.lean` |
| `MathlibExt.StableRangeFrames` | `StableRangeFrames.lean` |
| `MathlibExt.StableRankCyclotomic` | `StableRankCyclotomic.lean` |
| `MathlibExt.StableRankStability` | `StableRankStability.lean` |
| `MathlibExt.StableSequence` | `StableSequence.lean` |
| `MathlibExt.StableSubmodule` | `StableSubmodule.lean` |
| `MathlibExt.StablyFreeCancel` | `StablyFreeCancel.lean` |
| `MathlibExt.StablyFreeRankOne` | `StablyFreeRankOne.lean` |
| `MathlibExt.StackGerbe` | `StackGerbe.lean` |
| `MathlibExt.StackGerbeCentralExtensionTheorem417` | `StackGerbeCentralExtensionTheorem417.lean` |
| `MathlibExt.StandardForm` | `StandardForm.lean` |
| `MathlibExt.StandardFormValue` | `StandardFormValue.lean` |
| `MathlibExt.StandardModelStrands` | `StandardModelStrands.lean` |
| `MathlibExt.StarConvexRay` | `StarConvexRay.lean` |
| `MathlibExt.StarGramSchmidt` | `StarGramSchmidt.lean` |
| `MathlibExt.StarGramSchmidtTriangular` | `StarGramSchmidtTriangular.lean` |
| `MathlibExt.StaticEnergyQuadraticAction` | `StaticEnergyQuadraticAction.lean` |
| `MathlibExt.StephensonZhang` | `StephensonZhang.lean` |
| `MathlibExt.StereographicAlgebra` | `StereographicAlgebra.lean` |
| `MathlibExt.StereographicCaps` | `StereographicCaps.lean` |
| `MathlibExt.StickelbergerCongruence` | `StickelbergerCongruence.lean` |
| `MathlibExt.StickelbergerLeadingTerm` | `StickelbergerLeadingTerm.lean` |
| `MathlibExt.StrandAntisymmetriser` | `StrandAntisymmetriser.lean` |
| `MathlibExt.StrandCategory` | `StrandCategory.lean` |
| `MathlibExt.StrandDimension` | `StrandDimension.lean` |
| `MathlibExt.StrandDuality` | `StrandDuality.lean` |
| `MathlibExt.StrandMoves` | `StrandMoves.lean` |
| `MathlibExt.StrandRootOfQ` | `StrandRootOfQ.lean` |
| `MathlibExt.StrandsJoined` | `StrandsJoined.lean` |
| `MathlibExt.StrandsSplit` | `StrandsSplit.lean` |
| `MathlibExt.StrandsSplitSimple` | `StrandsSplitSimple.lean` |
| `MathlibExt.StrandTowerTrace` | `StrandTowerTrace.lean` |
| `MathlibExt.StrandWords` | `StrandWords.lean` |
| `MathlibExt.StrangeSumRootOfUnity` | `StrangeSumRootOfUnity.lean` |
| `MathlibExt.StripRecursion` | `StripRecursion.lean` |
| `MathlibExt.SubcomplexChains` | `SubcomplexChains.lean` |
| `MathlibExt.SubdivisionCone` | `SubdivisionCone.lean` |
| `MathlibExt.SubdivisionDetection` | `SubdivisionDetection.lean` |
| `MathlibExt.SubgroupsS5` | `SubgroupsS5.lean` |
| `MathlibExt.SubspaceExcision` | `SubspaceExcision.lean` |
| `MathlibExt.SurfaceGroupCocycles` | `SurfaceGroupCocycles.lean` |
| `MathlibExt.SuslinTheorem` | `SuslinTheorem.lean` |
| `MathlibExt.SymmetricCasimir` | `SymmetricCasimir.lean` |
| `MathlibExt.SymmetricDifferentials` | `SymmetricDifferentials.lean` |
| `MathlibExt.SymmetricGroupPoincare` | `SymmetricGroupPoincare.lean` |
| `MathlibExt.SymplecticLefschetz` | `SymplecticLefschetz.lean` |
| `MathlibExt.SymSquareGate` | `SymSquareGate.lean` |
| `MathlibExt.SymSquareInvariantForm` | `SymSquareInvariantForm.lean` |
| `MathlibExt.TangentAlgebraTruncation` | `TangentAlgebraTruncation.lean` |
| `MathlibExt.TangentBundleFibre` | `TangentBundleFibre.lean` |
| `MathlibExt.TangentComonad` | `TangentComonad.lean` |
| `MathlibExt.TangentGroupFunctorial` | `TangentGroupFunctorial.lean` |
| `MathlibExt.TangentGroupSemidirect` | `TangentGroupSemidirect.lean` |
| `MathlibExt.TangentHopfAlgebra` | `TangentHopfAlgebra.lean` |
| `MathlibExt.TangentHopfIntegral` | `TangentHopfIntegral.lean` |
| `MathlibExt.TangentSimplicial` | `TangentSimplicial.lean` |
| `MathlibExt.TangentTowerEvaluation` | `TangentTowerEvaluation.lean` |
| `MathlibExt.TannakaCoendOneObject` | `TannakaCoendOneObject.lean` |
| `MathlibExt.TannakaCriterion` | `TannakaCriterion.lean` |
| `MathlibExt.TannakaEquivalence` | `TannakaEquivalence.lean` |
| `MathlibExt.TannakaFibreFunctor` | `TannakaFibreFunctor.lean` |
| `MathlibExt.TannakaKrein` | `TannakaKrein.lean` |
| `MathlibExt.TannakaMonoidal` | `TannakaMonoidal.lean` |
| `MathlibExt.TannakaUniversal` | `TannakaUniversal.lean` |
| `MathlibExt.TannakianTorsorStatement` | `TannakianTorsorStatement.lean` |
| `MathlibExt.TapeBlocks` | `TapeBlocks.lean` |
| `MathlibExt.TateLocalFiniteFourier` | `TateLocalFiniteFourier.lean` |
| `MathlibExt.TauRhoHodgeLiftInterface` | `TauRhoHodgeLiftInterface.lean` |
| `MathlibExt.TeichmullerLift` | `TeichmullerLift.lean` |
| `MathlibExt.TemperleyLiebTwoTwoIdempotent` | `TemperleyLiebTwoTwoIdempotent.lean` |
| `MathlibExt.TensorBialgebra` | `TensorBialgebra.lean` |
| `MathlibExt.TensorChannelLegs` | `TensorChannelLegs.lean` |
| `MathlibExt.TensorEigenvalueSum` | `TensorEigenvalueSum.lean` |
| `MathlibExt.TensorGL` | `TensorGL.lean` |
| `MathlibExt.TensorSquareScalar` | `TensorSquareScalar.lean` |
| `MathlibExt.TensorTraceCharacter` | `TensorTraceCharacter.lean` |
| `MathlibExt.TetrahedronFold` | `TetrahedronFold.lean` |
| `MathlibExt.TetrahedronLengths` | `TetrahedronLengths.lean` |
| `MathlibExt.ThetaCharacteristicCount` | `ThetaCharacteristicCount.lean` |
| `MathlibExt.ThreeSymmetric` | `ThreeSymmetric.lean` |
| `MathlibExt.ThreeSymmetricAdapted` | `ThreeSymmetricAdapted.lean` |
| `MathlibExt.ThreeSymmetricCircle` | `ThreeSymmetricCircle.lean` |
| `MathlibExt.ThreeSymmetricClassification` | `ThreeSymmetricClassification.lean` |
| `MathlibExt.ThreeSymmetricClosedForm` | `ThreeSymmetricClosedForm.lean` |
| `MathlibExt.ThreeSymmetricCommutant` | `ThreeSymmetricCommutant.lean` |
| `MathlibExt.ThreeSymmetricCompactSeven` | `ThreeSymmetricCompactSeven.lean` |
| `MathlibExt.ThreeSymmetricCompactSix` | `ThreeSymmetricCompactSix.lean` |
| `MathlibExt.ThreeSymmetricComplement` | `ThreeSymmetricComplement.lean` |
| `MathlibExt.ThreeSymmetricComplex` | `ThreeSymmetricComplex.lean` |
| `MathlibExt.ThreeSymmetricComplexify` | `ThreeSymmetricComplexify.lean` |
| `MathlibExt.ThreeSymmetricDerivation` | `ThreeSymmetricDerivation.lean` |
| `MathlibExt.ThreeSymmetricEinstein` | `ThreeSymmetricEinstein.lean` |
| `MathlibExt.ThreeSymmetricFrame` | `ThreeSymmetricFrame.lean` |
| `MathlibExt.ThreeSymmetricG2` | `ThreeSymmetricG2.lean` |
| `MathlibExt.ThreeSymmetricIdentification` | `ThreeSymmetricIdentification.lean` |
| `MathlibExt.ThreeSymmetricIsotropy` | `ThreeSymmetricIsotropy.lean` |
| `MathlibExt.ThreeSymmetricIsotropyCircle` | `ThreeSymmetricIsotropyCircle.lean` |
| `MathlibExt.ThreeSymmetricJet` | `ThreeSymmetricJet.lean` |
| `MathlibExt.ThreeSymmetricLedgerObataUnique` | `ThreeSymmetricLedgerObataUnique.lean` |
| `MathlibExt.ThreeSymmetricLeftInvariant` | `ThreeSymmetricLeftInvariant.lean` |
| `MathlibExt.ThreeSymmetricModelFlag` | `ThreeSymmetricModelFlag.lean` |
| `MathlibExt.ThreeSymmetricModels` | `ThreeSymmetricModels.lean` |
| `MathlibExt.ThreeSymmetricModelTwistor` | `ThreeSymmetricModelTwistor.lean` |
| `MathlibExt.ThreeSymmetricNoCompact` | `ThreeSymmetricNoCompact.lean` |
| `MathlibExt.ThreeSymmetricOctonion` | `ThreeSymmetricOctonion.lean` |
| `MathlibExt.ThreeSymmetricPair` | `ThreeSymmetricPair.lean` |
| `MathlibExt.ThreeSymmetricPerfectSeven` | `ThreeSymmetricPerfectSeven.lean` |
| `MathlibExt.ThreeSymmetricRankTwo` | `ThreeSymmetricRankTwo.lean` |
| `MathlibExt.ThreeSymmetricReductive` | `ThreeSymmetricReductive.lean` |
| `MathlibExt.ThreeSymmetricRicci` | `ThreeSymmetricRicci.lean` |
| `MathlibExt.ThreeSymmetricRightEnd` | `ThreeSymmetricRightEnd.lean` |
| `MathlibExt.ThreeSymmetricRotationForm` | `ThreeSymmetricRotationForm.lean` |
| `MathlibExt.ThreeSymmetricSchur` | `ThreeSymmetricSchur.lean` |
| `MathlibExt.ThreeSymmetricSkew` | `ThreeSymmetricSkew.lean` |
| `MathlibExt.ThreeSymmetricSo3` | `ThreeSymmetricSo3.lean` |
| `MathlibExt.ThreeSymmetricSphere` | `ThreeSymmetricSphere.lean` |
| `MathlibExt.ThreeSymmetricSphereProduct` | `ThreeSymmetricSphereProduct.lean` |
| `MathlibExt.ThreeSymmetricSphereUnique` | `ThreeSymmetricSphereUnique.lean` |
| `MathlibExt.ThreeSymmetricStandardForm` | `ThreeSymmetricStandardForm.lean` |
| `MathlibExt.ThreeSymmetricSu2` | `ThreeSymmetricSu2.lean` |
| `MathlibExt.ThreeSymmetricSu2Jacobi` | `ThreeSymmetricSu2Jacobi.lean` |
| `MathlibExt.ThreeSymmetricSu3` | `ThreeSymmetricSu3.lean` |
| `MathlibExt.ThreeSymmetricSu3List` | `ThreeSymmetricSu3List.lean` |
| `MathlibExt.ThreeSymmetricSubalgebra` | `ThreeSymmetricSubalgebra.lean` |
| `MathlibExt.ThreeSymmetricSymmetryAlgebra` | `ThreeSymmetricSymmetryAlgebra.lean` |
| `MathlibExt.ThreeSymmetricTorsion` | `ThreeSymmetricTorsion.lean` |
| `MathlibExt.ThreeSymmetricTorusCurvature` | `ThreeSymmetricTorusCurvature.lean` |
| `MathlibExt.ThreeSymmetricTwistorUnique` | `ThreeSymmetricTwistorUnique.lean` |
| `MathlibExt.ThreeSymmetricUnique` | `ThreeSymmetricUnique.lean` |
| `MathlibExt.ThreeTermForm` | `ThreeTermForm.lean` |
| `MathlibExt.TiltDerivativeCovariance` | `TiltDerivativeCovariance.lean` |
| `MathlibExt.TimeCommutator` | `TimeCommutator.lean` |
| `MathlibExt.TimeDifference` | `TimeDifference.lean` |
| `MathlibExt.TimeSlots` | `TimeSlots.lean` |
| `MathlibExt.TimeSymmetricPairing` | `TimeSymmetricPairing.lean` |
| `MathlibExt.TopologicalSimplexMaps` | `TopologicalSimplexMaps.lean` |
| `MathlibExt.TorsionFreeCoordinates` | `TorsionFreeCoordinates.lean` |
| `MathlibExt.TorsionFreeDependence` | `TorsionFreeDependence.lean` |
| `MathlibExt.TorsionGeneratedToTorsionFree` | `TorsionGeneratedToTorsionFree.lean` |
| `MathlibExt.TorsionIso` | `TorsionIso.lean` |
| `MathlibExt.TorsionQuotient` | `TorsionQuotient.lean` |
| `MathlibExt.TorsorClassification` | `TorsorClassification.lean` |
| `MathlibExt.TorsorDescent` | `TorsorDescent.lean` |
| `MathlibExt.TorsorLift` | `TorsorLift.lean` |
| `MathlibExt.TorsorObstruction` | `TorsorObstruction.lean` |
| `MathlibExt.TorusBraidChains` | `TorusBraidChains.lean` |
| `MathlibExt.TorusEndomorphism` | `TorusEndomorphism.lean` |
| `MathlibExt.TorusGaugeCounterexample` | `TorusGaugeCounterexample.lean` |
| `MathlibExt.TorusRegion` | `TorusRegion.lean` |
| `MathlibExt.TowerColimitStates` | `TowerColimitStates.lean` |
| `MathlibExt.TowerMittagLeffler` | `TowerMittagLeffler.lean` |
| `MathlibExt.TraceDeterminant` | `TraceDeterminant.lean` |
| `MathlibExt.TraceFormSemisimple` | `TraceFormSemisimple.lean` |
| `MathlibExt.TraceIsWeighted` | `TraceIsWeighted.lean` |
| `MathlibExt.TraceLeDim` | `TraceLeDim.lean` |
| `MathlibExt.TraceNilpotent` | `TraceNilpotent.lean` |
| `MathlibExt.TraceNullBlock` | `TraceNullBlock.lean` |
| `MathlibExt.TracePi` | `TracePi.lean` |
| `MathlibExt.TraceWeightsOfAlgEquiv` | `TraceWeightsOfAlgEquiv.lean` |
| `MathlibExt.TranscendentalAdjoint` | `TranscendentalAdjoint.lean` |
| `MathlibExt.TranscriptionFibreRankTwo` | `TranscriptionFibreRankTwo.lean` |
| `MathlibExt.TransitiveWeierstrassSignatures` | `TransitiveWeierstrassSignatures.lean` |
| `MathlibExt.TransvectionDet` | `TransvectionDet.lean` |
| `MathlibExt.TriangleGroupOrder420` | `TriangleGroupOrder420.lean` |
| `MathlibExt.TriangleGroupsOrder60And72` | `TriangleGroupsOrder60And72.lean` |
| `MathlibExt.TriangularBarBasis` | `TriangularBarBasis.lean` |
| `MathlibExt.TriangularBasis` | `TriangularBasis.lean` |
| `MathlibExt.TripleChains` | `TripleChains.lean` |
| `MathlibExt.TruncatedEdgeProduct` | `TruncatedEdgeProduct.lean` |
| `MathlibExt.TruncatedExpLog` | `TruncatedExpLog.lean` |
| `MathlibExt.TruncatedLog` | `TruncatedLog.lean` |
| `MathlibExt.TunnellCoefficients` | `TunnellCoefficients.lean` |
| `MathlibExt.TwistedCocycle` | `TwistedCocycle.lean` |
| `MathlibExt.TwistedDual` | `TwistedDual.lean` |
| `MathlibExt.TwistedNormEquivariantVanishing` | `TwistedNormEquivariantVanishing.lean` |
| `MathlibExt.TwistorFrame` | `TwistorFrame.lean` |
| `MathlibExt.TwistTensor` | `TwistTensor.lean` |
| `MathlibExt.TypeACasimir` | `TypeACasimir.lean` |
| `MathlibExt.UnimodularPairs` | `UnimodularPairs.lean` |
| `MathlibExt.UnimodularSequences` | `UnimodularSequences.lean` |
| `MathlibExt.UnitaryDesign` | `UnitaryDesign.lean` |
| `MathlibExt.UnitarySumNorm` | `UnitarySumNorm.lean` |
| `MathlibExt.UnitGtOneDichotomy` | `UnitGtOneDichotomy.lean` |
| `MathlibExt.UnitModulus` | `UnitModulus.lean` |
| `MathlibExt.UnitParticlePrincipalPart` | `UnitParticlePrincipalPart.lean` |
| `MathlibExt.UnitScalars` | `UnitScalars.lean` |
| `MathlibExt.UnitsExtend` | `UnitsExtend.lean` |
| `MathlibExt.UnitSpecialization` | `UnitSpecialization.lean` |
| `MathlibExt.UniversalFrame` | `UniversalFrame.lean` |
| `MathlibExt.UniversalUnit` | `UniversalUnit.lean` |
| `MathlibExt.UqMinus` | `UqMinus.lean` |
| `MathlibExt.UqMinusA2Noetherian` | `UqMinusA2Noetherian.lean` |
| `MathlibExt.UqMinusA2PBW` | `UqMinusA2PBW.lean` |
| `MathlibExt.UqPlusNoetherian` | `UqPlusNoetherian.lean` |
| `MathlibExt.UqPlusSerreUnit` | `UqPlusSerreUnit.lean` |
| `MathlibExt.UqPlusSl3Filtered` | `UqPlusSl3Filtered.lean` |
| `MathlibExt.UqRankTwoFibre` | `UqRankTwoFibre.lean` |
| `MathlibExt.UqSl2Classification` | `UqSl2Classification.lean` |
| `MathlibExt.UqSl2ClebschGordan` | `UqSl2ClebschGordan.lean` |
| `MathlibExt.UqSl2CompleteReducibility` | `UqSl2CompleteReducibility.lean` |
| `MathlibExt.UqSl2Modules` | `UqSl2Modules.lean` |
| `MathlibExt.UqSl2SpinOne` | `UqSl2SpinOne.lean` |
| `MathlibExt.UqSl2TensorHighestWeights` | `UqSl2TensorHighestWeights.lean` |
| `MathlibExt.UqSl2TensorInvariants` | `UqSl2TensorInvariants.lean` |
| `MathlibExt.UqSl2WeightStrings` | `UqSl2WeightStrings.lean` |
| `MathlibExt.UqSl3Noetherian` | `UqSl3Noetherian.lean` |
| `MathlibExt.UqSlNoetherian` | `UqSlNoetherian.lean` |
| `MathlibExt.UqSlRees` | `UqSlRees.lean` |
| `MathlibExt.VacuumAlgebra` | `VacuumAlgebra.lean` |
| `MathlibExt.VacuumAlgebraNoetherianIff` | `VacuumAlgebraNoetherianIff.lean` |
| `MathlibExt.VacuumAlgebraQuantumPlane` | `VacuumAlgebraQuantumPlane.lean` |
| `MathlibExt.VacuumAlgebraRankTwo` | `VacuumAlgebraRankTwo.lean` |
| `MathlibExt.VacuumLevelPolynomial` | `VacuumLevelPolynomial.lean` |
| `MathlibExt.VacuumSnake` | `VacuumSnake.lean` |
| `MathlibExt.ValuationOfRoots` | `ValuationOfRoots.lean` |
| `MathlibExt.VandermondeUpdateRatio` | `VandermondeUpdateRatio.lean` |
| `MathlibExt.VectorChains` | `VectorChains.lean` |
| `MathlibExt.VectorEigen` | `VectorEigen.lean` |
| `MathlibExt.VectorNerve` | `VectorNerve.lean` |
| `MathlibExt.VerticalConnection` | `VerticalConnection.lean` |
| `MathlibExt.VoltageCells` | `VoltageCells.lean` |
| `MathlibExt.VoltageCount` | `VoltageCount.lean` |
| `MathlibExt.VoltageGenus` | `VoltageGenus.lean` |
| `MathlibExt.VoltageGenusZero` | `VoltageGenusZero.lean` |
| `MathlibExt.VoltageGood` | `VoltageGood.lean` |
| `MathlibExt.VoltageJoin` | `VoltageJoin.lean` |
| `MathlibExt.VoltageLift` | `VoltageLift.lean` |
| `MathlibExt.VoltageMerge` | `VoltageMerge.lean` |
| `MathlibExt.VoltageMonodromy` | `VoltageMonodromy.lean` |
| `MathlibExt.VoltagePeel` | `VoltagePeel.lean` |
| `MathlibExt.VoltagePeelHit` | `VoltagePeelHit.lean` |
| `MathlibExt.VoltageReach` | `VoltageReach.lean` |
| `MathlibExt.VoltageRebase` | `VoltageRebase.lean` |
| `MathlibExt.VoltageRecover` | `VoltageRecover.lean` |
| `MathlibExt.VoltageRestrict` | `VoltageRestrict.lean` |
| `MathlibExt.VoltageRH` | `VoltageRH.lean` |
| `MathlibExt.VoltageSplit` | `VoltageSplit.lean` |
| `MathlibExt.VoltageStep` | `VoltageStep.lean` |
| `MathlibExt.VoltageTorus` | `VoltageTorus.lean` |
| `MathlibExt.VoltageTorusPeel` | `VoltageTorusPeel.lean` |
| `MathlibExt.VolumeFormAction` | `VolumeFormAction.lean` |
| `MathlibExt.VolumeFormActionChain` | `VolumeFormActionChain.lean` |
| `MathlibExt.VolumeFormChain` | `VolumeFormChain.lean` |
| `MathlibExt.VolumeFormGrowth` | `VolumeFormGrowth.lean` |
| `MathlibExt.VolumeFormRing` | `VolumeFormRing.lean` |
| `MathlibExt.VonStaudtClausen` | `VonStaudtClausen.lean` |
| `MathlibExt.VortexLinkTopology` | `VortexLinkTopology.lean` |
| `MathlibExt.WallCrossing` | `WallCrossing.lean` |
| `MathlibExt.WangSequence` | `WangSequence.lean` |
| `MathlibExt.WeakBialgebraCounit` | `WeakBialgebraCounit.lean` |
| `MathlibExt.WeightedChebyshev` | `WeightedChebyshev.lean` |
| `MathlibExt.WeightedProductBound` | `WeightedProductBound.lean` |
| `MathlibExt.WeightedTraceCasimir` | `WeightedTraceCasimir.lean` |
| `MathlibExt.WeightedTraceGram` | `WeightedTraceGram.lean` |
| `MathlibExt.WeightProjections` | `WeightProjections.lean` |
| `MathlibExt.WellCoordinatedLattice` | `WellCoordinatedLattice.lean` |
| `MathlibExt.WeylAlgebra` | `WeylAlgebra.lean` |
| `MathlibExt.WeylSimplicity` | `WeylSimplicity.lean` |
| `MathlibExt.WronskianHeight` | `WronskianHeight.lean` |
| `MathlibExt.WronskianIndex` | `WronskianIndex.lean` |
| `MathlibExt.YekutieliIntegration` | `YekutieliIntegration.lean` |
| `MathlibExt.ZBarParity` | `ZBarParity.lean` |
| `MathlibExt.ZetaFiniteAdelic` | `ZetaFiniteAdelic.lean` |
| `MathlibExt.ZetaInvolutionParity` | `ZetaInvolutionParity.lean` |
| `MathlibExt.ZetaTwoCusps` | `ZetaTwoCusps.lean` |
| `MathlibExt.AlgebraicComplexity.*` | `2 files` |
| `MathlibExt.AmenableCollapse.*` | `7 files` |
| `MathlibExt.AngleStructure.*` | `3 files` |
| `MathlibExt.AnnularSkein.*` | `4 files` |
| `MathlibExt.BirkhoffGuenther.*` | `3 files` |
| `MathlibExt.BostConnes.*` | `12 files` |
| `MathlibExt.BraidThreeDimThree.*` | `10 files` |
| `MathlibExt.BringResidueForm.*` | `2 files` |
| `MathlibExt.BringSchottkyCoefficients.*` | `5 files` |
| `MathlibExt.CasimirRoots.*` | `5 files` |
| `MathlibExt.CategoryTheory.*` | `13 files` |
| `MathlibExt.Cellular.*` | `2 files` |
| `MathlibExt.Cluster.*` | `22 files` |
| `MathlibExt.ColemanPolylog.*` | `2 files` |
| `MathlibExt.CompactQuantum.*` | `8 files` |
| `MathlibExt.CoxeterChamber.*` | `2 files` |
| `MathlibExt.CurveDifferential.*` | `4 files` |
| `MathlibExt.CurvePieces.*` | `6 files` |
| `MathlibExt.CuspChains.*` | `14 files` |
| `MathlibExt.DGBimodule.*` | `83 files` |
| `MathlibExt.DualQuasiBialgebra.*` | `20 files` |
| `MathlibExt.Electrical.*` | `105 files` |
| `MathlibExt.FibredGerbe.*` | `16 files` |
| `MathlibExt.FormalGaussian.*` | `4 files` |
| `MathlibExt.FreeLie.*` | `4 files` |
| `MathlibExt.FunctionField.*` | `3 files` |
| `MathlibExt.GarsiaProcesi.*` | `4 files` |
| `MathlibExt.GaussianComparison.*` | `12 files` |
| `MathlibExt.GrobnerShirshov.*` | `1 files` |
| `MathlibExt.HabiroKnot.*` | `6 files` |
| `MathlibExt.HodgeTheory.*` | `1 files` |
| `MathlibExt.HolonomyBraiding.*` | `7 files` |
| `MathlibExt.Hyperbolic.*` | `3 files` |
| `MathlibExt.HyperbolicReflection.*` | `2 files` |
| `MathlibExt.IharaBass.*` | `9 files` |
| `MathlibExt.KanComplex.*` | `20 files` |
| `MathlibExt.KashaevJones.*` | `18 files` |
| `MathlibExt.Kesten.*` | `1 files` |
| `MathlibExt.KleinIcosahedral.*` | `10 files` |
| `MathlibExt.KLR.*` | `19 files` |
| `MathlibExt.KZHolonomy.*` | `17 files` |
| `MathlibExt.LieCohomology.*` | `42 files` |
| `MathlibExt.LinearAlgebra.*` | `3 files` |
| `MathlibExt.LinkDiagram.*` | `6 files` |
| `MathlibExt.LRSymmetry.*` | `10 files` |
| `MathlibExt.MaximalChains.*` | `2 files` |
| `MathlibExt.MisraMiwa.*` | `18 files` |
| `MathlibExt.MixedInvariants.*` | `3 files` |
| `MathlibExt.ModifiedTrace.*` | `11 files` |
| `MathlibExt.ModularBranching.*` | `10 files` |
| `MathlibExt.OneLoopTorsion.*` | `12 files` |
| `MathlibExt.Order.*` | `1 files` |
| `MathlibExt.OrderedRing.*` | `1 files` |
| `MathlibExt.PadicPolylog.*` | `3 files` |
| `MathlibExt.PBWCrystal.*` | `41 files` |
| `MathlibExt.PimsnerPopa.*` | `6 files` |
| `MathlibExt.PoincareSphere.*` | `5 files` |
| `MathlibExt.Polylog.*` | `7 files` |
| `MathlibExt.PresentedMonoidal.*` | `5 files` |
| `MathlibExt.QAlien.*` | `3 files` |
| `MathlibExt.QBorel.*` | `1 files` |
| `MathlibExt.QBorelLevel.*` | `1 files` |
| `MathlibExt.QDifferenceModule.*` | `12 files` |
| `MathlibExt.QHolonomic.*` | `3 files` |
| `MathlibExt.QMat.*` | `17 files` |
| `MathlibExt.QMellin.*` | `2 files` |
| `MathlibExt.QuantumCasimir.*` | `34 files` |
| `MathlibExt.QuantumExterior.*` | `7 files` |
| `MathlibExt.QuantumKoszul.*` | `16 files` |
| `MathlibExt.QuantumLanglands.*` | `1 files` |
| `MathlibExt.QuantumSixJ.*` | `16 files` |
| `MathlibExt.QuantumSL2.*` | `19 files` |
| `MathlibExt.QuantumTensorSquare.*` | `6 files` |
| `MathlibExt.Rado.*` | `5 files` |
| `MathlibExt.RepresentationTheory.*` | `1 files` |
| `MathlibExt.ReversibleGates.*` | `6 files` |
| `MathlibExt.RigidDual.*` | `18 files` |
| `MathlibExt.RingTheory.*` | `0 files` |
| `MathlibExt.RootSystem.*` | `1 files` |
| `MathlibExt.SelbergRuelle.*` | `1 files` |
| `MathlibExt.Smearing.*` | `6 files` |
| `MathlibExt.Stickelberger.*` | `4 files` |
| `MathlibExt.StokesLie.*` | `2 files` |
| `MathlibExt.StraightDegree.*` | `8 files` |
| `MathlibExt.SurrealNumbers.*` | `6 files` |
| `MathlibExt.Tetrahedron.*` | `8 files` |
| `MathlibExt.TetrahedronIndex.*` | `4 files` |
| `MathlibExt.TiltingSl2.*` | `8 files` |
| `MathlibExt.Toric.*` | `5 files` |
| `MathlibExt.TorusJones.*` | `5 files` |
| `MathlibExt.TwistedGroupAlgebra.*` | `14 files` |
| `MathlibExt.TwistedTorsion.*` | `6 files` |
| `MathlibExt.WeightedGraph.*` | `5 files` |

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
| electron e⁻ | σ₀σ₁σ₀ ∈ B₃ | Hopf link T(2,2) | Ruled | [`def:electron-knot`](folio/quantum-observable-universe/particles-defined/electron-knot.md) |
| positron e⁺ | σ₀⁻¹σ₁⁻¹σ₀⁻¹ ∈ B₃ | Hopf link T(2,2), mirror image | Ruled | [`def:positron-knot`](folio/quantum-observable-universe/particles-defined/positron-knot.md) |
| muon μ⁻ | σ₀⁴σ₁⁻¹ ∈ B₃ | T(2,4) | Ruled | [`def:muon`](folio/quantum-observable-universe/particles-defined/muon.md) |
| tau lepton τ⁻ | σ₀⁶σ₁⁻¹ ∈ B₃ | T(2,6) | Ruled | [`def:tau-lepton`](folio/quantum-observable-universe/particles-defined/tau-lepton.md) |
| neutrino ν | σ₀ ∈ B₂ | unknot | Ruled | [`def:neutrino-knot`](folio/quantum-observable-universe/particles-defined/neutrino-knot.md) |
| antineutrino ν̄ | σ₀⁻¹ ∈ B₂ | unknot | Ruled | [`def:antineutrino-knot`](folio/quantum-observable-universe/particles-defined/antineutrino-knot.md) |
| photon γ | 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹ | — | Ruled | [`def:photon`](folio/quantum-observable-universe/particles-defined/photon.md) |
| W boson W⁺ | σ₀⁴ ∈ B₂ | T(2,4) | Conditional | [`def:w-boson`](folio/quantum-observable-universe/particles-defined/w-boson.md) |
| W⁻ boson | σ₀⁻⁴ ∈ B₂ | T(2,4), mirror image | Conditional | [`def:w-boson`](folio/quantum-observable-universe/particles-defined/w-boson.md) |
| Z boson | σ₀⁶ ∈ B₂ | T(2,6) | Conditional | [`def:z-boson`](folio/quantum-observable-universe/particles-defined/z-boson.md) |
| Higgs doublet | σ₀⁸ ∈ B₂ | T(2,8) | Open | [`def:higgs-boson`](folio/quantum-observable-universe/particles-defined/higgs-boson.md) |
| Higgs mass mechanism 𝔎_H | σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ | figure-eight 4₁ | Open | [`def:higgs-field`](folio/quantum-observable-universe/particles-defined/higgs-field.md) |
| pion π⁺ | σ₀² ∈ B₂ | Hopf link T(2,2) | Ruled | [`def:categorical-meson`](folio/quantum-observable-universe/particles-defined/categorical-meson.md) |
| pion π⁻ | σ₀⁻² ∈ B₂ | Hopf link T(2,2), mirror image | Ruled | [`def:categorical-meson`](folio/quantum-observable-universe/particles-defined/categorical-meson.md) |
| proton | σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ | Borromean rings | Ruled | [`def:categorical-proton`](folio/quantum-observable-universe/particles-defined/categorical-proton.md) |
| neutron | σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃ | Borromean rings | Defined | [`def:categorical-neutron`](folio/quantum-observable-universe/particles-defined/categorical-neutron.md) |
| antimuon μ⁺ | σ₀⁻⁴σ₁ ∈ B₃ | T(2,4), mirror image | Ruled | [`def:antiparticle`](folio/quantum-observable-universe/particles-defined/antiparticle.md) |
| antitau τ⁺ | σ₀⁻⁶σ₁ ∈ B₃ | T(2,6), mirror image | Ruled | [`def:antiparticle`](folio/quantum-observable-universe/particles-defined/antiparticle.md) |
| antiproton p̄ | σ₀⁻¹σ₁σ₀⁻¹σ₁σ₀⁻¹σ₁ ∈ B₃ | Borromean rings | Ruled | [`def:antiparticle`](folio/quantum-observable-universe/particles-defined/antiparticle.md) |
| antineutron n̄ | σ₀⁻¹σ₁σ₀⁻¹σ₁σ₀⁻¹σ₁ ∈ B₃ | Borromean rings | Ruled | [`def:antiparticle`](folio/quantum-observable-universe/particles-defined/antiparticle.md) |
| gluon octet | a common ad-eigenvector of the Jucys–Murphy elements on the (3,1) block of H₄(q) | — | Open | [`def:gluon`](folio/quantum-observable-universe/particles-defined/gluon.md) |
| graviton G | — | — | Open | [`def:graviton`](folio/quantum-observable-universe/knots-particles-confinement/graviton.md) |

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
| Bring Braids 3d | [`simulators/bring_braids_3d.html`](simulators/bring_braids_3d.html) |
| Bring Branch Point | [`simulators/bring_branch_point.html`](simulators/bring_branch_point.html) |
| Brings Surface | [`simulators/brings_surface.html`](simulators/brings_surface.html) |
| Double Slit Simulator | [`simulators/double_slit_simulator.html`](simulators/double_slit_simulator.html) |
| Facet Split Net | [`simulators/facet_split_net.html`](simulators/facet_split_net.html) |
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
| Papers: PDF, per-chapter PDFs, flattened LaTeX | [papers/](https://github.com/litlfred/qou/tree/gh-pages/papers) |
| PDF build status | [papers/status.json](https://github.com/litlfred/qou/blob/gh-pages/papers/status.json) |
| Glossary (PDF) | [glossary.pdf](https://github.com/litlfred/qou/blob/gh-pages/papers/quantum-observable-universe/glossary.pdf) |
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
| `folio/quantum-observable-universe/` | Main paper — chapters, appendices, Lean |
| `folio/quantum-observable-universe/lean/` | Lean 4 formalization (`lakefile.toml`, `QOU/`) |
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

## Building

### Content validation and paper build

```bash
bun install                          # Install dependencies (root + mounted platform layers)
bun run scripts/run-validate.ts folio/quantum-observable-universe   # Validate content objects
bash scripts/build-paper-pdf.sh       # Render LaTeX from the content objects and build the PDF
```

### Lean formalization

```bash
cd folio/quantum-observable-universe/lean
lake build                           # Build all Lean modules
```

### Folio Assistant

```bash
cd folio-assistant && bun install
bun run start                        # Start MCP server
bun run start:http                   # Start in HTTP mode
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
