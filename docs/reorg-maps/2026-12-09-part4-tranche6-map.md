# Reorganization & Stability Map — Part IV Dynamics, Information & Measurement Tranche 6 (`2026-12-09`)

**Epic / Beans:** `qou-aajn` Tranche 6 (`qou-ylm8`, `qou-r8nu`, `qou-6dtd`, `qou-trt3`) + `OC-6` `88`th Witness Scorecard Wiring
**Chapters in Scope:** `fluid-dynamics`, `stochastic-mechanics`, `information-theory`, `measurement-observation`
**Branch:** `claude/stability-part4-and-oc6-scorecard-tranche6-20261209`

## 1. Before / After Summary Metrics

| Metric | Before (`cb3ff1b4a08`) | After | Delta |
|---|---:|---:|---:|
| Verified upstream witnesses wired into `ACCURACY.md` & `accuracy-dashboard` | `87` | `88` | `+1` (`organic-toolbox-95dps.witness.json`, `#13331`) |
| Construction-history / novelty / auto-split shim / orphan-reconnect blocks retired to `cat/cat-harness/fsh-guts` (`qou-ylm8`) | `0` | `12` (`47` files) | `+12` retired |
| Dense body sections (`> 18` blocks) across the 4 Part IV chapters (`qou-r8nu`) | `10` | `0` | `-10` (`100%` drained) |
| Stub body sections (`< 3` blocks) across the 4 Part IV chapters (`qou-r8nu`) | `4` | `0` | `-4` (`100%` merged, `renamedFrom` preserved) |
| Headless leaf body sections / `orphan-reconnect` section labels across Part IV (`qou-6dtd`) | `1` `orphan-reconnect` (+ `13` split/shim targets) | `0` | `15` new Milnor `prose` leads (`0` voice leaks) |
| Terminal `Notes et remarques` (`sec:info-complements`) leaves `> 35` blocks | `0` | `0` | `0` (`29 <= 35`) |
| `ega-sga-remarks-audit.ts` mid-spine sink violations (`information-theory`) | `0` (`0/27`) | `0` (`0/27`) | `0` (`hardViolations=0, grown=0`) |
| `QOU.lean` transitive root closure (`qou-trt3`) | `4,425 / 6,573` (`2,148` missing) | `4,474 / 6,573` (`2,099` missing) | `+49` root modules (`48` direct + `1` transitive `QOU.Core`) |
| Missing in `QOU.FluidDynamics` | `65 / 91` | `31 / 91` | `-34` |
| Missing in `QOU.InformationTheory` | `22 / 64` | `8 / 64` | `-14` |

---

## 2. Deliverable A: `88`th Verified Witness in `ACCURACY.md` & `accuracy-dashboard.md` (`#13331` / `OC-1..OC-6`)

Wired `computations/chemistry/organic-toolbox-95dps.witness.json` (`#13331` / `OC-1..OC-6`, zero-fit 95-dps proton-anchored Organic Chemistry Gröbner–Shirshov Confinement Toolbox across NIST gas-phase benchmark tracks `B1–B8`, conditional on `conj:organic-gb-confinement-toolbox-hypothesis` and backed by Stage-`T2` `QOU.Molecular.OrganicConfinementAndToolbox`) into `scripts/generate-accuracy-scorecard.py` (`UPSTREAM_SPECS`, `Table 3.3b`, `accuracy-dashboard.md`, `_HEADLINES`) and `scripts/templates/accuracy-scorecard.md.tmpl` (`§4` Lean scope table). Verified `88` upstream inputs, `0` hygiene leaks, and `SELFTEST PASS`.

---

## 3. Deliverable B (`qou-ylm8` + `qou-r8nu` + `qou-6dtd`): Recycle Bin Retirements, Dense Splits, Stub Merges & Milnor Leads

### 3.1 Recycle Bin Retirements (`cat/cat-harness/fsh-guts`, `47` Tracked Sibling Files)

All 12 retired blocks had **0** incoming content/code references across the repository and were archived byte-identically to `cat/cat-harness/fsh-guts` via `scripts/retire-to-fsh-guts.sh` (`fsh-guts` commits `2f011bf0462`, `bd55ba4ad0d`, `2bb17c79492`; `fsh-guts-deletion-guard: OK`). Zero theorem, proposition, lemma, definition, conjecture, or proof mathematical content was altered.

| Chapter | Retired Block Stem | Label | `fsh-guts` Destination | Retirement Rationale (`2026-12-07` One-Voice Rule) |
|---|---|---|---|---|
| `fluid-dynamics` | `acoustic-horizon-conditions-interpretation` | `rem:acoustic-horizon-conditions-interpretation` | `fsh-guts/retired-blocks/fluid-dynamics/` | One-paragraph `"**Mathematical novelty.**"` pitch |
| `fluid-dynamics` | `discrete-vortex-spectrum-novelty` | `rem:vortex-spectrum-novelty` | `fsh-guts/retired-blocks/fluid-dynamics/` | One-paragraph defensive novelty pitch |
| `fluid-dynamics` | `kelvin-dispersion-derivation-interpretation` | `rem:kelvin-dispersion-derivation-interpretation` | `fsh-guts/retired-blocks/fluid-dynamics/` | One-paragraph `"**Mathematical novelty.**"` pitch |
| `fluid-dynamics` | `p1-nonlinear-uniqueness-novelty` | `rem:q-ns-nonlinear-uniqueness-novelty` | `fsh-guts/retired-blocks/fluid-dynamics/` | One-paragraph `"Mathematical novelty of the q-deformed uniqueness estimates"` pitch |
| `fluid-dynamics` | `ns-obstruction-remark` | `rem:ns-obstruction-remark` | `fsh-guts/retired-blocks/fluid-dynamics/` | Superseded notation history (`"was formerly written in local-cohomology notation as..."`) |
| `stochastic-mechanics` | `markov-axioms-braid-link-li2q-phiq-bar-intro` | `sec:markov-axioms-braid-link-li2q-phiq-bar-preamble` | `fsh-guts/retired-blocks/stochastic-mechanics/` | Mid-section auto-split boilerplate shim (`"Continuation of the preceding sub-section."`) |
| `stochastic-mechanics` | `markov-axioms-braid-link-markov-closure-map-intro` | `sec:markov-axioms-braid-link-markov-closure-map-preamble` | `fsh-guts/retired-blocks/stochastic-mechanics/` | Mechanical auto-split TOC shim (`"Continuation of the preceding sub-section."`, replaced by `markov-closure-ck-extraction-intro`) |
| `stochastic-mechanics` | `classical-limit-topology-free` | `rem:classical-limit-topology-free` | `fsh-guts/retired-blocks/stochastic-mechanics/` | One-paragraph `"Topology-free reformulation (forward reference)"` pointer note |
| `stochastic-mechanics` | `joint-galois-braid-discharged-interpretation` | `rem:joint-galois-braid-discharged-interpretation` | `fsh-guts/retired-blocks/stochastic-mechanics/` | Conjecture-discharge status log (`"was open in form, not content"`, `commentary-open-status` hit) |
| `stochastic-mechanics` | `outro-substrate-arithmetic` | `prose:stochastic-mechanics-outro-braids-and-knots` | `fsh-guts/retired-blocks/stochastic-mechanics/` | Stale mid-chapter section-close leftover from `braids-and-knots` split |
| `stochastic-mechanics` | `stochastic-mechanics-orphan-reconnect-intro` | `sec:stochastic-mechanics-orphan-reconnect-intro` | `fsh-guts/retired-blocks/stochastic-mechanics/` | Orphan-reconnect shim block (replaced by `canonical-basis-reverse-limits-intro`) |
| `information-theory` | `info-time-computation-intro` | `sec:info-time-computation-preamble` | `fsh-guts/retired-blocks/information-theory/` | Mechanical placeholder preamble carrying an `L2` block-ID backtick leak (replaced by `time-reeb-planck-dynamics-intro`) |

### 3.2 Dense Body Sections Split (`> 18` -> `6–18` Blocks, Exact Reading Order Preserved)

1. **`fluid-dynamics` — `sec:q-hydrodynamics` (`30` blocks) -> 3 sections (`16 + 6 + 10`):**
   - `sec:q-hydrodynamics` (*$q$-deformed hydrodynamics and simplicial quantum pressure*, `16` blocks; lead `fluid-dynamics-intro`).
   - `sec:madelung-acoustic-geodesic-vortices` (*Madelung acoustic geometry and geodesic vortex phase flow*, `6` blocks; *story:* polar decomposition and fusion-graph ground shunt induce an acoustic metric and localise geodesic vortices on the zero divisor; lead `madelung-acoustic-geodesic-intro`).
   - `sec:q-navier-stokes-vortex-channels` (*The $q$-Navier--Stokes system and two-vortex scattering channels*, `10` blocks; *story:* deformed Hodge dissipation closes the $q$-Navier--Stokes momentum equation and splits two-vortex scattering into symmetric and alternating Hecke channels; lead `q-navier-stokes-vortex-channels-intro`).
2. **`fluid-dynamics` — `sec:ns-obstruction-statement` (`20` post-retire blocks) -> 2 sections (`8 + 13`):**
   - `sec:ns-obstruction-statement` (*Levi vorticity twist and NS-regular observability*, `8` blocks; lead `ns-obstruction-intro`).
   - `sec:aether-line-bundle-ns-euler-class` (*The $\mathbb{G}_m$ differential bundle, surface Euler obstruction, and local-cohomology lifting*, `13` blocks; *story:* separating the fixed categorical base from the $\mathbb{G}_m$-family of differentials identifies the $q = 1$ regularity transition with an Euler-class lifting problem; lead `aether-line-bundle-ns-euler-intro`).
3. **`fluid-dynamics` — `sec:ns-obstruction-tower-mtc` (`21` blocks) -> 2 sections (`16 + 6`):**
   - `sec:ns-obstruction-tower-mtc` (*Obstruction tower, Kummer specialisation, and Reeb--Beltrami flows*, `16` blocks; lead `intro-ns-obstruction-tower-mtc`).
   - `sec:observable-mtc-root-of-unity-braiding` (*Observable modular tensor categories and non-symmetric braiding at roots of unity*, `6` blocks; *story:* cyclotomic semisimplification at $q = \zeta_N$ ($N \ge 3$) produces a modular tensor category whose $n$-strand braid representation does not factor through $S_n$; lead `observable-mtc-braiding-intro`).
4. **`fluid-dynamics` — `sec:ns-approaches` (`29` blocks) -> 2 sections (`15 + 15`):**
   - `sec:ns-approaches` (*Unit layers, shell-tail collapse, Leray profiles, and critical-exponent universality*, `15` blocks; lead `ns-approaches-intro`).
   - `sec:vortex-collision-strain-contact-cometric` (*Anti-parallel filament collision, Biot--Savart strain saturation, and contact cometric isotropy*, `15` blocks; *story:* anti-parallel filament compactness, root-of-unity accumulation, strain saturation, and unimodular Reeb--Hodge contact cometric normalization close the $q \to 1^+$ boundary analysis; lead `vortex-collision-strain-contact-intro`).
5. **`stochastic-mechanics` — `sec:markov-axioms-braid-link` (`19` post-retire blocks) -> 2 sections (`11 + 9`):**
   - `sec:markov-axioms-braid-link` (*Markov braid-closure axioms and polynomial bar-involution tables*, `11` blocks; lead `intro-markov-axioms-braid-link`).
   - `sec:bar-leibniz-c5-bratteli-walks` (*Leibniz bar decomposition of $c_5$ and Temperley--Lieb Bratteli walks*, `9` blocks; *story:* twisted Leibniz parity isolates $c_5^{\mathrm{dec}}$ in $[2]_q^{-2}$ while strand inclusions define a stochastic walk on the Temperley--Lieb Bratteli diagram; lead `bar-leibniz-c5-bratteli-walks-intro`).
6. **`stochastic-mechanics` — `sec:classical-limit-construction` (`32` post-retire blocks) -> 3 sections (`11 + 10 + 13`):**
   - `sec:classical-limit-construction` (*The classical-limit functor, quantum-gap collapse, and Hochschild deformation tower*, `11` blocks; lead `classical-limit-intro`).
   - `sec:wigner-euler-obstruction-skein-tables` (*Wigner obstruction reduction and twisted Hochschild tables*, `10` blocks; *story:* one-dimensional Wigner reduction collapses the classical-limit Hochschild obstruction to $\chi_A$ across Kummer levels and skein resolution trees; lead `wigner-euler-obstruction-intro`).
   - `sec:reeb-infinitesimal-galois-braid-commutation` (*The Reeb infinitesimal and motivic-Galois braid commutation*, `13` blocks; *story:* expanding $q = 1 + \varepsilon$ over Conway's surreal field frames motivic-Galois commutation with braid conjugation on centrally factored bi-filtration cells; lead `reeb-infinitesimal-galois-braid-intro`).
7. **`information-theory` — `sec:speed-of-light` (`29` blocks) -> 2 sections (`15 + 15`):**
   - `sec:speed-of-light` (*Lieb--Robinson causal velocity, Legendre mass--energy equivalence, and photon threading*, `15` blocks; lead `speed-of-light-intro`).
   - `sec:info-gravitational-constant-julia-hausdorff` (*Information-geometric gravitational coupling and Reeb Julia Hausdorff dimension*, `15` blocks; *story:* variational self-consistency fixes $G_q(\hbar_q/c_q)^2 = 1$ and couples operational Reeb entropy to the deformed Julia Hausdorff dimension recurrence; lead `info-gravitational-julia-hausdorff-intro`).
8. **`information-theory` — `sec:planck-scale-computation` (`21` blocks) -> 2 sections (`11 + 11`):**
   - `sec:planck-scale-computation` (*Massive Toffoli transfer amplitudes and linear-programming cone stability*, `11` blocks; lead `planck-scale-computation-intro`).
   - `sec:toffoli-automata-reeb-turing-universality` (*Reversible cellular automata and three-dimensional Reeb Turing completeness*, `11` blocks; *story:* Toffoli--Hadamard gate universality embeds reversible cellular automata into the transfer-matrix tower alongside Beltrami--Reeb contact-flow Turing machines; lead `toffoli-automata-reeb-turing-intro`).
9. **`information-theory` — `sec:stat-mech` (`20` blocks) -> 2 sections (`12 + 9`):**
   - `sec:stat-mech` (*Surface-integral entropy, temperature, pressure, and fibre knot volume*, `12` blocks; lead `stat-mech-intro`).
   - `sec:quantum-ideal-gas-partition-thermodynamics` (*Braid-partition ideal gas law, natural Boltzmann units, and atomic partition sums*, `9` blocks; *story:* pairing conjugate surface and fibre state variables yields the deformed ideal gas equation of state, natural step Boltzmann units, and the hydrogen partition sum; lead `quantum-ideal-gas-partition-intro`).
10. **`information-theory` — `sec:horizons-aeons` (`31` blocks) -> 2 sections (`18 + 14`):**
    - `sec:horizons-aeons` (*Jet horizons, degree-zero initial states, observable bundle subcategories, and aeon adjacency*, `18` blocks; lead `horizons-aeons-intro`).
    - `sec:horizon-functors-graded-completeness-ccc` (*Horizon functors, graded observational completeness, and conformal cyclic boundaries*, `14` blocks; *story:* horizon and boundary functors compose across adjacent aeons with jet-guarded graded completeness and Weyl-invariant conformal cyclic matching; lead `horizon-functors-graded-completeness-intro`).

### 3.3 Stub Body Sections Merged (`< 3` Blocks) & Orphan-Reconnect Label Cleaned

- **`stochastic-mechanics`:** Merged `sec:stochastic-mechanics-intro` (`1` block) into `sec:pilot-wave-scope` (`renamedFrom: ["sec:stochastic-mechanics-intro"]`, `3` blocks).
- **`stochastic-mechanics`:** Renamed `sec:stochastic-mechanics-orphan-reconnect` -> `sec:canonical-basis-reverse-limits` (`renamedFrom: ["sec:stochastic-mechanics-orphan-reconnect"]`, `6` blocks).
- **`information-theory`:** Merged `sec:info-geometry-variants` (`2` blocks) into `sec:swampland-connections` (`renamedFrom: ["sec:info-geometry-variants"]`, `7` blocks).
- **`measurement-observation`:** Merged `sec:measurement-observation-intro` (`1` block) into `sec:bundle-observation` (`renamedFrom: ["sec:measurement-observation-intro"]`, `6` blocks).

### 3.4 New Milnor Lecturer-Cadence Opening `prose` Story Leads (`15` Blocks, `0` Voice Leaks)

| Chapter | New `prose` Block Stem | Label | Paragraphs | Target Section (`non-prose` blocks) |
|---|---|---|---:|---|
| `fluid-dynamics` | `madelung-acoustic-geodesic-intro` | `prose:madelung-acoustic-geodesic-intro` | `1` | `sec:madelung-acoustic-geodesic-vortices` (`5`) |
| `fluid-dynamics` | `q-navier-stokes-vortex-channels-intro` | `prose:q-navier-stokes-vortex-channels-intro` | `2` | `sec:q-navier-stokes-vortex-channels` (`9`) |
| `fluid-dynamics` | `aether-line-bundle-ns-euler-intro` | `prose:aether-line-bundle-ns-euler-intro` | `2` | `sec:aether-line-bundle-ns-euler-class` (`12`) |
| `fluid-dynamics` | `observable-mtc-braiding-intro` | `prose:observable-mtc-braiding-intro` | `1` | `sec:observable-mtc-root-of-unity-braiding` (`5`) |
| `fluid-dynamics` | `vortex-collision-strain-contact-intro` | `prose:vortex-collision-strain-contact-intro` | `3` | `sec:vortex-collision-strain-contact-cometric` (`13`) |
| `stochastic-mechanics` | `bar-leibniz-c5-bratteli-walks-intro` | `prose:bar-leibniz-c5-bratteli-walks-intro` | `2` | `sec:bar-leibniz-c5-bratteli-walks` (`8`) |
| `stochastic-mechanics` | `markov-closure-ck-extraction-intro` | `prose:markov-closure-ck-extraction-intro` | `2` | `sec:markov-axioms-braid-link-markov-closure-map` (`7`) |
| `stochastic-mechanics` | `wigner-euler-obstruction-intro` | `prose:wigner-euler-obstruction-intro` | `2` | `sec:wigner-euler-obstruction-skein-tables` (`9`) |
| `stochastic-mechanics` | `reeb-infinitesimal-galois-braid-intro` | `prose:reeb-infinitesimal-galois-braid-intro` | `2` | `sec:reeb-infinitesimal-galois-braid-commutation` (`12`) |
| `stochastic-mechanics` | `canonical-basis-reverse-limits-intro` | `prose:canonical-basis-reverse-limits-intro` | `1` | `sec:canonical-basis-reverse-limits` (`4`) |
| `information-theory` | `time-reeb-planck-dynamics-intro` | `prose:time-reeb-planck-dynamics-intro` | `2` | `sec:info-time-computation` (`8`) |
| `information-theory` | `info-gravitational-julia-hausdorff-intro` | `prose:info-gravitational-julia-hausdorff-intro` | `3` | `sec:info-gravitational-constant-julia-hausdorff` (`14`) |
| `information-theory` | `toffoli-automata-reeb-turing-intro` | `prose:toffoli-automata-reeb-turing-intro` | `2` | `sec:toffoli-automata-reeb-turing-universality` (`10`) |
| `information-theory` | `quantum-ideal-gas-partition-intro` | `prose:quantum-ideal-gas-partition-intro` | `2` | `sec:quantum-ideal-gas-partition-thermodynamics` (`8`) |
| `information-theory` | `horizon-functors-graded-completeness-intro` | `prose:horizon-functors-graded-completeness-intro` | `3` | `sec:horizon-functors-graded-completeness-ccc` (`13`) |

---

## 4. Deliverable C (`qou-trt3`): `48` Verified `QOU.{FluidDynamics,InformationTheory}` Modules Wired into `QOU.lean`

All `48` newly wired root imports (`34` `QOU.FluidDynamics.*` + `14` `QOU.InformationTheory.*`) have `0 sorry`, `0` custom axioms, `0` critical/major/minor `lean-best-practices-lint.py` findings, and verified `-j 1` compilation + joint root-import collision freedom:

- **`QOU.FluidDynamics` (`34` modules):** `EuclideanColeHopf`, `KMOThreeDRGauge`, `SurfaceBraidMarkovCharacter`, `TwistedHarmonicBound`, `ViscosityRegularityRoutes`, `acoustic_horizon_conditions`, `core_levi_form`, `discrete_vortex_spectrum`, `dss_escapes_nrs`, `helicity_conservation`, `leray_profile`, `low_mode_block_global`, `low_mode_block_uniformity`, `ns_kummer_specialisation`, `ns_obstruction_computation`, `ns_singularity_descartes`, `p1_spectral_sobolev`, `p4_universality`, `pair_phase1_riccati`, `physical_layer_leray`, `q_ns_classical_bridge`, `q_ns_lagrange_square`, `q_ns_skew_advection`, `q_ns_triad_core`, `q_ns_triad_derivation`, `q_ns_triad_noncomm`, `qou_ns_in_qou`, `qou_ns_surreal_bridge`, `quantum_peter_weyl`, `root_of_unity_truncation`, `surreal_enstrophy_finite_modes`, `vorticity_lower_bound`, `yekutieli_levi_unification`, `yekutieli_obstruction_level`.
- **`QOU.InformationTheory` (`14` modules):** `AntisymmetricInvolutionForcesZero`, `ChiMinusSix`, `ComplexityDictionaryOptions`, `DispersionSuppressionScale`, `JetHorizonScaffold`, `JetHorizonTransfer`, `ObstructionGenericity`, `ObstructionVerdictCap`, `OneDimChannel.ParallelNonInteraction`, `OptionBCountingTransfer`, `PvsNPBoundary`, `QuantumComputationalUniversality`, `ReebTuringClassical`, `photon_threading_mass`.
