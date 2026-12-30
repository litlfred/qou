This section uses [*Habiro Completion, Plancherel–Wenzl Measure and the Crystal Tower*](#meqou-standard-model:chap:mass-habiro-plancherel).

Every proof in this paper has a corresponding Lean 4 formalisation, except where explicitly citing external references for large prior results. **1086 of 1101 (98.6%) provable claims** (theorems, lemmas, propositions, corollaries) carry **full Lean proofs**; the remainder bear the `sorry` marker against an explicit bibliographic reference. The paper poses **191 primary open conjectures** of its own, of which **111 (58.1%) are class-axiomatised in Lean** using the conditional-class convention; famous external open problems it connects to, and conjectures conditional on those primaries, are tallied separately. Downstream results then remain fully verified conditional theorems. The Lean sources reside at [https://github.com/litlfred/qou](https://github.com/litlfred/qou). The Lean modules that no part of this paper names are listed, by subject, at [https://litlfred.github.io/qou/en/lean/without-blocks/](https://litlfred.github.io/qou/en/lean/without-blocks/).

**Four-tier knowledge-graph directed acyclic graph**

Across $5{,}416$ Lean 4 modules in the main Lake workspace ($4{,}511$ library modules across eight `[[lean_lib]]` targets sharing `srcDir = "."` plus $905$ content-block sibling modules in `QOUBlocks`), together with $47$ modules in the companion non-commutative Gröbner--Shirshov package `ugb` and $4$ formal-group modules in `fred2005`, every declaration sits inside a strict four-tier directed acyclic graph so that reusable pure mathematics never imports physical interpretations or numerical constants:

```mermaid
flowchart TD
  T0["Tier 0: Mathlib4 + Cross-Paper ugb (HeckeGS / Non-Commutative Grobner-Shirshov, 47 modules)"]
  TA["Tier A: MathlibExt Core Upstreaming Staging (295 modules, 0 QOU.* upward edges)"]
  TB["Tier B: 6 Standalone Reservoir Community Libraries (1,465 modules: QCalculus, TwistedFrobeniusHopf, ToricConicOpt, CompactQuantumMetrics, HeckeTemperleyLieb, BraidKnotOctonion)"]
  TC1["Tier C1: QOU [CommRing R] & Ordered-Ring Categorical Core (2,349 modules across 13 subgraphs: QuantumUniverse, HurwitzSeries R, StagedCut)"]
  TC2["Tier C2: QOU/Transcendental Archimedean & Empirical Comparison Boundary (402 modules; outside-boundary ratchet <= 377)"]

  T0 --> TA
  T0 --> TB
  TA --> TB
  TA --> TC1
  TB --> TC1
  TA --> TC2
  TB --> TC2
  TC1 --> TC2
```

1. **Tier 0 — `Mathlib4` and `ugb` foundation.** Commutative algebra, monoidal and rigid categories, representation theory, algebraic topology, measure theory, and analytic special functions imported from `Mathlib`, paired with the standalone package `ugb` supplying confluent Gröbner--Shirshov normal forms (`HeckeGS`).
2. **Tier A — `MathlibExt` core staging library ($295$ modules).** Top-level Lake target `MathlibExt` containing general-purpose theorems engineered for upstream `Mathlib` namespaces: Laurent polynomial unit groups $\mathbb{Z}[q,q^{-1}]^\times = \{\pm q^m\}$, Clausen and Bloch--Wigner dilogarithm identities, piecewise-linear polygonal links, categorical polynomial jets (`CategoricalPolyJets`), Grothendieck--Berthelot divided-power Hurwitz series (`DividedPowerHurwitzRing`), Borel $K$-rank and motivic period filtrations (`MotivicPeriodFiltration`), $R$-module spectral sequences (`PagedSpectralSequence`), cubical Serre fibrations (`HomotopyLifting`), and Grothendieck-site torsor gerbes (`CechGerbe`, `StackGerbe`).
3. **Tier B — Six standalone Reservoir community libraries ($1{,}465$ modules).** Top-level Lake targets `QCalculus` ($75$), `TwistedFrobeniusHopf` ($24$), `ToricConicOpt` ($19$), `CompactQuantumMetrics` ($37$), `HeckeTemperleyLieb` ($532$), and `BraidKnotOctonion` ($778$), ordered acyclically in `lakefile.toml` with zero upward imports into `QOU.*`.
4. **Tier C — `QOU` categorical core ($2{,}349$ modules) and `QOU/Transcendental/` Archimedean comparison boundary ($402$ modules).** Pre-evaluation constructions over generic commutative rings `[CommRing R]` (`QOU/Core/`, `QOU/BraidsAndKnots/`, `QOU/BringsSurface/`, `QOU/Confinement/`, `QOU/EightfoldWay/`, `QOU/Nuclear/`, `QOU/MassTheory/`, `QOU/StandardModel/`, `QOU/FluidDynamics/`, `QOU/LiftingDescent/`, `QOU/InformationTheory/`, `QOU/Observations/`, `QOU/GaussManin/`) separated from real and complex analytic evaluations (`QOU/Transcendental/`) by an automated import ratchet capping legacy real-importing modules outside `QOU/Transcendental/` at $\le 377$ ($0$ new additions permitted).
