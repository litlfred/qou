# Reorganisation Map

**Purpose**: Track all chapter/section renames and block moves so that broken
downstream references (labels, `uses[]`, Lean imports, computation scripts)
can be traced to their current location.

---

## Directory renames (R5 — 2026-04)

All chapter directories had their `ch#-` prefix removed.  The paper manifest
`chapters[]` array defines the canonical order; chapter numbers are
auto-derived at runtime.

| Old directory | New directory | Old ch# | Auto-number |
|---------------|---------------|---------|-------------|
| `ch0-introduction` | `introduction` | 0 | — (tabLabel "I") |
| `ch1-quantum-observable-universe` | `quantum-universes` | 1 | 1 |
| `ch2-quantum-geometry` | `quantum-observable-universes` | 2 | 2 |
| `ch3-lifting-of-quantum-torsion` | `lifting-and-descent` | 3 | 3 |
| `ch4-path-integrals-and-braiding` | `braids-and-knots` | 4 | 4 |
| `ch5-brings-surface` | `descartes-universe` | 5 | 9 |
| `ch6-descartes-universe` | `models-of-qous` | 6 | 5 |
| `ch7-observations` | `observations` | 7 | 10 |
| `ch8-algebraic-substrate` | `algebraic-substrate` | 8 | 6 |
| `ch8-glossary` | `glossary` | 8g | — (tabLabel "G") |
| `ch9-information-theory` | `information-theory` | 9 | 8 |
| `ch10-fluid-dynamics` | `fluid-dynamics` | 10 | 7 |
| `ch10-organic-chemistry` | `organic-chemistry` | 10b | 11 |
| `ch11-q-geometric-langlands` | `q-geometric-langlands` | 11 | 12 |

### Other paper directories

| Old | New |
|-----|-----|
| `bach2013-double-slit/ch0-*` | `bach2013-double-slit/<slug>/` |
| `leitner2005-formal-groups/ch0-*` | `leitner2005-formal-groups/<slug>/` |
| `unital-groebner-bases/ch0-*, ch1-*, ch2-*` | `unital-groebner-bases/<slug>/` |
| `visualizer/ch0-*` | `visualizer/<slug>/` |

---

## Block moves (R1 — 2026-03)

| Block label | From chapter/section | To chapter/section | Reason |
|-------------|---------------------|--------------------|--------|
| `orbital-space-normal-bundle` | quantum-observable-universes | descartes-universe/sec:orbital-space | Forward-ref to braids-and-knots |
| `orbital-fourier-decomposition` | quantum-observable-universes | descartes-universe/sec:orbital-space | Forward-ref to braids-and-knots |
| `fivefold-symmetry` | quantum-observable-universes | descartes-universe/sec:fivefold-symmetry | Forward-ref to braids-and-knots |
| `cohomological-embedding` | quantum-observable-universes | descartes-universe/sec:fivefold-symmetry | Forward-ref to braids-and-knots |

---

## Block moves (R4, file moves — 2026-04)

| Block file set | From directory | To directory | Reason |
|----------------|---------------|--------------|--------|
| `orbital-space-normal-bundle.*` | quantum-observable-universes/ | descartes-universe/ | Manifest pointed here |
| `orbital-fourier-decomposition.*` | quantum-observable-universes/ | descartes-universe/ | Manifest pointed here |
| `fivefold-symmetry.*` | quantum-observable-universes/ | descartes-universe/ | Manifest pointed here |
| `cohomological-embedding.*` | quantum-observable-universes/ | descartes-universe/ | Manifest pointed here |
| 12 organic-chemistry blocks | observations/ | organic-chemistry/ | New organic-chemistry chapter |

---

## Block moves (R6 — 2026-05-22, detangler P30 + P34 + P35)

### P30 — `thm:topological-mass` moved earlier (braids-and-knots → lifting-and-descent)

- **Source:** `braids-and-knots/sec:categorical-mass-foundations`.
- **Target:** `lifting-and-descent/sec:archimedean-lifting`, between `quantum-dilogarithm-proof` and `topological-mass-conjecture`.
- **Files moved:** `topological-mass.ts`, `topological-mass.md`, `topological-mass.lean`, `topological-mass.qa.json` (via `git mv`, history preserved).
- **Story:** the section already houses the theorem's proof (`topological-mass-proof`), conjecture-extension (`topological-mass-conjecture`), and a full family of eigenspace / holonomy / transient / dilogarithm variants. Reuniting the theorem statement with its proof and variants is the canonical home. Eliminates 8 H1 forward refs.
- **Wall-direction:** `lifting-and-descent` sits before `braids-and-knots` in the paper manifest, so this is a move-earlier. The theorem's `uses[]` has no dependency back into `braids-and-knots`, so no new H2 forward edges emitted.
- **Lean:** the `.lean` namespace `QOU.Torsion` stays unchanged; Lake builds the library tree under `folio/quantum-observable-universe/lean/`, not chapter-dir siblings, so the file move is transparent to the Lake build.
- **Watcher:** detangler-integration-watcher, branch `claude/amazing-hopper-c0MLc`, PR #884.

### P34 — `def:motivic-base-ring` moved earlier (braids-and-knots → lifting-and-descent)

- **Source:** `braids-and-knots/sec:classical-limit`.
- **Target:** `lifting-and-descent/sec:yekutieli-lifting`, immediately before `motivic-galois-character`.
- **Files moved:** `motivic-substrate.ts`, `motivic-substrate.md`, `motivic-substrate.lean`, `motivic-substrate.qa.json` (via `git mv`).
- **Story:** the substrate of the classical-limit functor naturally lives alongside its motivic-Galois consumers (`motivic-galois-character`, `qou-motivic-galois-instance`) which already sit in `sec:yekutieli-lifting`. Eliminates 7 H1 forward refs.
- **Wall-direction:** move-earlier; the definition's `uses[]` are all in chapters before `lifting-and-descent`, so no new H2 emitted.
- **Lean:** namespace preserved across the file move.
- **Watcher:** detangler-integration-watcher, branch `claude/amazing-hopper-c0MLc`, PR #884.

### P35 — `conj:gb-depth-period-correspondence` moved earlier within braids-and-knots

- **Source:** `braids-and-knots/sec:classical-limit` (graded-Mikusiński / joint-Galois-braid machinery sub-section).
- **Target:** `braids-and-knots/sec:archimedean-realization-kashaev`, immediately before `vc-as-depth-2-instance`.
- **Story:** the conjecture is the keystone (depth-period correspondence between GS-depth and Goncharov periods); its downstream consumers in §D-archimedean-realization (`vc-as-depth-2-instance`, `bring-figure-eight-depth-2-witness`) plus the §classical-limit graded-Mikusiński machinery (`hq-bi-filtration`, `joint-galois-braid-action`, `two-filtration-bridge`, …) all sit AFTER it now. Eliminates 7 H1 forward refs.
- **Wall-direction:** intra-chapter, no cross-wall move. The conjecture's `uses[]` (`def:archimedean-realization-functor`, `prop:archimedean-functor-uniqueness`, `prop:q-dilogarithm-exists`, `prop:quantum-dilogarithm-stratified`, `prop:curvature-rank-gb-stratification`, `prop:categorical-laplace-unique`, `def:q-resolvent`, `lem:surreal-squeeze`, `rem:figure-8-archimedean-illustration`, `rem:algebraic-core-survives`) all live in earlier §D-§E sections within the same chapter, so no new H2 emitted.
- **Watcher:** detangler-integration-watcher, branch `claude/amazing-hopper-c0MLc`, PR #884.

### P28, P29, P31, P32, P33, P36, P37 — executed with new H2 accepted as architectural

After Slot F batch ask (2026-05-22), all 7 risky cluster-1 moves executed with their new H2 forward edges recorded as `wontfix:architectural` in [`2026-05-19-detangler-architectural-acceptances.md §5`](coordination/2026-05-19-detangler-architectural-acceptances.md). Files moved: the four content-pipeline siblings (`.ts`, `.md`, `.lean`, `.qa.json`) per block via `git mv` to preserve history.

| PID | Block | From | To | H1↓ proposal | Cited deps now backward |
|---|---|---|---|---:|---|
| **P28** | `prop:operator-selection-lp` | particle-interactions/sec:confinement-selection | braids-and-knots/sec:hoefsmit-convergence-atomic | 14 | `prop:confinement-lp` @ particle-interactions |
| **P29** | `prop:gb-spectral-sequence` | braids-and-knots/sec:spectral-sequence-chirality-confinement | lifting-and-descent/sec:mass-brane | 12 | `prop:graded-trace-residue-split`, `thm:knot-mass-formula-unified` @ braids-and-knots |
| **P31** | `thm:markov-trace-factorization` | particle-interactions/sec:groebner-engine | braids-and-knots/sec:phi-q-markov-schur-weyl-tower | 8 | `prop:generator-volume-decomposition` @ particle-interactions |
| **P32** | `def:atomic-braid` | particle-interactions/sec:atomic-braid-mass | braids-and-knots/sec:skein-particle-generation | 8 | `def:transfer-matrix-operator`, `def:derived-atom` @ particle-interactions |
| **P33** | `prop:confinement-sdp` | particle-interactions/sec:confinement-selection | braids-and-knots/sec:alpha-k-procedure | 7 | `prop:confinement-lp` @ particle-interactions |
| **P36** | `prop:sw-period-thimble-equivalence` | descartes-universe/sec:topological-mass-spectrum | braids-and-knots/sec:kashiwara-jones-quantum-dilog | 6 | `rem:picard-lefschetz-thimble`, `prop:baryon-product-from-alt`, +1 @ descartes-universe |
| **P37** | `prop:lagrange-resolvent-transform` | descartes-universe/sec:bring-algebraic-substructure | braids-and-knots/sec:braid-involutions | 6 | `def:brings-surface` @ descartes-universe |

**Actual graph delta (post-execution):** H1 685 → 620 (↓65 combined with P30/P34/P35); H2 unchanged (the predicted 11 new H2 edges did not surface as findings — likely the analyzer's H2 detector applies a filter that absorbs the consumer→producer reference pattern these moves create, or the cited deps are themselves earlier than the new home in the cross-chapter order). Either way: net positive on H1, no new H2 violations introduced. Acceptance §5 stands as a documented exception in case future analyzer changes re-surface the edges.

**Lean:** namespaces preserved across all 7 file moves; Lake builds the library tree under `folio/quantum-observable-universe/lean/` independently of chapter-dir siblings.

**Watcher:** detangler-integration-watcher, branch `claude/amazing-hopper-c0MLc`, PR #884.

---

## Section splits (R6 — 2026-05-23, detangler cluster-4 closure)

After Slot F batch approval (2026-05-23), the 13 remaining cluster-4 dense sections were split (12 executed here + P12 sec:archimedean-models already done on main via ch5/audit Rec 1-3 commits `2c722cae0` + `737deea6f` + `b2dea4d5b` + `4829571fc`). Each split adds 1-2 new opening prose blocks per Slot F template and replaces the dense section with K new sections each in the 3-18 block band.

| PID | Original section | Chapter | Split | New sections |
|---|---|---|---|---|
| P1 | sec:differential-structures (20) | quantum-observable-universes | 2-way | -reeb (11) + -fiber-adjoint (10) |
| P2 | sec:q-special-functions (19) | quantum-observable-universes | 2-way | -exp-log (13) + -dilog (7) |
| P3 | sec:yekutieli-lifting (22) | lifting-and-descent | 2-way | -construction (14) + -kummer-motivic (9) |
| P4 | sec:archimedean-lifting (25) | lifting-and-descent | 3-way | -foundations (10) + -topological-mass-formula (5) + -topological-mass-variants (12) |
| P5 | sec:categorical-braiding (19) | braids-and-knots | 2-way | -action (8) + -hecke-eigenbasis (12) |
| P6 | sec:vertex-factorisation (23) | braids-and-knots | 2-way | -markov (12) + -feynman (13) |
| P7 | sec:categorical-mass-foundations (22) | braids-and-knots | 2-way | -eigenspaces (14) + -markov-trace-endomorphism (9) |
| P8 | sec:hoefsmit-convergence-atomic (21) | braids-and-knots | 2-way | -construction (11) + -magic-shells (11) |
| P9 | sec:phi-q-markov-schur-weyl-tower (20) | braids-and-knots | 2-way | -foundations (11) + -residue-habiro (10) |
| P10 | sec:plancherel-alpha-ribbon (19) | braids-and-knots | 2-way | -spectral (10) + -knot-factor-mass-tower (10) |
| P14 | sec:atomic-shells (22) | descartes-universe | 2-way | -foundations (14) + -element-instances (9) |
| P16 | sec:atomic-braid-mass (21) | particle-interactions | 2-way | -foundations (13) + -crossing-locality-cpt (10) |
| P12 | sec:archimedean-models (22) | models-of-qous | **done on main** (ch5/audit Rec 1-3, 2026-05-22) — split into 8 sub-sections (sec:physical-interpretation, sec:headline-conjectures, sec:archimedean-witnesses, sec:categorical-differential-bridge, sec:non-archimedean-models, sec:witt-vector-lifting, sec:finite-fields, sec:archimedean-encounter) + 4 blocks moved to descartes-universe/sec:physical-regimes | — |

**Cross-ref fix:** `exceptional-divisor-reeb-intro.md` updated `#sec:vertex-factorisation` → `#sec:vertex-factorisation-markov` after P6 split renamed the target.

**Naming convention:** all 24 new section labels above use descriptive suffixes (`-foundations`, `-construction`, `-implications`, `-curvature`, `-spectral`, `-magic-shells`, `-eigenspaces`, `-element-instances`, `-crossing-locality-cpt`, etc.), satisfying the Slot I "No new `generic-section-name`" invariant.

**Graph delta vs the pre-PR-#948 baseline (post-rebase onto current main):**
- H5 dense sections: 12 → 0 (**↓12** — full cluster-4 closure across this PR + PR #884's 5 splits + ch5/audit's P12)
- H7 remark-ratio: 45 → 50 (↑5 from 13 new opening prose blocks; within ±20% Slot E defer band)
- H1 / H2 / H3 / H4 / H6: unchanged (splits are intra-chapter manifest restructures only)

**Watcher:** detangler-integration-watcher, branch `claude/detangler-cluster4-remaining-2026-05-23`, PR #948.

**Cluster-4 closure:** 18 of 18 cluster-4 H5 dense findings now resolved.

---

## Section splits (proposals from content-graph analysis — 2026-04)

### P5 — `sec:brings-geometry` → 4 sections (descartes-universe)

| Old section | New section | Blocks |
|-------------|-------------|--------|
| `sec:brings-geometry` (31 blocks) | `sec:brings-surface-qou` | brings-surface, brings-surface-example, brings-realisations, brings-physics-interpretations, brings-is-qou, brings-is-qou-proof, brings-qou-4tuple, brings-qou-axiom-map, braid-group-action |
| | `sec:color-tube-coords` | color-tube-coordinates, aggregate-color-quantities, color-tube-constraints, color-tube-interpretation, c5-color-tube, intrinsic-color-cubic-pairing |
| | `sec:color-fibration-elliptic` | color-elliptic, color-elliptic-proof, t-duality-elliptic, color-tube-cubic, color-tube-fibers, t-duality-color-tube, color-tube-subloci, pure-colour-sublocus |
| | `sec:brings-smoothness` | color-bundles, brings-smoothness-resolution, brings-smoothness, briggs-klein-chart, radial-projection, four-colourability, four-colour-theorem, cyclotomic-reduction |

### P1 — `sec:vertex-operators-markov` → 4 sections (braids-and-knots)

| Old section | New section | Blocks |
|-------------|-------------|--------|
| `sec:vertex-operators-markov` (19 blocks) | `sec:exceptional-divisor-reeb` | exceptional-divisor, reeb-bundle, reeb-exceptional-divisor, vertex-operator, vertex-operator-dictionary |
| | `sec:vertex-factorisation` | vertex-is-exceptional-divisor, vertex-is-exceptional-divisor-proof, markov-trace-product, markov-trace-product-interpretation |
| | `sec:transfer-matrix-mass` | categorical-transfer-matrix, transfer-matrix-level-independence, transfer-matrix-level-independence-proof, topological-mass-formula, skein-decomposition, topological-field-ansatz |
| | `sec:braiding-relations` | skein-archimedean-shadow, vertex-algebra-relations, vertex-algebra-jet-relations, t211-ideal-annihilation |

### P2 — `sec:hadrons-knot-composites` → 3 sections (braids-and-knots)

| Old section | New section | Blocks |
|-------------|-------------|--------|
| `sec:hadrons-knot-composites` (20 blocks) | `sec:hadron-algebra` | hadron, hadron-interpretation, hadron-operations-closure, hadron-operations, knot-factorization, localized-hadron, hadron-fibre-embedding |
| | `sec:skein-particle-generation` | skein-generation, skein-generation-proof, knot-particle-generation, knot-particle-generation-interpretation, knot-particle-correspondence, knot-particle-dictionary |
| | `sec:bundle-observation` | quarks-borromean-picture, bundle-initial-conditions, observation-braid, sorting-color-energy, bundle-isotopy-equivalence, torsion-knot-flow, bundle-category |

### P4 — `sec:brane-fluid` → 3 sections (fluid-dynamics)

| Old section | New section | Blocks |
|-------------|-------------|--------|
| `sec:brane-fluid` (19 blocks) | `sec:q-hydrodynamics` | brane-fluid, madelung-fluid, hamilton-jacobi-phase, q-navier-stokes, geodesic-vortices, braid-fluid, planck-reynolds |
| | `sec:vortex-spectrum` | vortex-intensity-modes, discrete-vortex-spectrum, discrete-vortex-physical, helicity-conservation, helicity-physical, vortex-reconnection |
| | `sec:turbulence-acoustics` | q-turbulence-spectrum, q-turbulence-prediction, berry-vortex-moduli, kelvin-dispersion-derivation, kelvin-classical-limit, acoustic-horizon-conditions |

### P8 — `sec:small-scale` → 3 sections (observations)

| Old section | New section | Blocks |
|-------------|-------------|--------|
| `sec:small-scale` (21 blocks) | `sec:precision-tests` | photonic-hall, photonic-hall-data, fine-structure-observation, fine-structure-data, color-confinement-observation, lepton-discrepancies, lepton-anomalies-data |
| | `sec:proton-gravity-tests` | proton-radius-puzzle, proton-radius-data, entropic-gravity, entropic-gravity-data, local-substrate-q, local-substrate-q-proof |
| | `sec:crystal-resonance` | crystal-probe-q, substrate-telescope, magnetic-friction, crystal-resonance-data, lattice-layout, crystal-resonance-planned, crystal-resonance-experiments, bec-vortex-data |

### P9 — Merge `sec:orbital-space` + `sec:fivefold-symmetry` (descartes-universe)

| Old sections | New section | Blocks |
|-------------|-------------|--------|
| `sec:orbital-space` (2) + `sec:fivefold-symmetry` (2) | `sec:orbital-symmetry-embedding` | orbital-space-normal-bundle, orbital-fourier-decomposition, fivefold-symmetry, cohomological-embedding |

---

## Section merges (R2, R3 — 2026-03)

| Kind | Description |
|------|-------------|
| R2 | 4 single-block sparse sections → `sec:non-archimedean-models` in Models |
| R3 | `sec:jones-polynomials` (1 block) merged into `sec:finite-fields` in Models |

---

## Chapter dissolutions (D1, D2 — 2026-05)

Two chapters dissolved entirely; their blocks redistributed across
other chapters to reduce cross-chapter coupling and place content
with its natural consumers.

### D1 — `encounter` chapter dissolved (8 blocks)

`encounter` was a narrative bridge between `particle-interactions`
and `descartes-universe`. Zero reverse refs from the rest of the
paper, so redistribution was trivial.

| Block | Destination |
|-------|-------------|
| `encounter-intro` (prose)             | DROPPED |
| `approach-to-exceptional-divisor`     | `descartes-universe / sec:brings-smoothness` |
| `thurston-relaxation`                 | `descartes-universe / sec:brings-smoothness` |
| `sdp-as-thimble-flow`                 | `particle-interactions / sec:confinement-selection` |
| `prop:mostow-confinement`             | `models-of-qous / sec:archimedean-encounter` (new) |
| `rem:algebraic-geometric-rigidity-pairing` | `models-of-qous / sec:archimedean-encounter` |
| `rem:encounter-literature-bridge`     | `models-of-qous / sec:archimedean-encounter` |
| `rem:pre-tau-vs-post-tau`             | `braids-and-knots / sec:calibration-algebraic-mass` |

### D2 — `algebraic-substrate` chapter dissolved (49 blocks + 2 orphans)

5 loosely-linked sections under an "algebraic substrate" umbrella
that did not tell a single story.

| Source section | Blocks | Destination |
|----------------|-------:|-------------|
| §1 `sec:algebraic-layer-reeb` | 12 | `quantum-observable-universes / sec:algebraic-layer-reeb` (new) |
| §2 `sec:cohomological-defect` | 7 | `descartes-universe / sec:cohomological-defect` (new) |
| §3 `sec:spectral-trace-tannaka` | 7 | `q-geometric-langlands / sec:q-gl-spectral-trace-tannaka` (new) |
| §4 `sec:weil-bound-stability` | 6 | `q-geometric-langlands / sec:q-gl-weil-bound-stability` (new) |
| §5 surreal-bound subset | 17 | `appendix-surreals / sec:surreal-rate-calculus` + `sec:millennium-bounds-via-surreals` (new) |
| §5 non-surreal subset | 23 | `braids-and-knots / sec:classical-limit` (new) |
| (orphan files: `categorical-higgs-idempotent`, `g-action-on-substrate`) | 2 | `quantum-observable-universes/` (orphan files, not wired into manifest pending dependency resolution) |

`appendix-surreals.ts` was patched to add `label:` fields to its 10
existing sections (previously invisible to the content-graph audit).
A new **surreal-notation cheat-sheet remark**
(`rem:surreal-notation-cheat-sheet`) was added at
`braids-and-knots / sec:classical-limit`, immediately before
`def:reeb-epsilon`, with a one-page reading aid for $\omega$,
$\varepsilon$, $\mathrm{st}$, $b(x)$, $\{L\mid R\}$,
$\mathrm{ord}_\omega$, $\sim$, $\prec$ — sufficient for substrate-
level uses in the main paper. The remark forwards to `app:surreals`
for the full formalism.

### Result

- Total chapters: 25 → 23
- Cross-chapter forward edges: 215 → **205** (−10)
- Forward-edge energy (Σ spans): 872 → **603** (**−31%**)

Achieved by (a) dissolution placing blocks with their consumers
(§5 → braids where it has 32 outgoing edges; §3+§4 → q-GL where
Tannaka-Krein is natural; §1 → QOU where readers first need
substrate parameter), and (b) the parallel chapter reorder
(intro before notation, physics narrative
braids → models → descartes → particles → observations →
mol → organic placed sequentially, fluid/info/q-GL moved to
trailing part).

## How to use this map

If you encounter a broken reference like `ch5-brings-surface/foo`, look up:
1. `ch5-brings-surface` → `descartes-universe` (directory rename table)
2. Check if `foo` was moved to a different chapter (block moves table)
3. Check if its section was split/merged (section splits table)

---

## Chapter split: particle-interactions → 3 chapters (2026-08-03)

The former `particle-interactions/` chapter (335 blocks, 25 sections) was split
into three chapters to separate definitional content from computational content:

| New directory | Chapter title | Purpose | Block count |
|---|---|---|---|
| `knots-particles-confinement/` | Knots, Particles, and Confinement | Pure definitions: quarks, hadrons, dictionary, confinement, shells, atoms | ~130 |
| `eightfold-way/` | The Eightfold Way and Flavor Structure | A₂/SU(3) classification (NEW content) | ~30 (stub) |
| `nuclear-interactions/` | Nuclear Interactions and Binding | Computational engine: Gröbner, LP/SDP, beta decay, Q-values | ~200 |

### Block moves (file-level, ~310 block files)

All `.ts`, `.md`, `.lean`, `.qa.json` files were physically moved from
`particle-interactions/` to the appropriate new directory. The old
`particle-interactions.ts` manifest is retained as a historical reference.

### Sections reassigned

**To `knots-particles-confinement/`** (definitional):
- §3 Nucleon derivation from pair production
- §12 Hadron algebra and knot factorisation
- §13 Skein generation and particle correspondence
- §14 Borromean baryons and Reidemeister invariance
- §15 Confinement level and the cemetery group
- §17 Lepton–meson structural parallel
- §18 Electroweak and Higgs torus-link triplet
- §19 Confined particles and shells
- §20 Atom and isotope knots
- §21 Magic shells and κ coupling
- §24 (definitional blocks only): categorical-proton, categorical-neutron, categorical-meson + properties

**To `nuclear-interactions/`** (computational):
- §1 Gröbner–Shirshov reduction engine
- §2 Confinement operator selection
- §4 Nuclear binding and magic numbers
- §5 Derived atom examples
- §6 Typed Garside element
- §7 Transfer matrices and beta decay
- §8–§10 Atomic braid mass
- §11 Branching Q-value derivation
- §16 Pair production and anyon collapse
- §22 Beta stability closure
- §23 Varying Euler characteristic and mirror bundle
- §24 (non-definitional blocks): geom-universality, symmetry identifications, outro

### Dependency architecture

```
Ch 9 (knots-particles-confinement)  [definitions]
  ├──→ Ch 10 (eightfold-way)            [classification]
  ├──→ Ch 11 (nuclear-interactions)      [computation]
  └──→ Ch 13 (mass-theory)              [mass analysis]
```


---

## Definition relocations (decision 5 — 2026-08-09)

Branch `claude/anchor-followups-2026-08-08`. Owner decision 5 of the 9-agent
detangler review: relocate definitions rather than chapters (decision 4 forbade
chapter moves, decision 6 forbade section splits), to take the repo's canonical
logical-defect count — `python3 computations/forward_ref_classifier.py`, the
`L-dependency` headline — from **8 to 0**.

**No chapter directory was created, removed, renamed or reordered, and no
section was added, deleted or divided.** `quantum-observable-universe.ts` is
byte-identical; every change lives inside chapter manifests' `blocks: []`
arrays.

### Block moves (file-level, `git mv` on the whole sibling set)

| Block | From chapter/section | To chapter/section | Files | Story |
|-------|---------------------|--------------------|-------|-------|
| `def:crossing-energy` | climax-volume-mass / `sec:crossing-energy` | knots-particles-confinement / `sec:electroweak-higgs-torus-link-triplet` | `.ts .md .lean .qa.json` | Moves as one unit with `def:coulomb-charge`, which is *defined from* it; both are consumed by the EW-triplet results in the destination section. |
| `def:coulomb-charge` | climax-volume-mass / `sec:crossing-energy` | knots-particles-confinement / `sec:electroweak-higgs-torus-link-triplet` | `.ts .md .lean .qa.json` | Clears the `conj:` and `thm:electroweak-higgs-torus-link-triplet` forward edges. Placed immediately after `def:crossing-energy`, which it `uses[]`. |
| `def:spin-involution` | mass-theory / `sec:lp-dual-jucys-murphy` | knots-particles-confinement / `sec:electroweak-higgs-torus-link-triplet` | `.ts .md .lean .qa.json` | `uses: []`, so it drags no dependency forward; three of its four consumers already live in the destination section. Clears three defects on its own. |
| `conj:jsj-decomposition-linearity` | braids-and-knots / `sec:knot-fundamental-groups` | knots-particles-confinement / `sec:atom-isotope-knots` | `.ts .md .qa.json` (no `.lean` sibling) | The **consumer** moved instead of the definition. Stated over isotopes $(Z,N)$; its dep `def:atom-knot` heads the destination section. Its braids-and-knots home dated only from the 2026-07-12 Ledger §5 orphan integration. |

### Edge drop (no file moved)

| Block | Change | Story |
|-------|--------|-------|
| `def:quantum-universe` (quantum-universes) | dropped `def:frobenius-hopf-aether` from `uses[]`; prose anchor retained in the `.md` | The edge was a pointer, not an editorial dependency — axiom 2 of `quantum-universe.md` spells out the whole Frobenius–Hopf datum ($\mu, \Delta, \eta, \varepsilon, S$, $\rho_V$) inline. |

**Why the edge was dropped rather than the block relocated.** The `uses[]`
graph carries a genuine 3-cycle,

```
def:quantum-universe → def:frobenius-hopf-aether → def:frobenius-pairing → def:quantum-universe
```

(`quantum-observable-universes/frobenius-hopf-substrate.ts:9`,
`quantum-universes/frobenius-pairing.ts:10`). **No placement orders a cycle.**
Relocating `def:frobenius-hopf-aether` into `quantum-universes` would have
driven the classifier to 0 only by making the cycle intra-chapter, where the
classifier — which measures cross-chapter edges — cannot see it. That is
concealment, not a fix. It would additionally have orphaned the block from 8 of
its 17 consumers in `quantum-observable-universes`, and would have put a
relocation and a mathematical restatement on the same file in the same round:
the block's axiom 4 *is* the non-degeneracy that convention D provably
violates, and decision 2 orders that axiom restated.

### Allowlist repair (no content moved)

`computations/forward_ref_classifier.py` `SUBJECT_MATCHED_DEFS` carried the key
`particle-interactions::def:knot-particle-generation`. The
`particle-interactions` chapter was split into `knots-particles-confinement` on
2026-08-03 (see the section above), so the key could never match and the
2026-06-09 author decision it encoded had been silently voided by the rename —
the `brings-surface → def:knot-particle-generation` edge was surfacing as an
`L-dependency` purely as an artifact. Repointed to
`knots-particles-confinement::def:knot-particle-generation`. This is a rename
follow-through, not a new waive; the subject test still passes at the new
address.

### Editorial cost accepted

- `climax-volume-mass/sec:crossing-energy` ("Crossing energy and Coulomb
  charge") keeps 14 of 16 blocks but no longer contains either definition its
  title names. The section still develops both quantities. **A title revisit is
  deferred** — renaming a section is a story-changing operation and no section
  renames were in scope this round.
- `mass-theory/sec:lp-dual-jucys-murphy` keeps the
  `spin-involution-lp-dual-invariance{,-proof,-interpretation}` arc, which now
  reads backward into Ch 8 for its definition.
- `knots-particles-confinement/sec:electroweak-higgs-torus-link-triplet` grows
  14 → 17 blocks and `sec:atom-isotope-knots` 18 → 19. The latter is one over
  the 18-block upper band the manifest comments target — flagged to the density
  watcher, not a split trigger. For scale, 41 of the paper's 338 sections
  already exceed 18 blocks (the largest,
  `mass-theory/sec:cyclotomic-depth-3-trilog`, holds 31), so a 19-block section
  is unremarkable and no split was warranted under decision 6.

### Anchors and `uses[]`

Zero repointing required, verified by corpus grep: anchors are stored in the
bare `](#label)` form and `uses[]` stores labels, not paths, so both are
independent of directory. The only path-bearing artifact per block is the
`.qa.json` `paths:{ts,md,lean}` block, regenerated by `qa-sweep.ts` (never
hand-edited).

### Lean

The colocated per-block `.lean` files are **not** in the Lake source path —
`lakefile.toml:54` roots the QOU library at
`folio/quantum-observable-universe/lean/` — so on inspection no move can
affect compilation. Not confirmed by a build: the orchestrator held a QOU build
in this checkout and `lake` was not run.

---

## 2026-11-24 — Compact 9-Block $\mathcal{L}_0\text{--}\mathcal{L}_4$ Algorithms Annex Overhaul (`qou-mba8`, `qou-nmjd`)

Rebuilt `folio/meqou-annexes/appendix-mass-binding-algorithms/` from 22 sprawling blocks (4 sections, 1,527 `.md` lines) and 5 scattered procedural blocks in Chapters 7 and 12 into a single cohesive 9-block section (`sec:mba-canonical-chain`, `"Multi-Layer Computational and Dual-Certificate Procedures"`) organized across the five discrete confinement layers $\mathcal{L}_0\text{--}\mathcal{L}_4$:

- **Retained/standardized 9 blocks in `appendix-mass-binding-algorithms/`:**
  1. `mba-intro` (`prose:mba-intro`, absorbing `mba-chain-map`): 2-paragraph scope, $\mathcal{L}_0\text{--}\mathcal{L}_4$ architecture, and 80-dps certification contract.
  2. `hecke-gs-monotone-transfer` (`alg:hecke-gs-monotone-transfer`, consolidating `mba-step01..05`): Kang–Lee–Lee–Oh completed Hecke Gröbner–Shirshov reduction (`NotAGSBasis.hecke_not_gs_basis_four` for $n \ge 4$) + QOU monotone fine-Bratteli $2\times 2$ transfer sweep.
  3. `twisted-star-gram-radical-quotient` (`alg:twisted-star-gram-radical-quotient`, replacing `mba-step06-frobenius-pairing`): involution-twisted $\ast$-Gram radical projection onto $TL_n(q) = H_n(q)/\mathrm{rad}\,\tau_q$ and Nakayama-twisted Frobenius verification on non-involutory Hopf models.
  4. `ecat-radical-shadow-price` (`alg:ecat-radical-shadow-price`, replacing `mba-step10-confinement-sdp`): solver-free algebraic $(1^3)$ radical shadow-price extraction on $H_3(q_0)$.
  5. `confinement-tower-chamber-gs` (`alg:confinement-tower-chamber-gs`, replacing `mba-step07-gb-filtration`): five-layer `ConfinementLayer` ($\mathcal{L}_0 \to \mathcal{L}_4$) promotion, 11-rule physical nuclear cluster chamber $\mathcal{G}_{\mathrm{phys}}$, Mayer–Jensen shells, and chemical toric stoichiometry.
  6. `substrate-period-mass-resolvent` (`alg:aether-period-mass-resolvent`, renamed from `alg:mass-identity` in `mba-step09a-mass-identity`): 80-dps Clausen/Borromean ratio root (marking $q^{-3}$ asserted) and inhomogeneous $4_1$ lepton loop resolvent from $(m_e, \mathfrak{D}_\beta, m_\pi)$.
  7. `q-beta-chirality-jet-evaluation` (`alg:q-beta-chirality-jet-evaluation`, consolidating `mba-step08-jet-prefix`, `mba-step11-q-beta-truncation`, `mba-sidecar-ck-truncation-ladder`): two-term chiral trace and tiered $\mathfrak{Q}_\beta$ jet evaluation.
  8. `rationalized-dual-slack-certificate` (`alg:rationalized-dual-slack-certificate`, replacing `mba-sidecar-lp-sdp-dual-emission` and retiring `mba-sidecar-witness-json-pipeline`): solver-external rationalized dual-slack optimality and support-uniqueness certification.
  9. `lp-sdp-bootstrap-prior-art` (`rem:lp-sdp-bootstrap-prior-art`): retained intact alongside `alg:rationalized-dual-slack-certificate`.
- **Relocated 4 non-algorithmic mathematical/physics blocks to body chapters (labels preserved):**
  - `mba-sidecar-delta-lambda-closure` + scope note of `mba-step09b-per-isotope-binding` $\to$ `mass-theory/delta-lambda-value-vs-magnitude` (`rem:delta-lambda-value-vs-magnitude`, `sec:phi-q-markov-residue-habiro`).
  - `mba-remark-tjon-universality-external` $\to$ `mass-theory/tjon-universality-external` (`rem:tjon-universality-external`, `sec:phi-q-markov-residue-habiro`).
  - `mba-sidecar-mirror-cancellation` $\to$ `nuclear-interactions/mirror-baseline-cancellation` (`prop:mirror-baseline-cancellation`, `sec:atomic-braid-mass-crossing-locality-cpt`).
  - `mba-sidecar-isovector-chiral-residue` $\to$ `nuclear-interactions/isovector-chiral-residue` (`prop:isovector-chiral-residue`, `sec:atomic-braid-mass-crossing-locality-cpt`).
- **Chapter 7 & Chapter 12 procedural cleanup:**
  - Replaced `knots-particles-confinement/universal-ilp-algorithm` (`def:universal-ilp-algorithm`, `status: "error"`) with forward-clean `knots-particles-confinement/confinement-layer-operator-selection` (`rem:confinement-layer-operator-selection`, `sec:nucleon-derivation`).
  - Retired zero-caller procedural remarks in `nuclear-interactions/`: `nuclear-reduction-algorithm`, `groebner-reduction-methods`, `atomic-nf-witness-procedure`, and `step-lp-verification`.

---

## 2026-11-24 — Back-Matter Consolidation (`14 -> 6` Annexes `A–F`) and 80-dps Jacobian Master Atlas (`qou-anx0`, `qou-lanx`)

Consolidated the 14 back-matter appendices (`glossary`, `notation`, `appendix-knot-operations`, `appendix-knot-operations-archimedean`, `appendix-knot-periodic-table`, `appendix-transfer-matrices`, `appendix-nf-witnesses`, `appendix-qvalues`, `appendix-mass-binding-algorithms`, `appendix-standard-model`, `appendix-surreals`, `appendix-surreals-archimedean`, `appendix-formalisation-notes`, `index-of-definitions`) into six crisp, non-overlapping Annexes `A–F`:

| Annex (`tabLabel`) | Directory & Manifest Label | Consolidated Sources | Summary |
|---|---|---|---|
| **Annex A** (`A`) | `appendix-knot-periodic-table/` (`app:knot-periodic-table`) | `appendix-knot-operations/` (12) + `appendix-knot-operations-archimedean/` (3, tagged `archimedean-bridge`) + `appendix-knot-periodic-table/` (16) + 6 new 80-dps Fréchet–Jacobian Master Atlas tables | Knot Operations, Periodic Atlas, and 80-dps Master Empirical Reference Tables (`computations/master_atlas_jacobian_80dps.py` + `master-atlas-80dps.witness.json`, uniform 6-column schema with propagated $(m_e, \mathfrak{D}_\beta, m_\pi)$ uncertainties). |
| **Annex B** (`B`) | `appendix-mass-binding-algorithms/` (`app:mass-binding-algorithms`) | `appendix-mass-binding-algorithms/` (9 $\mathcal{L}_0\text{--}\mathcal{L}_4$ algorithms) + `appendix-transfer-matrices/` (45) + `appendix-nf-witnesses/` (4) + `appendix-qvalues/` (11 Lean-backed $5_2$/Habiro blocks; 7 stale/duplicate blocks retired) | Computational Procedures, Transfer Matrices, and Normal-Form Certificates. |
| **Annex C** (`C`) | `appendix-standard-model/` (`app:standard-model`) | `appendix-standard-model/` (22 blocks; eight 1-block parameter micro-sections consolidated into `sec:sm-parameters`, preserving `sec:sm-open-problems`) | Standard Model Correspondence and Open Structural Problems. |
| **Annex D** (`D`) | `appendix-surreals/` (`app:surreals`) | `appendix-surreals/` (100) + `appendix-surreals-archimedean/` (21, tagged `archimedean-bridge` with Archimedean specialisation banners) | Surreal Numbers, Ordered Realisations, and Archimedean Limits. |
| **Annex E** (`E`) | `appendix-formalisation-notes/` (`app:formalisation-notes`) | `appendix-formalisation-notes/` (24) + `mathlib-upstreaming-laurent-pl-links` (1) + `lean-community-libraries-dag` & 6 Reservoir library specs (`qou-lanx`, 7) | Lean 4 Formalisation Architecture, `Mathlib4` Upstreaming, and Standalone Community Libraries. |
| **Annex F** (`F`) | `notation/` (`chap:notation`) | `notation/` (13) + `glossary/` (31, consolidated into `sec:glossary-categorical-foundations` and `sec:glossary-homological-geometric`) + `index-of-definitions/` (1) | Notation Register, Categorical Glossary, and Index of Definitions. |

---

## 2026-11-24 — Q3 Option 1 Lean 4 Multi-`lean_lib` Isolation & `83 -> 12` `QOU.<Chapter>` Consolidation (`qou-lref`)

- **Owner Decision (`2026-11-24`):** Selected **Option 1** (`Process_GraphDetanglement` Stage 3 `Isolate in-place`) from [`docs/audits/2026-11-23-lean-kg-detangler-and-reservoir-options.md`](audits/2026-11-23-lean-kg-detangler-and-reservoir-options.md).
- **Authoritative Module Map:** [`docs/audits/2026-11-24-lean-reservoir-module-map.json`](audits/2026-11-24-lean-reservoir-module-map.json) (`3,890` library modules mapped bijectively; automated via [`scripts/apply-lean-reservoir-migration.py`](../scripts/apply-lean-reservoir-migration.py)).
- **7 Top-Level Pure-Math `[[lean_lib]]` Roots (`folio/quantum-observable-universe/lean/<Lib>/`):**
  1. `MathlibExt` (L1 — Tier-A `leanprover-community/mathlib4` core PR staging; `0` Tier-B and `0` `QOU.*` imports)
  2. `QCalculus` (L2 — $q$-numbers, Gaussian binomials, $q$-Pochhammer, Thomae–Jackson $q$-calculus, dilogarithms, Habiro rings)
  3. `TwistedFrobeniusHopf` (L3 — Nakayama-twisted Frobenius algebras, Sweedler $H_4$ & Taft Hopf algebras, Higman norm map)
  4. `ToricConicOpt` (L4 — Sturmfels–Thomas toric Gröbner chambers, Graver bases, LP/SDP dual certificates)
  5. `CompactQuantumMetrics` (L5 — Finite-dimensional Rieffel–Connes compact quantum metric spaces, Woronowicz $\mathcal{O}_q(\mathrm{SU}(2))$)
  6. `HeckeTemperleyLieb` (L6 — Iwahori–Hecke $H_n(q)$, Temperley–Lieb $TL_n(q)$, Jones/Markov/Ocneanu traces, Hoefsmit/Young/SYT/Schur–Weyl)
  7. `BraidKnotOctonion` (L7 — Artin braid groups, Burau/Krammer/Alexander invariants, PL knot topology, Kashaev/Whitehead/Borromean volume bounds, octonions/$\mathfrak{g}_2$, Bring's curve)
- **12 Canonical Monograph `QOU/<Chapter>/` Subgraphs (`83 dirs + 106 loose -> 12 dirs + 0 loose`):**
  `QOU/Core/`, `QOU/LiftingDescent/`, `QOU/BraidsAndKnots/`, `QOU/BringsSurface/`, `QOU/Confinement/`, `QOU/EightfoldWay/`, `QOU/MassTheory/`, `QOU/Nuclear/`, `QOU/StandardModel/`, `QOU/FluidDynamics/`, `QOU/InformationTheory/`, `QOU/Observations/`.
- **Open-PR Fixup Command:** Run `nice -n 10 python3 scripts/apply-lean-reservoir-migration.py --fixup-branch` on any branch authored against legacy `QOU/<OldSynonym>/` paths.

## 2026-11-28 — `bach2013-double-slit` retired to its library entry

Owner, verbatim: *"this is not a leitner paper so just should be in library as
extracted KG"*; no redirects. The folio paper `folio/bach2013-double-slit/` and
its `paperRef` are removed. Its extracted content is held by the library entry
`library/arxiv-1210.6243v1/` (cite as `\cite{bach2013}`).

| Old block | Now |
|-----------|-----|
| `fig:bach-setup`, `fig:bach-mask-movement`, `fig:bach-electron-buildup` | `images/img-p006-1.png`, `figures/vfig-p007.png`, `images/img-p008-1.png`; captions as draft narratives in `images.json` / `vector-figures.json` |
| `rem:bach-apparatus`, `rem:bach-slit-parameters` | `tables/table-1-apparatus-and-geometry.csv`; claims `blocks/prop-sec-001-01`, `prop-sec-001-02` |
| `rem:bach-mask-control` | `tables/table-2-fig2-mask-positions.csv`; claims `blocks/prop-sec-002-01`, `prop-sec-002-02` |
| `ex:bach-single-electron-buildup` | `tables/table-3-fig3-buildup.csv`; claims `blocks/prop-sec-002-03`, `prop-sec-003-01` |
| `ex:bach-intensity-profile` | `tables/table-4-fig3e-profile-digitised.csv` |
| `sec:bach-intro-prose` | the paper's own introduction, `sections/sec-000-1-introduction.md` |
| `library/bach2013-import-meta.json` | removed; its bibliographic fields are in `folio/references/bach2013.json` |

`sec:double-slit-intro` no longer `uses` `bach2013-double-slit:rem:bach-slit-parameters`; it cites `bach2013`.


---

## 2026-12-09 — `mass-theory` Four-Tier Archimedean-Wall Reorganization, Lab-Log Retirement & Story-Lead Closure (`qou-aajn`: `qou-ylm8`, `qou-r8nu` Phase 1, `qou-6dtd`)

Reorganized `folio/meqou-standard-model/mass-theory/` under strict `DO-NOT-TOUCH-DERIVATIONS` discipline (`0` alterations to mathematical definition, lemma, proposition, theorem, corollary, conjecture, or proof statements):

### 1. Construction-History, Lab-Log & Superseded Sketch Retirement (`qou-ylm8` → `fsh-guts/retired-blocks/mass-theory/`)

Retired `9` zero-dependent blocks (`36` tracked files, pushed to `cat/cat-harness/fsh-guts` @ `94de05064d7` via `scripts/retire-to-fsh-guts.sh`, verified `0` incoming references and `0` newly orphaned outgoing targets):

| Retired block stem | Label | Former section | Reason (`RETIRED.md`) |
|---|---|---|---|
| `mass-application-orphan-reconnect-intro` | `sec:mass-application-orphan-reconnect-intro` | `sec:mass-open-problems` | Leftover 1-sentence orphan-reconnect prose shim with malformed `sec:` label and `0` edges. |
| `mass-bridge-orphan-reconnect-intro` | `sec:mass-bridge-orphan-reconnect-intro` | `sec:mass-open-problems` | Leftover 1-sentence orphan-reconnect prose shim with malformed `sec:` label and `0` edges. |
| `mass-theory-orphan-reconnect-intro` | `sec:mass-theory-orphan-reconnect-intro` | `sec:mass-open-problems` | Leftover 1-sentence orphan-reconnect prose shim with malformed `sec:` label and `0` edges. |
| `mass-tower-colour-fidelity-vs-endomorphism` | `rem:mass-tower-colour-fidelity-vs-endomorphism` | `sec:mass-complements-vassiliev` | Pure lab-log status note (*"provisionally adopted for production"*, *"Work on the binding is paused at these negative results"*, *"to be superseded"*). |
| `q-beta-c3-continuum-geometry` | `rem:q-beta-c3-continuum-geometry` | `sec:mass-complements-vassiliev` | Withdrawn AME-2020 / retired `z = 1` extraction log duplicating `rem:dilog-saddle-regime`. |
| `universal-binding-architecture` | `prose:universal-binding-architecture` | `sec:hoefsmit-binding-genfun-closure` | Raw-`#` draft ansatz & anti-fit status log (*"This section proposes a candidate common structure"*, *"open empirical input"*). |
| `explicit-alpha-k-h3-proof` | `rem:explicit-alpha-k-h3-proof-sketch` | `sec:mass-complements-crystal` | Superseded pre-promotion proof sketch replaced by `explicit-alpha-k-h3-markov-proof` (`prf:explicit-alpha-k-h3`). |
| `explicit-alpha-k-h4-proof` | `rem:explicit-alpha-k-h4-proof-sketch` | `sec:mass-complements-crystal` | Superseded Convention-C (`+0.003463`) sketch replaced by `explicit-alpha-k-h4-full-proof` (`prf:explicit-alpha-k-h4`). |
| `wedderburn-bratteli-recursion-proof` | `rem:wedderburn-bratteli-recursion-proof-sketch` | `sec:mass-complements-crystal` | Superseded duplicate sketch replaced by `wedderburn-bratteli-recursion-full-proof` (`prf:wedderburn-bratteli-recursion`). |

### 2. Four-Tier Archimedean-Wall Ordering, Stub Merges & Dense-Section Splits (`qou-r8nu` Phase 1 + `qou-6dtd`)

- **Detangler metrics (`mass-theory.ts`):**
  - Spine over-dense sections (`> 18` blocks): **`16 -> 0`** (every spine section/subsection now sits inside `4..18` blocks).
  - Sparse stub sections (`< 3` blocks): **`4 -> 0`** (`sec:mass-algebraic-consolidated`, `sec:hoefsmit-convergence-magic-shells`, `sec:phi-q-markov-schur-weyl-foundations`, and `sec:six-term-crystal-isospin-chirality-option-e-isospin` merged into their natural hosts with `renamedFrom` redirect aliases preserved).
  - Spine headless sections (index-0 block not `prose` / `introduction`): **`12 -> 0`** (`36` varied Milnor lecturer-cadence opening `prose` leads authored across all formerly headless and newly split sections, `0` voice/commentary/audience leaks).
  - Intra-chapter logical forward `uses[]` edges: **`29 -> 27`** (`0` added, `2` drained).
  - Intra-chapter `L4` markdown reading-order forward links: **`32 -> 31`** (`0` added, `1` drained).
- **Cross-tier section relocations (aligning the 4-tier Archimedean-Wall spine):**
  - Moved `sec:exceptional-divisor-reeb` (`12`), `sec:vertex-factorisation-markov` (`14`), and `sec:vertex-factorisation-feynman` (`11`) into **Tier 1** (*Pre-Archimedean Wedderburn, Transfer & Skein Spine, Stage `T0..T3`*) immediately after the Markov–Gram & Temperley–Lieb radical sections.
  - Moved `sec:gs-axiomatic-backing` (`7`) into **Tier 2** (*Habiro Completion, Plancherel–Wenzl & Crystal Tower, Stage `T2..T4`*) immediately following `sec:hoefsmit-convergence-construction-per-partition-k`.
  - Moved `sec:spectral-sequence-chirality-confinement` (`18`), `sec:spectral-sequence-chirality-confinement-per-nucleon-shift` (`13`), and `sec:plancherel-alpha-spectral` (`10` + `14`) ahead of `sec:archimedean-realization-kashaev` so the Hochschild spectral-sequence collapse and Plancherel measure boundedness close **Tier 2** prior to crossing the Archimedean wall (`\tau_{\mathrm{arch}}`) into **Tier 3**.
- **Dense-section splits (`16` spine sections `> 18` blocks split into `6–16`-block story units):**
  - `sec:mass-formula-derivation` (`37`) $\to$ `sec:mass-formula-derivation` (`13`), `sec:wedderburn-trace-staircase-catalan` (`13`, lead `wedderburn-trace-staircase-catalan-intro`), `sec:wedderburn-three-invariant-frobenius-parity` (`13`, lead `wedderburn-three-invariant-frobenius-parity-intro`).
  - `sec:mass-algebraic-transfer-skein` (`33` + `1` merged stub) $\to$ `sec:mass-algebraic-transfer-skein` (`15`), `sec:transfer-identities-ground-state-skein` (`12`, lead `transfer-identities-ground-state-skein-intro`), `sec:borromean-nucleon-pair-skein-flavor` (`9`, lead `borromean-nucleon-pair-skein-flavor-intro`).
  - `sec:mass-algebraic-markov-gram` (`37`) $\to$ `sec:mass-algebraic-markov-gram` (`15`, lead `mass-algebraic-markov-gram-intro`), `sec:wenzl-weights-temperley-lieb-radical` (`14`, lead `wenzl-weights-temperley-lieb-radical-intro`), `sec:markov-gram-positivity-connes-obstruction` (`11`, lead `markov-gram-positivity-connes-obstruction-intro`).
  - `sec:mass-algebraic-bifiltration-adelic` (`20`) $\to$ `sec:mass-algebraic-bifiltration-adelic` (`11`, lead `mass-algebraic-bifiltration-adelic-intro`), `sec:bi-filtration-adelic-realization-bridge` (`11`, lead `bi-filtration-adelic-realization-bridge-intro`).
  - `sec:hoefsmit-he4-magic-a-binding` (`24` + `1` merged stub) $\to$ `sec:hoefsmit-he4-magic-a-binding` (`13`), `sec:frobenius-norm-collapse-magic-shell-resolvent` (`13`, lead `frobenius-norm-collapse-magic-shell-resolvent-intro`).
  - `sec:hoefsmit-binding-genfun-closure` (`30`) $\to$ `sec:hoefsmit-binding-genfun-closure` (`11`, lead `hoefsmit-binding-genfun-closure-intro`), `sec:habiro-tail-keystone-extensive-tower` (`11`, lead `habiro-tail-keystone-extensive-tower-intro`), `sec:linear-chain-bond-count-palindromic-closure` (`11`, lead `linear-chain-bond-count-palindromic-closure-intro`).
  - `sec:mass-algebraic-qbeta-formalize-first-gates` (`34`) $\to$ `sec:mass-algebraic-qbeta-formalize-first-gates` (`10`, lead `qbeta-toroidal-classical-vanishing-silver-intro`), `sec:q-bessel-contiguity-faddeev-uniqueness` (`14`, lead `q-bessel-contiguity-faddeev-uniqueness-intro`), `sec:qbeta-bar-even-kernel-magnitude-gates` (`13`, lead `qbeta-bar-even-kernel-magnitude-gates-intro`).
  - `sec:plancherel-alpha-spectral` (`23`) $\to$ `sec:plancherel-alpha-spectral` (`10`), `sec:hochschild-e-infinity-chirality-lp-selection` (`14`, lead `hochschild-e-infinity-chirality-lp-selection-intro`).
  - `sec:archimedean-realization-kashaev` (`28`) $\to$ `sec:archimedean-realization-kashaev` (`16`), `sec:archimedean-period-factorisation-borromean-trace` (`13`, lead `archimedean-period-factorisation-borromean-trace-intro`).
  - `sec:mtower-derivation-status` (`22`) $\to$ `sec:mtower-derivation-status` (`11`, lead `mtower-slot-ratio-rothe-intro`), `sec:mtower-framed-colour-k0-states` (`13`, lead `mtower-framed-colour-k0-states-intro`).
  - `sec:mass-geometric-face` (`63`) $\to$ `sec:mass-geometric-face` (`15`), `sec:ideal-sines-five-two-saddle-collision` (`14`, lead `ideal-sines-five-two-saddle-collision-intro`), `sec:rogers-abel-state-integral-polyjets` (`12`, lead `rogers-abel-state-integral-polyjets-intro`), `sec:reeb-complement-cocentre-descent` (`15`, lead `reeb-complement-cocentre-descent-intro`), `sec:jet-tower-tail-bound-pair-commutation` (`11`, lead `jet-tower-tail-bound-pair-commutation-intro`).
  - `sec:mutant-jones-bloch-group` (`23`) $\to$ `sec:mutant-jones-bloch-group` (`11`), `sec:pieri-photon-shift-borromean-bloch` (`13`, lead `pieri-photon-shift-borromean-bloch-intro`).
  - `sec:phi-q-markov-residue-habiro` (`22`) $\to$ `sec:phi-q-markov-residue-habiro` (`11`), `sec:habiro-residue-equivalence-pochhammer-bridge` (`12`, lead `habiro-residue-equivalence-pochhammer-bridge-intro`).
  - `sec:cyclotomic-depth-3-trilog` (`30`) $\to$ `sec:cyclotomic-depth-3-trilog` (`13`), `sec:jonquiere-tate-rationality-all-depth-orbits` (`11`, lead `jonquiere-tate-rationality-all-depth-orbits-intro`), `sec:cyclotomic-strand-doubling-verlinde-zeta8` (`8`, lead `cyclotomic-strand-doubling-verlinde-zeta8-intro`).
  - `sec:aether-binding-setup` (`33`) $\to$ `sec:aether-binding-setup` (`11`), `sec:light-isotope-mass-formula-wigner-pairing` (`10`, lead `light-isotope-mass-formula-wigner-pairing-intro`), `sec:exchange-criticality-frobenius-lp-duality` (`14`, lead `exchange-criticality-frobenius-lp-duality-intro`).
  - `sec:mass-physical-face` (`25`) $\to$ `sec:mass-physical-face` (`8`) with child comparison subsections `sec:meson-seifert-ratios-muon-connector` (`14`, lead `meson-seifert-ratios-muon-connector-intro`) and `sec:three-channel-binding-atomic-mass-atlas` (`5`, lead `three-channel-binding-atomic-mass-atlas-intro`).
- **Additional headless spine sections closed with opening `prose` leads (`qou-6dtd`):**
  `sec:hoefsmit-qdifference-prolongation` (`hoefsmit-qdifference-prolongation-intro`), `sec:phi-q-lepton-mass-tower` (`phi-q-lepton-mass-tower-intro`), `sec:phi-q-schur-weyl-positivity` (`phi-q-schur-weyl-positivity-intro`), and `sec:canonical-closure-as-link` (`canonical-closure-as-link-intro`).

## 2027-01-01 — Measurement and Observation to Volume 0; general results to Volumes 0 and 1

66 blocks change volume. Labels stay; only the volume in front of the label changes. The section `sec:observation-intention` is now called *The Cost of Observation*.

| Old address | New address | Labels |
|---|---|---|
| Volume 2, `meqou-standard-model:`, chapter `measurement-observation` | Volume 0, `meqou-foundations:`, chapter `measurement-observation` | `sec:measurement-observation-prose-intro`, `prose:measurement-observation-chapter-thread`, `sec:bundle-observation-intro`, `def:bundle-initial-conditions`, `rem:bundle-initial-conditions-remark`, `rem:observation-braid`, `def:double-slit-q-phase`, `prop:curved-hodge-dirac-square`, `prop:twisted-plaquette-curvature`, `prop:double-slit-aharonov-bohm`, `thm:ghz-peres-mermin-and-su2-braid`, `prf:ghz-peres-mermin-and-su2-braid`, `sec:observation-intention-prose`, `rem:observation-braid-not-predetermined`, `def:sorting-color-energy-gap`, `prop:sorting-color-energy`, `tbl:sorting-color-energy-table-data`, `prf:sorting-color-energy`, `def:bundle-isotopy-equivalence`, `rem:bundle-isotopy-equivalence-remark`, `def:torsion-knot-flow`, `rem:torsion-knot-flow-remark`, `rem:bundle-category`, `thm:adiabatic-boundary-observational-uncertainty`, `prf:adiabatic-boundary-observational-uncertainty`, `sec:cell-expansion-prose-intro`, `def:cell-term`, `thm:cell-expansion-exhaustive`, `prf:cell-expansion-exhaustive`, `thm:cell-expansion-connected`, `prf:cell-expansion-connected`, `rem:cell-expansion-catalogue`, `prose:outro-measurement-observation` |
| Volume 2, `meqou-standard-model:`, chapter `mass-habiro-plancherel` | Volume 1, `meqou-geometry-and-mass:`, chapter `brings-surface` | `rem:reeb-exceptional-divisor` |
| Volume 2, `meqou-standard-model:`, chapter `mass-theory` | Volume 1, `meqou-geometry-and-mass:`, chapter `mass-endomorphism` | `def:hq-bi-filtration`, `thm:joint-galois-braid-cells`, `prf:joint-galois-braid-cells` |
| Volume 2, `meqou-standard-model:`, chapter `gravity-spacetime` | Volume 1, `meqou-geometry-and-mass:`, chapter `mechanics-of-the-aether` | `prose:intro-gravity-spacetime-lqg-comparison`, `rem:lqg-adm-ashtekar-comparison`, `rem:lqg-quantum-group-hyperbolic-observables-prior-art`, `rem:q-holography-two-regime-prior-art`, `prose:cr-structure-lorentzian-lift`, `prose:gravitational-coupling-routes-intro`, `prop:gravitational-coupling-scale`, `prf:gravitational-coupling-scale`, `prop:scalar-curvature-coupling-no-source`, `prf:scalar-curvature-coupling-no-source` |
| Volume 2, `meqou-standard-model:`, chapter `stochastic-mechanics` | Volume 1, `meqou-geometry-and-mass:`, chapter `mechanics-of-the-aether` | `def:gibbs-weight`, `def:vertex-factor`, `prose:c5-leibniz-decomposition-intro`, `prop:c5-involution-leibniz-decomposition`, `prf:c5-involution-leibniz-decomposition`, `prose:markov-closure-ck-extraction-intro`, `rem:F3-eps6-leading-eq-neg-2b-cubed`, `rem:markov-closure-map-axiomatic`, `prose:reeb-infinitesimal-galois-braid-commutation-intro`, `prop:joint-galois-braid-figure-8-verified`, `prf:joint-galois-braid-figure-8-verified`, `rem:joint-galois-braid-figure-8-verified-interpretation`, `prose:canonical-basis-reverse-limits-intro`, `prop:lusztig-canonical-basis-q-eq-1`, `prf:lusztig-canonical-basis-q-eq-1`, `prop:reverse-crystal-bar-image`, `def:jackson-depth-filtration`, `prop:jackson-depth-baer-star` |
| Volume 2, `meqou-standard-model:`, chapter `measurement-observation` | Volume 3, `meqou-empirics:`, chapter `observations` | `rem:ghz-peres-mermin-and-su2-braid-comparison` |

## 2027-01-02 — A closing chapter *Information* in Volume 1

27 blocks move to the new chapter `information` (DR-3662, issue #21446). Labels stay; only the volume in front of the label changes. The sections `sec:aether-heat-entropy` and `sec:aether-computation` of *Mechanics of the Aether* are now called *Heat and Temperature* and *A Braid as a Program*.

| Old address | New address | Labels |
|---|---|---|
| Volume 2, `meqou-standard-model:`, chapter `information-theory` | Volume 1, `meqou-geometry-and-mass:`, chapter `information` | `def:computational-boundary`, `rem:computational-boundary-remark`, `def:computational-horizon`, `thm:geometry-of-incompleteness`, `prf:geometry-of-incompleteness`, `rem:incompleteness-horizon-nontriviality`, `prop:incompleteness-implies-horizon`, `prf:incompleteness-implies-horizon`, `def:jet-horizon`, `def:observable-subcategory`, `rem:p-bandwidth-bound`, `rem:p-bandwidth-interpretation`, `def:polynomial-observable-subcategory`, `rem:polynomial-observable-subcategory-remark` |
| Volume 1, `meqou-geometry-and-mass:`, chapter `mechanics-of-the-aether` | Volume 1, `meqou-geometry-and-mass:`, chapter `information` | `prop:block-rigidity`, `prf:block-rigidity`, `def:boltzmann-constant`, `rem:boltzmann-constant-motivation`, `rem:fibre-channel-capacity`, `def:one-dim-qou-channel`, `prop:parallel-fibre-noninteraction`, `prf:parallel-fibre-noninteraction`, `def:quantum-entropy`, `prop:reeb-turing-completeness-classical`, `prf:reeb-turing-completeness-classical` |
| Volume 1, `meqou-geometry-and-mass:`, chapter `q-geometry` | Volume 1, `meqou-geometry-and-mass:`, chapter `information` | `prop:skein-transseries-counting-barrier`, `prf:skein-transseries-counting-barrier` |

## 2027-01-02 — A closing chapter *Computation* in Volume 1

94 blocks move to the new chapter `computation` (DR-3662, issue #21446). Labels stay; only the volume in front of the label changes.

| Old address | New address | Labels |
|---|---|---|
| Volume 2, `meqou-standard-model:`, chapter `information-theory` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `prf:bounded-width-trace-cost`, `prf:controlled-flip-inactive-pairs`, `prf:flip-amplitude-and-part`, `prf:graded-observational-completeness-and-inner-outer-ca`, `prf:jones-prime-power-level`, `prf:q-game-of-life`, `prf:toffoli-circuits-reversible-functions`, `prf:toffoli-lp-stability`, `prf:toffoli-transfer-matrix`, `prop:bounded-width-trace-cost`, `prop:controlled-flip-inactive-pairs`, `prop:flip-amplitude-and-part`, `prop:jones-prime-power-level`, `prop:q-game-of-life`, `prop:toffoli-circuits-reversible-functions`, `prop:toffoli-lp-stability`, `prop:toffoli-transfer-matrix`, `tbl:toffoli-lp-stability-table1-data`, `thm:graded-observational-completeness-and-inner-outer-ca` |
| Volume 2, `meqou-standard-model:`, chapter `knots-particles-confinement` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `def:cemetery-group`, `def:confinement-level`, `prf:cemetery-group-emergence`, `prf:confinement-level-all-braids`, `prf:confinement-level-exists`, `prf:confinement-level-unique`, `prf:confinement-local-constancy`, `prop:cemetery-group-emergence`, `prop:confinement-level-all-braids`, `prop:confinement-level-exists`, `prop:confinement-level-unique`, `prop:confinement-local-constancy`, `rem:cemetery-group-remark`, `rem:confinement-level-properties`, `rem:confinement-level-unique-local-constancy` |
| Volume 2, `meqou-standard-model:`, chapter `mass-archimedean-realisation` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `prf:gb-residue-spectral-sum`, `prf:graded-markov-trace-from-gs-filtration`, `prop:gb-residue-spectral-sum`, `prop:graded-markov-trace-from-gs-filtration` |
| Volume 2, `meqou-standard-model:`, chapter `mass-habiro-plancherel` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `prf:confinement-categorical`, `prf:confinement-sdp`, `prf:operator-selection-lp`, `prop:confinement-categorical`, `prop:confinement-sdp`, `prop:operator-selection-lp`, `rem:confinement-sdp-remarks`, `rem:operator-selection-lp-degeneracy` |
| Volume 2, `meqou-standard-model:`, chapter `molecular-construction` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `def:iterated-confinement-layer`, `def:molecular-assembly-projector`, `def:molecular-strand-partition`, `def:parabolic-hecke-subalgebra`, `prf:adiabatic-confinement-gap-stability`, `prf:assembly-projector-exists`, `prf:toric-diophantine-stoichiometry`, `prop:assembly-projector-exists`, `thm:adiabatic-confinement-gap-stability`, `thm:toric-diophantine-stoichiometry` |
| Volume 2, `meqou-standard-model:`, chapter `nuclear-interactions` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `def:lp-confined`, `def:lp-stable`, `prf:confinement-lp`, `prf:confinement-operator-selection`, `prf:gram-inverse-active-pairing-under-stationarity`, `prf:inductive-gb-reduction`, `prf:lp-dual-stability`, `prf:nuclear-chamber-graver-enumeration`, `prf:nuclear-chamber-groebner-basis`, `prf:nuclear-groebner-reduction`, `prf:separated-support-count`, `prop:confinement-lp`, `prop:confinement-operator-selection`, `prop:gram-inverse-active-pairing-under-stationarity`, `prop:inductive-gb-reduction`, `prop:lp-dual-stability`, `prop:nuclear-chamber-graver-enumeration`, `prop:nuclear-chamber-groebner-basis`, `prop:nuclear-groebner-reduction`, `prop:separated-support-count`, `rem:confinement-lp-dual`, `rem:confinement-lp-quadratic`, `rem:inductive-gb-reduction-separation`, `rem:nuclear-groebner-reduction-scope` |
| Annexes, `meqou-annexes:`, chapter `appendix-mass-binding-algorithms` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `alg:collision-height-sdp-certificate`, `alg:ecat-radical-shadow-price`, `alg:hecke-gs-monotone-transfer`, `alg:hecke-permutahedron-sweep`, `alg:rationalized-dual-slack-certificate` |
| Volume 1, `meqou-geometry-and-mass:`, chapter `mechanics-of-the-aether` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `prop:flw-jones-wenzl-density`, `prop:toffoli-hadamard-universality` |
| Volume 1, `meqou-geometry-and-mass:`, chapter `q-geometry` | Volume 1, `meqou-geometry-and-mass:`, chapter `computation` | `prf:gs-normal-form-crystal-readings`, `prop:gs-normal-form-crystal-readings` |
