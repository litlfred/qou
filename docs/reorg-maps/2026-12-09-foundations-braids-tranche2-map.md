# Reorganization & Stability Map — Pre-Archimedean Core Tranche 2 (`2026-12-09`)

**Epic / Beans:** `qou-aajn` Tranche 2 (`qou-ylm8`, `qou-r8nu`, `qou-6dtd`, `qou-trt3`)
**Chapters in Scope:** `quantum-observable-universes`, `lifting-and-descent`, `braids-and-knots`, `brings-surface`
**Branch:** `claude/stability-foundations-braids-archimedean-tranche2-20261209`

## 1. Before / After Summary Metrics

| Metric | Before (`da2bff563c2`) | After | Delta |
|---|---:|---:|---:|
| Construction-history / lab-log / shim blocks retired to `cat/cat-harness/fsh-guts` (`qou-ylm8`) | `0` | `15` (`57` files) | `+15` retired |
| Dense body sections (`> 18` blocks) across the 4 chapters (`qou-r8nu`) | `9` | `0` | `-9` (`100%` drained) |
| Stub body sections (`< 3` blocks) across the 4 chapters (`qou-r8nu`) | `8` | `0` | `-8` (`100%` merged) |
| Headless leaf body sections across the 4 chapters (`qou-6dtd`) | `8` (+ `11` new split sections) | `0` | `17` new Milnor `prose` leads |
| Terminal `Задачи` / `Compléments` leaves `> 35` blocks | `0` | `0` | `0` (`max = 29`) |
| `ega-sga-remarks-audit.ts` mid-spine sink remarks (`brings-surface`) | `1` (`GROWN 0 -> 1`) | `0` | `-1` (`0` across all 13 chapters) |
| `QOU.lean` transitive root closure (`qou-trt3`) | `4,308 / 6,571` (`2,263` missing) | `4,363 / 6,571` (`2,208` missing) | `+55` root modules (`54` direct imports) |
| Missing in `QOU.Core` | `139 / 616` | `123 / 616` | `-16` |
| Missing in `QOU.LiftingDescent` | `41 / 78` | `28 / 78` | `-13` |
| Missing in `QOU.BraidsAndKnots` | `179 / 471` | `165 / 471` | `-14` |
| Missing in `QOU.BringsSurface` | `92 / 166` | `80 / 166` | `-12` |

---

## 2. Deliverable A (`qou-ylm8`): Recycle Bin Retirements (`cat/cat-harness/fsh-guts`)

All 15 retired blocks (`57` tracked sibling files: `.ts`, `.md`, `.jsonld`, `.qa.json`) had **0** incoming external references across the entire repository and were archived byte-identically to `cat/cat-harness/fsh-guts` via `scripts/retire-to-fsh-guts.sh` prior to removal (`fsh-guts` commits `983ba81a74c` .. `fa624ea09e6`). Zero theorem, proposition, lemma, definition, or proof mathematical content was altered.

| Chapter | Retired Block Stem | Label | `fsh-guts` Destination | Retirement Rationale (`2026-12-07` One-Voice Rule) |
|---|---|---|---|---|
| `quantum-observable-universes` | `algebraic-substrate-intro` | `sec:algebraic-layer-intro` | `fsh-guts/retired-blocks/quantum-observable-universes/` | Dissolved `algebraic-substrate` chapter TOC banner sitting redundantly ahead of `substrate-preamble` |
| `quantum-observable-universes` | `braiding-eigenvalue-extraction-novelty` | `rem:braiding-eigenvalue-extraction-novelty` | `fsh-guts/retired-blocks/quantum-observable-universes/` | Defensive novelty/calibration meta-commentary referencing downstream chapter blocks |
| `quantum-observable-universes` | `q-laplacian-consumers` | `rem:q-laplacian-consumers` | `fsh-guts/retired-blocks/quantum-observable-universes/` | Call-graph / consumer inventory note (`"Consumers of the q-Laplacian spectral tower"`) |
| `quantum-observable-universes` | `hopf-structure-diagrams` | `rem:hopf-structure-diagrams` | `fsh-guts/retired-blocks/quantum-observable-universes/` | Two-sentence diagram-less orphan stub |
| `quantum-observable-universes` | `categorical-point-remark` | `rem:categorical-point-remark` | `fsh-guts/retired-blocks/quantum-observable-universes/` | One-sentence duplicate of `categorical-point-explication` |
| `lifting-and-descent` | `brane-tower-terminology` | `rem:brane-tower-terminology` | `fsh-guts/retired-blocks/lifting-and-descent/` | Paper-naming meta-commentary (`"Terminology: brane vs Yekutieli"`) |
| `lifting-and-descent` | `quantum-characteristic-classes-remark` | `rem:quantum-characteristic-classes-remark` | `fsh-guts/retired-blocks/lifting-and-descent/` | One-sentence tautological restatement of `def:yekutieli-lifting-condition` |
| `braids-and-knots` | `jones-markov-trace-formalization-note` | `rem:jones-markov-trace-formalization-note` | `fsh-guts/retired-blocks/braids-and-knots/` | Formalization-strategy status note |
| `braids-and-knots` | `pion-half-figure-eight-formalization-note` | `rem:pion-half-figure-eight-formalization-note` | `fsh-guts/retired-blocks/braids-and-knots/` | Superseded paper-construction history (`"an earlier form of the meson word"`) |
| `braids-and-knots` | `pion-half-figure-eight-decay-reading` | `rem:pion-half-figure-eight-decay-reading` | `fsh-guts/retired-blocks/braids-and-knots/` | Superseded paper-construction history (`"The decay reading therefore no longer applies"`) |
| `braids-and-knots` | `figure-eight-reeb-novelty-note` | `rem:figure-eight-reeb-novelty-note` | `fsh-guts/retired-blocks/braids-and-knots/` | One-sentence `"Mathematical Novelty:"` pitch banner |
| `braids-and-knots` | `bar-involution-grading-lean-proofs` | `rem:bar-involution-grading-lean-proofs` | `fsh-guts/retired-blocks/braids-and-knots/` | `bar-involution.lean` formalization-scaffold mirror (`qou-d4kh` Lean-bridge dump) |
| `brings-surface` | `outro-archimedean-universe` | `prose:outro-archimedean-universe` | `fsh-guts/retired-blocks/brings-surface/` | Stale mid-chapter `"Chapter close — The Descartes Universe"` leftover from 2026-05-25 split |
| `brings-surface` | `brings-surface-orphan-reconnect-intro` | `sec:brings-surface-orphan-reconnect-intro` | `fsh-guts/retired-blocks/brings-surface/` | Orphan-reconnect shim block (replaced by `bring-fibres-charge-conjugation-intro`) |
| `brings-surface` | `brings-physics-interpretations` | `rem:brings-physics-interpretations` | `fsh-guts/retired-blocks/brings-surface/` | One-sentence placeholder stub |

---

## 3. Deliverable B (`qou-r8nu` + `qou-6dtd`): Section Splits, Stub Merges, EGA Sink Drain & Story Leads

All splits and merges strictly preserve relative block reading order (`0` new forward references).

### 3.1 Dense Body Sections Split (`> 18` -> `6–16` blocks)

1. **`quantum-observable-universes` — `sec:aether-parameter` (`35` blocks) -> 3 sections (`15 + 8 + 13`):**
   - `sec:aether-parameter` (*Braiding eigenvalues and the aether deformation parameter*, `15` blocks; preserves `Q_INTRO_SECTION` boundary at `substrate-parameter-intro`)
   - `sec:aether-transcription-uniqueness` (*Counting-ring transcription and parameter uniqueness*, `8` blocks; lead `aether-transcription-uniqueness-intro`)
   - `sec:quantum-gauge-group-exceptional-divisor` (*Quantum gauge group, $q$-steps, and the exceptional divisor*, `13` blocks; lead `quantum-universe-explication`)
2. **`quantum-observable-universes` — `sec:particles` (`24` blocks) -> 2 sections (`10 + 15`):**
   - `sec:particles` (*Harmonic particle states and categorical points*, `10` blocks; lead `particles-intro`)
   - `sec:observation-observer-colimit` (*Observation curvature and the observer coend colimit*, `15` blocks; lead `observation-observer-colimit-intro`)
3. **`braids-and-knots` — `sec:categorical-braiding-hecke-quotient` (`21` blocks) -> 2 subsections (`9 + 14`):**
   - `sec:categorical-braiding-hecke-quotient` (*Markov trace axioms and the bar involution*, `9` blocks; lead `hecke-quotient-markov-bar-intro`)
   - `sec:categorical-braiding-coxeter-folded-walks` (*Coxeter exchange and folded-walk jet bounds*, `14` blocks; lead `coxeter-folded-walks-intro`)
4. **`braids-and-knots` — `sec:categorical-braiding-markov-trace-nf` (`21` blocks) -> 2 subsections (`12 + 11`):**
   - `sec:categorical-braiding-markov-trace-nf` (*Inductive Markov trace and Borromean character fibres*, `12` blocks; lead `markov-trace-borromean-intro`)
   - `sec:categorical-braiding-closure-xxz` (*Hecke normal form, braid closure, and Temperley--Lieb anisotropy*, `11` blocks; lead `hecke-closure-xxz-intro`)
5. **`braids-and-knots` — `sec:enveloping-algebras` (`20` blocks) -> 2 sections (`12 + 9`):**
   - `sec:enveloping-algebras` (*Quantised enveloping algebra, the $q$-Casimir, and the $R$-matrix*, `12` blocks; lead `enveloping-algebras-intro`)
   - `sec:colour-tower-kenyon-coxeter` (*Colour-tower recurrences, Kenyon chains, and Coxeter duality*, `9` blocks; lead `colour-tower-kenyon-coxeter-intro`)
6. **`braids-and-knots` — `sec:lepton-meson-parallel` (`29` blocks) -> 3 sections (`9 + 13 + 8`):**
   - `sec:lepton-meson-parallel` (*Leptons, mesons, and the Hoefsmit Frobenius bridge*, `9` blocks; lead `lepton-meson-parallel-intro`)
   - `sec:amphichiral-cusp-meridian-fusion` (*Amphichiral cusp parity, meridian boosts, and meson fusion*, `13` blocks; lead `amphichiral-cusp-meridian-fusion-intro`)
   - `sec:habiro-bar-figure-eight-reeb` (*Habiro bar-invariance and figure-eight Reeb rotation*, `8` blocks; lead `q-difference-viewpoint-method`)
7. **`brings-surface` — `sec:spectral-gauge` (`23` blocks) -> 2 sections (`11 + 13`):**
   - `sec:spectral-gauge` (*Quaternionic spectral resolvents and tetraplectic abelianisation*, `11` blocks; lead `spectral-gauge-intro`)
   - `sec:sw-periods-descartes-elliptic` (*Seiberg--Witten residue periods and the Descartes elliptic curve*, `13` blocks; lead `sw-periods-descartes-elliptic-intro`)
8. **`brings-surface` — `sec:archimedean-condition-genus-completeness` (`39` blocks) -> 3 sections (`10 + 15 + 16`):**
   - `sec:archimedean-condition-genus-completeness` (*Torus-knot generators and the Hecke photon vertex*, `10` blocks; lead `archimedean-condition-genus-intro`)
   - `sec:bring-harmonics-sunset-orbifolds` (*Harmonic types, spectral sunsets, and orbifold quotients on Bring*, `15` blocks; lead `bring-harmonics-sunset-orbifolds-intro`)
   - `sec:cohomological-embedding-chebyshev-genus` (*Photon stopping depth, cohomological embedding, and Chebyshev genus*, `16` blocks; lead `cohomological-embedding-chebyshev-genus-intro`)
9. **`brings-surface` — `sec:orbital-symmetry-embedding` (`21` blocks) -> sink drain + 2 sections (`12 + 8`):**
   - Relocated mid-spine sink remark `hurwitz-dart-walk-and-chevalley-weil-a5-prior-art` to terminal `sec:brings-complements-filtration` (`24 -> 25 <= 35` blocks), draining `ega-sga-remarks-audit.ts` `midSpineSinkRem` to `0`.
   - `sec:orbital-symmetry-embedding` (*Orbital normal-bundle harmonics, icosahedral ADE, and Hurwitz dart walks*, `12` blocks; lead `orbital-symmetry-embedding-intro`)
   - `sec:two-photon-hecke-colour-channels` (*Two-photon Hecke normal-form channels and colour content*, `8` blocks; lead `two-photon-hecke-colour-channels-intro`)

### 3.2 Stub Body Sections Merged (`< 3` blocks) & Orphan-Reconnect Label Cleaned

- **`lifting-and-descent`:** Merged `sec:localized-knots` (`2` blocks) into `sec:archimedean-lifting-foundations` (`renamedFrom: ["sec:localized-knots"]`, `9` blocks).
- **`braids-and-knots`:** Merged `sec:path-integrals-intro` (`1` block) into `sec:categorical-braiding-action` (`renamedFrom: ["sec:path-integrals-intro"]`, `15` blocks).
- **`braids-and-knots`:** Merged contiguous 1-block stubs `sec:trefoil-knot` (`1`), `sec:knot-fundamental-groups` (`1`), and `sec:quantum-integers-root-of-unity` (`1`) into `sec:closed-braid-geometry` (`renamedFrom` recorded, `6` blocks).
- **`brings-surface`:** Merged contiguous 1-block stubs `sec:archimedean-preamble` (`1`) and `sec:physical-regimes` (`1`) into `sec:bring-algebraic-substructure` (`renamedFrom` recorded, `8` blocks).
- **`brings-surface`:** Merged `sec:color-tube-coords` (`2` blocks) into `sec:color-fibration-elliptic` (`renamedFrom: ["sec:color-tube-coords"]`, `9` blocks).
- **`brings-surface`:** Renamed `sec:brings-surface-orphan-reconnect` -> `sec:bring-fibres-charge-conjugation` (`renamedFrom: ["sec:brings-surface-orphan-reconnect"]`, `6` blocks).

### 3.3 New Milnor Lecturer-Cadence Opening `prose` Story Leads (`17` blocks, `0` Voice Leaks)

| Chapter | New `prose` Block Stem | Label | Paragraphs | Target Section (`non-prose` blocks) |
|---|---|---|---:|---|
| `quantum-observable-universes` | `emergence-volume-rigidity-intro` | `prose:emergence-volume-rigidity-intro` | `2` | `sec:emergence-volume-rigidity` (`8`) |
| `quantum-observable-universes` | `emergence-spin-labels-intro` | `prose:emergence-spin-labels-intro` | `2` | `sec:emergence-spin-labels` (`6`) |
| `quantum-observable-universes` | `aether-transcription-uniqueness-intro` | `prose:aether-transcription-uniqueness-intro` | `2` | `sec:aether-transcription-uniqueness` (`7`) |
| `quantum-observable-universes` | `qou-existence-intro` | `prose:qou-existence-intro` | `2` | `sec:qou-existence` (`10`) |
| `quantum-observable-universes` | `observation-observer-colimit-intro` | `prose:observation-observer-colimit-intro` | `3` | `sec:observation-observer-colimit` (`14`) |
| `braids-and-knots` | `hecke-quotient-markov-bar-intro` | `prose:hecke-quotient-markov-bar-intro` | `2` | `sec:categorical-braiding-hecke-quotient` (`8`) |
| `braids-and-knots` | `coxeter-folded-walks-intro` | `prose:coxeter-folded-walks-intro` | `3` | `sec:categorical-braiding-coxeter-folded-walks` (`13`) |
| `braids-and-knots` | `markov-trace-borromean-intro` | `prose:markov-trace-borromean-intro` | `2` | `sec:categorical-braiding-markov-trace-nf` (`11`) |
| `braids-and-knots` | `hecke-closure-xxz-intro` | `prose:hecke-closure-xxz-intro` | `2` | `sec:categorical-braiding-closure-xxz` (`10`) |
| `braids-and-knots` | `knot-eigenbasis-intro` | `prose:knot-eigenbasis-intro` | `1` | `sec:categorical-braiding-knot-eigenbasis` (`3`) |
| `braids-and-knots` | `colour-tower-kenyon-coxeter-intro` | `prose:colour-tower-kenyon-coxeter-intro` | `2` | `sec:colour-tower-kenyon-coxeter` (`8`) |
| `braids-and-knots` | `amphichiral-cusp-meridian-fusion-intro` | `prose:amphichiral-cusp-meridian-fusion-intro` | `2` | `sec:amphichiral-cusp-meridian-fusion` (`12`) |
| `brings-surface` | `sw-periods-descartes-elliptic-intro` | `prose:sw-periods-descartes-elliptic-intro` | `2` | `sec:sw-periods-descartes-elliptic` (`12`) |
| `brings-surface` | `bring-harmonics-sunset-orbifolds-intro` | `prose:bring-harmonics-sunset-orbifolds-intro` | `3` | `sec:bring-harmonics-sunset-orbifolds` (`14`) |
| `brings-surface` | `cohomological-embedding-chebyshev-genus-intro` | `prose:cohomological-embedding-chebyshev-genus-intro` | `3` | `sec:cohomological-embedding-chebyshev-genus` (`15`) |
| `brings-surface` | `two-photon-hecke-colour-channels-intro` | `prose:two-photon-hecke-colour-channels-intro` | `2` | `sec:two-photon-hecke-colour-channels` (`7`) |
| `brings-surface` | `bring-fibres-charge-conjugation-intro` | `prose:bring-fibres-charge-conjugation-intro` | `1` | `sec:bring-fibres-charge-conjugation` (`4`) |

---

## 4. Deliverable C (`qou-trt3`): 54 Verified Modules Wired into `QOU.lean` (`+55` Root Closure)

All 54 modules were verified green (`0 sorry`, `0` custom axioms, `0` critical/major `lean-best-practices-lint.py` findings, `0` fully-qualified declaration collisions across the 4,308-module `QOU.lean` closure) under `lean -DautoImplicit=false -s 65536`:

- **`QOU.Core` (`16` modules):** `AetherParameterAlgebra`, `BianeTransitionMeasure`, `ConjPoly`, `EdgeEvaluationState`, `GrowthExponentTrichotomy`, `KauffmanCrossingHeckeQuadratic`, `MultiplicativeFormalGroupDomain`, `ReesFiltration`, `SchurWeylCasimirContent`, `WedderburnBlockDecomposition`, `exists_axiom_1_frobenius`, `exists_axiom_2_observability`, `exists_axiom_3_chern`, `exists_axiom_4_volume`, `fibre_functor_atlas`, `ofWeightDecomposition`.
- **`QOU.LiftingDescent` (`12` direct + `1` transitive = `13` modules):** `FrobeniusNormRoute`, `KnotParticleGeneration`, `MotivicCharacterNonvanishing`, `algebraic_filter_classification`, `ccg_cosimplicial_identities`, `ccg_crossed_module_structure`, `descended_level_zero`, `descent_cocycle_deviation`, `tm_descended_is_holonomy`, `tm_eigenspace_decomp`, `tm_transient_localisation`, `weak_equiv_invariance`.
- **`QOU.BraidsAndKnots` (`14` modules):** `BorromeanPairwiseLinking`, `ColourTubeMirrorReading`, `GapA4MuonBranching`, `HeckeKZGauge`, `KLRAlgebraBasic`, `KeystoneCanonicalAngleMap`, `KeystoneFiveFoldStructure`, `OneGeneratorHeckeCollapse`, `PachnerInvariantCounts`, `PhotonSixJ`, `PlancherelViaRecipe`, `StellarTetrahedron`, `Su2SchurWeylForeclosure`, `ew_interface_knot`.
- **`QOU.BringsSurface` (`12` modules):** `BringE8A4Pair`, `BringFrobeniusTraces`, `BringSystoleTorusSkein`, `ChartAlgebraCommRing`, `ChiralProjectorsMirror`, `ColourNeutralityGrading`, `IcosahedralExtensions`, `NonabelianStokesTrace`, `PatchLocality`, `RealQNotRootOfUnity`, `TanhChartGroupLaw`, `TorusEvaluationBlockRank`.
