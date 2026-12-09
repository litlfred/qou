# Reorganization & Stability Map — Quantum Universes, Models, Networks, Gravity & Molecular Tranche 5 (`2026-12-09`)

**Epic / Beans:** `qou-aajn` Tranche 5 (`qou-ylm8`, `qou-r8nu`, `qou-6dtd`, `qou-trt3`)
**Chapters in Scope (`5` Chapters):** `quantum-universes`, `models-of-qous`, `quantum-networks-and-entanglement`, `gravity-spacetime`, `molecular-construction`
**Branch:** `claude/stability-qu-networks-gravity-molecular-tranche5-20261209`

## 1. Before / After Summary Metrics

| Metric | Before (`9f916569db6`) | After | Delta |
|---|---:|---:|---:|
| Construction-history / tautological / broken-layout remarks retired to `cat/cat-harness/fsh-guts` (`qou-ylm8`) | `0` | `6` (`21` files) | `+6` retired |
| Dense body sections (`> 18` blocks) across the 5 chapters (`qou-r8nu`) | `1` (`21` blocks) | `0` | `-1` (`100%` drained) |
| Stub body sections (`< 3` blocks) across the 5 chapters (`qou-r8nu`) | `7` | `0` | `-7` (`100%` merged) |
| Headless leaf body sections across the 5 chapters (`qou-6dtd`) | `8` (+ `2` new split sections) | `0` | `10` new Milnor `prose` leads |
| Terminal `Задачи` / `Compléments` leaves `> 35` blocks | `0` | `0` | `0` (`max = 13`) |
| `ega-sga-remarks-audit.ts` hard violations / grown counts | `0 / 0` | `0 / 0` | `0` |
| `check-meqou-volumes.ts` cross-volume forward edges | `323` (`80` formal) | `323` (`80` formal) | `0` (`0` new) |
| `QOU.lean` transitive root closure (`qou-trt3`) | `4,425 / 6,573` (`2,148` missing) | `4,451 / 6,573` (`2,122` missing) | `+26` root modules (`26` direct imports) |
| Missing in `QOU.Gravity` | `4 / 4` | `0 / 4` | `-4` (`100%` covered) |
| Missing in `QOU.QuantumObservableUniverses` | `4 / 4` | `0 / 4` | `-4` (`100%` covered) |
| Missing in `QOU.Molecular` | `0 / 5` | `0 / 5` | `0` (`100%` covered) |
| Missing in `QOU.GrobnerShirshov` | `25 / 26` | `7 / 26` | `-18` (only 7 colliding duplicates excluded) |

---

## 2. Deliverable A (`qou-ylm8`): Recycle Bin Retirements (`cat/cat-harness/fsh-guts`)

All 6 retired blocks (`21` tracked sibling files: `.ts`, `.md`, `.jsonld`, `.qa.json`) had **0** incoming `.ts`/`.md` references across the entire repository and were archived byte-identically to `cat/cat-harness/fsh-guts` via `scripts/retire-to-fsh-guts.sh` prior to removal (`fsh-guts` commits `247fcc363fe` and `a79c9c33953`; `fsh-guts-deletion-guard.py --base origin/main` verified `OK`). Zero theorem, proposition, lemma, definition, conjecture, or proof mathematical content was altered.

| Chapter | Retired Block Stem | Label | `fsh-guts` Destination | Retirement Rationale (`2026-12-07` One-Voice Rule) |
|---|---|---|---|---|
| `quantum-universes` | `snake-identity-remark` | `rem:snake-identity-remark` | `fsh-guts/retired-blocks/quantum-universes/` | One-sentence graphical pun restating the word `"snake"` in `def:snake-identity` (`0` external citations) |
| `quantum-universes` | `categorical-connection-remark` | `rem:categorical-connection-remark` | `fsh-guts/retired-blocks/quantum-universes/` | Two-sentence stale layout shim (*"the $\mathrm{SU}(2)$ instance immediately following"*, broken after `sec:qu-zadachi` extraction) restating `def:categorical-connection` |
| `molecular-construction` | `molecular-braid-remark` | `rem:molecular-braid-remark` | `fsh-guts/retired-blocks/molecular-construction/` | One-sentence tautological sign restatement of `def:molecular-braid` (`0` external citations) |
| `molecular-construction` | `assembly-projector-scope` | `rem:assembly-projector-scope` | `fsh-guts/retired-blocks/molecular-construction/` | One-paragraph draft summary superseded and duplicated by `rem:aromaticity-as-symmetric-projection` two blocks later |
| `molecular-construction` | `electron-shell-braid-capacity-remark` | `rem:electron-shell-braid-capacity-remark` | `fsh-guts/retired-blocks/molecular-construction/` | One-sentence tautological restatement of `def:electron-shell-braid-capacity` & `prop:shell-filling-rule` |
| `molecular-construction` | `electron-shell-2n2-capacity` | `rem:electron-shell-2n2-capacity` | `fsh-guts/retired-blocks/molecular-construction/` | Withdrawn open-problem paper-construction history (*"was for a period recorded here as an open problem... That framing is withdrawn"*) duplicating `conj:shell-space-is-self-square` |

---

## 3. Deliverable B (`qou-r8nu` + `qou-6dtd`): Section Splits, Stub Merges & Milnor Story Leads

All splits and merges strictly preserve relative block reading order (`0` new forward references).

### 3.1 Dense & Multi-Topic Spine Sections Split (`> 18` -> `6–13` blocks)

1. **`molecular-construction` — `sec:electron-shells` (`21 -> 19` blocks after Deliverable A) -> 2 sections (`13 + 7`):**
   - `sec:electron-shells` (*Electron shells, self-square $2n^2$ capacity, and $\Phi_1$ shell filling*, `13` blocks; lead `electron-shells-intro`) — establishes $2n^2$ self-square capacity, $\Phi_1$ linear-programming shell filling, aufbau/Hund consequences, and Parr--Pearson shadow-price electronegativity.
   - `sec:quotient-atom-nf-palindromicity` (*Quotient-atom Hecke normal forms and Bruhat palindromicity*, `7` blocks; new lead `quotient-atom-nf-palindromicity-intro`) — analyzes the quotient atom inside $H_{Z+1}(q)$, separating even-$Z$ pairing from odd-$Z$ opening via normal-form term-count growth and identifying orbital angular momentum with Bruhat histogram palindromic defect.
2. **`molecular-construction` — `sec:h2o-computation` (`17` headless blocks) -> 2 sections (`9 + 10`):**
   - `sec:h2o-computation` (*Water: $C_{2v}$ bent geometry and tetrahedral hydrogen-bond directions*, `9` blocks; new lead `h2o-computation-intro`) — constructs the 28-strand parabolic water braid, derives its four tetrahedral hydrogen-bond directions ($\cos\theta_0 = -1/3$), and formulates bent-angle compression as a quadratic-well shift.
   - `sec:vsepr-kutzelnigg-pauling-ice` (*Domain-weighted VSEPR angles, Kutzelnigg rehybridization, and Pauling ice entropy*, `10` blocks; new lead `vsepr-kutzelnigg-pauling-ice-intro`) — derives the symmetric-block lone-to-bond weight ratio $q^3/q = q^2$ across $AX_n E_m$ hydrides, Kutzelnigg's inner-$p$-core hybridization gate and zero-fit water latent-heat scaling, and Pauling's $3/2$ residual ice configuration count.

### 3.2 Stub Body Sections Merged (`< 3` blocks -> `0`)

- **`quantum-universes`:** Merged `sec:qou-intro` (`2` blocks; block `quantum-universes-intro` retains `label: "sec:qou-intro"`) into `sec:rigid-monoidal` (*Introduction and rigid monoidal categories*, `6` blocks).
- **`models-of-qous`:** Merged `sec:non-archimedean-models` (`2` blocks) into `sec:witt-vector-lifting` (*Non-Archimedean models, formal groups, and Witt-vector lifting*, `renamedFrom: ["sec:non-archimedean-models"]`, `6` blocks).
- **`models-of-qous`:** Merged `sec:archimedean-encounter` (`2` blocks) into `sec:finite-fields` (*Finite-field Jones invariants, Mostow confinement, and the Archimedean wall*, `renamedFrom: ["sec:archimedean-encounter"]`, `4` blocks).
- **`quantum-networks-and-entanglement`:** Merged `sec:quantum-networks-intro` (`1` block; block `quantum-networks-intro` retains `label: "sec:quantum-networks-intro"`) into `sec:electrical-networks-kron` (`15` blocks with new lead `electrical-networks-kron-intro`).
- **`quantum-networks-and-entanglement`:** Merged `sec:constructive-strata-electrical-networks` (`2` blocks) into `sec:maxwell-emergence-cartan-hodge` (*Electroweak Cartan projection, continuum Maxwell limit, and constructive base-ring strata*, `renamedFrom: ["sec:constructive-strata-electrical-networks"]`, `7` blocks with new lead `maxwell-emergence-cartan-hodge-intro`).
- **`gravity-spacetime`:** Merged `sec:gravity-spacetime-intro` (`1` block) into `sec:gravity-spacetime-lqg-comparison` (*Kinematics and positioning against canonical quantum-gravity programmes*, `renamedFrom: ["sec:gravity-spacetime-intro"]`, `8` blocks).

### 3.3 New Milnor Lecturer-Cadence Opening `prose` Story Leads (`10` blocks, `0` Voice Leaks)

| Chapter | New `prose` Block Stem | Label | Paragraphs | Target Section (`non-prose` blocks) |
|---|---|---|---:|---|
| `quantum-networks-and-entanglement` | `electrical-networks-kron-intro` | `prose:electrical-networks-kron-intro` | `3` | `sec:electrical-networks-kron` (`13`) |
| `quantum-networks-and-entanglement` | `suq2-circuits-groebner-intro` | `prose:suq2-circuits-groebner-intro` | `1` | `sec:suq2-circuits-groebner` (`4`) |
| `quantum-networks-and-entanglement` | `network-collisions-rebound-rerouting-intro` | `prose:network-collisions-rebound-rerouting-intro` | `2` | `sec:network-collisions-rebound-rerouting` (`12`) |
| `quantum-networks-and-entanglement` | `maxwell-emergence-cartan-hodge-intro` | `prose:maxwell-emergence-cartan-hodge-intro` | `2` | `sec:maxwell-emergence-cartan-hodge` (`6`) |
| `quantum-networks-and-entanglement` | `huygens-q-geodesic-belt-folding-intro` | `prose:huygens-q-geodesic-belt-folding-intro` | `1` | `sec:huygens-q-geodesic-belt-folding` (`4`) |
| `gravity-spacetime` | `gravitational-coupling-routes-intro` | `prose:gravitational-coupling-routes-intro` | `1` | `sec:gravitational-coupling-routes` (`4`) |
| `molecular-construction` | `quotient-atom-nf-palindromicity-intro` | `prose:quotient-atom-nf-palindromicity-intro` | `2` | `sec:quotient-atom-nf-palindromicity` (`6`) |
| `molecular-construction` | `h2o-computation-intro` | `prose:h2o-computation-intro` | `2` | `sec:h2o-computation` (`8`) |
| `molecular-construction` | `vsepr-kutzelnigg-pauling-ice-intro` | `prose:vsepr-kutzelnigg-pauling-ice-intro` | `2` | `sec:vsepr-kutzelnigg-pauling-ice` (`9`) |
| `molecular-construction` | `confinement-tower-stoichiometry-intro` | `prose:confinement-tower-stoichiometry-intro` | `2` | `sec:confinement-tower-stoichiometry` (`7`) |

---

## 4. Deliverable C (`qou-trt3`): 26 Verified Modules Wired into `QOU.lean` (`+26` Root Closure)

All 26 modules were verified green (`0 sorry`, `0` custom axioms, `0` critical/major `lean-best-practices-lint.py` findings, `0` fully-qualified declaration collisions across all 55,867 declarations in the `QOU.lean` closure) under single-job `lean -DautoImplicit=false -s 65536` in `/tmp/lean-ovl-tranche5` (deleted immediately after verification):

- **`QOU.Gravity` (`4` modules — `100%` of namespace now in root closure):** `EinsteinBianchiHalf`, `PalatiniFrameVariation`, `PalatiniTraceReversal`, `StressEnergyConservation`.
- **`QOU.GrobnerShirshov` (`18` modules — reducing missing from `25` to `7`; only the 7 modules colliding with `HeckeGS` / `BlockSplayPBW` / `QuadraticPBW` via `HeckeCompletion`, `JetOrder`, and `SplayIntegration` remain excluded):** `BlockSplayPBW`, `ElectricalTL`, `FilteredSplayPBW`, `FlagPanelQuadratic`, `Flatness`, `LiePBW`, `LocalConfluenceRefutation`, `LocalConfluenceSupportRefutation`, `NormalFormExistsRefutation`, `QSerreCriticalPairs`, `QSerreGS`, `QSerrePBW`, `QSerreStandard`, `QuadraticPBW`, `SplayPBW`, `StrongMultiplicativity`, `TensorPresentation`, `UqSu2PBWCorollary`.
- **`QOU.QuantumObservableUniverses` (`4` modules — `100%` of namespace now in root closure):** `HilbertSeriesDerivation`, `HqGapAndHeckeSeries`, `HqMarkovTowerPremises`, `HqTfRecip`.
