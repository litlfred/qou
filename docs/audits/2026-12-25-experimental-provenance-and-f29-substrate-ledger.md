# Experimental Target Citation/Provenance Audit & Complete `F29` Discrete-Substrate Coverage Ledger

**Date:** 2026-12-25  
**Scope:** External-Formula Strangler Swarm (`#19120`, `qou-ifwe`) & Owner Ruling #23  
**Audit Snapshot Commit:** `b75cb21abb` (`origin/main`)  
**Automated Audit Tool:** [`scripts/experimental-provenance-audit.py`](../../scripts/experimental-provenance-audit.py)

---

## Executive Summary

> **Owner Ruling #23 (2026-12-25):** *"Comparison against external experimental data sources is OK. Need citation and provenance on values."*

1. **Experimental Citation & Provenance Coverage (522 files audited: 261 witnesses + 261 probes):**
   - **Witnesses (`261` total; `200` Standard Model, `61` Nuclear):**
     - **136 / 261** (`64.5%` of non-algebraic witnesses) are **Gold Standard** (`structured_boundary_cited`: explicit `comparison_boundary*` JSON provenance block + authoritative dataset citation).
     - **70 / 261** (`33.2%` of non-algebraic) cite authoritative datasets in prose/descriptions/assertions (`prose_cited_no_boundary_block`), but still lack a dedicated structured `comparison_boundary_experimental` block (**36 SM**, **34 Nuclear**).
     - **0 / 261** have an uncited structured boundary block (`structured_boundary_uncited`).
     - **5 / 261** (`2.4%` of non-algebraic) show experimental comparison signals without an authoritative dataset citation (`uncited_experimental_comparison`: **1 SM**, **4 Nuclear**) — **Batch P0 immediate backfill**.
     - **50 / 261** are pure internal/algebraic certificates (`pure_algebraic_internal`: 40 SM, 10 Nuclear).
     - **Overall authoritative citation coverage (excluding pure algebraic):** **206 / 211 witnesses (`97.6%`)** and **222 / 232 probes (`95.7%`)**.
2. **Complete `F29` Discrete-Substrate Coverage (`63` baseline probes in `docs/audits/external-formula-baseline.json`):**
   - **Waves 1–14** cover **52 / 63 (`82.5%`)** baseline `F29` probes (plus **4 bonus** QED/crossing probes in Wave 12 = 56 continuum probes total across 14 pure Stage-`T2` Lean 4 modules).
   - **Exactly 11 / 63 (`17.5%`)** `F29` baseline probes remain uncovered after Waves 1–14, splitting cleanly into **two non-overlapping dispatch waves**:
     - **Recommended Wave 15 (5 probes — Cosmology / Inflation / Peebles-Recombination / GR-Pulsar, all co-tagged `F26`/`F27`)**,
     - **Recommended Wave 16 (6 probes — Rare Kaon / FCNC / Grossman–Nir / Martin–de Rafael / Lee–Quigg–Thacker / Pseudoscalar Helicity, all co-tagged `F23`; dispatch right after F23 PRs `#19136` & `#19141` merge)**.
   - **Merge-Conflict Watchlist:** `apv_cesium_moller_and_weak_running_probe.py` is currently modified in **both** Wave 5 (`w2-f29w5`) and Wave 11 (`w4-f29w11`); coordinate merge order cleanly!

---

## Part 1: Experimental Target Citation & Provenance Audit

### 1.1 Automated Coverage Breakdown (`scripts/experimental-provenance-audit.py --check`)

| Provenance Tier | SM Witnesses | Nuclear Witnesses | **Total Witnesses** | SM Probes | Nuclear Probes | **Total Probes** |
|---|---:|---:|---:|---:|---:|---:|
| `structured_boundary_cited` (Gold Standard) | 123 | 13 | **136** | 133 | 14 | **147** |
| `prose_cited_no_boundary_block` (Needs JSON block) | 36 | 34 | **70** | 30 | 45 | **75** |
| `structured_boundary_uncited` (Priority Backfill) | 0 | 0 | **0** | 1 | 0 | **1** |
| `uncited_experimental_comparison` (Priority Backfill) | 1 | 4 | **5** | 8 | 1 | **9** |
| `pure_algebraic_internal` (No exp. target) | 40 | 10 | **50** | 25 | 4 | **29** |
| **Total Scanned** | **200** | **61** | **261** | **197** | **64** | **261** |
| **Cited / Non-Algebraic Coverage** | **159/160 (99.4%)** | **47/51 (92.2%)** | **206/211 (97.6%)** | **163/172 (94.8%)** | **59/60 (98.3%)** | **222/232 (95.7%)** |

> **Honest Diagnostic:** Standard Model witnesses already achieve **99.4% citation coverage** (only 1 legacy witness uncited) and **76.9% structured `comparison_boundary*` adoption** (`123/160`). Nuclear witnesses have strong prose citations (`92.2%`, `47/51`), but only **25.5%** (`13/51`) currently isolate experimental benchmarks in a dedicated `comparison_boundary_experimental` JSON block. Closing Batches P0–P2 below brings the entire repository to **100% structured `comparison_boundary_experimental` provenance**.

### 1.2 Authoritative Experimental Dataset Citation Frequency

| Dataset Family | Witness Citations | Probe Citations | Representative Authoritative Sources |
|---|---:|---:|---|
| `PDG` | 112 | 120 | PDG 2024 / Particle Data Group |
| `Peer-Reviewed/Metrology` | 51 | 82 | Fan 2023 Penning trap, Shoenberg, Tinkham, Phys. Rev. / PRL / PRC / RMP / Nature |
| `CODATA` | 46 | 141 | CODATA 2022 fundamental constants |
| `PrimEx/Collider` | 45 | 63 | PrimEx-II, KLOE, BESIII, CMD-3, BaBar, Belle II, LHCb, NA62, KOTO, ATLAS/CMS, JLab, MAMI, Qweak |
| `AME2020` | 28 | 40 | Atomic Mass Evaluation 2020 |
| `LEP/SLD/Tevatron` | 16 | 25 | LEP-1/2, SLD, Tevatron, CDF |
| `Nuclear/ENSDF` | 16 | 21 | ENSDF/NNDC, IAEA/RIPL-3, Angeli & Marinova, PREX-2, CREX, Tamii, Raman 2001, Bonetti, Tanihata |
| `Planck/CMB` | 16 | 20 | Planck 2018, COBE/FIRAS, BICEP/Keck, ACT/SPT |
| `FLAG` | 14 | 22 | FLAG 2024 / 2021 lattice comparison benchmarks |
| `NIST/Metrology` | 13 | 52 | NIST, SI 2019, PTB, JILA, LKB |
| `HFLAV` | 11 | 11 | HFLAV 2024 heavy-flavor averages |
| `NuFIT` | 11 | 13 | NuFIT 6.0 / 5.x neutrino oscillation globals |
| `GR/Astro` | 10 | 16 | Hulse-Taylor, Double Pulsar, Cassini, MICROSCOPE, Eöt-Wash, LLR, NANOGrav, EHT, IAU 2015 |
| `LIGO/Virgo/KAGRA` | 9 | 10 | GW150914, GW170817, GW190521, LVK |
| `NUBASE2020` | 9 | 18 | NUBASE2020 nuclear decay & spin properties |
| `SGPR/Hardy-Towner` | 9 | 12 | Hardy & Towner 2020 superallowed $0^+ \to 0^+$ $\mathcal{F}t$ compilation |
| `NICER` | 8 | 8 | PSR J0030+0451, PSR J0740+6620 |
| `Super-K/Neutrino` | 8 | 9 | Super-Kamiokande, KamLAND, SNO, KATRIN, GERDA, IceCube |
| `DESI/Cosmology` | 6 | 6 | DESI 2024 BAO, SDSS, SH0ES, Pantheon |
| `Dispersive/HVP` | 5 | 6 | Hoferichter, KNT19, DHMZ, WP20, BMW |
| `Borexino` | 4 | 4 | Borexino solar neutrino fluxes |
| `COHERENT` | 3 | 3 | COHERENT CE$\nu$NS CsI/Ar |
| `MuCap/MuLan/g-2` | 3 | 4 | MuCap, MuLan, Fermilab Muon $g-2$, BNL E821 |
| `PIBETA/PEN/PiENu` | 3 | 3 | PIBETA, PEN, PiENu |
| `T2K/NOvA/Reactor` | 2 | 3 | T2K, NOvA, Daya Bay, RENO |
| `CREMA/PRad` | 1 | 2 | CREMA muonic hydrogen, PRad |

---

### 1.3 Non-Overlapping Backfill Batches to 100% Structured Provenance

#### Batch P0 — Priority Uncited Experimental Comparisons (`5` witnesses + `10` probes)

Immediate backfill target to make `python3 scripts/experimental-provenance-audit.py --check --strict` pass green:

**5 Uncited Witnesses:**
1. `computations/standard_model/pmns-cp-image-bar-lift.witness.json` — add `comparison_boundary_experimental` citing **NuFIT 6.0 / PDG 2024** ($\delta_{\mathrm{CP}}$, $J_{\mathrm{CP}}$).
2. `computations/nuclear/blocked-quasiparticle-qbeta.witness.json` — add `comparison_boundary_experimental` citing **AME2020 / NUBASE2020** ($Q_{\beta^-}$ evaluation).
3. `computations/nuclear/two-sided-blocked-qbeta.witness.json` — add `comparison_boundary_experimental` citing **AME2020 / NUBASE2020** ($Q_{\beta^-}$ evaluation).
4. `computations/nuclear/nuclear-rotational-bands-and-bcs-cranking.witness.json` — add `comparison_boundary_experimental` citing **ENSDF / NNDC & Raman (2001)** ($E(2^+)$, $R_{4/2}$, moments of inertia).
5. `computations/nuclear/ntable-wave4c-reeb-bond-d3-profile-n43.witness.json` — add `comparison_boundary_experimental` citing **AME2020 / ENSDF** (or explicitly mark pure algebraic checks).

**10 Uncited Probes (including 1 `structured_boundary_uncited`):**
1. `computations/standard_model/ntable_n50_n20_n64_probe.py` (`structured_boundary_uncited` — cite **CODATA 2022 / PDG 2024** inside its boundary block)
2. `computations/standard_model/flavour_residual_symmetry_bring_probe.py` (cite **PDG 2024 / NuFIT 6.0**)
3. `computations/standard_model/ntable_ln_bring_bloch_borromean_probe.py` (cite **CODATA 2022 / PDG 2024**)
4. `computations/standard_model/ntable_n64_su2_jpsi_fluxtube_probe.py` (cite **PDG 2024** $J/\psi$ spectrum)
5. `computations/standard_model/ntable_tier2_n68_braiding_n20_euler_probe.py` (cite **CODATA 2022 / PDG 2024**)
6. `computations/standard_model/pmns_cp_image_bar_lift_probe.py` (cite **NuFIT 6.0 / PDG 2024**)
7. `computations/standard_model/pmns_subgroup_from_colour_weak_split_probe.py` (cite **NuFIT 6.0 / PDG 2024**)
8. `computations/standard_model/pmns_theta13_rmatrix_lift_probe.py` (cite **NuFIT 6.0 / Daya Bay / RENO / Double Chooz**)
9. `computations/standard_model/sm_weinberg_gim_neutral_current_probe.py` (cite **PDG 2024 / LEP-SLD**)
10. `computations/nuclear/w1dk_route1_odd_L_weights_probe.py` (cite **AME2020 / ENSDF** or mark pure internal)

#### Batch P1 — Standard Model Legacy `prose_cited_no_boundary_block` (`36` witnesses → 3 non-overlapping sub-batches)

- **Batch P1a — Electroweak, $\alpha_{\mathrm{EM}}$, CKM & PMNS (`12` witnesses):**
  `alpha-em-cr2-brunnian-conformal-hodge`, `alpha-em-tree-curl-s5-period-dyson-resummation`, `bring-curve-ckm-closure`, `bring-curve-cp-and-heavy-quark-bridge`, `bring-curve-pmns-closure`, `ckm-full-3gen-jarlskog`, `electroweak-unitarity-triangle`, `muon-lepton-radiative-bridge`, `sm-ffz-vertex-row34-mirror`, `vacuum-aether-ew-eightfold-higgs-gj`, `weinberg-dim5-rg-and-chiral-ckm-alpha`, `weinberg-threshold-inversion`.
- **Batch P1b — Hadronic, Nucleon, Chiral & $g-2$ (`12` witnesses):**
  `baryon-magnetic-moments-and-coleman-glashow-bridge`, `few-nucleon-pion-mec-and-f20`, `hadron-octet-decuplet-spectrum-bridge`, `neutron-lifetime-pathway-a-closure`, `np-two-sector-pathway-a`, `nucleon-relativistic-dirac-quenching`, `nucleon-two-body-pion-cloud-moments`, `pion-kaon-form-factors-and-amu-hvp-pipi-bridge`, `pseudoscalar-hlbl-and-muon-g2-bridge`, `quarkonium-radiative-leptonic-decays-bridge`, `strong-cp-and-eta-prime-anomaly-bridge`, `strong-cp-su3-audit`.
- **Batch P1c — N-Table & Multiscale Capstones (`12` witnesses):**
  `dirac-large-numbers-eddington-and-dicke-bridge`, `forty-four-decade-scale-spanning-closure-capstone`, `master-all-eleven-attacks-capstone`, `n64-a4star-uniqueness-and-casimir-lock-attack`, `ntable-n18-n43-f12`, `ntable-n32-n24-n44-f3`, `ntable-roots-n26-n46-n67`, `ntable-tier1-n65-lattice-greens`, `ntable-tier2-n12-boson-swap-audit`, `ntable-tier2-n26-borromean-orientation`, `ntable-wave3-n5-n26-np-trace-mass-sign-lock`, `qou-parameter-economy-and-falsification-ledger`.

#### Batch P2 — Nuclear Legacy `prose_cited_no_boundary_block` (`34` witnesses → 3 non-overlapping sub-batches)

- **Batch P2a — 2548-Nuclide Binding, Pairing & Alpha/SHE Chains (`12` witnesses):**
  `c2-qbeta-blocked-nilsson-orbital`, `canted-isovector-rmf-2548-binding-collapse`, `nuclear-pairing-odd-even-staggering-and-bcs-gap-bridge`, `nuclear-wave12-alpha-decay-wkb-gamow`, `otsuka-monopole-tensor-pf`, `rmf-magic-numbers-n43`, `she-alpha-chains-and-separation`, `simplicial-regime-topological-splice`, `state-keyed-tl46-fcc-2548-binding`, `superheavy-magic-and-charge-radii`, `unified-2548-nuclide-topological-atlas-weld`, `wave2-cm-recoil-bohr-wheeler-2548-binding`.
- **Batch P2b — Collective Excitations, Halos, Fission & Cluster Decay (`12` witnesses):**
  `asymmetric-fission-sn132-pinning-and-fm258-bridge`, `drip-lines-and-rprocess-waiting-points`, `fission-barriers-and-fissility-limit`, `giant-resonances-and-dipole-polarizability`, `giant-resonances-isgqr-ivgdr-and-trk`, `halo-borromean-nuclei-and-soft-e1`, `isgmr-breathing-mode-and-incompressibility-bridge`, `m1-scissors-mode-and-enders-sum-rule`, `neutron-skin-and-pygmy-dipole-resonance-bridge`, `nuclear-wave16-bohr-wheeler-fissility`, `nuclear-wave17-cluster-radioactivity`, `surface-symmetry-skin-and-alpha-quartet`.
- **Batch P2c — Neutron Stars, RMF, Weak/Beta & Light Nuclei (`10` witnesses):**
  `boguta-bodmer-unified-rmf`, `direct-urca-and-neutron-star-crust-core-bridge`, `fujita-miyazawa-3n-and-bbn-qvalues`, `gamow-teller-ikeda-and-solar-capture`, `isobaric-analog-imme-nolen-schiffer`, `neutron-star-rmf-eos-tov-gw170817`, `ntable-tier2-n44-fcc-cluster-n47-f4`, `ntable-wave4-n43-d3-yukawa-dirac-spinorbit`, `nuclear-wave20-mirror-beta-decays`, `triton-axial-mec-and-zerofit-h2o-lvap`.

---

## Part 2: Complete `F29` Discrete-Substrate Coverage Ledger (`63` Baseline Probes)

### 2.1 Waves 1–14 Summary Table

| Wave | PR / Worktree | Status | Pure Stage-`T2` Lean 4 Substrate Module | Baseline `F29` Probes Covered |
|---|---|---|---|---:|
| **Wave 1** | PR `#19126` | **MERGED** | `QOU.StandardModel.QOUSubstrateMetrologicalAndChiralContinuumBridge` | 3 |
| **Wave 2** | PR `#19137` | OPEN | `QOU.StandardModel.QOUSubstrateThermoAndQEDVacuumBridge` | 4 |
| **Wave 3** | PR `#19145` | OPEN | `QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge` | 4 |
| **Wave 4** | PR `#19133` | OPEN | `QOU.StandardModel.QOUSubstrateHadronicQCDContinuumBridge` | 4 |
| **Wave 5** | `w2-f29w5` | IN PROGRESS | `QOU.StandardModel.QOUSubstrateElectroweakContinuumBridge` | 6\* |
| **Wave 6** | PR `#19138` | OPEN | `QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge` | 4 |
| **Wave 7** | PR `#19140` | OPEN | `QOU.Nuclear.QOUSubstrateNuclearContinuumBridge` | 4 |
| **Wave 8** | PR `#19139` | OPEN | `QOU.StandardModel.QOUSubstrateQCDSumRulesAndAxionBridge` | 4 |
| **Wave 9** | PR `#19143` | OPEN | `QOU.StandardModel.QOUSubstrateChiralAnomalyAndMichelBridge` | 5 |
| **Wave 10** | PR `#19144` | OPEN | `QOU.StandardModel.QOUSubstrateMultiscaleAndSZContinuumBridge` | 4 |
| **Wave 11** | `w4-f29w11` | IN PROGRESS | `QOU.StandardModel.QOUSubstrateQCDHiggsAPVContinuumBridge` | 3 (+1 overlap\*) |
| **Wave 12** | `w6-f29w12` | IN PROGRESS | `QOU.StandardModel.QOUSubstrateBoundStateQEDAndCrossingBridge` | 0 (+4 bonus QED probes) |
| **Wave 13** | `w9-f29w13` | IN PROGRESS | `QOU.StandardModel.QOUSubstrateFlavorChiralContinuumBridge` | 4 |
| **Wave 14** | `w5-f29w14` | IN PROGRESS | `QOU.StandardModel.QOUSubstrateWeakCurrentAndG2Bridge` | 3 (+`g-2` cross-check\*) |
| **Total Waves 1–14** | | | **14 Stage-`T2` Lean Modules** | **52 / 63 unique (`82.5%`)** |
| **Wave 15 (Recommended)** | *To dispatch* | PENDING | *Cosmology / Inflation / Peebles-Recombination / GR-Pulsar* | **5** (all co-tagged `F26`/`F27`) |
| **Wave 16 (Recommended)** | *To dispatch* | PENDING | *Rare Kaon / FCNC / Grossman–Nir / LQT / Helicity* | **6** (all co-tagged `F23`) |
| **Grand Total** | | | | **63 / 63 (`100.0%`)** |

\* **Merge-Conflict Watchlist:**
- `apv_cesium_moller_and_weak_running_probe.py` is currently modified in **both** Wave 5 (`w2-f29w5`) and Wave 11 (`w4-f29w11`).
- `lepton_gminus2_and_top_width_bridge_probe.py` is modified in Wave 5 (`w2-f29w5`) and referenced in Wave 14 (`w5-f29w14`); ensure Wave 14 does not collide with Wave 5 when wiring cross-checks.
- `witten_veneziano_u1a_and_topological_susceptibility_probe.py` is co-tagged `F23` + `F29` (covered in Wave 4 `#19133`).

### 2.2 Complete 63-Probe `F29` Matrix (`docs/audits/external-formula-baseline.json`)

| # | Probe Path | Co-Tags | Wave Coverage | Status |
|---:|---|---|---|---|
| 1 | `computations/nuclear/double_lambda_xi_hypernuclei_and_octet_ns_probe.py` | `F29` | Wave 7 (`#19140`) | OPEN |
| 2 | `computations/nuclear/gamow_teller_ikeda_and_solar_capture_probe.py` | `F29` | Wave 7 (`#19140`) | OPEN |
| 3 | `computations/nuclear/isobaric_analog_imme_nolen_schiffer_probe.py` | `F29` | Wave 7 (`#19140`) | OPEN |
| 4 | `computations/nuclear/lambda_hypernuclei_and_hyperon_puzzle_probe.py` | `F29` | Wave 7 (`#19140`) | OPEN |
| 5 | `computations/standard_model/apv_cesium_moller_and_weak_running_probe.py` | `F29` | Wave 5 (`w2-f29w5`) & Wave 11 (`w4-f29w11`) | IN PROGRESS (**OVERLAP**) |
| 6 | `computations/standard_model/bcs_superconductivity_and_abrikosov_probe.py` | `F29` | Wave 6 (`#19138`) | OPEN |
| 7 | `computations/standard_model/bekenstein_kss_landauer_and_margolus_levitin_probe.py` | `F26`, `F29` | Wave 2 (`#19137`) | OPEN |
| 8 | `computations/standard_model/black_hole_thermo_qnm_and_n28_ringdown_bridge_probe.py` | `F26`, `F29` | Wave 3 (`#19145`) | OPEN |
| 9 | `computations/standard_model/blackbody_stefan_boltzmann_wien_and_cmb_probe.py` | `F29` | Wave 2 (`#19137`) | OPEN |
| 10 | `computations/standard_model/casimir_force_zeta_regularization_and_polder_probe.py` | `F29` | Wave 2 (`#19137`) | OPEN |
| 11 | `computations/standard_model/chandrasekhar_limit_and_polytrope_stability_bridge_probe.py` | `F26`, `F29` | Wave 3 (`#19145`) | OPEN |
| 12 | `computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py` | `F26`, `F29` | **UNCOVERED → Wave 15** (`Peebles`) | **PENDING** |
| 13 | `computations/standard_model/debye_phonon_t3_dulong_petit_and_zpe_probe.py` | `F29` | Wave 6 (`#19138`) | OPEN |
| 14 | `computations/standard_model/delta_omega_kstar_decays_bridge_probe.py` | `F29` | Wave 4 (`#19133`) | OPEN |
| 15 | `computations/standard_model/dirac_large_numbers_eddington_and_dicke_probe.py` | `F29` | Wave 10 (`#19144`) | OPEN |
| 16 | `computations/standard_model/dis_sum_rules_and_crewther_bridge_probe.py` | `F29` | Wave 8 (`#19139`) | OPEN |
| 17 | `computations/standard_model/drell_yan_color_duality_and_callan_gross_dis_probe.py` | `F29` | Wave 4 (`#19133`) | OPEN |
| 18 | `computations/standard_model/eddington_luminosity_and_stellar_mass_bounds_bridge_probe.py` | `F26`, `F29` | Wave 3 (`#19145`) | OPEN |
| 19 | `computations/standard_model/electroweak_precision_mw_and_zwidth_bridge_probe.py` | `F29` | Wave 5 (`w2-f29w5`) | IN PROGRESS |
| 20 | `computations/standard_model/euler_heisenberg_schwinger_and_klein_nishina_probe.py` | `F29` | Wave 2 (`#19137`) | OPEN |
| 21 | `computations/standard_model/forty_four_decade_scale_spanning_closure_probe.py` | `F29` | Wave 10 (`#19144`) | OPEN |
| 22 | `computations/standard_model/gr_precision_pulsar_and_n28_bounds_bridge_probe.py` | `F26`, `F29` | **UNCOVERED → Wave 15** (`Peters-Mathews`, `Eddington`) | **PENDING** |
| 23 | `computations/standard_model/gw_chirp_mass_peters_mathews_and_tidal_bridge_probe.py` | `F29` | Wave 3 (`#19145`) | OPEN |
| 24 | `computations/standard_model/hadronic_tau_decay_rtau_bridge_probe.py` | `F29` | Wave 11 (`w4-f29w11`) | IN PROGRESS |
| 25 | `computations/standard_model/higgs_branching_ratios_and_loop_interference_probe.py` | `F29` | Wave 11 (`w4-f29w11`) | IN PROGRESS |
| 26 | `computations/standard_model/hyperon_kl3_cabibbo_bridge_probe.py` | `F29` | Wave 13 (`w9-f29w13`) | IN PROGRESS |
| 27 | `computations/standard_model/inflation_starobinsky_higgs_and_bicep_keck_bridge_probe.py` | `F26`, `F29` | **UNCOVERED → Wave 15** (`Starobinsky`) | **PENDING** |
| 28 | `computations/standard_model/jeans_collapse_virial_and_spherical_tophat_probe.py` | `F26`, `F27`, `F29` | **UNCOVERED → Wave 15** (`Peebles`) | **PENDING** |
| 29 | `computations/standard_model/kaon_decays_vector_meson_ksrf_probe.py` | `F29` | Wave 9 (`#19143`) | OPEN |
| 30 | `computations/standard_model/kaon_epsprime_delta_i_half_and_vus_bridge_probe.py` | `F23`, `F29` | **UNCOVERED → Wave 16** (`KSRF`) | **PENDING** |
| 31 | `computations/standard_model/kl_mumu_unitarity_and_gim_fcnc_bridge_probe.py` | `F23`, `F29` | **UNCOVERED → Wave 16** (`KSRF`, `Martin-de Rafael`) | **PENDING** |
| 32 | `computations/standard_model/landau_levels_cyclotron_dhva_and_aharonov_bohm_probe.py` | `F29` | Wave 6 (`#19138`) | OPEN |
| 33 | `computations/standard_model/lee_quigg_thacker_unitarity_and_ee_ww_probe.py` | `F23`, `F29` | **UNCOVERED → Wave 16** (`Lee-Quigg-Thacker`) | **PENDING** |
| 34 | `computations/standard_model/lepton_gminus2_and_top_width_bridge_probe.py` | `F29` | Wave 5 (`w2-f29w5`) / Wave 14 (`w5-f29w14`) | IN PROGRESS |
| 35 | `computations/standard_model/leptonic_tau_mu_universality_and_lifetime_probe.py` | `F29` | Wave 5 (`w2-f29w5`) | IN PROGRESS |
| 36 | `computations/standard_model/mucap_and_radiative_neutron_decay_bridge_probe.py` | `F29` | Wave 14 (`w5-f29w14`) | IN PROGRESS |
| 37 | `computations/standard_model/n47_two_yukawa_fcc_equilibrium_attack_probe.py` | `F29` | Wave 13 (`w9-f29w13`) | IN PROGRESS |
| 38 | `computations/standard_model/nucleon_cloudy_bag_radii_probe.py` | `F29` | Wave 10 (`#19144`) | OPEN |
| 39 | `computations/standard_model/pion_anomaly_decays_scattering_probe.py` | `F29` | Wave 9 (`#19143`) | OPEN |
| 40 | `computations/standard_model/pion_beta_cvc_and_weak_magnetism_bridge_probe.py` | `F29` | Wave 14 (`w5-f29w14`) | IN PROGRESS |
| 41 | `computations/standard_model/pion_kaon_form_factors_and_amu_hvp_pipi_bridge_probe.py` | `F29` | Wave 9 (`#19143`) | OPEN |
| 42 | `computations/standard_model/pseudoscalar_hlbl_and_muon_g2_bridge_probe.py` | `F29` | Wave 9 (`#19143`) | OPEN |
| 43 | `computations/standard_model/pseudoscalar_leptonic_helicity_suppression_probe.py` | `F23`, `F29` | **UNCOVERED → Wave 16** (`KSRF`, `Marciano-Sirlin`) | **PENDING** |
| 44 | `computations/standard_model/qcd_axion_mass_theta_potential_and_ksvz_dfsz_probe.py` | `F29` | Wave 8 (`#19139`) | OPEN |
| 45 | `computations/standard_model/qcd_casimir_scaling_and_banks_zaks_window_probe.py` | `F29` | Wave 8 (`#19139`) | OPEN |
| 46 | `computations/standard_model/qcd_running_alpha_s_and_r_ratio_bridge_probe.py` | `F29` | Wave 11 (`w4-f29w11`) | IN PROGRESS |
| 47 | `computations/standard_model/qou_parameter_economy_and_falsification_probe.py` | `F29` | Wave 14 (`w5-f29w14`) | IN PROGRESS |
| 48 | `computations/standard_model/quantum_hall_josephson_and_impedance_probe.py` | `F29` | Wave 1 (`#19126`) | **MERGED** |
| 49 | `computations/standard_model/quantum_metrology_and_alpha_recoil_bridge_probe.py` | `F29` | Wave 6 (`#19138`) | OPEN |
| 50 | `computations/standard_model/quarkonium_spectroscopy_and_leptonic_width_bridge_probe.py` | `F29` | Wave 4 (`#19133`) | OPEN |
| 51 | `computations/standard_model/radiative_pion_decay_and_michel_parameters_bridge_probe.py` | `F29` | Wave 9 (`#19143`) | OPEN |
| 52 | `computations/standard_model/rare_kaon_golden_modes_and_grossman_nir_probe.py` | `F23`, `F29` | **UNCOVERED → Wave 16** (`Grossman-Nir`) | **PENDING** |
| 53 | `computations/standard_model/rare_kaon_kpinunu_and_bsgamma_bridge_probe.py` | `F23`, `F29` | **UNCOVERED → Wave 16** (`Grossman-Nir`) | **PENDING** |
| 54 | `computations/standard_model/saha_recombination_peebles_and_silk_damping_probe.py` | `F26`, `F27`, `F29` | **UNCOVERED → Wave 15** (`Peebles`) | **PENDING** |
| 55 | `computations/standard_model/strong_cp_and_eta_prime_anomaly_bridge_probe.py` | `F29` | Wave 13 (`w9-f29w13`) | IN PROGRESS |
| 56 | `computations/standard_model/sunyaev_zeldovich_and_cmb_distortions_probe.py` | `F29` | Wave 10 (`#19144`) | OPEN |
| 57 | `computations/standard_model/top_width_goldstone_equivalence_and_no_toponium_probe.py` | `F29` | Wave 5 (`w2-f29w5`) | IN PROGRESS |
| 58 | `computations/standard_model/vector_meson_leptonic_radiative_and_ksrf_probe.py` | `F29` | Wave 1 (`#19126`) | **MERGED** |
| 59 | `computations/standard_model/weak_running_and_tau_lifetime_bridge_probe.py` | `F29` | Wave 5 (`w2-f29w5`) | IN PROGRESS |
| 60 | `computations/standard_model/weinberg_dim5_rg_and_chiral_ckm_alpha_probe.py` | `F29` | Wave 13 (`w9-f29w13`) | IN PROGRESS |
| 61 | `computations/standard_model/weinberg_sum_rules_and_dgmly_pion_splitting_probe.py` | `F29` | Wave 8 (`#19139`) | OPEN |
| 62 | `computations/standard_model/weinberg_tomozawa_pin_and_pipi_scattering_probe.py` | `F29` | Wave 1 (`#19126`) | **MERGED** |
| 63 | `computations/standard_model/witten_veneziano_u1a_and_topological_susceptibility_probe.py` | `F23`, `F29` | Wave 4 (`#19133`) | OPEN |

---

### 2.3 Actionable Wave 15 & Wave 16 Dispatch Specification (Draining `F29` to `63/63`)

1. **Wave 15 — Cosmology, Inflation, Peebles Recombination & GR-Pulsar (`5` probes, all co-tagged `F26`/`F27`):**
   - Pure Stage-`T2` Lean module `QOU.StandardModel.QOUSubstrateCosmologyInflationAndRecombinationBridge`:
     - Starobinsky $R + R^2$ Einstein-frame slow-roll identities ($n_s = 1 - 2/N$, $r = 12/N^2$, $r = 3(1 - n_s)^2 > 0$, Lyth bound),
     - Peebles Case-B three-level $C$-factor positivity $0 < C < 1$ and Silk diffusion damping scaling $k_D^{-2} \propto \ell_\gamma \eta$,
     - Spherical top-hat turnaround-to-virial overdensity closure ($\Delta_{\mathrm{vir}} = 18\pi^2$, $R_{\mathrm{vir}} = R_{\mathrm{ta}}/2$),
     - GR binary pulsar Peters–Mathews & Eddington spin-down cross-certification (re-using Wave 3 Lean theorems).
   - Target probes: `cosmology_relic_neutrino_and_recombination_bridge_probe.py`, `gr_precision_pulsar_and_n28_bounds_bridge_probe.py`, `inflation_starobinsky_higgs_and_bicep_keck_bridge_probe.py`, `jeans_collapse_virial_and_spherical_tophat_probe.py`, `saha_recombination_peebles_and_silk_damping_probe.py`.
2. **Wave 16 — Rare Kaon FCNC, Grossman–Nir, Martin–de Rafael & Lee–Quigg–Thacker Unitarity (`6` probes, all co-tagged `F23`; dispatch immediately after `F23` PRs `#19136` & `#19141` merge):**
   - Pure Stage-`T2` Lean module `QOU.StandardModel.QOUSubstrateRareKaonAndUnitarityBridge`:
     - Grossman–Nir isospin triangle inequality $\mathrm{BR}(K_L \to \pi^0\nu\bar\nu) \le \kappa_{\mathrm{GN}}\,\mathrm{BR}(K^+ \to \pi^+\nu\bar\nu)$ with $\kappa_{\mathrm{GN}} = (\tau_{K_L}/\tau_{K^+}) r_{\mathrm{isospin}} \approx 4.3$,
     - Martin–de Rafael absorptive $K_L \to \gamma\gamma \to \mu^+\mu^-$ unitarity lower bound $\mathrm{BR}_{\mathrm{abs}}/\mathrm{BR}_{\gamma\gamma} > 0$,
     - Lee–Quigg–Thacker $J = 0$ $W_L W_L$ partial-wave unitarity bound $|a_0| \le 1/2 \implies m_H^2 \le 4\pi\sqrt{2}/(3 G_F)$,
     - Pseudoscalar leptonic helicity suppression & Marciano–Sirlin radiative ratio $R_{e/\mu}^{\mathrm{QOU}}$ (cross-certifying Wave 1 KSRF & Wave 9 chiral anomaly).
   - Target probes: `kaon_epsprime_delta_i_half_and_vus_bridge_probe.py`, `kl_mumu_unitarity_and_gim_fcnc_bridge_probe.py`, `lee_quigg_thacker_unitarity_and_ee_ww_probe.py`, `pseudoscalar_leptonic_helicity_suppression_probe.py`, `rare_kaon_golden_modes_and_grossman_nir_probe.py`, `rare_kaon_kpinunu_and_bsgamma_bridge_probe.py`.

---

## Verification

- `python3 scripts/experimental-provenance-audit.py --self-test` → `PASS (6/6 assertions)` (covers positive controls + 3 negative controls: uncited experimental witness, uncited structured boundary, uncited experimental probe).
- `python3 scripts/experimental-provenance-audit.py --check` → `PASS` (`261` witnesses, `261` probes; exact tier counts above).
- `python3 scripts/external-formula-ratchet.py --check` → `PASS` (no probes modified).
- `python3 scripts/nonexact-compute-audit.py --check` → green (`0 new, 0 grown`).
- Zero edits to `ACCURACY.md`, `docs/audits/external-formula-baseline.json`, or any existing probe/witness (zero merge-conflict footprint).
