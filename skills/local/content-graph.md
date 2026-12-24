---
name: content-graph
roles: [reader, collaborator, owner]
description: >
  qou overlay of the cat-harness `content-graph` skill: analyse how blocks,
  chapters and sections depend on one another and suggest moves. Holds only
  qou's Lean module graph rules (L1 to L6), its map from chapters to Lean
  subgraphs, its commands and the moves already made.
allowed-tools: Read Edit Write Bash Grep Glob Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Content and Lean Graph (qou overlay)

**Follow the harness skill first:**
[`cat-harness/skills/authoring/authoring-core/content-graph.md`](../../cat-harness/skills/authoring/authoring-core/content-graph.md)
(`skill_fetch("content-graph")`).
It has the prose heuristics H1 to H7, the placement principles PR1 to PR7, the
workflow and the output files. This file holds only what is qou's; where the
two differ on a qou rule, this file wins. Read `content/` in the harness skill
as `folio/`.

qou adds a third graph to the two of the harness skill: the Lean modules under
`folio/quantum-observable-universe/lean/` and the chapter `.lean` siblings,
with their imports. For qou, H2 accepts at most 5 (cycles that cross the
categorical/archimedean wall), and a move of a block between chapters changes
content, so the owner is asked first
([`ask-owner-before-changing`](ask-owner-before-changing.md)).

## Lean 4 Subgraph Heuristics (`L1..L6` — `Process_GraphDetanglement`)

In addition to prose heuristics `H1..H7`, [`scripts/lean-kg-detangler.py`](../../scripts/lean-kg-detangler.py) and [`scripts/lean-best-practices-lint.py`](../../scripts/lean-best-practices-lint.py) enforce six Lean subgraph invariants derived from `Process_GraphDetanglement`:

### L1 — Unassigned-first completeness (severity: CRITICAL)
Every library `.lean` module and every resolved `import` edge must be classified (`unassigned_library_modules == 0`, `unassigned_resolved_edges == 0`) BEFORE evaluating cross-edge or cut-edge counts. Zero cross-edges over an unjudged subset is never read as clean.

### L2 — Strict zero-`QOU.*` boundary on Tier-A & Tier-B Reservoir libraries (severity: CRITICAL, `BP008`)
Pure-mathematics modules in Tier-A (`MathlibExt`) and the 6 Tier-B Lean Reservoir community `lean_lib` packages (`HeckeTemperleyLieb`, `TwistedFrobeniusHopf`, `ToricConicOpt`, `CompactQuantumMetrics`, `QCalculus`, `BraidKnotOctonion`) MUST have **zero** upward `import QOU.<Model>` edges into QOU physics/framework modules. Resolve any `community_to_qou_cut_edges` via the four detanglement moves: **prune** an unused import, **merge** mutually-defining helpers, **factor** the pure base definition downward, or **reclassify** a misbucketed target.

### L3 — Subgraph condensation acyclicity (severity: HIGH)
Both the module-level `import` graph and the inter-`lean_lib` condensation graph must be strictly acyclic (`0` Tarjan SCCs of size > 1; imports point monotonically toward lower architectural layers `L0 Mathlib → L1 MathlibExt/UGB → L2 QCalculus → L3 TwistedFrobeniusHopf → L4 ToricConicOpt → L5 CompactQuantumMetrics → L6 HeckeTemperleyLieb → L7 BraidKnotOctonion → L8..L15 QOU.<Chapter>`).

### L4 — Synonym-directory anti-sprawl & Open-PR Fixup (severity: CRITICAL, `BP009`)
`folio/quantum-observable-universe/lean/` is isolated under **Q3 Option 1** (`7` top-level community `[[lean_lib]]` roots + `12` canonical `QOU/<Chapter>/` subgraphs; `0` loose `QOU/*.lean` files). Never create ad-hoc synonym directories under `QOU/` or `lean/`. New pure math goes directly to `MathlibExt/` or one of the 6 Tier-B roots (see [`lean-mathlibext-curator.md`](lean-mathlibext-curator.md)); new QOU model Lean goes to `QOU/<Chapter>/`. When rebasing a pre-migration branch or open PR, run `nice -n 15 python3 scripts/apply-lean-reservoir-migration.py --fixup-branch` to relocate legacy `QOU/<OldDir>/` modules and rewrite imports/`lean.ref`s deterministically.

### L5 — §7c Base-ring & empirical wall alignment (severity: HIGH, `BP005` / `BP006`)
Tier-A/Tier-B community libraries and pre-wall chapters stay over generic `{R : Type*} [CommRing R]` / `[Field R]` / `[LinearOrderedField R]` with zero decimal literals, `Float`, `CODATA`, or `substrate_q`. Concrete `(R := ℝ)` evaluations live exclusively post-wall.

### L6 — Root & `lean.ref` reachability (severity: MEDIUM)
Every `.lean` module should be reachable either from its `lean_lib` root aggregator (`QOU.lean` / Tier-B root) or from a live `.ts` `lean.ref` / chapter sibling import (`scripts/lean-root-coverage-audit.py` + `scripts/dead-lean-pointer-audit.py`).

## PR1 and PR2 in qou

The table is a guide. The chapters and their order are in
[`quantum-observable-universe.ts`](../../folio/quantum-observable-universe/quantum-observable-universe.ts),
which has newer chapters that the table does not list.

### PR1 — Topical home chapter & canonical Lean subgraph

Every prose block belongs in the chapter whose topic it primarily addresses (matching [`quantum-observable-universe.ts`](../../folio/quantum-observable-universe/quantum-observable-universe.ts)), and every new `.lean` library module belongs either in Tier-A/Tier-B (if pure math with 0 QOU coupling) or in the paired canonical `QOU.<Subgraph>`:

| Part | Chapter directory (`folio/quantum-observable-universe/<dir>/`) | Canonical `QOU.<Subgraph>` | Primary topic scope |
|---|---|---|---|
| Front | `introduction`, `authors-note` | *(no new Lean)* | Framing motivation & contribution/open-problems note (preview chapter) |
| **I: Foundations** | `quantum-universes` | `QOU.Core` | Abstract QU axioms, fibre functors, rigid braided monoidal dagger categories |
| I | `quantum-observable-universes` | `QOU.Core` | QOU axioms, state/jet bundles, $q$-codifferentials, categorical Reeb |
| I | `models-of-qous` | `QOU.Core` / `QOU.MassTheory` | 5-step arc framing gallery, Archimedean wall (`sec:archimedean-models`), non-Archimedean models |
| I | `lifting-and-descent` | `QOU.LiftingDescent` *(pure Hopf/Sweedler → `TwistedFrobeniusHopf`)* | Yekutieli torsion lifting, descent, brane tower, Gröbner–Shirshov filtration |
| **II: Structural Mechanics** | `braids-and-knots` | `QOU.BraidsAndKnots` *(pure → `HeckeTemperleyLieb` / `BraidKnotOctonion`)* | Braid groups, Iwahori–Hecke $H_n(q)$, Temperley–Lieb, Jones–Markov trace |
| II | `brings-surface` | `QOU.BringsSurface` *(pure → `BraidKnotOctonion`)* | Bring's surface $\Sigma_4$ ($\chi = -6$), $S_5/A_5$ action, cohomological defect |
| II | `knots-particles-confinement` | `QOU.Confinement` | Knot–particle dictionary, hadron algebra, Borromean nucleons, confinement hierarchy |
| II | `eightfold-way` | `QOU.EightfoldWay` *(pure octonion/$\mathfrak{g}_2$ → `BraidKnotOctonion`)* | $A_2$ from 3-strand braiding, $\mathrm{SU}(3)$ flavour multiplets, octonionic colour |
| II | `mass-endomorphism` | `QOU.MassTheory` | Categorical mass identity, topological mass decomposition, complex volume, $\chi$-characters |
| II | `climax-volume-mass` | `QOU.MassTheory` | $q$-hyperbolic geometry, Möbius/crossing energy, Lagrange resolvents, spectral filter |
| II | `mass-theory` | `QOU.MassTheory` | Geometric & Archimedean mass pipeline across elementary particles, gauge bosons, and nuclei |
| II | `nuclear-interactions` | `QOU.Nuclear` *(pure LP/Graver → `ToricConicOpt`; pure $q$-calc → `QCalculus`)* | Many-body Gröbner–Shirshov reduction, LP/SDP operator selection, $\beta$-decay, $Q$-values |
| II | `gravity-spacetime` | `QOU.MassTheory` / `QOU.FluidDynamics` | Contact-geometric gravity emergence, geodesic Madelung bridge |
| **III: Physical Realization** | `predicted-spectra` | `QOU.StandardModel` / `QOU.MassTheory` | Fundamental fermion, meson/nucleon, atomic shell, and $\alpha_{\mathrm{EM}}$ spectra |
| III | `observations` | `QOU.Observations` | CODATA comparisons, experimental falsifiers, astrophysical/laboratory tests |
| III | `molecular-construction` | `QOU.Observations` | Molecular braids ($\mathrm{H}_2$ through benzene), stoichiometry |
| III | `organic-chemistry` | `QOU.Observations` | Covalent / Hopf-ring organic chemistry |
| **IV: Dynamics & Information** | `fluid-dynamics` | `QOU.FluidDynamics` | $q$-Navier–Stokes brane fluid dynamics, vorticity, Kelvin waves |
| IV | `stochastic-mechanics` | `QOU.FluidDynamics` | Markov-trace stochastic mechanics, Nelson/Itô diffusion |
| IV | `information-theory` | `QOU.InformationTheory` *(pure Rieffel/KR → `CompactQuantumMetrics`)* | Complexity barriers, Bekenstein/Planck horizons, CMB |
| IV | `measurement-observation` | `QOU.InformationTheory` | Internalised quantum measurement via fibre-functor behaviour |
| IV | `q-geometric-langlands` | `QOU.InformationTheory` | $q$-Geometric Langlands, Tannaka–Krein, Hasse–Weil |
| Back | `glossary`, `appendix-*`, `index-of-definitions`, `notation` | `QOU.Observations` / `QOU.Core` | Ch 8 Mathlib glossary, knot/NF/Q-value/SM/surreal/Lean-library appendices, symbol register |

If a block spans two chapters' topics, split it (see PR5).

### PR2 — Forward-reference & upward-leak avoidance

A new prose block must appear **after** all blocks it `uses[]`, and a new `.lean` module must import only same-or-lower architectural layers (`BP008`). Run `computations/forward_ref_classifier.py` (prose) and `nice -n 15 python3 scripts/lean-best-practices-lint.py --diff` + `scripts/lean-kg-detangler.py --summary-only` (Lean) after placement.

## Commands

```bash
export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
       OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1

# Lean import graph and cut edges, short summary (under 15 s)
nice -n 15 python3 scripts/lean-kg-detangler.py --summary-only

# The full audit, as JSON-LD and Markdown
nice -n 15 python3 scripts/lean-kg-detangler.py \
  --json-out docs/audits/2026-11-23-lean-kg-detangler-and-reservoir-audit.json \
  --md-out docs/audits/2026-11-23-lean-kg-detangler-and-reservoir-options.md

# Upward leaks (BP008) and synonym directories (BP009) on this branch
nice -n 15 python3 scripts/lean-best-practices-lint.py --diff

# Forward references in the prose: logical, storytelling or structural
nice -n 15 python3 computations/forward_ref_classifier.py
nice -n 15 bun run scripts/run-validate.ts folio/quantum-observable-universe
```

[`folio/pipeline/block-manifest-audit.ts`](../../folio/pipeline/block-manifest-audit.ts)
checks the block manifests.

### Implemented reorganisations (tracking)

The following reorganisations have been applied to the paper manifests:

| ID | Kind | Description | Status |
|----|------|-------------|--------|
| R1 | move | `sec:fivefold-symmetry` + `sec:orbital-space` from Ch2 → Ch9 (Descartes) | ✅ done |
| R2 | merge | 4 single-block sparse sections → `sec:non-archimedean-models` in Models | ✅ done |
| R3 | merge | `sec:jones-polynomials` (1 block) merged into `sec:finite-fields` in Models | ✅ done |
| R4 | split | `sec:descartes-particles` (84 blocks) → 5 sections of 17–25 blocks in Descartes | ✅ done |
| R5 | rename | Remove `ch#-` prefix from all chapter directory names | ✅ done |
| R6 | auto-number | Chapter numbers derived from manifest order, not stored in manifests | ✅ done |
| P1 | split | `sec:vertex-operators-markov` (19 blocks) → 4 sections in Braids and Knots | ✅ done |
| P2 | split | `sec:hadrons-knot-composites` (20 blocks) → 3 sections in Braids and Knots | ✅ done |
| P4 | split | `sec:brane-fluid` (19 blocks) → 3 sections in Fluid Dynamics | ✅ done |
| P5 | split | `sec:brings-geometry` (31 blocks) → 4 sections in Descartes Universe | ✅ done |
| P8 | split | `sec:small-scale` (21 blocks) → 3 sections in Observations | ✅ done |
| P9 | merge | `sec:orbital-space` + `sec:fivefold-symmetry` → `sec:orbital-symmetry-embedding` in Descartes | ✅ done |
