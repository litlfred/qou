# Bean `prn1` — Restoration of Unreachable `uses[]` Dependencies Across `quantum-observable-universe`

- **Date:** 2026-11-28
- **Base commit (`origin/main`):** `13167720879`
- **Bean:** `prn1` (*two bulk prunes removed 785 dependencies, not redundancies*)
- **Prior audits:** [`2026-08-10-transitive-prune-overreach.md`](2026-08-10-transitive-prune-overreach.md), [`2026-08-15-prune-damage-redrive.md`](2026-08-15-prune-damage-redrive.md), [`uses-edge-rejections.json`](uses-edge-rejections.json)

## 1. Historical Commit Reconstruction (`aa07f51383` and `d2dcd93ebf`)

Reconstructing the exact `uses[]` graphs from the local git object store at each bulk-prune commit and its parent (`git ls-tree -r` + `git cat-file --batch`, comment-masked via `uses-field.ts`) reproduces the two bulk passes and unions them with the 785-edge ledger in `2026-08-10-transitive-prune-overreach.md`:

| Commit / Ledger | `uses[]` Edges Dropped | Genuine Transitive Reduction | Reachability Destroyed |
|---|---:|---:|---:|
| `aa07f51383` (*transitive-prune*) | 1796 | 1255 | **541** |
| `d2dcd93ebf` (*prune 764 transitive deps*) | 764 | 445 | **319** |
| Union of git-reconstructed + `2026-08-10` audit pairs | — | — | **860** unique `(A, C)` pairs |

Of those **860** unique historical `(A, C)` pairs:
- **184** pairs have at least one endpoint deleted or relocated outside `folio/quantum-observable-universe/` (including the `fsh-guts` surreal-bound / millennium-unification remarks `rem:millennium-unification`, `conj:p-vs-np-qou`, `rem:bsd-surreal-bound`, `rem:yang-mills-surreal-bound`, `rem:rh-surreal-bound`, `rem:p-vs-np-surreal-bound`).
- **676** pairs resolve to live block labels inside `folio/quantum-observable-universe/` (including explicit `renamedFrom` aliases such as `def:substrate-parameter -> def:aether-parameter` and `def:motivic-substrate -> def:motivic-base-ring`).

## 2. Before / After Reachability & Gate Invariants

Restoration was executed in **bottom-up global reading order** (`pos(src)` ascending, breaking ties by `pos(tgt)` descending) so that restoring a lower leg `B -> C` automatically satisfies upstream triangles `A -> B -> C` without introducing transitive `uses[]` bloat, while checking cycle-freedom (`uses ∪ interprets ∪ of`) and `§3b` conjecture-free soundness dynamically after every added edge.

| Metric | Before (`13167720879`) | After Restoration | Delta |
|---|---:|---:|---:|
| Live `quantum-observable-universe` historical pairs `(A, C)` | 676 | 676 | 0 |
| Reachable in transitive `uses[]` graph (`usesCone`) | 114 | **495** | **+381** |
| Unreachable in transitive `uses[]` graph (`usesCone`) | 562 | **181** | **-381** |
| Direct `uses[]` edges added / blocks modified | — | **240** edges / **183** blocks | +240 |
| `prune-damage-redrive.ts` — `edge re-declared since` | 83 | **308** | **+225** |
| `prune-damage-redrive.ts` — `reachable again via a path` | 57 | **167** | **+110** |
| `prune-damage-redrive.ts` — `STILL LOST` (whole-folio 785 list) | 525 (across 253 blocks) | **190** (across 92 blocks) | **-335** (-161 blocks) |
| `prune-damage-redrive.ts` — `of which declare nothing` | 37 | **7** | **-30** |
| `prune-structural-candidates.ts` — prose-linked omissions | 1 | **0** | **-1** |
| Editorial + `of` cycle nodes (`uses ∪ interprets ∪ of`) | 2 | **2** | **0 (zero new cycles)** |
| `forward_ref_classifier.py` — total / `LOGICAL DEFECT` (`L-dependency`) | 361 / 7 | **361 / 7** | **0 (zero forward refs added)** |
| Conjecture-free provable + proof blocks (`§3b` `uses[]` cone) | 1103 | **1103** | **0 (zero §3b regressions)** |

## 3. Concurrent-Work & Exclusion Accounting

### 3.1 Concurrent Path Exclusions

- `folio/quantum-observable-universe/quantum-universes/*`: **0** candidate edges (untouched).
- `folio/quantum-observable-universe/quantum-observable-universes/frobenius-hopf-substrate.ts`: **0** candidate edges (untouched).
- `folio/quantum-observable-universe/braids-and-knots/braids-and-knots.ts`: **0** edits (chapter barrel untouched).

### 3.2 Held-Back / Excluded Pairs Breakdown

Every one of the **191** non-restored pairs in `folio/quantum-observable-universe/` (28 already declared via `interprets`/`of`, plus 163 held back on ordering, cycle, `§3b`, or rejection-ledger grounds; note a pair may trigger multiple guards) was refused mechanically:

| Guard / Refusal Reason | Count of Flagged Pairs |
|---|---:|
| `cross-chapter-forward` | 69 |
| `same-chapter-forward` | 55 |
| `already-direct-interprets-or-of` | 28 |
| `conjecture-contamination (§3b)` | 27 |
| `editorial-cycle` | 21 |
| `rejection-ledger` | 10 |
| `declared-foreshadow` | 7 |
| `dynamic-editorial-cycle` | 1 |

## 4. Restored Direct `uses[]` Edges (`240` Edges Across `183` Blocks)

| Source Block | Restored Target | File | Note |
|---|---|---|---|
| `prop:braiding-eigenvalue-extraction` | `thm:su2-emergence` | `folio/quantum-observable-universe/quantum-observable-universes/braiding-eigenvalue-extraction.ts` | exact label |
| `def:quantum-gauge-group` | `prop:tannaka-krein-reconstruction` | `folio/quantum-observable-universe/quantum-observable-universes/quantum-gauge-group.ts` | exact label |
| `def:q-dilogarithm` | `prop:tannaka-krein-reconstruction` | `folio/quantum-observable-universe/quantum-observable-universes/q-dilogarithm.ts` | exact label |
| `rem:affine-chart-origin-of-i-and-q` | `def:commutative-qou` | `folio/quantum-observable-universe/quantum-observable-universes/affine-chart-origin-of-i-and-q.ts` | exact label |
| `rem:affine-chart-origin-of-i-and-q` | `def:quantum-gauge-group` | `folio/quantum-observable-universe/quantum-observable-universes/affine-chart-origin-of-i-and-q.ts` | exact label |
| `rem:hecke-algebra-from-braiding` | `def:aether-parameter` | `folio/quantum-observable-universe/braids-and-knots/hecke-algebra-from-braiding.ts` | resolved via `renamedFrom` from `rem:hecke-algebra-from-braiding -> def:substrate-parameter` |
| `rem:hecke-algebra-from-braiding` | `prop:braiding-eigenvalue-extraction` | `folio/quantum-observable-universe/braids-and-knots/hecke-algebra-from-braiding.ts` | exact label |
| `thm:generation-completeness` | `prop:torus-embeddable-complete` | `folio/quantum-observable-universe/brings-surface/generation-completeness.ts` | exact label |
| `def:crossing-energy` | `rem:r-matrix-braiding` | `folio/quantum-observable-universe/knots-particles-confinement/crossing-energy.ts` | exact label |
| `rem:down-quark-properties` | `def:up-quark` | `folio/quantum-observable-universe/knots-particles-confinement/down-quark-properties.ts` | exact label |
| `def:hadron` | `def:exceptional-divisor` | `folio/quantum-observable-universe/knots-particles-confinement/hadron.ts` | exact label |
| `prop:hadron-exists` | `def:hadron` | `folio/quantum-observable-universe/knots-particles-confinement/hadron-exists.ts` | exact label |
| `prop:hadron-exists` | `def:crossing-energy` | `folio/quantum-observable-universe/knots-particles-confinement/hadron-exists.ts` | exact label |
| `rem:hadron-interpretation` | `def:coulomb-charge` | `folio/quantum-observable-universe/knots-particles-confinement/hadron-interpretation.ts` | exact label |
| `def:localized-hadron` | `def:categorical-point` | `folio/quantum-observable-universe/knots-particles-confinement/localized-hadron.ts` | exact label |
| `rem:knot-particle-generation-interpretation` | `rem:color-tube-interpretation` | `folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation-interpretation.ts` | exact label |
| `prop:knot-particle-correspondence` | `prop:knot-eigenbasis-complete` | `folio/quantum-observable-universe/knots-particles-confinement/knot-particle-correspondence.ts` | exact label |
| `prop:knot-particle-correspondence` | `def:localized-knot` | `folio/quantum-observable-universe/knots-particles-confinement/knot-particle-correspondence.ts` | exact label |
| `rem:binding-knots-visual-inventory` | `rem:knot-particle-dictionary` | `folio/quantum-observable-universe/knots-particles-confinement/binding-knots-visual-inventory.ts` | exact label |
| `rem:binding-knots-visual-inventory` | `def:atomic-braid` | `folio/quantum-observable-universe/knots-particles-confinement/binding-knots-visual-inventory.ts` | exact label |
| `def:borromean-baryon` | `sec:knot-notation-convention` | `folio/quantum-observable-universe/knots-particles-confinement/borromean-baryon.ts` | exact label |
| `def:typed-crossing-operator` | `def:borromean-baryon` | `folio/quantum-observable-universe/knots-particles-confinement/typed-crossing-operator.ts` | exact label |
| `def:typed-crossing-operator` | `rem:hecke-algebra-from-braiding` | `folio/quantum-observable-universe/knots-particles-confinement/typed-crossing-operator.ts` | exact label |
| `ex:hadron-proton` | `def:borromean-baryon` | `folio/quantum-observable-universe/knots-particles-confinement/hadron-proton-example.ts` | exact label |
| `rem:shell-transition-knot-interpretation` | `def:borromean-baryon` | `folio/quantum-observable-universe/knots-particles-confinement/shell-transition-knot-interpretation.ts` | exact label |
| `def:confinement-level` | `def:hecke-normal-form` | `folio/quantum-observable-universe/knots-particles-confinement/confinement-level.ts` | exact label |
| `prop:confinement-level-exists` | `def:hecke-normal-form` | `folio/quantum-observable-universe/knots-particles-confinement/confinement-level-exists.ts` | exact label |
| `rem:ontological-agnosticism` | `def:exceptional-divisor` | `folio/quantum-observable-universe/knots-particles-confinement/ontological-agnosticism.ts` | exact label |
| `def:confined-particle` | `def:confinement-level` | `folio/quantum-observable-universe/knots-particles-confinement/confined-particle.ts` | exact label |
| `def:dressed-particle` | `def:confinement-category` | `folio/quantum-observable-universe/knots-particles-confinement/dressed-particle.ts` | exact label |
| `prop:atom-knot-exists` | `def:atom-knot` | `folio/quantum-observable-universe/knots-particles-confinement/atom-knot-exists.ts` | exact label |
| `prop:atom-knot-exists` | `def:borromean-baryon` | `folio/quantum-observable-universe/knots-particles-confinement/atom-knot-exists.ts` | exact label |
| `prop:atom-knot-exists` | `def:atomic-braid` | `folio/quantum-observable-universe/knots-particles-confinement/atom-knot-exists.ts` | exact label |
| `prop:atom-knot-unique` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/knots-particles-confinement/atom-knot-unique.ts` | exact label |
| `prop:shell-schur-weyl-self-duality` | `def:stable-atom` | `folio/quantum-observable-universe/knots-particles-confinement/shell-schur-weyl-self-duality.ts` | exact label |
| `prop:shell-schur-weyl-self-duality` | `def:quantum-su2` | `folio/quantum-observable-universe/knots-particles-confinement/shell-schur-weyl-self-duality.ts` | exact label |
| `prop:shell-schur-weyl-self-duality` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/knots-particles-confinement/shell-schur-weyl-self-duality.ts` | exact label |
| `def:local-shadow-ordering` | `def:knot-operator-energy` | `folio/quantum-observable-universe/climax-volume-mass/local-shadow-ordering.ts` | exact label |
| `thm:wedderburn-mass-formula` | `prop:three-parameters-wedderburn` | `folio/quantum-observable-universe/mass-theory/wedderburn-mass-formula.ts` | exact label |
| `thm:wedderburn-mass-formula` | `prop:atomic-mass-gb-nf` | `folio/quantum-observable-universe/mass-theory/wedderburn-mass-formula.ts` | exact label |
| `thm:wedderburn-mass-formula` | `def:atomic-braid` | `folio/quantum-observable-universe/mass-theory/wedderburn-mass-formula.ts` | exact label |
| `def:motivic-mass-measure` | `def:motivic-base-ring` | `folio/quantum-observable-universe/mass-theory/motivic-mass-measure.ts` | resolved via `renamedFrom` from `def:motivic-mass-measure -> def:motivic-substrate` |
| `def:motivic-mass-measure` | `def:arc-space` | `folio/quantum-observable-universe/mass-theory/motivic-mass-measure.ts` | exact label |
| `cor:commutative-chirality-vanishes` | `prop:frobenius-s-classification` | `folio/quantum-observable-universe/mass-theory/commutative-chirality-vanishes.ts` | exact label |
| `prop:ground-state-ordering` | `prop:beta-decay-transfer-matrix` | `folio/quantum-observable-universe/mass-theory/ground-state-ordering.ts` | exact label |
| `def:archimedean-realization-functor` | `def:algebraic-quantum-volume` | `folio/quantum-observable-universe/mass-theory/archimedean-realization-functor.ts` | exact label |
| `prop:operator-selection-lp` | `def:motivic-base-ring` | `folio/quantum-observable-universe/mass-theory/operator-selection-lp.ts` | resolved via `renamedFrom` from `prop:operator-selection-lp -> def:motivic-substrate` |
| `prop:confinement-sdp` | `rem:hecke-algebra-from-braiding` | `folio/quantum-observable-universe/mass-theory/confinement-sdp.ts` | exact label |
| `def:z-habiro-ring` | `def:habiro-ring` | `folio/quantum-observable-universe/mass-theory/z-habiro-ring.ts` | exact label |
| `def:two-row-stratum` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/mass-theory/two-row-stratum.ts` | exact label |
| `prop:he4-two-row-dominance` | `def:atomic-braid` | `folio/quantum-observable-universe/mass-theory/he4-two-row-dominance.ts` | exact label |
| `prop:hecke-markov-transition` | `rem:hecke-algebra-from-braiding` | `folio/quantum-observable-universe/mass-theory/hecke-markov-transition.ts` | exact label |
| `rem:hecke-markov-interpretation` | `prop:hoefsmit-seminormal-form` | `folio/quantum-observable-universe/mass-theory/hecke-markov-interpretation.ts` | exact label |
| `prop:feynman-classical-limit` | `rem:hecke-algebra-from-braiding` | `folio/quantum-observable-universe/mass-theory/feynman-classical-limit.ts` | exact label |
| `prop:rigid-monoidal-structural-gap-invariance` | `prop:operator-selection-lp` | `folio/quantum-observable-universe/mass-theory/prop-rigid-monoidal-structural-gap-invariance.ts` | exact label |
| `def:q-pochhammer-partial-product` | `cor:quantum-dilogarithm` | `folio/quantum-observable-universe/mass-theory/q-pochhammer-partial-product.ts` | exact label |
| `def:q-pochhammer-partial-product` | `def:hecke-normal-form` | `folio/quantum-observable-universe/mass-theory/q-pochhammer-partial-product.ts` | exact label |
| `rem:archimedean-image-table` | `def:spatial-realization-functor` | `folio/quantum-observable-universe/mass-theory/archimedean-image-table.ts` | exact label |
| `def:phi-q-piece` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/mass-theory/phi-q-piece.ts` | exact label |
| `prop:phi-q-tower-algebraic-stratification` | `prop:gb-spectral-sequence` | `folio/quantum-observable-universe/mass-theory/phi-q-tower-algebraic-stratification.ts` | exact label |
| `prop:mass-endomorphism-tower` | `def:quantum-bloch-group` | `folio/quantum-observable-universe/mass-theory/mass-endomorphism-tower.ts` | exact label |
| `prop:mass-endomorphism-tower` | `rem:mass-endomorphism-jet-tower` | `folio/quantum-observable-universe/mass-theory/mass-endomorphism-tower.ts` | exact label |
| `prop:mass-endomorphism-tower` | `cor:quantum-dilogarithm` | `folio/quantum-observable-universe/mass-theory/mass-endomorphism-tower.ts` | exact label |
| `conj:mass-volume-factorization` | `rem:kashaev-volume-density` | `folio/quantum-observable-universe/mass-theory/mass-volume-factorization.ts` | exact label |
| `rem:frobenius-packing-density` | `rem:kashaev-volume-density` | `folio/quantum-observable-universe/mass-theory/frobenius-packing-density.ts` | exact label |
| `conj:crossing-graded-mass-expansion` | `conj:mass-volume-factorization` | `folio/quantum-observable-universe/mass-theory/crossing-graded-mass-expansion.ts` | exact label |
| `conj:crossing-graded-mass-expansion` | `def:crossing-energy` | `folio/quantum-observable-universe/mass-theory/crossing-graded-mass-expansion.ts` | exact label |
| `conj:crossing-graded-mass-expansion` | `prop:descartes-elliptic-curve` | `folio/quantum-observable-universe/mass-theory/crossing-graded-mass-expansion.ts` | exact label |
| `prop:descended-level-zero` | `prop:mass-endomorphism-tower` | `folio/quantum-observable-universe/mass-theory/descended-level-zero.ts` | exact label |
| `prop:descended-level-zero` | `thm:markov-trace-factorization` | `folio/quantum-observable-universe/mass-theory/descended-level-zero.ts` | exact label |
| `prop:jet-tower-convergence` | `prop:mass-endomorphism-tower` | `folio/quantum-observable-universe/mass-theory/jet-tower-convergence.ts` | exact label |
| `lem:vhat-pair-commutation-trace` | `thm:markov-trace-factorization` | `folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace.ts` | exact label |
| `lem:vhat-pair-commutation-trace` | `def:algebraic-quantum-volume` | `folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace.ts` | exact label |
| `lem:vhat-pair-commutation-trace` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace.ts` | exact label |
| `prop:delta-max-uniform-bound` | `thm:markov-trace-factorization` | `folio/quantum-observable-universe/mass-theory/delta-max-uniform-bound.ts` | exact label |
| `rem:mass-tower-syt-cells` | `prop:mass-endomorphism-tower` | `folio/quantum-observable-universe/mass-theory/mass-tower-syt-cells.ts` | exact label |
| `rem:mass-tower-syt-cells` | `thm:markov-trace-factorization` | `folio/quantum-observable-universe/mass-theory/mass-tower-syt-cells.ts` | exact label |
| `prop:wedderburn-as-noncomm-fourier` | `thm:markov-trace-product` | `folio/quantum-observable-universe/mass-theory/wedderburn-as-noncomm-fourier.ts` | exact label |
| `prop:wedderburn-as-noncomm-fourier` | `thm:wedderburn-mass-formula` | `folio/quantum-observable-universe/mass-theory/wedderburn-as-noncomm-fourier.ts` | exact label |
| `lem:degree-one-braid-trivial-volume` | `def:archimedean-realization-functor` | `folio/quantum-observable-universe/mass-theory/degree-one-braid-trivial-volume.ts` | exact label |
| `prop:pieri-photon-shift` | `prop:wedderburn-as-noncomm-fourier` | `folio/quantum-observable-universe/mass-theory/pieri-photon-shift.ts` | exact label |
| `prop:markov-trace-ratio-exact` | `def:archimedean-realization-functor` | `folio/quantum-observable-universe/mass-theory/markov-trace-ratio-exact.ts` | exact label |
| `rem:vassiliev-filtration-mass-tower` | `def:knot-operator-energy` | `folio/quantum-observable-universe/mass-theory/vassiliev-filtration-mass-tower.ts` | exact label |
| `prop:graded-markov-trace-from-gs-filtration` | `prop:gb-spectral-sequence` | `folio/quantum-observable-universe/mass-theory/graded-markov-trace-from-gs-filtration.ts` | exact label |
| `prop:graded-markov-trace-from-gs-filtration` | `prop:confinement-level-exists` | `folio/quantum-observable-universe/mass-theory/graded-markov-trace-from-gs-filtration.ts` | exact label |
| `prop:residue-at-root` | `prop:graded-markov-trace-from-gs-filtration` | `folio/quantum-observable-universe/mass-theory/residue-at-root.ts` | exact label |
| `prop:gb-residue-spectral-sum` | `def:habiro-ring` | `folio/quantum-observable-universe/mass-theory/gb-residue-spectral-sum.ts` | exact label |
| `lem:tower-pair-equality-fixed-level` | `prop:markov-pair-z2` | `folio/quantum-observable-universe/mass-theory/tower-pair-equality-fixed-level.ts` | exact label |
| `prop:full-pole-structure-mass-trace` | `prop:gb-residue-spectral-sum` | `folio/quantum-observable-universe/mass-theory/full-pole-structure-mass-trace.ts` | exact label |
| `prop:topological-mass-formula-algebraic` | `def:quantum-planck-constant` | `folio/quantum-observable-universe/mass-theory/topological-mass-formula-algebraic.ts` | exact label |
| `prop:cyclotomic-orbit-sum-all-depths` | `prop:jonquiere-cyclotomic-tate-rationality` | `folio/quantum-observable-universe/mass-theory/cyclotomic-orbit-sum-all-depths.ts` | exact label |
| `prop:cyclotomic-orbit-sum-all-depths` | `prop:cyclotomic-cl3-orbit-sum-general` | `folio/quantum-observable-universe/mass-theory/cyclotomic-orbit-sum-all-depths.ts` | exact label |
| `prop:confined-knot-binding` | `prop:three-parameters-wedderburn` | `folio/quantum-observable-universe/mass-theory/confined-knot-binding.ts` | exact label |
| `prop:confined-knot-binding` | `def:atomic-braid` | `folio/quantum-observable-universe/mass-theory/confined-knot-binding.ts` | exact label |
| `prop:mass-coefficient-shadow-price` | `prop:wedderburn-weight-canonical` | `folio/quantum-observable-universe/mass-theory/mass-coefficient-shadow-price.ts` | exact label |
| `prop:unstable-atom-decay-channel` | `def:knot-operator-energy` | `folio/quantum-observable-universe/mass-theory/unstable-atom-decay-channel.ts` | exact label |
| `prop:unified-iterative-correction` | `prop:mass-endomorphism-tower` | `folio/quantum-observable-universe/mass-theory/unified-iterative-correction.ts` | exact label |
| `prop:frobenius-self-duality-forces-lp-dual-extraction` | `prop:operator-selection-lp` | `folio/quantum-observable-universe/mass-theory/frobenius-self-duality-forces-lp-dual-extraction.ts` | exact label |
| `prop:frobenius-self-duality-forces-lp-dual-extraction` | `prop:wedderburn-trace-identity` | `folio/quantum-observable-universe/mass-theory/frobenius-self-duality-forces-lp-dual-extraction.ts` | exact label |
| `prop:jucys-murphy-central-elements-qou` | `rem:hecke-algebra-from-braiding` | `folio/quantum-observable-universe/mass-theory/jucys-murphy-central-elements-qou.ts` | exact label |
| `prop:per-nucleon-shift-additive-linearity` | `prop:alpha-shift-torus-knot` | `folio/quantum-observable-universe/mass-theory/per-nucleon-shift-additive-linearity.ts` | exact label |
| `prop:confinement-nf-partial-proof` | `prop:alpha-shift-torus-knot` | `folio/quantum-observable-universe/mass-theory/confinement-nf-partial-proof.ts` | exact label |
| `rem:bound-state-frobenius-self-dual-channel` | `def:delta-q-decoration` | `folio/quantum-observable-universe/mass-theory/bound-state-frobenius-self-dual-channel.ts` | exact label |
| `rem:borromean-baryon-interpretation` | `def:hadron` | `folio/quantum-observable-universe/mass-theory/borromean-baryon-interpretation.ts` | exact label |
| `prop:e-infinity-page-identifications` | `prop:gb-spectral-sequence` | `folio/quantum-observable-universe/mass-theory/e-infinity-page-identifications.ts` | exact label |
| `prop:knot-operator-lp-selection` | `prop:operator-selection-lp` | `folio/quantum-observable-universe/mass-theory/knot-operator-lp-selection.ts` | exact label |
| `prop:mass-tower-coefficient-stratification` | `prop:plancherel-weight-boundedness` | `folio/quantum-observable-universe/mass-theory/mass-tower-coefficient-stratification.ts` | exact label |
| `prop:y-lambda-closed-form-wenzl-bridge` | `prop:wedderburn-weight-canonical` | `folio/quantum-observable-universe/mass-theory/y-lambda-closed-form-wenzl-bridge.ts` | exact label |
| `prop:knot-operator-transition` | `rem:knot-particle-dictionary` | `folio/quantum-observable-universe/mass-theory/knot-operator-transition.ts` | exact label |
| `prop:knot-operator-transition` | `def:atomic-braid` | `folio/quantum-observable-universe/mass-theory/knot-operator-transition.ts` | exact label |
| `conj:depth-stratified-frobenius-reciprocity` | `conj:unified-curvature-rank-mass-formula` | `folio/quantum-observable-universe/mass-theory/depth-stratified-frobenius-reciprocity.ts` | resolved via `renamedFrom` from `conj:depth-stratified-frobenius-reciprocity -> prop:unified-curvature-rank-mass-formula` |
| `prop:explicit-alpha-k-h3` | `conj:unified-curvature-rank-mass-formula` | `folio/quantum-observable-universe/mass-theory/explicit-alpha-k-h3.ts` | resolved via `renamedFrom` from `prop:explicit-alpha-k-h3 -> prop:unified-curvature-rank-mass-formula` |
| `prose:pre-archimedean-derivation-chain` | `def:archimedean-realization-functor` | `folio/quantum-observable-universe/mass-theory/pre-archimedean-derivation-chain.ts` | exact label |
| `thm:knot-mass-formula-unified` | `prop:atomic-mass-gb-nf` | `folio/quantum-observable-universe/mass-theory/knot-mass-formula-unified.ts` | exact label |
| `prop:rho-k-graded-expansion` | `thm:wedderburn-mass-formula` | `folio/quantum-observable-universe/mass-theory/rho-k-graded-expansion.ts` | exact label |
| `rem:isospin-mass-split-em-localisation` | `def:coulomb-charge` | `folio/quantum-observable-universe/mass-theory/isospin-mass-split-em-localisation.ts` | exact label |
| `thm:groebner-shirshov-energy` | `prop:nuclear-groebner-reduction` | `folio/quantum-observable-universe/nuclear-interactions/groebner-shirshov-energy.ts` | exact label |
| `thm:groebner-shirshov-energy` | `def:habiro-ring` | `folio/quantum-observable-universe/nuclear-interactions/groebner-shirshov-energy.ts` | exact label |
| `thm:groebner-shirshov-energy` | `def:archimedean-realization-functor` | `folio/quantum-observable-universe/nuclear-interactions/groebner-shirshov-energy.ts` | exact label |
| `rem:confinement-nucleon-unit` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/nuclear-interactions/confinement-nucleon-unit.ts` | exact label |
| `conj:confinement-frobenius-reciprocity` | `prop:confinement-operator-selection` | `folio/quantum-observable-universe/nuclear-interactions/confinement-frobenius-reciprocity.ts` | resolved via `renamedFrom` from `prop:confinement-frobenius-reciprocity -> prop:confinement-operator-selection` |
| `conj:confinement-frobenius-reciprocity` | `prop:mass-coefficient-shadow-price` | `folio/quantum-observable-universe/nuclear-interactions/confinement-frobenius-reciprocity.ts` | resolved via `renamedFrom` from `prop:confinement-frobenius-reciprocity -> prop:mass-coefficient-shadow-price` |
| `prop:shell-closure-stability` | `prop:confinement-topological` | `folio/quantum-observable-universe/nuclear-interactions/shell-closure-stability.ts` | exact label |
| `prop:shell-closure-stability` | `prop:confinement-sdp` | `folio/quantum-observable-universe/nuclear-interactions/shell-closure-stability.ts` | exact label |
| `rem:shell-closure-stability-interprets` | `def:dressed-particle` | `folio/quantum-observable-universe/nuclear-interactions/shell-closure-stability-interprets.ts` | exact label |
| `prop:level-sufficiency` | `prop:confinement-topological` | `folio/quantum-observable-universe/nuclear-interactions/level-sufficiency.ts` | exact label |
| `prop:level-sufficiency` | `prop:confinement-sdp` | `folio/quantum-observable-universe/nuclear-interactions/level-sufficiency.ts` | exact label |
| `prop:level-sufficiency` | `def:confined-particle` | `folio/quantum-observable-universe/nuclear-interactions/level-sufficiency.ts` | exact label |
| `rem:level-sufficiency-interprets` | `prop:confinement-topological` | `folio/quantum-observable-universe/nuclear-interactions/level-sufficiency-interprets.ts` | exact label |
| `rem:level-sufficiency-interprets` | `prop:confinement-sdp` | `folio/quantum-observable-universe/nuclear-interactions/level-sufficiency-interprets.ts` | exact label |
| `rem:level-sufficiency-interprets` | `def:dressed-particle` | `folio/quantum-observable-universe/nuclear-interactions/level-sufficiency-interprets.ts` | exact label |
| `prop:confinement-phase-stratification` | `prop:confinement-topological` | `folio/quantum-observable-universe/nuclear-interactions/confinement-phase-stratification.ts` | exact label |
| `prop:confinement-phase-stratification` | `def:confinement-category` | `folio/quantum-observable-universe/nuclear-interactions/confinement-phase-stratification.ts` | exact label |
| `rem:phase-scoped-applicability` | `prop:confinement-phase-stratification` | `folio/quantum-observable-universe/nuclear-interactions/phase-scoped-applicability.ts` | exact label |
| `rem:phase-scoped-applicability` | `prop:shell-closure-stability` | `folio/quantum-observable-universe/nuclear-interactions/phase-scoped-applicability.ts` | exact label |
| `ex:hydrogen-derived-nf` | `def:categorical-proton` | `folio/quantum-observable-universe/nuclear-interactions/hydrogen-derived-nf.ts` | exact label |
| `ex:helium4-derived-nf` | `def:categorical-neutron` | `folio/quantum-observable-universe/nuclear-interactions/helium4-derived-nf.ts` | exact label |
| `def:typed-garside-element` | `prop:nuclear-groebner-reduction` | `folio/quantum-observable-universe/nuclear-interactions/typed-garside-element.ts` | exact label |
| `prop:gram-weighted-qvalue` | `prop:frobenius-gram-matrix` | `folio/quantum-observable-universe/nuclear-interactions/gram-weighted-qvalue.ts` | exact label |
| `prop:gram-weighted-qvalue` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/nuclear-interactions/gram-weighted-qvalue.ts` | exact label |
| `rem:nucleon-nf-observability` | `def:color-tube-fibers` | `folio/quantum-observable-universe/nuclear-interactions/nucleon-nf-observability.ts` | exact label |
| `sim:beta-decay-braid` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/nuclear-interactions/beta-decay-braid-visualizer.ts` | exact label |
| `prop:atomic-lp-stability` | `def:borromean-baryon` | `folio/quantum-observable-universe/nuclear-interactions/atomic-lp-stability.ts` | exact label |
| `rem:q-holonomy-locality-derivation` | `conj:crossing-graded-mass-expansion` | `folio/quantum-observable-universe/nuclear-interactions/q-holonomy-locality-derivation.ts` | exact label |
| `def:per-nucleon-channel-decomposition` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/nuclear-interactions/per-nucleon-channel-decomposition.ts` | exact label |
| `def:skein-binding-lagrangian` | `rem:skein-crossing-asymmetry` | `folio/quantum-observable-universe/nuclear-interactions/skein-binding-lagrangian.ts` | exact label |
| `def:neutrino-knot` | `sec:knot-notation-convention` | `folio/quantum-observable-universe/predicted-spectra/neutrino-knot.ts` | exact label |
| `conj:borromean-quark` | `def:borromean-baryon` | `folio/quantum-observable-universe/predicted-spectra/borromean-quark.ts` | exact label |
| `def:breit-wheeler-pair-production` | `def:positron-knot` | `folio/quantum-observable-universe/predicted-spectra/breit-wheeler-pair-production.ts` | exact label |
| `def:breit-wheeler-pair-production` | `sec:knot-notation-convention` | `folio/quantum-observable-universe/predicted-spectra/breit-wheeler-pair-production.ts` | exact label |
| `prop:knot-operator-selection` | `def:breit-wheeler-pair-production` | `folio/quantum-observable-universe/predicted-spectra/knot-operator-selection.ts` | exact label |
| `rem:meson-to-proton-via-borromean` | `conj:borromean-quark` | `folio/quantum-observable-universe/predicted-spectra/meson-to-proton-via-borromean.ts` | exact label |
| `prop:torus-hopf-stability` | `rem:skein-crossing-asymmetry` | `folio/quantum-observable-universe/predicted-spectra/torus-hopf-stability.ts` | exact label |
| `rem:force-carrier-spectral-interpretation` | `rem:force-knot-identification` | `folio/quantum-observable-universe/predicted-spectra/force-carrier-spectral-interpretation.ts` | exact label |
| `prop:em-coupling-projection` | `prop:force-carrier-bring-uniqueness` | `folio/quantum-observable-universe/predicted-spectra/em-coupling-projection.ts` | exact label |
| `rem:em-completeness-interpretation` | `prop:em-coupling-projection` | `folio/quantum-observable-universe/predicted-spectra/em-completeness-interpretation.ts` | exact label |
| `prop:em-coupling-bring-zero-mode` | `prop:em-coupling-projection` | `folio/quantum-observable-universe/predicted-spectra/em-coupling-bring-zero-mode.ts` | exact label |
| `prop:tau-leptonic-universality` | `rem:force-knot-identification` | `folio/quantum-observable-universe/predicted-spectra/tau-leptonic-universality.ts` | exact label |
| `prop:nuclear-spin-parity` | `prop:fermion-boson-knot-link` | `folio/quantum-observable-universe/predicted-spectra/nuclear-spin-parity.ts` | exact label |
| `prop:quantum-dilogarithm-volume` | `cor:quantum-dilogarithm` | `folio/quantum-observable-universe/predicted-spectra/quantum-dilogarithm-volume.ts` | exact label |
| `prop:torus-knot-shell-binding` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/predicted-spectra/torus-knot-shell-binding.ts` | exact label |
| `prop:torus-knot-shell-binding` | `prop:torus-knot-generators` | `folio/quantum-observable-universe/predicted-spectra/torus-knot-shell-binding.ts` | exact label |
| `cor:spectral-decomposition-qvalue` | `prop:rj-canonical-inner-product` | `folio/quantum-observable-universe/predicted-spectra/spectral-decomposition-qvalue.ts` | exact label |
| `cor:spectral-decomposition-qvalue` | `prop:beta-decay-transfer-matrix` | `folio/quantum-observable-universe/predicted-spectra/spectral-decomposition-qvalue.ts` | exact label |
| `rem:knot-formula-table` | `prop:fermion-boson-knot-link` | `folio/quantum-observable-universe/predicted-spectra/knot-formula-table.ts` | exact label |
| `def:three-calibration-discipline` | `thm:jones-markov-trace` | `folio/quantum-observable-universe/observations/three-calibration-discipline.ts` | exact label |
| `def:three-calibration-discipline` | `def:categorical-action` | `folio/quantum-observable-universe/observations/three-calibration-discipline.ts` | exact label |
| `conj:higgs-t28` | `conj:borromean-quark` | `folio/quantum-observable-universe/observations/higgs-t28.ts` | exact label |
| `rem:epistemic-status-of-calibrations` | `prop:three-parameters-wedderburn` | `folio/quantum-observable-universe/observations/epistemic-status-of-calibrations.ts` | exact label |
| `rem:mass-comparison-table` | `rem:knot-formula-table` | `folio/quantum-observable-universe/observations/mass-comparison-table.ts` | exact label |
| `rem:atom-mass-full-hecke` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/observations/atom-mass-full-hecke.ts` | exact label |
| `rem:feynman-qou-comparison` | `def:algebraic-quantum-volume` | `folio/quantum-observable-universe/observations/feynman-qou-comparison.ts` | exact label |
| `prf:terminal-resolution` | `prop:knot-eigenbasis-complete` | `folio/quantum-observable-universe/observations/terminal-resolution-proof.ts` | exact label |
| `rem:bw-mass-decomposition-dictionary` | `prop:wigner-2-coefficient` | `folio/quantum-observable-universe/observations/bw-mass-decomposition-dictionary.ts` | exact label |
| `rem:bw-mass-decomposition-dictionary` | `prop:gb-residue-spectral-sum` | `folio/quantum-observable-universe/observations/bw-mass-decomposition-dictionary.ts` | exact label |
| `rem:bw-mass-decomposition-dictionary` | `prop:markov-pair-z2` | `folio/quantum-observable-universe/observations/bw-mass-decomposition-dictionary.ts` | exact label |
| `rem:bw-mass-decomposition-dictionary` | `prop:shell-schur-weyl-self-duality` | `folio/quantum-observable-universe/observations/bw-mass-decomposition-dictionary.ts` | exact label |
| `ex:hydrogen-knot-structure` | `def:electron-knot` | `folio/quantum-observable-universe/observations/hydrogen-knot-structure.ts` | exact label |
| `prop:sdp-regime-switch` | `prop:wigner-2-coefficient` | `folio/quantum-observable-universe/observations/sdp-regime-switch.ts` | exact label |
| `sec:strangelet-intro` | `conj:borromean-quark` | `folio/quantum-observable-universe/observations/strangelet-intro.ts` | exact label |
| `sec:strangelet-intro` | `def:crossing-energy` | `folio/quantum-observable-universe/observations/strangelet-intro.ts` | exact label |
| `prop:strangelet-crossing-energy` | `prop:torus-hopf-stability` | `folio/quantum-observable-universe/observations/strangelet-crossing-energy.ts` | exact label |
| `def:hopf-diquark` | `def:coulomb-charge` | `folio/quantum-observable-universe/observations/hopf-diquark.ts` | exact label |
| `prop:borromean-hopf-energy-crossover` | `def:hadron` | `folio/quantum-observable-universe/observations/borromean-hopf-energy-crossover.ts` | exact label |
| `conj:color-superconductivity-borromean` | `conj:borromean-quark` | `folio/quantum-observable-universe/observations/color-superconductivity-borromean.ts` | exact label |
| `rem:color-confinement-observation` | `prop:em-coupling-projection` | `folio/quantum-observable-universe/observations/color-confinement-observation.ts` | exact label |
| `rem:physics-names-knot-operations` | `prop:force-carrier-bring-uniqueness` | `folio/quantum-observable-universe/observations/physics-names-knot-operations.ts` | exact label |
| `rem:fermion-boson-chart-localization` | `rem:affine-chart-origin-of-i-and-q` | `folio/quantum-observable-universe/observations/fermion-boson-chart-localization.ts` | exact label |
| `prop:q-plancherel-asymptotic-skeleton` | `prop:plancherel-term-7-formulation` | `folio/quantum-observable-universe/observations/q-plancherel-asymptotic-skeleton.ts` | exact label |
| `sim:beta-decay-halflife` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/observations/beta-decay-simulator.ts` | exact label |
| `prop:ilp-covalent-bond` | `def:molecular-braid` | `folio/quantum-observable-universe/molecular-construction/ilp-covalent-bond.ts` | exact label |
| `prop:ilp-covalent-bond` | `def:atomic-braid` | `folio/quantum-observable-universe/molecular-construction/ilp-covalent-bond.ts` | exact label |
| `rem:braid-fluid` | `rem:skein-crossing-asymmetry` | `folio/quantum-observable-universe/fluid-dynamics/braid-fluid.ts` | exact label |
| `rem:planck-reynolds` | `rem:madelung-fluid` | `folio/quantum-observable-universe/fluid-dynamics/planck-reynolds.ts` | exact label |
| `prop:q-turbulence-spectrum` | `prop:discrete-vortex-spectrum` | `folio/quantum-observable-universe/fluid-dynamics/q-turbulence-spectrum.ts` | exact label |
| `prop:kelvin-dispersion-derivation` | `prop:discrete-vortex-spectrum` | `folio/quantum-observable-universe/fluid-dynamics/kelvin-dispersion-derivation.ts` | exact label |
| `prop:acoustic-horizon-conditions` | `rem:gr-aether-geometry` | `folio/quantum-observable-universe/fluid-dynamics/acoustic-horizon-conditions.ts` | resolved via `renamedFrom` from `prop:acoustic-horizon-conditions -> rem:gr-substrate-geometry` |
| `def:ns-obstruction` | `rem:hecke-algebra-from-braiding` | `folio/quantum-observable-universe/fluid-dynamics/ns-obstruction.ts` | exact label |
| `rem:ns-surreal-bound` | `prop:ns-obstruction-computation` | `folio/quantum-observable-universe/fluid-dynamics/ns-surreal-bound.ts` | exact label |
| `def:classical-limit-functor` | `def:motivic-base-ring` | `folio/quantum-observable-universe/stochastic-mechanics/classical-limit-functor.ts` | resolved via `renamedFrom` from `def:classical-limit-functor -> def:motivic-substrate` |
| `def:q-from-epsilon` | `def:aether-parameter` | `folio/quantum-observable-universe/stochastic-mechanics/q-from-epsilon.ts` | resolved via `renamedFrom` from `def:q-from-epsilon -> def:substrate-parameter` |
| `rem:adelic-tate-squeeze` | `def:q-from-epsilon` | `folio/quantum-observable-universe/stochastic-mechanics/adelic-tate-squeeze.ts` | exact label |
| `rem:jet-planck-steps` | `prop:fermion-boson-knot-link` | `folio/quantum-observable-universe/information-theory/jet-planck-steps.ts` | exact label |
| `prop:photon-threading-mass` | `thm:groebner-shirshov-energy` | `folio/quantum-observable-universe/information-theory/photon-threading-mass.ts` | exact label |
| `prop:toffoli-lp-stability` | `def:hecke-mass-element` | `folio/quantum-observable-universe/information-theory/toffoli-lp-stability.ts` | exact label |
| `def:cmb-boundary-datum` | `def:big-bang-state` | `folio/quantum-observable-universe/information-theory/cmb-boundary-datum.ts` | exact label |
| `rem:cmb-photon-color-content` | `rem:knot-basis-color-content` | `folio/quantum-observable-universe/information-theory/cmb-photon-color-content.ts` | exact label |
| `def:aeon` | `def:big-bang-state` | `folio/quantum-observable-universe/information-theory/aeon.ts` | exact label |
| `rem:penrose-ccc` | `def:big-bang-state` | `folio/quantum-observable-universe/information-theory/penrose-ccc.ts` | exact label |
| `rem:quarks-borromean-picture` | `conj:borromean-quark` | `folio/quantum-observable-universe/measurement-observation/quarks-borromean-picture.ts` | exact label |
| `rem:quarks-borromean-picture` | `prop:terminal-resolution` | `folio/quantum-observable-universe/measurement-observation/quarks-borromean-picture.ts` | exact label |
| `def:bundle-initial-conditions` | `def:localized-knot` | `folio/quantum-observable-universe/measurement-observation/bundle-initial-conditions.ts` | exact label |
| `def:bundle-isotopy-equivalence` | `def:localized-hadron` | `folio/quantum-observable-universe/measurement-observation/bundle-isotopy-equivalence.ts` | exact label |
| `def:q-local-system` | `def:categorical-q-connection` | `folio/quantum-observable-universe/q-geometric-langlands/q-local-system.ts` | exact label |
| `rem:geometric-rh-exposition` | `rem:yekutieli-stokes` | `folio/quantum-observable-universe/q-geometric-langlands/geometric-rh-exposition.ts` | exact label |
| `rem:knot-centric-table` | `prop:fermion-boson-knot-link` | `folio/quantum-observable-universe/appendix-knot-periodic-table/knot-centric-table.ts` | exact label |
| `sim:knot-periodic-table` | `prop:fermion-boson-knot-link` | `folio/quantum-observable-universe/appendix-knot-periodic-table/knot-periodic-table-sim.ts` | exact label |
| `tm-knot-pairs` | `rem:building-block-knots` | `folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-knot-pairs.ts` | exact label |
| `rem:qvalue-derivation-chain` | `prop:shell-closure-normal-form` | `folio/quantum-observable-universe/appendix-mass-binding-algorithms/qvalue-derivation-chain.ts` | exact label |
| `rem:qvalue-derivation-chain` | `prop:rj-canonical-inner-product` | `folio/quantum-observable-universe/appendix-mass-binding-algorithms/qvalue-derivation-chain.ts` | exact label |
| `tm-inductive-construction` | `prop:shell-closure-normal-form` | `folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-inductive-construction.ts` | exact label |
| `tm-inductive-construction` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-inductive-construction.ts` | exact label |
| `tm-heavy-atom-examples` | `def:transfer-matrix-operator` | `folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-heavy-atom-examples.ts` | exact label |
| `rem:calculus-up-to-epsilon` | `def:aether-parameter` | `folio/quantum-observable-universe/appendix-surreals/calculus-up-to-epsilon.ts` | resolved via `renamedFrom` from `rem:calculus-up-to-epsilon -> def:substrate-parameter` |
| `conj:archimedean-stpart` | `rem:fibre-functor-rigidity` | `folio/quantum-observable-universe/appendix-surreals/archimedean-stpart.ts` | exact label |
| `rem:archimedean-stpart-strategy` | `rem:fibre-functor-rigidity` | `folio/quantum-observable-universe/appendix-surreals/archimedean-stpart-strategy.ts` | exact label |
| `rem:body-asymptotics-catalog` | `rem:calculus-up-to-epsilon` | `folio/quantum-observable-universe/appendix-surreals/body-asymptotics-catalog.ts` | exact label |
| `rem:body-asymptotics-catalog` | `prop:universal-braid-branching` | `folio/quantum-observable-universe/appendix-surreals/body-asymptotics-catalog.ts` | exact label |
| `conj:bigbang-heatdeath` | `def:surreal-blowup-calculus` | `folio/quantum-observable-universe/appendix-surreals/bigbang-heatdeath.ts` | exact label |
| `conj:vacuum-epsilon` | `def:surreal-blowup-calculus` | `folio/quantum-observable-universe/appendix-surreals/vacuum-epsilon.ts` | exact label |
| `prop:surreal-rate-calculus` | `rem:conway-normal-form` | `folio/quantum-observable-universe/appendix-surreals/surreal-rate-calculus.ts` | exact label |
| `prop:surreal-rate-calculus` | `rem:calculus-up-to-epsilon` | `folio/quantum-observable-universe/appendix-surreals/surreal-rate-calculus.ts` | exact label |
| `prop:surreal-rate-calculus` | `def:q-from-epsilon` | `folio/quantum-observable-universe/appendix-surreals/surreal-rate-calculus.ts` | exact label |
| `prop:surreal-rate-calculus` | `thm:quantum-gap-collapse` | `folio/quantum-observable-universe/appendix-surreals/surreal-rate-calculus.ts` | exact label |
| `rem:algebraic-core-survives` | `prop:hoefsmit-seminormal-form` | `folio/quantum-observable-universe/appendix-surreals/algebraic-core-survives.ts` | exact label |
| `rem:analytic-obstructions` | `def:birthday-grading` | `folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.ts` | exact label |
| `rem:analytic-obstructions` | `def:classical-limit-functor` | `folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.ts` | exact label |
| `rem:analytic-obstructions` | `rem:kashaev-volume-density` | `folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.ts` | exact label |
| `conj:infinitesimal-frobenius` | `def:standard-part-functor` | `folio/quantum-observable-universe/appendix-surreals/infinitesimal-frobenius.ts` | exact label |
| `rem:glossary-q-bit` | `prop:skein-generation` | `folio/quantum-observable-universe/notation/glossary-q-bit.ts` | exact label |

## 5. Held-Back / Already-Editorial Pairs (`191` Pairs)

| Source Block | Target Block | Refusal / Guard Reason(s) |
|---|---|---|
| `rem:phase-scoped-applicability` | `rem:deconfinement-golden-threshold` | `cross-chapter-forward` |
| `rem:phase-scoped-applicability` | `thm:parity-regime-selection` | `same-chapter-forward` |
| `rem:ns-surreal-bound` | `lem:surreal-squeeze` | `cross-chapter-forward` |
| `rem:ns-surreal-bound` | `def:reeb-epsilon` | `cross-chapter-forward` |
| `rem:ns-surreal-bound` | `def:q-from-epsilon` | `cross-chapter-forward` |
| `rem:ns-surreal-bound` | `prop:surreal-rate-calculus` | `cross-chapter-forward` |
| `rem:ns-surreal-bound` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `rem:ns-surreal-bound` | `rem:body-asymptotics-catalog` | `cross-chapter-forward` |
| `prop:level-sufficiency` | `def:confinement-category` | `editorial-cycle` |
| `prop:level-sufficiency` | `prop:confinement-phase-stratification` | `same-chapter-forward` |
| `rem:level-sufficiency-interprets` | `prop:level-sufficiency` | `already-direct-interprets-or-of` |
| `prop:shell-schur-weyl-self-duality` | `prop:skein-crossing-asymmetry` | `cross-chapter-forward` |
| `rem:adelic-tate-squeeze` | `thm:hasse-weil-bound` | `cross-chapter-forward` |
| `rem:adelic-tate-squeeze` | `lem:surreal-squeeze` | `cross-chapter-forward` |
| `rem:adelic-tate-squeeze` | `prop:surreal-rate-calculus` | `cross-chapter-forward` |
| `rem:adelic-tate-squeeze` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `rem:archimedean-stpart-strategy` | `conj:archimedean-stpart` | `already-direct-interprets-or-of` |
| `rem:archimedean-stpart-strategy` | `def:standard-part-functor` | `same-chapter-forward` |
| `rem:archimedean-stpart-strategy` | `conj:infinitesimal-frobenius` | `same-chapter-forward` |
| `rem:archimedean-stpart-strategy` | `conj:infinitesimal-observability` | `same-chapter-forward` |
| `rem:archimedean-stpart-strategy` | `conj:vacuum-epsilon` | `same-chapter-forward` |
| `conj:crossing-graded-mass-expansion` | `prop:tower-binding-energy` | `same-chapter-forward` |
| `prop:jet-tower-convergence` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `prop:jet-tower-convergence` | `rem:calculus-up-to-epsilon` | `cross-chapter-forward` |
| `prop:jet-tower-convergence` | `def:surreal-blowup-calculus` | `cross-chapter-forward` |
| `prop:jet-tower-convergence` | `rem:body-asymptotics-catalog` | `cross-chapter-forward`, `editorial-cycle` |
| `prop:shell-closure-stability` | `prop:confinement-phase-stratification` | `same-chapter-forward` |
| `rem:ns-blowup-physical-evidence` | `rem:ns-surreal-bound` | `cross-chapter-forward` |
| `rem:ns-blowup-physical-evidence` | `def:reeb-epsilon` | `cross-chapter-forward` |
| `rem:ns-blowup-physical-evidence` | `def:q-from-epsilon` | `cross-chapter-forward` |
| `rem:ns-blowup-physical-evidence` | `rem:calculus-up-to-epsilon` | `cross-chapter-forward` |
| `conj:archimedean-stpart` | `def:standard-part-functor` | `same-chapter-forward` |
| `conj:archimedean-stpart` | `def:surreal-blowup-calculus` | `same-chapter-forward` |
| `conj:archimedean-stpart` | `conj:infinitesimal-frobenius` | `same-chapter-forward`, `editorial-cycle` |
| `conj:archimedean-stpart` | `conj:infinitesimal-observability` | `same-chapter-forward`, `editorial-cycle` |
| `conj:archimedean-stpart` | `conj:vacuum-epsilon` | `same-chapter-forward`, `editorial-cycle` |
| `rem:body-asymptotics-catalog` | `rem:conway-normal-form` | `already-direct-interprets-or-of` |
| `rem:body-asymptotics-catalog` | `rem:kashaev-volume-density` | `editorial-cycle` |
| `rem:body-asymptotics-catalog` | `conj:kashaev-surreal` | `same-chapter-forward`, `editorial-cycle` |
| `rem:q-metric-contact-deformation` | `def:ns-obstruction` | `rejection-ledger`, `declared-foreshadow` |
| `rem:q-metric-contact-deformation` | `prop:core-levi-form` | `rejection-ledger`, `declared-foreshadow` |
| `rem:q-metric-contact-deformation` | `rem:hyperbolic-overlap-saturation` | `rejection-ledger`, `declared-foreshadow` |
| `rem:q-metric-contact-deformation` | `rem:townsend-biot-savart-strain` | `rejection-ledger`, `declared-foreshadow` |
| `rem:q-metric-contact-deformation` | `thm:q-ns-wellposedness` | `rejection-ledger`, `declared-foreshadow` |
| `def:dressed-particle` | `prop:confinement-sdp` | `cross-chapter-forward` |
| `def:dressed-particle` | `prop:confinement-phase-stratification` | `cross-chapter-forward` |
| `rem:hecke-algebra-from-braiding` | `thm:jones-markov-trace` | `already-direct-interprets-or-of` |
| `rem:hecke-algebra-from-braiding` | `def:crossing-energy` | `cross-chapter-forward`, `editorial-cycle` |
| `rem:hecke-algebra-from-braiding` | `prop:nuclear-groebner-reduction` | `cross-chapter-forward`, `editorial-cycle` |
| `prop:full-pole-structure-mass-trace` | `prop:schur-weyl-mass-decomposition` | `editorial-cycle` |
| `prop:compound-beta-shell-calibration` | `def:knot-operator-energy` | `cross-chapter-forward` |
| `prop:descended-level-zero` | `prop:jet-tower-convergence` | `same-chapter-forward` |
| `rem:mass-tower-syt-cells` | `rem:mass-endomorphism-jet-tower` | `already-direct-interprets-or-of` |
| `rem:bw-mass-decomposition-dictionary` | `prop:schur-weyl-mass-decomposition` | `already-direct-interprets-or-of` |
| `def:local-shadow-ordering` | `prop:mass-endomorphism-tower` | `cross-chapter-forward` |
| `rem:hecke-charge-mass-duality` | `def:coulomb-charge` | `rejection-ledger` |
| `rem:hecke-charge-mass-duality` | `def:vertex-operator` | `rejection-ledger` |
| `rem:knot-particle-generation-interpretation` | `def:knot-particle-generation` | `already-direct-interprets-or-of` |
| `rem:knot-particle-generation-interpretation` | `prop:skein-generation` | `cross-chapter-forward` |
| `rem:nucleon-nf-observability` | `prop:nuclear-groebner-reduction` | `already-direct-interprets-or-of` |
| `rem:down-quark-properties` | `def:down-quark` | `already-direct-interprets-or-of` |
| `rem:down-quark-properties` | `def:borromean-baryon` | `same-chapter-forward` |
| `rem:down-quark-properties` | `rem:skein-crossing-asymmetry` | `cross-chapter-forward` |
| `def:classical-limit-functor` | `conj:classical-limit-stpart` | `cross-chapter-forward`, `editorial-cycle` |
| `def:classical-limit-functor` | `conj:archimedean-stpart` | `cross-chapter-forward`, `editorial-cycle` |
| `def:classical-limit-functor` | `rem:archimedean-stpart-strategy` | `cross-chapter-forward`, `editorial-cycle` |
| `prop:wedderburn-as-noncomm-fourier` | `prop:wedderburn-weight-canonical` | `same-chapter-forward`, `editorial-cycle` |
| `lem:vhat-pair-commutation-trace` | `prop:markov-pair-z2` | `same-chapter-forward` |
| `prop:per-braid-mass-tower` | `prop:graded-trace-residue-split` | `same-chapter-forward` |
| `prop:per-braid-mass-tower` | `prop:wedderburn-weight-canonical` | `same-chapter-forward` |
| `prop:per-braid-mass-tower` | `prop:schur-weyl-mass-decomposition` | `same-chapter-forward` |
| `prop:cyclotomic-orbit-sum-all-depths` | `rem:transcendental-accounting` | `cross-chapter-forward` |
| `rem:binding-knots-visual-inventory` | `def:borromean-baryon` | `same-chapter-forward` |
| `rem:shell-closure-stability-interprets` | `prop:shell-closure-stability` | `already-direct-interprets-or-of` |
| `def:unstable-atom` | `def:knot-operator-energy` | `cross-chapter-forward` |
| `rem:hadron-interpretation` | `def:hadron` | `already-direct-interprets-or-of` |
| `rem:hadron-interpretation` | `def:localized-hadron` | `same-chapter-forward` |
| `def:confinement-category` | `prop:confinement-sdp` | `cross-chapter-forward` |
| `def:confinement-category` | `prop:confinement-phase-stratification` | `cross-chapter-forward` |
| `def:confined-particle` | `prop:confinement-sdp` | `cross-chapter-forward` |
| `prop:unified-iterative-correction` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `prop:unified-iterative-correction` | `rem:body-asymptotics-catalog` | `cross-chapter-forward`, `editorial-cycle` |
| `prop:gb-spectral-sequence` | `prop:graded-trace-residue-split` | `cross-chapter-forward` |
| `prop:gb-spectral-sequence` | `thm:knot-mass-formula-unified` | `cross-chapter-forward` |
| `prop:torus-knot-shell-binding` | `prop:skein-finiteness-bound` | `same-chapter-forward` |
| `rem:meson-to-proton-via-borromean` | `def:categorical-proton` | `already-direct-interprets-or-of` |
| `conj:classical-limit-stpart` | `def:standard-part-functor` | `same-chapter-forward` |
| `conj:classical-limit-stpart` | `conj:archimedean-stpart` | `rejection-ledger`, `same-chapter-forward`, `editorial-cycle` |
| `conj:classical-limit-stpart` | `rem:archimedean-stpart-strategy` | `same-chapter-forward`, `editorial-cycle` |
| `rem:planck-reynolds` | `prop:discrete-vortex-spectrum` | `rejection-ledger`, `declared-foreshadow`, `same-chapter-forward`, `editorial-cycle` |
| `rem:planck-reynolds` | `rem:vortex-intensity-modes` | `rejection-ledger`, `declared-foreshadow`, `same-chapter-forward`, `editorial-cycle` |
| `def:q-from-epsilon` | `conj:infinitesimal-frobenius` | `cross-chapter-forward` |
| `def:q-from-epsilon` | `def:surreal-blowup-calculus` | `cross-chapter-forward` |
| `ex:hydrogen-derived-nf` | `def:electron-knot` | `cross-chapter-forward` |
| `ex:hydrogen-derived-nf` | `ex:hydrogen-knot-structure` | `cross-chapter-forward` |
| `rem:strutinsky-from-graded-trace` | `prop:graded-trace-residue-split` | `already-direct-interprets-or-of` |
| `prop:jonquiere-cyclotomic-tate-rationality` | `prop:cyclotomic-orbit-sum-all-depths` | `same-chapter-forward` |
| `prop:jonquiere-cyclotomic-tate-rationality` | `rem:transcendental-accounting` | `cross-chapter-forward` |
| `prop:graded-markov-trace-from-gs-filtration` | `prop:graded-trace-residue-split` | `same-chapter-forward` |
| `prop:operator-selection-lp` | `def:habiro-ring` | `same-chapter-forward` |
| `rem:bound-state-frobenius-self-dual-channel` | `prop:antiparticle-crossing-reversal` | `cross-chapter-forward` |
| `rem:knot-particle-dictionary` | `prop:fermion-boson-knot-link` | `same-chapter-forward` |
| `rem:knot-particle-dictionary` | `def:borromean-baryon` | `same-chapter-forward` |
| `ex:hadron-proton` | `def:hadron` | `already-direct-interprets-or-of` |
| `rem:borromean-baryon-interpretation` | `def:borromean-baryon` | `already-direct-interprets-or-of` |
| `prop:mobius-energy` | `conj:classical-limit-stpart` | `cross-chapter-forward` |
| `prop:mobius-energy` | `conj:vacuum-epsilon` | `cross-chapter-forward` |
| `rem:kashaev-volume-density` | `conj:kashaev-surreal` | `cross-chapter-forward`, `editorial-cycle` |
| `def:isotope-knot` | `def:stable-atom` | `same-chapter-forward` |
| `rem:half-life-as-q-probe` | `prop:hadron-q-self-correction` | `already-direct-interprets-or-of` |
| `rem:up-quark-properties` | `def:up-quark` | `already-direct-interprets-or-of` |
| `rem:up-quark-properties` | `def:borromean-baryon` | `same-chapter-forward` |
| `sim:valley-stability` | `prop:local-aether-q` | `cross-chapter-forward` |
| `conj:vacuum-epsilon` | `def:standard-part-functor` | `same-chapter-forward` |
| `conj:bigbang-heatdeath` | `def:standard-part-functor` | `same-chapter-forward` |
| `rem:q-holonomy-locality-derivation` | `conj:lifted-crossing-locality` | `already-direct-interprets-or-of` |
| `rem:frobenius-packing-density` | `prop:tower-binding-energy` | `same-chapter-forward` |
| `conj:mass-volume-factorization` | `prop:tower-binding-energy` | `same-chapter-forward` |
| `conj:four-term-pair-nucleon` | `def:categorical-proton` | `same-chapter-forward` |
| `conj:four-term-pair-nucleon` | `def:categorical-neutron` | `same-chapter-forward` |
| `thm:generation-completeness` | `rem:knot-formula-table` | `cross-chapter-forward` |
| `def:algebraic-quantum-volume` | `thm:wedderburn-mass-formula` | `same-chapter-forward` |
| `def:algebraic-quantum-volume` | `def:q-pochhammer-partial-product` | `same-chapter-forward` |
| `prop:ground-state-ordering` | `prop:frobenius-gram-matrix` | `same-chapter-forward` |
| `rem:archimedean-image-table` | `def:archimedean-realization-functor` | `already-direct-interprets-or-of` |
| `prop:phi-q-tower-algebraic-stratification` | `prop:graded-markov-trace-from-gs-filtration` | `same-chapter-forward` |
| `rem:hopf-link-non-magic` | `prop:knot-operator-selection` | `already-direct-interprets-or-of` |
| `prop:residue-at-root` | `prop:graded-trace-residue-split` | `same-chapter-forward` |
| `def:delta-q-decoration` | `prop:em-coupling-projection` | `cross-chapter-forward` |
| `def:delta-q-decoration` | `prop:force-carrier-bring-uniqueness` | `cross-chapter-forward` |
| `rem:force-carrier-spectral-interpretation` | `prop:force-carrier-bring-uniqueness` | `already-direct-interprets-or-of` |
| `sim:beta-decay-braid` | `rem:force-knot-identification` | `cross-chapter-forward` |
| `def:knot-particle-generation` | `prop:fermion-boson-knot-link` | `same-chapter-forward` |
| `prop:hecke-convergence-bound` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `prop:universal-braid-branching` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `rem:mass-endomorphism-jet-tower` | `def:quantum-bloch-group` | `same-chapter-forward` |
| `rem:unmapped-torus-knots` | `def:categorical-neutron` | `same-chapter-forward` |
| `def:transfer-matrix-operator` | `rem:building-block-knots` | `cross-chapter-forward` |
| `prop:beta-decay-transfer-matrix` | `def:beta-decay-skein` | `cross-chapter-forward` |
| `conj:infinitesimal-observability` | `def:standard-part-functor` | `same-chapter-forward` |
| `prop:ns-obstruction-computation` | `rem:conway-normal-form` | `cross-chapter-forward` |
| `prop:spectral-chart-correspondence` | `def:commutative-qou` | `same-chapter-forward` |
| `rem:particle-nf-table` | `rem:knot-particle-dictionary` | `already-direct-interprets-or-of` |
| `rem:gluon-model-comparison` | `conj:borromean-quark` | `already-direct-interprets-or-of` |
| `rem:fine-structure-observation` | `prop:em-coupling-projection` | `already-direct-interprets-or-of` |
| `rem:generating-functions-solve-reeb-flow` | `def:archimedean-realization-functor` | `cross-chapter-forward` |
| `rem:commutative-crossing-energy` | `def:crossing-energy` | `already-direct-interprets-or-of` |
| `rem:kummer-tower` | `def:motivic-base-ring` | `same-chapter-forward` |
| `rem:kashaev-as-archimedean-realization` | `def:archimedean-realization-functor` | `already-direct-interprets-or-of` |
| `rem:vol-as-motivic-period` | `def:archimedean-realization-functor` | `already-direct-interprets-or-of` |
| `def:adelic-base-ring` | `def:motivic-base-ring` | `editorial-cycle` |
| `thm:markov-trace-factorization` | `thm:markov-trace-product` | `same-chapter-forward` |
| `prop:spin-involution-lp-dual-invariance` | `prop:antiparticle-crossing-reversal` | `cross-chapter-forward` |
| `prop:explicit-central-idempotent` | `prop:wedderburn-weight-canonical` | `cross-chapter-forward` |
| `prop:hecke-baer-star-generic` | `prop:wedderburn-weight-canonical` | `cross-chapter-forward` |
| `prop:shell-structure-eigenvalues` | `rem:hydrogen-orbitals` | `same-chapter-forward` |
| `rem:beta-decay-interpretation` | `prop:beta-decay-transfer-matrix` | `already-direct-interprets-or-of` |
| `prop:ns-obstruction-computation` | `def:standard-part-functor` | `cross-chapter-forward` |
| `prop:ns-obstruction-computation` | `def:surreal-blowup-calculus` | `cross-chapter-forward` |
| `prop:cyclotomic-l-value-decomposition` | `prop:depth-2-identification-bloch-suslin` | `cross-chapter-forward` |
| `prop:cyclotomic-l-value-decomposition` | `prop:borel-partial-resolution` | `cross-chapter-forward` |
| `prop:cyclotomic-l-value-decomposition` | `rem:k-theory-period-rosetta` | `cross-chapter-forward` |
| `prop:cyclotomic-l-value-decomposition` | `rem:transcendental-accounting` | `cross-chapter-forward` |
| `def:quark-antiquark-production` | `def:down-quark` | `conjecture-contamination(prf:meson-scale-independence)` |
| `def:quark-antiquark-production` | `def:up-quark` | `conjecture-contamination(prf:meson-scale-independence)` |
| `prop:hadron-exists` | `def:categorical-proton` | `conjecture-contamination(prf:hadron-unique)` |
| `def:typed-crossing-operator` | `def:down-quark` | `conjecture-contamination(prop:gram-weighted-qvalue)` |
| `def:typed-crossing-operator` | `def:up-quark` | `conjecture-contamination(prop:gram-weighted-qvalue)` |
| `prop:operator-selection-lp` | `def:archimedean-realization-functor` | `dynamic-editorial-cycle` |
| `prop:residue-at-root` | `def:q-pochhammer-partial-product` | `conjecture-contamination(prop:residue-at-root)` |
| `prop:frobenius-self-duality-forces-lp-dual-extraction` | `prop:mass-coefficient-shadow-price` | `conjecture-contamination(prop:explicit-central-idempotent)` |
| `prop:knot-factor-spectral-form` | `conj:unified-curvature-rank-mass-formula` | `conjecture-contamination(cor:knot-factor-borromean-composite)` |
| `prop:rho-k-graded-expansion` | `thm:knot-mass-formula-unified` | `conjecture-contamination(prop:rho-k-graded-expansion)` |
| `prop:confinement-operator-selection` | `def:categorical-neutron` | `conjecture-contamination(prop:cohomological-embedding)` |
| `prop:confinement-operator-selection` | `def:categorical-proton` | `conjecture-contamination(prop:cohomological-embedding)` |
| `rem:nucleon-nf-observability` | `def:categorical-neutron` | `conjecture-contamination(prop:neutron-qvalue-symbolic)` |
| `rem:nucleon-nf-observability` | `def:categorical-proton` | `conjecture-contamination(prop:neutron-qvalue-symbolic)` |
| `def:positron-knot` | `def:electron-knot` | `conjecture-contamination(prf:tau-leptonic-universality)` |
| `def:breit-wheeler-pair-production` | `def:electron-knot` | `conjecture-contamination(prop:gamma-gamma-generates-particles)` |
| `prop:torus-hopf-stability` | `def:categorical-neutron` | `conjecture-contamination(prop:torus-hopf-stability)` |
| `rem:torus-knot-prime-powers` | `def:electron-knot` | `conjecture-contamination(prop:cohomological-embedding)` |
| `prop:nuclear-spin-parity` | `def:stable-nucleus` | `conjecture-contamination(prop:phase-transition-boundary)` |
| `prop:skein-coulomb-enhancement` | `prop:hadron-half-life` | `conjecture-contamination(prop:skein-coulomb-enhancement)` |
| `prop:skein-coulomb-enhancement` | `def:electron-knot` | `conjecture-contamination(prop:skein-coulomb-enhancement)` |
| `prop:noble-gas-characterization` | `def:electron-knot` | `conjecture-contamination(prop:metallic-character-knot)` |
| `prop:neutron-proton-mass-splitting` | `def:categorical-neutron` | `conjecture-contamination(prf:neutron-proton-mass-splitting)` |
| `prop:neutron-proton-mass-splitting` | `def:categorical-proton` | `conjecture-contamination(prf:neutron-proton-mass-splitting)` |
| `rem:half-life-as-q-probe` | `rem:hadron-half-life-regimes` | `conjecture-contamination(prop:aether-consistency-window)` |
| `def:hopf-diquark` | `conj:borromean-quark` | `conjecture-contamination(prf:ew-triplet-charge-spin-from-involution)` |
| `prop:borromean-hopf-energy-crossover` | `conj:borromean-quark` | `conjecture-contamination(prf:eos-borromean-cfl)` |
| `prop:surreal-rate-calculus` | `rem:body-asymptotics-catalog` | `conjecture-contamination(prop:surreal-rate-calculus)` |
