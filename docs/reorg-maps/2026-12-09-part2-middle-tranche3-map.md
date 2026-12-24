# Part II Middle-Spine Reorganization & Root-Coverage Map (`2026-12-09`, `qou-aajn` Tranche 3)

Covers Chapters 9–12 (`knots-particles-confinement`, `eightfold-way`, `mass-endomorphism`, `climax-volume-mass`) plus `QOU.{EightfoldWay,Confinement,StandardModel}` umbrella root wiring under strict `DO-NOT-TOUCH-DERIVATIONS` discipline (`0` alterations to mathematical definitions, lemmas, propositions, theorems, corollaries, conjectures, or proofs).

---

## 1. Before / After Detangler Summary

| Chapter | Spine `> 18` Dense (Before → After) | Spine `< 3` Sparse (Before → After) | Spine Headless (Before → After) | Remarks Retired to `fsh-guts` | New Opening `prose` Leads |
|---|---:|---:|---:|---:|---:|
| `knots-particles-confinement` | `3 -> 0` | `0 -> 0` | `2 -> 0` | `1` | `5` |
| `eightfold-way` | `1 -> 0` | `3 -> 0` | `7 -> 0` | `0` | `6` |
| `mass-endomorphism` | `0 -> 0` | `2 -> 0` | `2 -> 0` | `1` | `1` |
| `climax-volume-mass` | `0 -> 0` | `0 -> 0` | `0 -> 0` | `2` | `0` |
| **Total (Part II Middle Spine)** | **`4 -> 0`** | **`5 -> 0`** | **`11 -> 0`** | **`4` (`17` files)** | **`12`** |

- Cross-volume forward edges (`scripts/check-meqou-volumes.ts`): **`323 -> 317`** (`-6` drained, `0` added).
- `ega-sga-remarks-audit.ts`: `0/3`, `0/22` (`knots-particles-confinement`); `0/2`, `0/47` (`mass-endomorphism`); `0/2`, `0/14` (`climax-volume-mass`); `hardViolations = 0`.
- `negative-voice-audience-audit.ts`: `514` narrative blocks scanned across `2` audience profiles; `0 fail, 0 warn-only`.

---

## 2. Construction-History, Lab-Log & Dedup Retirement Ledger (`qou-ylm8` → `cat/cat-harness/fsh-guts`)

All 4 blocks verified to have `0` incoming references across `folio/`, `computations/`, `scripts/`, and `qou-mass/` and `0` newly orphaned outgoing targets (`fsh-guts-deletion-guard.py: OK`):

| Chapter | Retired Block Stem | Label | `fsh-guts` Commit & Path | Reason |
|---|---|---|---|---|
| `climax-volume-mass` | `categorical-coordinate-ring-dedup` | `rem:categorical-coordinate-ring-dedup` | `664c9c95709` (`fsh-guts/retired-blocks/climax-volume-mass/`) | Repo-script & cross-block complexification dedup log. |
| `climax-volume-mass` | `shadow-ordering-compute-shortcut` | `rem:shadow-ordering-compute-shortcut` | `664c9c95709` (`fsh-guts/retired-blocks/climax-volume-mass/`) | Single-paragraph compute-engine shortcut note. |
| `knots-particles-confinement` | `figure-8-muon-mass-cross-check` | `rem:figure-8-muon-mass-cross-check` | `f6aa360eb36` (`fsh-guts/retired-blocks/knots-particles-confinement/`) | Obsolete 50-dps CODATA-2018 muon-pin round-trip log and purged historical literal note. |
| `mass-endomorphism` | `tau-M-asymptotic-rep-theory-scope` | `rem:tau-M-asymptotic-rep-theory-scope` | `97d6f634ef1` (`fsh-guts/retired-blocks/mass-endomorphism/`) | Production-status / pending-envelope lab-log scope note. |

---

## 3. Dense-Section Splits, Stub Merges & Lecturer Story Leads (`qou-r8nu` + `qou-6dtd`)

### `knots-particles-confinement`
- **Split `sec:skein-particle-generation` (`40` blocks)** into parent `sec:skein-particle-generation` (`8` blocks, lead `skein-particle-generation-intro`) plus two child subsections preserving `parentLabel = "sec:skein-particle-generation"` EGA scope:
  - `sec:knot-particle-dictionary-correspondence` (`16` blocks, existing lead `skein-particle-generation-knot-particle-generation-intro`),
  - `sec:electroweak-nuclear-carriers-lepton-ladder` (`17` blocks, new lead `electroweak-nuclear-carriers-lepton-ladder-intro`).
- **Split `sec:electroweak-higgs-torus-link-triplet` (`26` blocks, formerly headless)** into:
  - `sec:electroweak-higgs-torus-link-triplet` (`13` blocks, new lead `electroweak-higgs-torus-link-triplet-intro`),
  - `sec:ew-charge-involution-vacuum-idempotent` (`15` blocks, new lead `ew-charge-involution-vacuum-idempotent-intro`).
- **Split `sec:confined-particles-shells` (`28` blocks)** into:
  - `sec:confined-particles-shells` (`14` blocks, existing lead `intro-confined-particles-shells`),
  - `sec:confinement-category-shell-dressing-qnormal` (`15` blocks, new lead `confinement-category-shell-dressing-qnormal-intro`).
- **Closed headless `sec:categorical-hadrons` (`10 -> 11` blocks)** with new lead `categorical-hadrons-intro`.

### `eightfold-way`
- **Merged `< 3`-block stubs `sec:q-deformed-eightfold` (`2`) + `sec:flavor-representations` (`1`)** under `sec:q-deformed-eightfold` (`renamedFrom: ["sec:flavor-representations"]`, `4` blocks with new lead `q-deformed-flavor-charges-intro`).
- **Closed headless `sec:meson-octet` (`4 -> 5` blocks)** with new lead `meson-octet-intro` (and moved inline `// ... uses[]` comments out of `blocks: [...]` arrays so regex graph scanners parse 100% of blocks).
- **Split `sec:baryon-multiplets` (`19` blocks, formerly headless)** into:
  - `sec:baryon-multiplets` (`12` blocks, new lead `baryon-multiplets-intro`),
  - `sec:baryon-magnetic-moments-annular-nonet` (`9` blocks, new lead `baryon-magnetic-moments-annular-nonet-intro`).
- **Closed headless `sec:color-algebra` (`5 -> 6` blocks)** with new lead `color-algebra-intro`.
- **Merged `sec:knot-particle-force-dictionary` (`5`) + `< 3`-block stub `sec:eightfold-open-problems` (`1`)** under live label `sec:eightfold-open-problems` (`renamedFrom: ["sec:knot-particle-force-dictionary"]`, `7` blocks with new lead `flavor-dictionary-open-problems-intro`, preserving `borromean-decuplet-derivation.md`'s section pointer untouched).

### `mass-endomorphism`
- **Flattened `1`-block stub `sec:mass-endomorphism-opener`** into `sec:mass-endomorphism-mass-identity` (`renamedFrom: ["sec:mass-endomorphism-opener"]`, `12` blocks opening with `mass-endomorphism-opener-intro`).
- **Closed headless `sec:mass-endomorphism-topological-mass` (`13 -> 14` blocks)** with new lead `topological-mass-decomposition-intro`.
- **Merged `2`-block stub `sec:hecke-chi-closed-forms` + `7`-block `sec:hecke-chi-closed-forms-chi-per-irrep`** under live label `sec:hecke-chi-closed-forms` (`renamedFrom: ["sec:hecke-chi-closed-forms-chi-per-irrep"]`, `9` blocks, reuniting `chi-v3-closed-form-proof` with `chi-v3-closed-form-proof-table-data`).


---

## 4. Lean Umbrella Root-Coverage Wiring (`qou-trt3` — `QOU.{Confinement,EightfoldWay,StandardModel}`)

Compiled `31` direct (`33` cone-checked) `0 sorry`, `0 axiom`, `0 Float`, `0 critical/major` lint modules via `scripts/lean-direct-cone.sh -k -j 1` (`done: ok=33, up-to-date=2 in 85s, err=0`) and inserted sorted imports into `folio/quantum-observable-universe/lean/QOU.lean`:

- **`QOU` transitive root closure (`scripts/lean-root-coverage-audit.py`):** `4,394 -> 4,425` (`+31` modules; `NOT in the root`: `2,179 -> 2,148`)
  - `QOU.StandardModel`: `88 -> 64` missing (`-24`)
  - `QOU.Confinement`: `65 -> 59` missing (`-6`)
  - `QOU.EightfoldWay`: `4 -> 3` missing (`-1`)
- **Wired modules (`31`):**
  - `QOU.Confinement`: `MatrixTestCertificate`, `QBetaChiralityMarkovGap`, `QBetaChiralitySymmetricPoint`, `QBetaLongoDimensionState`, `QBetaSharedTraceRule`, `transfer_matrix_identities`
  - `QOU.EightfoldWay`: `PionTypedCrossingReduction`
  - `QOU.StandardModel`: `AlphaEmTreeNotSpecht`, `AnnularLabelUniversalTrace`, `AxialVectorCoincidence`, `BondWordFermiChannel`, `CSGramKappaAlgebraic`, `ColourRankZ16Chirality`, `ColourSingletUniqueCharacter`, `CubeRootFrobeniusSwap`, `FramingIsAChoice`, `HurwitzOmegaCyclesImaginaryUnits`, `HyperchargeScaleNotAnomalyFixed`, `KummerRootChoiceTorsor`, `MatterPairChannelClasses`, `MirrorInvariantNeutron`, `NeutralVLineCoev`, `PhotonVertexConjugacyGauge`, `QuarkBraidChargeObstruction`, `RankFourReadingsDiffer`, `RealStructureCannotPickSignL`, `SectorTracialStateUniqueness`, `StrandComponentLedger`, `TwistSeparationContent`, `TypeBFoldingChiralityObstruction`, `WritheChargeLeavesNoHypercharge`
