# MEQOU split, detangle part 2: proposed block moves (bean qou-mvsp)

Owner ruling 2026-12-29 22:20Z (card): *"Mix: pointers stay, dependencies move"*.
The 41 pointer links (a remark, example, table or section that cites a later
volume) stay and become cross-paper links when the papers split. The 49
dependency links (a definition, statement or proof leaning on a later volume)
are removed by moving blocks. **Nothing below is applied yet**; each group
waits for the owner's go-ahead.

Measured on branch `claude/meqou-detangle-2026-12-29` (after part 1, PR 21627):
90 forward edges, 49 from non-pointer blocks. Volumes: 0 Foundations,
1 Geometry and Mass, 2 The Standard Model and Matter, 3 Empirics.
"Needs" below is the target's transitive `uses` closure inside later volumes,
so moving a target back drags those blocks with it.

A move changes a block's chapter only: label, text, Lean declaration and Lean
library are unchanged (the `lean/` library does not move). Content-block
sibling `.lean` files move with their block.

## Group 1. Knot-volume results go back to Vol 1 (q-geometry): 8 blocks, clears 13 edges

Vol 1's figure-eight, five-two and Thurston volume results cite Vol 2's
gluing and torus-link results, and Vol 2's torus-link pair cites Vol 1's
Thurston additivity back, so the two chapters form a cycle. Move into
`q-geometry`:

| block | from |
|---|---|
| prop:ideal-gluing-presentation | mass-archimedean-realisation |
| prop:torus-links-not-hyperbolic | mass-archimedean-realisation |
| prop:torus-link-simplicial-volume-zero | mass-archimedean-realisation |
| thm:closed-braid-simplicial-volume | mass-archimedean-realisation |
| thm:cusped-ideal-simplicial-norm | mass-archimedean-realisation |
| prop:figure-eight-kashaev-habiro-reading | mass-archimedean-realisation |
| prop:coloured-jones-q-holonomic | mass-habiro-plancherel |
| thm:coloured-jones-twist-knots | mass-habiro-plancherel |

And move forward from `quantum-observable-universes` (Vol 0) into `q-geometry`
the five-two triangulation trio: prop:five-two-four-ideal-tetrahedra, its
proof, cor:five-two-triangulation-classes-agree.

## Group 2. Single targets go back: 6 blocks, clears 8 edges

| block | from | to |
|---|---|---|
| prop:drinfeld-kohno-theorem | mass-endomorphism (1) | braids-and-knots (0) |
| prop:hecke-separable-quantum-integers | mass-endomorphism (1) | quantum-observable-universes (0) |
| prop:markov-trace-recursive-reducer | mass-endomorphism (1) | braids-and-knots (0) |
| prop:shell-closure-normal-form | mass-habiro-plancherel (2) | braids-and-knots (0) |
| prop:bar-fixed-normal-forms | nuclear-interactions (2) | mass-endomorphism (1) |
| def:brings-surface | q-geometry (1) | braids-and-knots (0) |

`def:brings-surface` moving into Vol 0 is the one structural choice here: the
alternative is moving prop:removable-curls-force-a-disc (and its proof)
forward into Vol 1.

## Group 3. Statement and its proof go forward: 9 blocks plus proofs, clears 13 edges

Each statement's only earlier dependent is its own proof, so the pair moves.

| statement | from | to |
|---|---|---|
| thm:photon-vertex-least-action | quantum-observable-universes (0) | particles-defined (2) |
| prop:photon-electron-minimal-pair | quantum-observable-universes (0) | particles-defined (2) |
| prop:vertex-sum-is-weighted-character-sum | braids-and-knots (0) | mass-theory (2) |
| prop:strand-pair-submodules | braids-and-knots (0) | eightfold-way (2) |
| prop:framed-q-integer-torus-alexander | braids-and-knots (0) | knots-particles-confinement (2) |
| def:colour-tube-casimir-monodromy, prop:colour-tube-monodromy-braided, prop:colour-tube-monodromy-quantum-weyl | braids-and-knots (0) | brings-surface (1) |
| prop:dilogarithm-truncation-fails | mass-endomorphism (1) | mass-habiro-plancherel (2) |
| thm:trace-energy-rule | mass-endomorphism (1) | particles-defined (2) |

## Group 4. Theory blocks that sit in Empirics: 9 blocks, clears 7 edges

Vol 2 theory cites these Vol 3 blocks. Proposal: they are statements, not
comparisons, so they move into the Vol 2 chapter that cites them, after a
check that none carries a measured value (owner rule: no measured values in
proofs). If one does, the citing link is cut instead.

conj:muon-lepton-relation, conj:uniform-sphere-fcc-charge,
prop:cone-sum-figure-eight-volume, prop:normaliser-at-the-two-roots,
prop:normaliser-power-from-mass-relations, rem:cone-nonabelian-stokes,
rem:hbar-square-cone-jackson (observations);
prop:twisted-plaquette-curvature, prop:curved-hodge-dirac-square
(predicted-spectra).

## Group 5. Deep links that need a per-block look: 8 edges

A move would drag many blocks either way.

| link | why it is hard |
|---|---|
| conj:least-action-principle (0) -> 4 remarks and props in Vol 2-3 | the conjecture cites later evidence; proposal: treat as pointers (keep as cross-paper links) |
| def:fixed-strand-q-ilp (0) -> def:confined-particle, def:labelled-mass-trace (2) | 46 earlier blocks depend on the definition |
| prop:markov-trace-frobenius-selection (1) -> prop:y-lambda-closed-form-wenzl-bridge (2) | 17 earlier dependents; target needs 51 later blocks |
| def:knot-operator-energy (1) -> def:stable-atom (2) | 9 earlier dependents |
| prop:q-dirac-weitzenbock (0) -> conj:categorical-lichnerowicz (1) -> prop:dirac-square-spin-factor (3) | a chain across three volumes |
| thm:reeb-hodge-continuum-maxwell-limit (0) -> prop:twisted-discrete-quantum-pressure (1) | 3 earlier dependents each way |
| prop:double-slit-aharonov-bohm (2) -> prop:twisted-plaquette-curvature (3) | clears with group 4 |
| def:vacuum-volume-scale (2) -> rem:cone-nonabelian-stokes (3) | clears with group 4 |

Moves are mechanical (chapter manifests plus file moves) and checked with
`bun scripts/check-meqou-volumes.ts`, `scripts/kg-update-check.sh`,
`scripts/paper-preflight.sh` and the Lean content sweep on moved siblings.

## Result of group 5 (owner ruling 2026-12-29 22:46Z)

Forward links across volumes now 47 (5 from definition or provable blocks);
edges into Empirics 3. Every remaining forward link is either a pointer
(remark, example, table, section) that becomes a `paper-dir:label` link at the
split, or one of the declared cross-paper dependencies below.

## Declared cross-paper dependencies

Each earlier volume's intro lists these as dependencies on a later paper.

| From | To | Why not moved |
|---|---|---|
| def:fixed-strand-q-ilp (Vol 0) | def:confined-particle (Vol 2) | 46 blocks depend on the definition |
| def:fixed-strand-q-ilp (Vol 0) | def:labelled-mass-trace (Vol 2) | same |
| prop:markov-trace-frobenius-selection (Vol 1) | prop:y-lambda-closed-form-wenzl-bridge (Vol 1/2) | 17 blocks dragged |
| def:knot-operator-energy (Vol 1) | def:stable-atom (Vol 2) | 9 blocks dragged |
| prop:q-dirac-weitzenbock (Vol 0) | conj:categorical-lichnerowicz (Vol 1) | Lichnerowicz chain |
| conj:categorical-lichnerowicz (Vol 1) | prop:dirac-square-spin-factor (Vol 3) | Lichnerowicz chain |
| prf:hecke-groebner-shirshov-basis (Vol 0) | prop:shell-closure-normal-form (Vol 1) | target drags 80 blocks |
