# Reorganization & Stability Map — Part III Empirical Core Tranche 4 (`2026-12-09`)

**Epic / Beans:** `qou-aajn` Tranche 4 (`qou-ylm8`, `qou-r8nu`, `qou-6dtd`, `qou-trt3`)
**Chapters in Scope:** `predicted-spectra`, `observations` (+ `QOU.Observations.*` root wiring)
**Branch:** `claude/stability-part3-spectra-obs-tranche4-20261209`

## 1. Before / After Summary Metrics

| Metric | Before (`cb3ff1b4a08`) | After | Delta |
|---|---:|---:|---:|
| Construction-history / lab-log / novelty blocks retired to `cat/cat-harness/fsh-guts` (`qou-ylm8`) | `0` | `17` (`68` files) | `+17` retired (`0` broken refs) |
| Dense body sections (`> 18` blocks) across `predicted-spectra` & `observations` (`qou-r8nu`) | `8` (`5 + 3`) | `0` | `-8` (`100%` drained into `9–17`-block arcs) |
| Stub body sections (`< 3` blocks) across `predicted-spectra` & `observations` (`qou-r8nu`) | `1` (`0 + 1`) | `0` | `-1` (`100%` merged, `renamedFrom` recorded) |
| Headless leaf body sections across `predicted-spectra` & `observations` (`qou-6dtd`) | `0` (+ `12` new split sections) | `0` (`55 / 55` led) | `12` new Milnor lecturer-cadence `prose` leads |
| `check-meqou-volumes.ts` forward edges across volumes | `323` (`quarantine = 77`) | `322` (`quarantine = 77`) | `-1` (`0` new cross-volume or quarantine edges) |
| `QOU.Observations.*` missing from `QOU.lean` root closure (`qou-trt3`) | `57 / 158` | `36 / 158` | `-21` missing (`+21` `QOU.Observations.*` wired) |

---

## 2. Deliverable A (`qou-ylm8`): Recycle Bin Retirements (`cat/cat-harness/fsh-guts`)

All 17 retired blocks (`68` tracked sibling files: `.ts`, `.md`, `.jsonld`, `.qa.json`) had **0** incoming external references across the entire repository and were archived byte-identically to `cat/cat-harness/fsh-guts` via `scripts/retire-to-fsh-guts.sh` prior to removal (`fsh-guts` commits `7a17f58e5ba` and `05e2d8563a3`). Zero theorem, proposition, lemma, definition, conjecture, proof, or empirical comparison numeric claims were altered (`DO-NOT-TOUCH-DERIVATIONS`).

| Chapter | Retired Block Stem | Label | `fsh-guts` Destination | Retirement Rationale (`2026-12-07` One-Voice Rule) |
|---|---|---|---|---|
| `predicted-spectra` | `force-carrier-bring-uniqueness-novelty` | `rem:force-carrier-bring-uniqueness-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` self-promotional pitch banner |
| `predicted-spectra` | `gauge-coupling-uniqueness-novelty` | `rem:gauge-coupling-uniqueness-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | One-line `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `em-coupling-fixed-point-derivation-status` | `rem:em-coupling-fixed-point-derivation-status` | `fsh-guts/retired-blocks/predicted-spectra/` | Derivation-status ledger citing refuted draft forms |
| `predicted-spectra` | `alpha-em-derivation-exploration-options` | `rem:alpha-em-derivation-exploration-options` | `fsh-guts/retired-blocks/predicted-spectra/` | Internal research brainstorming note (`"exploration options to close 1/\alpha_{EM}"`) |
| `predicted-spectra` | `alpha-em-derivation-exploration-options-table-data` | `tbl:alpha-em-derivation-exploration-options-table-data` | `fsh-guts/retired-blocks/predicted-spectra/` | Companion table referenced solely by `alpha-em-derivation-exploration-options` |
| `predicted-spectra` | `bohr-radius-round8-findings` | `rem:bohr-radius-round8-findings` | `fsh-guts/retired-blocks/predicted-spectra/` | Literal Round-8 lab-log note (`"Round-8 partial Hecke-algebraic progress"`) |
| `predicted-spectra` | `cl2-pentagon-and-faddeev-partial-novelty` | `rem:cl2-pentagon-and-faddeev-partial-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `integer-stability-novelty` | `rem:integer-stability-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `lepton-continuant-recurrence-novelty` | `rem:lepton-continuant-recurrence-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `nuclear-spin-parity-novelty` | `rem:nuclear-spin-parity-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `hadron-half-life-novelty` | `rem:hadron-half-life-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `metallic-character-knot-novelty` | `rem:metallic-character-knot-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `predicted-spectra-intro` | `sec:descartes-intro` | `fsh-guts/retired-blocks/predicted-spectra/` | Stale `sec:descartes-intro` leftover from 2026-05-25 `archimedean-universe` split sitting mid-section |
| `predicted-spectra` | `bar-self-dual-confinement-band-novelty` | `rem:bar-self-dual-confinement-band-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `predicted-spectra` | `moduli-symmetry-d4-novelty` | `rem:moduli-symmetry-d4-novelty` | `fsh-guts/retired-blocks/predicted-spectra/` | `"Mathematical novelty of ..."` pitch banner |
| `observations` | `tritium-qvalue-audit` | `rem:tritium-qvalue-audit` | `fsh-guts/retired-blocks/observations/` | Internal verification checklist (`"Audit of tritium Q-value derivation ... ## Findings"`) |
| `observations` | `algebraic-gns-embedding-cfs-consequence` | `rem:algebraic-gns-embedding-cfs-consequence` | `fsh-guts/retired-blocks/observations/` | Internal programme-status note (`"Consequence for the \mu_{arch} programme"`) |

---

## 3. Deliverable B (`qou-r8nu` + `qou-6dtd`): Dense-Section Splits, Stub Merge & Milnor Story Leads

All splits and merges strictly preserve relative block reading order (`0` new intra-chapter or cross-volume forward references).

### 3.1 Dense Body Sections Split (`> 18` -> `9–16` blocks) & Stub Merged (`< 3`)

1. **`predicted-spectra` — `sec:em-completeness-gauge-coupling` (`32` blocks; `28` after retirements) -> 2 sections (`14 + 15`):**
   - `sec:em-completeness-gauge-coupling` (*Gauge-coupling uniqueness and Chern--Simons Gram projection*, `14` blocks; lead `intro-em-completeness-gauge-coupling`)
   - `sec:em-bring-zero-mode-fixed-point` (*Bring infrared zero-mode and the self-consistent $\alpha_{\mathrm{EM}}$ fixed point*, `15` blocks; lead `em-bring-zero-mode-fixed-point-intro`)
2. **`predicted-spectra` — `sec:nuclear-stability-decay` (`24` blocks; `22` after retirements) -> 2 sections (`10 + 13`):**
   - `sec:nuclear-stability-decay` (*Beta-decay skein surgery and the lepton continuant tower*, `10` blocks; lead `nuclear-stability-decay-intro`)
   - `sec:tau-universality-parity-spin` (*Tau-leptonic universality, chiral parity non-conservation, and spin parity*, `13` blocks; lead `tau-universality-parity-spin-intro`)
3. **`predicted-spectra` — `sec:nuclear-stability-decay-hadron-half-life` (`30` blocks; `29` after retirement) -> 2 sections (`15 + 15`):**
   - `sec:nuclear-stability-decay-hadron-half-life` (*Hadron half-life, KMS passivity, and linking-density self-deformation*, `15` blocks; lead `nuclear-stability-decay-hadron-half-life-intro`)
   - `sec:skein-coulomb-groebner-nf` (*Skein--Coulomb enhancement and Gröbner--Shirshov normal-form reduction*, `15` blocks; lead `skein-coulomb-groebner-nf-intro`)
4. **`predicted-spectra` — `sec:atomic-shells-foundations` (`43` blocks) -> 4 sections (`13 + 9 + 11 + 13`):**
   - `sec:atomic-shells-foundations` (*Atomic shell eigenvalues, Rydberg scaling, and quantum dilogarithm volume*, `13` blocks; lead `atomic-shells-intro`)
   - `sec:reidemeister-action-normal-form` (*Reidemeister move accounting and sequential nuclear normal forms*, `9` blocks; lead `reidemeister-action-normal-form-intro`)
   - `sec:gs-ideals-palindromic-closure` (*Quotient ideals $I_8, I_9$ and palindromic valley histograms*, `11` blocks; lead `gs-ideals-palindromic-closure-intro`)
   - `sec:chebyshev-intershell-torus-operators` (*Chebyshev crossing coefficients and inter-shell torus operators*, `13` blocks; lead `chebyshev-intershell-torus-operators-intro`)
5. **`predicted-spectra` — `sec:atomic-shells-foundations-skein-finiteness-bound` (`19` blocks) -> 2 sections (`9 + 11`):**
   - `sec:atomic-shells-foundations-skein-finiteness-bound` (*Skein polynomial zeros and nuclear-chart finiteness*, `9` blocks; lead `atomic-shells-foundations-skein-finiteness-bound-intro`)
   - `sec:spectral-qvalue-shell-rules` (*Spectral $\mathcal{Q}_q$-value decomposition and shell construction rules*, `11` blocks; lead `spectral-qvalue-shell-rules-intro`)
6. **`observations` — `sec:conditional-prediction-hypotheses` (`56` blocks) -> 4 sections (`16 + 12 + 15 + 16`):**
   - `sec:conditional-prediction-hypotheses` (*Conditional hypotheses: Pauli fold ladder and FCC Coulomb geometry*, `16` blocks; lead `conditional-hypotheses-intro`)
   - `sec:conditional-hypotheses-electroweak-nine-strand` (*Conditional hypotheses: electroweak fixed points and nine-strand BBN saddles*, `12` blocks; lead `conditional-hypotheses-ew-nine-strand-intro`)
   - `sec:conditional-hypotheses-ports-beta-leptons` (*Conditional hypotheses: port budgets, weak $\beta$-functionals, and lepton relations*, `15` blocks; lead `conditional-hypotheses-ports-beta-leptons-intro`)
   - `sec:conditional-hypotheses-isospin-deuteron-radiative` (*Conditional hypotheses: nucleon isospin splitting, deuteron bonds, and radiative shifts*, `16` blocks; lead `conditional-hypotheses-isospin-deuteron-radiative-intro`)
7. **`observations` — `sec:strangelet-stability` (`24` blocks) -> 2 sections (`12 + 13`):**
   - `sec:strangelet-stability` (*Strangelet crossing energy and Hopf-diquark deconfinement*, `12` blocks; lead `strangelet-intro`)
   - `sec:strangelet-cfl-eos-signatures` (*Colour-flavour-locked equation of state and neutron-star signatures*, `13` blocks; lead `strangelet-cfl-eos-signatures-intro`)
8. **`observations` — `sec:non-comm-probability-q-clt` (`19` blocks; `18` after retirement) + `sec:transcendence-signatures` (`2`-block stub) -> 2 sections (`12 + 9`):**
   - `sec:non-comm-probability-q-clt` (*Markov-trace GNS subfactor and centred Hecke variance*, `12` blocks; lead `non-comm-probability-intro`)
   - `sec:macroscopic-washout-transcendence-signatures` (*Macroscopic Gaussian wash-out, brane-tower decay, and transcendence signatures*, `renamedFrom: ["sec:transcendence-signatures"]`, `9` blocks; lead `macroscopic-washout-transcendence-intro`)

### 3.2 New Milnor Lecturer-Cadence Opening `prose` Story Leads (`12` blocks, `0` Voice Leaks)

| Chapter | New `prose` Block Stem | Label | Paragraphs | Target Section (`non-prose` blocks) |
|---|---|---|---:|---|
| `predicted-spectra` | `em-bring-zero-mode-fixed-point-intro` | `prose:em-bring-zero-mode-fixed-point-intro` | `3` | `sec:em-bring-zero-mode-fixed-point` (`14`) |
| `predicted-spectra` | `tau-universality-parity-spin-intro` | `prose:tau-universality-parity-spin-intro` | `2` | `sec:tau-universality-parity-spin` (`12`) |
| `predicted-spectra` | `skein-coulomb-groebner-nf-intro` | `prose:skein-coulomb-groebner-nf-intro` | `3` | `sec:skein-coulomb-groebner-nf` (`14`) |
| `predicted-spectra` | `reidemeister-action-normal-form-intro` | `prose:reidemeister-action-normal-form-intro` | `2` | `sec:reidemeister-action-normal-form` (`8`) |
| `predicted-spectra` | `gs-ideals-palindromic-closure-intro` | `prose:gs-ideals-palindromic-closure-intro` | `2` | `sec:gs-ideals-palindromic-closure` (`10`) |
| `predicted-spectra` | `chebyshev-intershell-torus-operators-intro` | `prose:chebyshev-intershell-torus-operators-intro` | `2` | `sec:chebyshev-intershell-torus-operators` (`12`) |
| `predicted-spectra` | `spectral-qvalue-shell-rules-intro` | `prose:spectral-qvalue-shell-rules-intro` | `2` | `sec:spectral-qvalue-shell-rules` (`10`) |
| `observations` | `conditional-hypotheses-ew-nine-strand-intro` | `prose:conditional-hypotheses-ew-nine-strand-intro` | `2` | `sec:conditional-hypotheses-electroweak-nine-strand` (`11`) |
| `observations` | `conditional-hypotheses-ports-beta-leptons-intro` | `prose:conditional-hypotheses-ports-beta-leptons-intro` | `3` | `sec:conditional-hypotheses-ports-beta-leptons` (`14`) |
| `observations` | `conditional-hypotheses-isospin-deuteron-radiative-intro` | `prose:conditional-hypotheses-isospin-deuteron-radiative-intro` | `3` | `sec:conditional-hypotheses-isospin-deuteron-radiative` (`15`) |
| `observations` | `strangelet-cfl-eos-signatures-intro` | `prose:strangelet-cfl-eos-signatures-intro` | `2` | `sec:strangelet-cfl-eos-signatures` (`12`) |
| `observations` | `macroscopic-washout-transcendence-intro` | `prose:macroscopic-washout-transcendence-intro` | `2` | `sec:macroscopic-washout-transcendence-signatures` (`7`) |

---

## 4. Deliverable C (`qou-trt3`): 21 Verified `QOU.Observations.*` Modules Wired into `QOU.lean`

All 21 modules were compiled from source under `lean -DautoImplicit=false -s 65536` (`0 sorry`, `0` custom axioms, `0` critical/major `lean-best-practices-lint.py` findings across their full transitive closure, `0` declaration collisions across `QOU.lean`, combined `UmbrellaObsClean` exit `0`):

- `QOU.Observations.BarParityRankOne`
- `QOU.Observations.ConditionalRowConjectures`
- `QOU.Observations.CrossingEnergyBarSplit`
- `QOU.Observations.E0BraidClassUnit`
- `QOU.Observations.E0ParityNoGo`
- `QOU.Observations.ElectronInertiaBalance`
- `QOU.Observations.EmbeddableKnotOperator`
- `QOU.Observations.H2RuledElectronBond`
- `QOU.Observations.L2_100x_SharedRoot`
- `QOU.Observations.MesonElectronSeparatingInvariants`
- `QOU.Observations.RydbergScaleDegrees`
- `QOU.Observations.SDPRegimeSwitch`
- `QOU.Observations.SubstrateParameterLocality`
- `QOU.Observations.ch4_lp_dual_binding`
- `QOU.Observations.co_lp_dual_binding`
- `QOU.Observations.collatz_general_word`
- `QOU.Observations.collatz_one_odd_family`
- `QOU.Observations.collatz_period4`
- `QOU.Observations.local_substrate_q`
- `QOU.Observations.substrate_consistency_window`
- `QOU.Observations.terminal_resolution`
