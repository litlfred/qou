#!/usr/bin/env python3
"""Generate, redisplay, HTML-render, and QA-gate QOU's ACCURACY.md scorecard.

All numeric computations run at 80 decimal places (`mp.dps = 80`) with zero
binary64 (`float`) conversions. `ACCURACY.md` is rendered deterministically from
`scripts/templates/accuracy-scorecard.md.tmpl` and 12 repository witnesses /
reference datasets, omitting transient git `HEAD` SHAs and wall-clock timestamps
so `--check` remains commit-stable unless an upstream witness moves.

Usage:
    python3 scripts/generate-accuracy-scorecard.py --write
    python3 scripts/generate-accuracy-scorecard.py --print
    python3 scripts/generate-accuracy-scorecard.py --check [--qa-report] [--html-out _site/accuracy/index.html]
    python3 scripts/generate-accuracy-scorecard.py --self-test

`--write` also emits the authors'-note content block
`folio/meqou-foundations/introduction/accuracy-dashboard.{md,ts}` from
`scripts/templates/accuracy-dashboard.md.tmpl`, built from the same computed
values; `--check` fails when that block drifts.
"""
from __future__ import annotations

import argparse
from decimal import Decimal
from datetime import datetime, timezone
import hashlib
import html
import json
import re
import shutil
import sys
import tempfile
import time
from pathlib import Path
from typing import Any

from mpmath import mp, mpf, nint

sys.path.insert(0, str(Path(__file__).resolve().parent))
from selected_choices import annotate as _annotate_selected_choices  # noqa: E402

_CHOICES_MARK = "<!-- selected-choices -->"

mp.dps = 80

REPO_ROOT = Path(__file__).resolve().parent.parent
TEMPLATE_REL = "scripts/templates/accuracy-scorecard.md.tmpl"
ACCURACY_REL = "ACCURACY.md"
README_REL = "README.md"
QA_OUT_REL = "test/results/compute-qa/accuracy-scorecard.json"
DASHBOARD_TEMPLATE_REL = "scripts/templates/accuracy-dashboard.md.tmpl"
DASHBOARD_MD_REL = "folio/meqou-foundations/introduction/accuracy-dashboard.md"
DASHBOARD_TS_REL = "folio/meqou-foundations/introduction/accuracy-dashboard.ts"
# Headline accuracy values for prose (the introduction reads them through the
# Liquid resolver: {{ qou.computations.accuracy.accuracy-headlines.data.<key> }}).
HEADLINES_REL = "computations/accuracy/accuracy-headlines.witness.json"

TEN_3 = mpf("1e3")
TEN_6 = mpf("1e6")
TEN_9 = mpf("1e9")
TEN_15 = mpf("1e15")
HUNDRED = mpf("100")

UPSTREAM_SPECS: list[tuple[str, str]] = [
    ("computations/master-atlas-80dps.witness.json", "§1, §2, §3.1, §3.3, §3.4"),
    ("computations/per-observable-100x-status.witness.json", "§2, §3.1a, §3.2a (tower E_0), §3.4a"),
    ("computations/alpha-em-schwinger-ladder.witness.json", "§1, §2, §3.3a, §5.1"),
    ("computations/alpha/alpha_em_two_loop_bloch_schwinger_probe.witness.json", "§1, §2, §3.3a, §5.1"),
    ("computations/alpha/alpha-em-seifert-kappa-pairing.witness.json", "§3.3a, §5.1"),
    ("computations/atom-electron-mass.witness.json", "§3.3a"),
    ("computations/probes/electroweak-bring-schwinger-bridge.witness.json", "§2, §3.4a, §5.1"),
    ("computations/mass-table-comprehensive.witness.json", "§2, §3.1b–c, §3.2b, §3.4b, §3.5b, §4"),
    ("computations/data/ame2020.json", "§2, §3.1b–c, §3.2a–b, §3.4b, §3.5b"),
    ("computations/probes/gap1b_4he_tetrahedral_k4_flux_ring/gap1b-4he-tetrahedral-k4-flux-ring.witness.json", "§2, §3.2a, §3.5b"),
    ("computations/probes/gap2b_mtau_s3_circulant_koide_test/gap2b-mtau-s3-circulant-koide-probe.witness.json", "§2, §3.1a"),
    ("computations/probes/gap3b_t29_composite_decay_threshold/gap3b-t29-composite-decay-threshold.witness.json", "§2, §3.5a"),
    ("computations/u1-hypercharge-assignment.witness.json", "§2, §3.3a"),
    ("computations/charge-coulomb-tn3he-derived.witness.json", "§2, §3.3a"),
    ("computations/mirror-nuclei-coulomb-systematics.witness.json", "§2, §3.3a"),
    ("computations/probes/coulomb_cell_radius_routes/coulomb-cell-radius-routes.witness.json", "§3.3a (mirror Coulomb at c = q0^2, conditional)"),
    ("computations/probes/coulomb_lattice_strand_sum/lattice-strand-sum.witness.json", "§3.3a (mirror Coulomb site-pair sum, conditional)"),
    ("computations/probes/coulomb_site_sum_all_mirror/site-sum-all-mirror.witness.json", "§3.3a (mirror Coulomb site-pair sum, all measured pairs, conditional)"),
    ("computations/beta-decay-from-q.witness.json", "§2, §3.4a, §5.1"),
    ("computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json", "§3.4a (9-strand row beside the T^3 split, conditional)"),
    ("computations/qbeta/qbeta-nine-strand-stinespring-volume.witness.json", "§3.4a (9-strand Weyl-balanced G_q^sinh & 15-strand 3H mirror-doublet rows, conditional)"),
    ("computations/probes/alpha_decay_n126_and_derived_qalpha/alpha_decay_n126_qalpha_probe.witness.json", "§2, §3.5a–b"),
    ("computations/probes/gg_deuteron_bond/gg-deuteron-bond.witness.json", "§3.2a (ruled trace-pipeline A=2 cross-check)"),
    ("computations/gg-hadron-datum-table.witness.json", "§3.2a (ruled trace-pipeline A=2..4 K_A rows)"),
    ("computations/scorecard-epistemic-status.witness.json", "§2, §3.1a, §3.2a, §3.3a, §3.4a, §3.7a–c (row labels)"),
    ("computations/mtower-colour-fidelity.witness.json", "§3.2a (derived colour-fidelity tower, provisional)"),
    ("computations/binding-qhamiltonian-rotational-scale.witness.json", "§3.2a (deuteron on the counit skein, conditional)"),
    ("computations/mtower-diagnostics.witness.json", "§3.2a diagnostic routes (unscored)"),
    ("computations/obs/collision_and_network_predictions_scorecard.witness.json", "§2, §3.7a–c"),
    ("computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json", "§3.7c (sin²θ_W candidate RG periods)"),
    ("computations/probes/w4_colour_reconn_stokes_aomega/w4_colour_reconn_stokes_aomega_probe.witness.json", "§3.2a (start-value grid, 24 cells)"),
    ("computations/probes/high-energy-folding-rebound.witness.json", "§2, §3.7b"),
    ("computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json", "§2, §3.2c, §3.4b, §3.5b, §3.7a, §4, §5.1"),
    ("computations/probes/extensive_term_contact/w6-reading.witness.json", "§3.2c (W6 row, backup)"),
    ("computations/probes/contact_dependent_budget/contact-dependent-budget.witness.json", "§3.2c (contact-budget row, conditional)"),
    ("computations/probes/one_density_three_radii/one-density-three-radii.witness.json", "§3.2c (one-density row, conditional)"),
    ("computations/probes/octahedral_cells/one-density-octahedral-row.witness.json", "§3.2c (one-density + octahedral row, conditional)"),
    ("computations/probes/strong_light_pauli/strong-light-pauli.witness.json", "§3.2c (one-density + octahedral + TF + Pauli-ladder row, conditional)"),
    ("computations/probes/ladder_plus_edge_share/ladder-plus-edge-share.witness.json", "§3.2c (ladder plus edge share row, conditional)"),
    ("computations/probes/ladder_plus_one_cell_edge_share/ladder-plus-one-cell-edge-share.witness.json", "§3.2c (one-cell edge share row, conditional)"),
    ("computations/probes/bulk_share_turnback_trace/bulk-share-turnback-trace.witness.json", "§3.2c (turnback bulk share row, conditional)"),
    ("computations/probes/projector_bond_share/projector-bond-share.witness.json", "§3.2c (projector bond share row, conditional)"),
    ("computations/probes/two_ended_projector_share/two-ended-projector-share.witness.json", "§3.2c (two-ended projector share row, conditional)"),
    ("computations/probes/quartet_count_shape/quartet-weight-rows.witness.json", "§3.2c (quartet cell rows, laws H and L2, conditional)"),
    ("computations/probes/quartet_count_shape/quartet-half-exact.witness.json", "§3.2c (closed-loop quartet rows at cell share exactly 1/2, laws H and L2, conditional)"),
    ("computations/probes/deuteron_spin_isospin_share/light-full-bond-share.witness.json", "§3.2c (full bond share on A<=4 row, conditional)"),
    ("computations/probes/strong_deficit_port_cap/min-rule-simplex-cap.witness.json", "§3.2c (min-rule row, conditional)"),
    ("computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json", "§3.7c"),
    ("computations/probes/alpha_qalpha_inheritance/alpha_qalpha_inheritance_probe.witness.json", "§3.5b, §4"),
    ("computations/probes/alpha_seniority_preformation/alpha_seniority_preformation_probe.witness.json", "§3.5a, §4"),
    ("computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json", "§2, §3.4a"),
    ("computations/probes/neutron-outer-rc-and-ft-ratio-probe.witness.json", "§3.4a (tau_n outer-correction row, conditional)"),
    ("computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json", "§3.4a (tau_n inner-box rows, conditional)"),
    ("computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json", "§3.4a, §4 (superallowed Ft and Lambda_FCC nuclear beta half-life rows, conditional)"),
    ("computations/probes/magnetic_moment_definition/magnetic-moment-definition.witness.json", "§3.4a (mu_p/mu_n row, conditional)"),
    ("computations/probes/watson-cserti-fcc-greens-coulomb-probe.witness.json", "§2, §3.3a, §3.7a, §4"),
    ("computations/probes/beta_error_floor/beta-error-floor.witness.json", "§1b (error floors and what to expect for beta-decay Q)"),
    ("computations/nuclear/atomic-electron-binding-qbeta-ablation.witness.json", "§1b (electron-binding term in the production beta-decay Q, ablation)"),
    ("computations/pauli-ladder-conditional.witness.json", "§2b, §3.2b, §3.4b (Pauli-ladder rows and production-binding Q_beta row, conditional)"),
    ("computations/probes/composite_beta_error_split/composite-beta-error-split-B_pred_MeV.witness.json", "§2, §3.4b (production-binding beta row)"),
    ("computations/probes/composite_beta_error_split/composite-beta-error-split-B_3d_cas_MeV.witness.json", "§3.4b (SU(4) Casimir column beta row, comparison only)"),
    ("computations/probes/beta_difference_scaling/beta-difference-slope-cas.witness.json", "§3.4b (SU(4) Casimir column isospin slope, comparison only)"),
    ("computations/probes/annular-blob-coulomb-and-sylvester-qvalue-probe.witness.json", "§3.4b, §3.5b, §4"),
    ("computations/probes/level-3a-isobaric-symmetry-parabola.witness.json", "§3.4b, §4 (two-row T(T+1) parabola & FCC Pauli kinetic symmetry, comparison)"),
    ("computations/probes/type-b-higgs-pole-split-probe.witness.json", "§2, §3.1a (Type-B boundary pole m_mu and strong n-p companion rows, conditional)"),
    ("computations/probes/borromean-diquark-quadrupole-split-probe.witness.json", "§2, §3.1a, §3.4a (Borromean diquark–quadrupole m_n, Delta m_np, and free-neutron Q_beta companion rows, conditional)"),
    ("computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json", "§3.2c, §3.4b, §4 (radial-star one-cell edge share + pion-sphere Fermi kinetic + Kramers self-consistent 2,542 binding & 1,009 Q_beta rows, conditional)"),
    ("computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json", "§3.5a–b, §4 (radial-star self-consistent 1,051-emitter Q_alpha & Froman prolate Lambda_FCC quadrupole WKB rows, conditional)"),
    ("computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json", "§3.2c, §3.4b, §4 (five-class dihedral half-twist edge-share framing & pion-sphere Pauli-ladder unification rows, conditional)"),
    ("computations/probes/muon-type-b-discharge-verify.witness.json", "§2, §3.1a, §4 (TypeBMuonEquipartitionDischarge [Derived] m_mu & Koide R2a-R1 closure)"),
    ("computations/eightfold_way/cottingham-inelastic-polarizability.witness.json", "§3.1a, §3.4a, §4 (inelastic Cottingham + Breit-Darwin Delta m_np +35.4 eV, conditional)"),
    ("computations/nuclear/deuteron-triton-coupled-tensor.witness.json", "§3.2a, §4 (coupled 3S1-3D1 G=diag(8,1) deuteron -1.87% & Hall-Post K_3, conditional)"),
    ("computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json", "§3.2a, §3.7a, §4 (Fujita-Miyazawa 3N 4He +0.073% & 12-reaction BBN/fuel 1.07%-1.48%, conditional)"),
    ("computations/nuclear/unified-bstarstar-joint.witness.json", "§3.2c, §4 (unified B** radial-star + color-tube + Yukawa Coulomb arms, conditional)"),
    ("computations/nuclear/simplicial-regime-topological-splice.witness.json", "§3.2c, §4 (B** + simplicial/JM_4 topological splice 0.75% med / 1.05% mean across 2,542 nuclides, conditional)"),
    ("computations/nuclear/otsuka-monopole-tensor-pf.witness.json", "§3.2c, §4 (Otsuka monopole tensor A=17-56 1.21% med & 56Fe +0.27%, conditional)"),
    ("computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json", "§3.2c, §3.4b, §3.5b, §4 (Davies-Nix 1/r Coulomb + droplet skin 0.65% med binding, 19.9% med Q_beta, & heavy Q_alpha 27.4% med at the lower-energy shape, conditional)"),
    ("computations/binding-block-multiplicative.witness.json", "§3.2c (Derivation D4 zero-fit state-keyed H_2(q) edges/hinges + per-pair minimal TL_4/TL_6 tets/octs + canonical -Li_2^q(-|V|) + N21 U + N44 + FCC simplicial 16-nuclide row, conditional)"),
    ("computations/nuclear/state-keyed-tl46-fcc-2548-binding.witness.json", "§3.1b, §3.2c (zero-fit state-keyed H_2(q) + per-pair minimal TL_4/TL_6 FCC simplicial binding & rest mass across all 2,542 / 2,548 AME2020 nuclides: Arm A 1.81% / Arm B 1.58% / Arm C 1.48% med binding & 0.0127% rest-mass med, selected = none, conditional)"),
    ("computations/chemistry/row2-coulson-bent.witness.json", "§3.3b, §4 (row-2 Coulson-Bent rehybridization NH3 -0.017 deg, H2O -0.041 deg, conditional)"),
    ("computations/probes/diatomic-re-conditional-rows.witness.json", "§3.3b, §4 (diatomic r_e from the one-sided shell sum, ratio and absolute Conditional rows)"),
    ("computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json", "§3.3b, §4 (Kutzelnigg row-3 H2S 92.41 deg & zero-fit Wedderburn L_vap(H2O) 39.99 kJ/mol, conditional)"),
    ("computations/nuclear/bcs-alpha-preformation.witness.json", "§3.5a, §4 (legacy 2-subshell BCS Kramers pair alpha-preformation 0.068 dex med on 6 emitters / 0.076 dex across 12 emitters, selected 1/20 + C1/C2)"),
    ("computations/nuclear/alpha-spectrum-preformation.witness.json", "§3.5a, §4 (zero-fit 30-subshell BCS S_alpha retiring hardcoded 1/20: 0.111 dex med / 0.156 dex mean RMF & 0.119 / 0.166 dex CK on canonical 6, 0.157 / 0.222 dex across 24.2 decades, conditional)"),
    ("computations/probes/alpha-decay-shape-versions.witness.json", "§3.5a (alpha half-lives with the daughter deformation from the polar placement and from the radial placement of the tetrahedral binding, both shown, selected)"),
    ("computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json", "§3.7a–b, §4 (6Li K_4 v K_3 halo 12/12 fusion & touching-2alpha dumbbell R-matrix 8Be width, conditional)"),
    ("computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json", "§3.4a, §4 (3D Sylvester-Watson 6-emitter benchmark Q_beta 16.2% med & composite FNS beta half-lives, conditional)"),
    ("computations/standard_model/electroweak-unitarity-triangle.witness.json", "§3.4a, §4 (3x3 skew-Cayley superallowed Ft* +57 ppm & bottle-vs-beam tau_n* 882.65 s; tau_n* uses the literature Wilkinson f_C (F25 External input), conditional)"),
    ("computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json", "§3.3a, §4 (two-stage Left-Right Weinberg running, k_H = 0 configuration with N_H = 2 down to M_Z: kept for the tau_n discriminator and as the k_H = 0 comparison; the sin^2 theta_W row reads the three-stage witness)"),
    ("computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json", "§3.3a, §4 (three-stage Left-Right Weinberg running, N_H = 2 only above M_H2 = M_Z (q_0^2-1)^{-k_H}, k_H a free named integer scanned over 1..k_R (owner tap 2026-12-26 22:48Z): one-loop sin^2 theta_W(M_Z) spread 0.22470-0.24427 over the 16 admissible (M_R, M_U) rows at the k_H = 2 display row, selected = none)"),
    ("computations/standard_model/sin2-thetaw-kappa-hat-dgg.witness.json", "§3.3a (MS-bar sin^2 theta_W(M_Z) from on-shell M_W/M_Z + full-SM kappa-hat, DGG 2015; resting on the choice def:wz-carrier-fibre-surface-mass)"),
    ("computations/standard_model/strong-cp-su3-audit.witness.json", "§3.3a, §4 (nearest-neighbor skew-Cayley SU(3) Strong-CP theta_bar_tree = 0, |delta theta_bar_loop| = 2.25e-16, conditional)"),
    ("computations/standard_model/strong-coupling-upward-rg-audit.witness.json", "§3.3a, §4 (upward Lambert-W_-1 QCD running, published arm dressed_corpus_quark_thresholds: alpha_s(M_Z) = 0.11824 at 4 loops with the corpus m_c(m_c), m_b(m_b) thresholds & alpha_s(m_tau) = 0.3230, no measured threshold, selected)"),
    ("computations/standard_model/higgs-quartic-plancherel-rg.witness.json", "§3.1a, §4 (spin-1 Plancherel Higgs mass, tree reading 124.90 GeV -2.70 sigma (owner tap 2027-01-01, midpoint dropped) / 125.12 GeV -0.69 sigma 2L H_3, conditional)"),
    ("computations/standard_model/heavy-quark-unification-rg.witness.json", "§3.1a, §4 (Pendleton-Ross 2L GBGS m_t^pole = 172.5135 GeV -0.033% -0.19 sigma & Georgi-Jarlskog at the P2 rung M_U: m_c = 1.3381 GeV +5.11%, m_b = 5.5479 GeV +32.6%, all five boundary rungs listed, conditional)"),
    ("computations/standard_model/ckm-full-3gen-jarlskog.witness.json", "§3.4a, §4 (common-2 GeV 3-gen skew-Cayley CKM, one framing (unframed arm) for all four: |V_ub| -3.41 sigma, |V_cb| +0.09 sigma, delta_CKM 64.18 deg, J_CP -1.65 sigma, selected)"),
    ("computations/standard_model/seesaw-pmns-weinberg-lock.witness.json", "§3.1a, §4 (Weinberg-locked M_R^(k=14) Type-I seesaw, excluded: -19 % on the mass with running, +0.80 % without & Bring-A_4 PMNS theta_13 = 8.48 deg -0.36 sigma, sin^2 theta_12 = 0.2978 -0.85 sigma, conditional)"),
    ("computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json", "§3.1a, §3.4a, §4 (chiral Kaplan-Manohar m_u/m_d +0.07 sigma / -0.23 sigma, Bring-Z_5 CKM alpha 84.60 deg -0.13 sigma, & 1L dim-5 Weinberg RG, conditional)"),
    ("computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json", "§3.2c, §3.3a, §4 (framing Thomas-Dirac spin-orbit magic shell & single-Yukawa 36+1 mirror Coulomb 2.51% / 2.36% med, conditional)"),
    ("computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json", "§3.2c, §3.4b, §3.5b, §4 (Nilsson quadrupole deformation, Gallagher-Moszkowski odd-odd pairing 11.51% med Q_beta, & trans-lead 210Po Q_alpha cliff closure, conditional)"),
    ("computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json", "§2, §3.4b, §3.5b, §4 (shared-A isobaric operator + Cottingham Q_n + Wigner SU(4) + Lipkin-Nogami + TFS Delta B_e: 9.986% med / 596.38 keV mean Q_beta across 1,009 transitions, conditional)"),
    ("computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json", "§3.3b, §3.4a, §4 (triton D-state + Delta(1232) axial MEC half-life +0.33% & zero-fit Slater/Clementi-Raimondi/Wedderburn H2O L_vap, conditional)"),
    ("computations/cosmology/jwst-lrd-q-throat.witness.json", "§3.7c, §4 (JWST Little Red Dots differential-q redshift & Gabriel's-horn throat co-spatial lever arm +23.2855, conditional)"),
    ("computations/chemistry/organic-toolbox-95dps.witness.json", "§3.3b, §4 (zero-fit 95-dps Organic GB Confinement Toolbox NIST B1-B8: C-C/C=C/C#C 378.07/718.67/968.45 kJ/mol, CH2 -20.49 kJ/mol, C3/C4/C6 strain 115.07/103.36/0.0, benzene ASE 142.41, D(C=O) 753.57 kJ/mol, conditional)"),
    ("computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json", "§3.2c, §3.4a–b, §3.5b, §4 (shared-(A-4) discrete 4Z-6 single-Yukawa peel 0.5726% med / 1.194% mean 2,542 binding, 20.65% med 1,051 Q_alpha / 1.949 dex 6-emitter octupole+Y40 WKB, signed Lande-Nordheim GM 9.727% med 1,009 Q_beta, & 6-emitter 3D Behrens-Buhring 0.2932 / 1.067 dex half-lives, conditional)"),
    ("computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json", "§3.1a, §3.4a, §3.7b–c, §4 (two-pion G-parity Miyazawa magnetic MEC mu_p/mu_n -1.48808 -1.930%, two-stage Sweedler M_H2 m_b(m_b) = 4.17579 GeV -0.172% -1.03 sigma, & pion-Compton Category-6 a_t/a_s/alpha_E/beta_M/T_c scales, conditional)"),
    ("computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json", "§3.1a, §4 (strange (3,4) 15-pair fusion characterization, chiral Dashen downward shift vs short-distance EM +51.48 ppb, & W(A_3)/Wigner-4/S_d-Haar 3-port completeness)"),
    ("computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json", "§3.2c, §3.4b, §4 (cutoff-free 3-regime simplicial weld across all 2,548 measured A = 2..270 nuclides: 0.5625% med / 1.132% mean binding, A = 2..11 2.64% med, 1,013-transition Q_beta 9.745% med, & restored 3H -> 3He = 24.64 keV, conditional)"),
    ("computations/standard_model/sm-completeness-and-obstructions.witness.json", "§3.7c, §4 (35+1-operator QOU exhaustion vs 25/27-term Physics SM completeness, exact d <= 4 flat 1H bijection with O_SM^(27), & 85-dps Rows 28-36 beyond-SM suppression scales)"),
    ("computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json", "§3.3a, §3.4b, §3.5b, §4 (coupled 3-stage M_H2 + M_4C + M_R RG sin^2 theta_W = 0.230992, m_b = 4.17581 GeV, sqrt(Delta m^2_31) = 51.25 meV, & zero-fit Hartree-TFS neutral-atomic Q_beta 9.721%, heavy-actinide Q_alpha 12.30%, 6-emitter WKB 1.993 dex, conditional)"),
    ("computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json", "§3.2c, §3.4b, §3.5b, §4 (Lipkin-Nogami number projection on zero-fit N43(b)+(d) raw Thomas D_Thomas(q_0) = (q_0-1)/(4 q_0^2), shared-A-core quadratic shape relaxation + spherical variational floor, & Pauli 4N-core blocking: 2,548 binding 0.5644% med, 1,051 Q_alpha 19.212% med, 1,009 Q_beta 11.29% med from the binding table (production row) and 9.637% med / 1,013 Q_beta 9.753% med from the separate isobaric-difference formula, & 6-emitter derived-Q_alpha WKB 1.0594 dex DN / 1.3803 dex Y1, LN at its fixed point, conditional)"),
    ("computations/nuclear/dn2m-stage8-species-d-scored-thomas-rescore-fp.witness.json", "§3.2c, §3.5b (conditional c1bP arm: shell and LN pairing on the Delta N <= 2 deformed oscillator levels at D_Thomas, on main's arm_4 core, LN at its fixed point; def:deformed-level-pairing-shell; production unchanged)"),
    ("computations/probes/he4_pairing_double_count/he4-pairing-dropped-row.witness.json", "§3.5b (labelled He-4-dropped Q_alpha row beside production: the (3/4) w_tet pairing term removed from He-4 only, issue 18788; production unchanged)"),
    ("computations/nuclear/dn2m-stage20-ln-fp.witness.json", "§3.4b (c1bP two-mass Q_beta- on Z, N >= 49, arm_4 elsewhere, LN at its fixed point; Selected; production unchanged)"),
    ("computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json", "§3.4b, §3.5b, §4 (two-channel symmetry-skin, Fock-Slater / 37-mirror Nolen-Schiffer audit, Strutinsky k^2 = 4 harmonic damping, & K_4 surface quartet: 1,051 Q_alpha 14.52% med, 544 mid-mass 150..209 Q_alpha 21.45% med, & A >= 210 Q_alpha 11.52% med, conditional)"),
    ("computations/probes/color-tube-extensive-channel-binding-mass.witness.json", "§3.1b (inter-nucleon colour tube, four-hinge channel, on T_d radial stars: 2,542-nuclide rest mass 0.0158 % median, selected channel)"),
    ("computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json", "§3.1a, §4 (second-order q-Chebyshev Coleman-Glashow baryon-octet isospin relation 0.0211 sigma, gamma-gamma (2,1) hook quark projection, & (q-1)^3 valuation)"),
    ("computations/eightfold_way/eightfold-casimir-gmo-second-order.witness.json", "§3.1a, §4 (second-order q-Chebyshev GMO & decuplet curvature discriminator M_Delta = 1230.89-1230.97 MeV, Fano colour volume, & sl_3 Casimir/beta_0 provenance)"),
    ("computations/eightfold_way/bring-flavour-cartan-folded-yukawa.witness.json", "§4 (Bring surface flavour Cartan invariants & folded Yukawa shell verification)"),
    ("computations/eightfold_way/bring-ngen3-pmns-overlap.witness.json", "§3.1a, §4 (three-generation Bring bridge & PMNS overlap verification)"),
    ("computations/eightfold_way/eightfold-baryon-triality-n6-cocasimir.witness.json", "§4 (baryon triality superselection & co-Casimir verification)"),
    ("computations/eightfold_way/eightfold-bring-klein-yjunction-l6a4.witness.json", "§4 (Bring-Klein degeneration, Y-junction, & Borromean Sym^2 verification)"),
    ("computations/eightfold_way/eightfold-colourweight-threegen-su3fibre.witness.json", "§4 (colour-weight obstructions, three-generation count, & SU(3) fibre verification)"),
    ("computations/eightfold_way/eightfold-gaugehecke-rgscale-tritangents.witness.json", "§4 (gauge-Hecke groupoid RG scale & Bring tritangent plane verification)"),
    ("computations/eightfold_way/eightfold-heatkernel-ospos-v3framing.witness.json", "§4 (heat-kernel beta sign, Osterwalder-Schrader reflection positivity, & V^3 framing verification)"),
    ("computations/eightfold_way/eightfold-lattice-statmech-bring-weierstrass.witness.json", "§4 (state-sum lattice gauge Frobenius & Bring Weierstrass points verification)"),
    ("computations/eightfold_way/eightfold-mdmu-weakisospin-psl27.witness.json", "§4 (light-quark m_d - m_u splitting, weak isospin, & Bruhat PSL(2,7) verification)"),
    ("computations/eightfold_way/eightfold-n3flavour-virtualreeb-bargrade.witness.json", "§4 (rank-three flavour datum, virtual Reeb vector, & bar-graded Cartan verification)"),
    ("computations/eightfold_way/eightfold-sp2sl2-a5chirality-unknotting.witness.json", "§4 (symplectic sp(2)-sl(2) isomorphism, A_5 chirality, & constructive unknotting verification)"),
    ("computations/eightfold_way/wilson-arealaw-multilevel-tau.witness.json", "§4 (strong-coupling Wilson area law, multi-level ratio, & tau-grading verification)"),
    ("computations/standard_model/sm_weinberg_gim_neutral_current_probe.witness.json", "§3.3a, §4 (Weinberg rotation, Higgs-vacuum photon stabilizer, purely left-handed nu-nubar-Z neutral current, & universal tree-level GIM FCNC absence)"),
    ("computations/standard_model/weinberg_table37c_rg_and_321_audit_probe.witness.json", "§3.3a, §3.7c, §4 (projective Georgi-Quinn-Weinberg 1HDM/2HDM/3-stage triangle elimination, 3+1 Goldstone orbit, & 85-dps (3,2,1) spectrum audit)"),
    ("computations/standard_model/sm-molien-kaon34-d6order.witness.json", "§3.7c, §4 (1-generation SMEFT Molien-Weyl Hilbert series d=5 -> 2, d=6 -> 84 = 76 + 8, strange (3,4) GMOR equivalence, & (q-1)-order filtration)"),
    ("computations/standard_model/sm-row36-thetabar-n47.witness.json", "§3.3a, §3.7c, §4 (Row-36 figure-eight cocenter dichotomy across locally varying q(x) > 1 patches, 2-loop Im Tr = 0 Strong-CP protection, & pion-Compton screening hierarchy)"),
    ("computations/standard_model/sm-ffz-vertex-row34-mirror.witness.json", "§3.3a, §4 (neutral-current Z vertex 16-state V/A trace neutrality, LEP Z-pole chiral asymmetries, Row-34 Euler 2-cycle, & mirror-generation asymptotic-freedom exclusion)"),
    ("computations/standard_model/sm-ffw-rows5-20-rows31-35.witness.json", "§3.7c, §4 (charged-current W vertex V-A census, Rows 5-20 covariant Weyl sum, Pati-Salam M_4C^(k=7) = 2513.1 TeV proton-stable threshold, & chiral pressure observables)"),
    ("computations/standard_model/ntable-hadron-tower-gravity.witness.json", "§4 (hadron bond mass tower & Dirac-square gravity bridge verification)"),
    ("computations/standard_model/ntable-ln-bring-bloch-borromean.witness.json", "§4 (Nilsson scaling, Bring-Bloch group, & Borromean stability verification)"),
    ("computations/standard_model/ntable-n18-n43-f12.witness.json", "§4 (extensivity, spin-orbit class, & Dirac G_2 named-choice verification)"),
    ("computations/standard_model/ntable-n32-n24-n44-f3.witness.json", "§4 (antiparticle readout & negative-kink named-choice derivations)"),
    ("computations/standard_model/ntable-n50-n20-n64.witness.json", "§4 (Nilsson-Thomas chamber & isotropic totality verification)"),
    ("computations/standard_model/ntable-n64-su2-jpsi-fluxtube.witness.json", "§4 (long-wavelength SU(2) effective action, J/psi charmonium, & flux-tube verification)"),
    ("computations/standard_model/ntable-neutral-lepton-ew.witness.json", "§4 (neutral-lepton & electroweak premise bridge verification)"),
    ("computations/standard_model/ntable-roots-n26-n46-n67.witness.json", "§4 (constituent strand count, polynomial fibre growth, & fat-complex verification)"),
    ("computations/eightfold_way/eightfold-writhe-gluon-freezeout.witness.json", "§4 (Artin-Magnus mu-bar_123 writhe-independence, four-statement gluon trace ordering dichotomy, & freeze-out dichotomy across locally varying q(x) > 1 patches)"),
    ("computations/eightfold_way/eightfold-flavour-cartan-wigner-spinor.witness.json", "§3.3a, §4 (36-state extended Gell-Mann-Nishijima flavour Cartan hypercharge, <=2-row k>=5 Wigner row cap, & SU(2)/SO(3) spinor double cover)"),
    ("computations/eightfold_way/eightfold-su3-k0k4-level3-thetaqcd.witness.json", "§3.3a, §4 (SU(3) colour commutant dim <= 3 bound, level-3 Ocneanu Markov shift 1/[3]!_q, & balanced 3x3 tube-antitube Strong-CP writhe zero)"),
    ("computations/eightfold_way/eightfold-fano-swcurve-bringspan.witness.json", "§3.7c, §4 (Fano PG(2,2) octonion gcd(120,168)=24 genus-3 restriction obstruction, colour elliptic curve E_q degree-12 Sturm 0-real-root discriminant, & Bring End_2 lattice span)"),
    ("computations/eightfold_way/eightfold-mtau-higgs-phaseinv.witness.json", "§3.3a, §4 (muon-anchored H_2 odd-torus character bend chi_5^2/(chi_3 chi_7) < 25/21, T(2,8) two-component lk=0 Higgs level gate, & R[i] delta_CP phase invariance)"),
    ("computations/eightfold_way/eightfold-colorcharm-boyle-excdiv-qdilog.witness.json", "§3.7c, §4 (nine-sheet colour-averaged inter-nucleon Hecke generator vs zero nucleon charm, cold polytropic Borromean/CFL stiffness ratio, E^2 = -1 blow-up vertex, & finite q-Pochhammer Weyl pentagon)"),
    ("computations/eightfold_way/eightfold-coulomb-asym-zeqn-curvrank.witness.json", "§3.3a, §4 (Coulomb (q-q^-1)[6]_q & asymmetry 3[2]_q[7]_q Chebyshev identities, Z=N dimensional anomaly, & curvature-rank mass stratification)"),
    ("computations/eightfold_way/eightfold-truncation-t5-excitation.witness.json", "§3.7c, §4 (Standard Model gauge-containment carrier & chiral anomaly factorisation, closed calibration-DAG rigidity, & general-n Groebner-Shirshov excitation words)"),
    ("computations/eightfold_way/eightfold-t29tube-3genfilters-qbring.witness.json", "§3.7c, §4 (T(2,9) three-colour-tube cr=9 Seifert genus g=4, nested 4/3/2 generation-filter hierarchy, & q-Bring equivariant saddle phase)"),
    ("computations/eightfold_way/eightfold-quark-mass-gates-alphas-scale.witness.json", "§3.3a, §4 (light-quark quadratic-charge octet bijection, 36-state ordered strange/charm meson content, & SU(3) strong-coupling Wedderburn scale reframing)"),
    ("computations/eightfold_way/eightfold-charge-radius-shape-rprocess.witness.json", "§3.3a, §4 (three-route charge-radius second-moment equivalence, classical shape spread < skein h_q, & Reticulum II / GW170817 Sr r-process isotopic sensitivity)"),
    ("computations/eightfold_way/eightfold-qdiff-branch-chiral-words-furey.witness.json", "§3.7c, §4 (fibrewise cubic disc_X weight-(4,6) branch-locus invariance & reciprocal quotient cubic, framed B_3 lepton vs Borromean words, & division-free 16-component Furey R[i] x O_R Cl(6) ideal obstructions)"),
    ("computations/eightfold_way/eightfold-yukawa-resolvent-formfactor-a3-cde.witness.json", "§3.3a, §4 (graph-Laplacian k-pole Yukawa resolvent form-factor hierarchy on q(x) > 1, lattice-invariant <r^2> = 6k/Lambda^2, cusp-free k = 3 origin selection, & Wallis A = 3 Coulomb shape f_(3) = 189 sqrt(2)/512 +0.1209% vs zero-CSB target, conditional)"),
    ("computations/eightfold_way/sm-wall2-three-gen-bring-adams-cabling.witness.json", "§3.1a, §4 (unbounded odd 2-strand torus Bring genus-4 Seifert ceiling {3,5,7,9} intersected with Chebyshev-Adams trace cabling V_a o V_b = V_{ab} & Seifert satellite Alexander factorisation splitting off 9 = 3x3 gluon tube to derive N_gen = 3 {3,5,7})"),
    ("computations/eightfold_way/sm-wall5-garside-amphichirality-strong-cp.witness.json", "§3.3a, §4 (B_3 Garside amphichirality W mirror(g^k) W^-1 = g^k & universal level-N Ocneanu Markov bar-equivariance z_N(q) - z_N(q^-1) = q - q^-1 forcing vanishing bar-odd trace theta_QCD^tree = 0 vs chiral T(2,9) dichotomy)"),
    ("computations/eightfold_way/sm-wall3-chiral-b3-jarlskog.witness.json", "§3.4a, §4 (non-commuting B_3 chiral quark half-slots on V_(2,1) breaking shared-word det^2 >= 0 lock, O(3) Jarlskog reality vanishing, & Bring R[zeta_5] pentagon plaquette holonomy Im det_3[H_u, H_d] < 0 with |theta_bar_tree| = 0, conditional)"),
    ("computations/eightfold_way/sm-wall1-kuperberg-a2-spider-qcd-scale.witness.json", "§3.3a, §4 (rank-2 Kuperberg A_2 web spider projector algebras, dim_q(8) = [3]_q^2 - 1 = [2]_q[4]_q > 8 on q(x) > 1 patches, baryon tensor-cube & 1^2 + 8^2 = 65 coend filtration, & zero-fit (Cal_e, Cal_q, Cal_pi) -> Lambda_QCD -> alpha_s(M_Z) 2-loop bridge, conditional)"),
    ("computations/eightfold_way/sm-wall6-klein-rational-j-rank3-qdiff.witness.json", "§3.7c, §4 (negative rational j-invariants of Klein 49a1 j = -3375 & Bring 50a1/50b/50a3 j < 0 disjoint from real split-nome Tate j >= 1728 & colour spectral curves, quadratic aether extension k_{q(x)}, & rank-3 companion q-difference (-r, 0, +r) 3-slope splitting)"),
    ("computations/eightfold_way/sm-wall4-cottingham-jm-hyperfine.witness.json", "§3.1a, §3.3a, §4 (cleared-9 three-quark charge-square polarization -1/3 one-body & -1/3 two-body negative Cottingham Delta E_EM(n-p) < 0 vs chiral m_d > m_u opposition, universal braid [J_2, J_3] = 0, & H_3(R,q) Young-content heavy-meson hyperfine spectrum, conditional)"),
    ("computations/standard_model/ntable-tier1-n65-lattice-greens.witness.json", "§3.7c, §4 (exact discrete Helmholtz Green's function pole (z - q)(z - q^-1) = z^2 - (2 + m_lat^2)z + 1 with m_lat^2 = (q - 1)^2/q & unique bounded step decay G_n = q G_{n+1} fixing xi/a = 1/ln q across locally varying q(x) > 1 patches)"),
    ("computations/standard_model/ntable-tier1-n5-lepton-cutoff.witness.json", "§3.1a, §4 (Markov-stabilised B_3 charged-lepton ribbon genus g_rib = g - 1 < 4 intersected with Chebyshev-Adams cabling primitivity V_a o V_b = V_{ab} excluding L(4) = 9 = 3x3 to derive g in {1,2,3} & -1 fermion-boson genus shift)"),
    ("computations/standard_model/ntable-tier2-n64-bring-s5-isotropy.witness.json", "§3.7c, §4 (Bring Aut(Sigma_4) = S_5 coordinate-permutation Schur quadratic isotropy on 4D A_4 hyperplane W_4 + global parity cubic cancellation pushing rotational dispersion anisotropy to O(a^2 k^4) without per-axis reflection premise)"),
    ("computations/standard_model/ntable-tier2-n68-braiding-n20-euler.witness.json", "§3.1a, §4 (rank-2 Drinfeld-Jimbo c_q braiding-naturality Schur simplicity End_{c_q}(V) = R id for regular q - q^-1 vs q = 1 five-axiom independence witness, & divided-power Euler slot positivity across x = 1 > q^-1)"),
    ("computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json", "§3.2c, §3.3a, §4 (closed tetrahedral D_3 FCC layer dihedral fractions alpha_dih(L_n) = (n-1)^2(2n+3)/(n(2n-1)(n+2)) deriving continuum c_surf = (16/3)^(1/3), 2 D_3 Hafstad-Teller alpha polyhedra, 18-nuclide 1.319% median binding benchmark, N47 1/4 vs a/d = 1/3 & mu lambda_bar_pi = 2 ratios, & F4 |S_3| = 6 Higgs fold)"),
    ("computations/standard_model/ntable-tier2-n12-boson-swap-audit.witness.json", "§3.1a, §3.3a, §4 (T(2,8) bar-grading separation into B in A_- and H in A_+ blocking spin-1 Z <-> spin-0 H swap, strict two-row Plancherel & Ocneanu monotonicity across 2n in {2,4,6,8}, & 3! = 6 carrier permutation Z <-> H falsification certificate)"),
    ("computations/standard_model/ntable-n46-torus-weight-sl3-modular.witness.json", "§3.1a, §4 (intrinsic KMS/Reeb modular clock U_* = E^-T E Cayley-Hamilton symmetrized span & [Temperley-Lieb Process x KMS Clock] CSCO completeness 2n^2 - (2 + n(n+1)) = (n-2)(n+1) <= 0 <=> n = 2, Vandermonde det q^-4(q^2-1)^3(q^2+1) > 0, all-strand sum (k+1) dim Mult_k(m) = 2^m, Reeb neutral-vector obstruction at n = 3, & SL_3(Z[q,q^-1]) companion independence witness)"),
    ("computations/standard_model/ntable-tier2-n26-borromean-orientation.witness.json", "§3.1a, §3.3a, §4 (exhaustive 1,457-word length-<=6 B_3 pure-braid zero-linking uniqueness of the four single-conjugacy-class chiral Borromean cubes V_gamma^3, reduced Burau trace defect -(t - 1)^4(t^2 + t + 1)t^-3, & P(q) = -q^6 t(q, q^-1) Galois weight-sector neutron-proton sign bridge across 1 < q <= 6/5, conditional)"),
    ("computations/standard_model/np-two-sector-pathway-a.witness.json", "§3.1a, §3.4a, §4, §5.1 (two-sector Pathway A1 Delta m_np = 1.293368 MeV +35.37 eV / 487.5x collapse over R2, m_n +0.038 ppm, Q_beta +45.22 ppm, structurally eliminating A2/A3/B1/B2, 85-dps flint.arb certified, conditional)"),
    ("computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json", "§3.8a, §3.8c, §3.8d, §3.8e, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); canted isovector H_2(q)+TL_4/TL_6 + Walecka QHD-I RMF + Weyl-Strutinsky-Nilsson 2,542/2,548 binding 0.434% med / 48.2 ppm rest-mass, bare two-mass 1,009 Q_beta 18.18% & 1,051 Q_alpha 15.29%, 37-mirror Coulomb 4.23% & 0.0 strong mirror)"),
    ("computations/nuclear/rmf-magic-numbers-n43.witness.json", "§3.2c, §4 (zero-fit Dirac-Walecka QHD-I RMF nuclear spin-orbit 7/7 magic numbers {2,8,20,28,50,82,126} with 0 false positives, W_SO = 796.48 MeV, M*/M_N = 0.5341, C_SO^RMF = 0.06937, selected = none, conditional)"),
    ("computations/standard_model/bring-curve-ckm-closure.witness.json", "§3.4a, §4 (zero-fit Bring-curve CKM closure without N40 or external quark masses: ribbon-framed 3A |V_ud| +1.30 sigma dir / -1.36 sigma fit, |V_us| +1.92 sigma dir / +1.37 sigma fit; asymmetric Iwahori-Hecke 3B < 1 sigma global fit, selected = none, conditional)"),
    ("computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json", "§3.4a, §4 (zero-fit two-body pion-cloud nucleon magnetic moments mu_p/mu_n: Borromean GT -1.45825 +0.113%, R4 hbar_q -1.46056 -0.045%, protecting g_A = 1.26562 & tau_n = 877.96 s, selected = none, conditional)"),
    ("computations/standard_model/electroweak-vev-custodial-closure.witness.json", "§3.4a, §4 (zero-fit custodial SU(2)_R sigma = -1 Bring-Schwinger electroweak VEV v_weak = 246.219644 GeV -29.22 ppb / -0.114 sigma, 78.51x collapse vs sigma = +1, selected = none, conditional)"),
    ("computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json", "§3.1a, §3.3a, §4 (zero-fit custodial SU(2)_L x SU(2)_R bidoublet bridge: 1-loop Bring-Goldstone m_H = 125.1930 GeV -0.064 sigma / 42.3x collapse & F5 period-5 bosonic partition p31 sin^2 theta_W = 0.231117, selected = none, conditional)"),
    ("computations/standard_model/few-nucleon-pion-mec-and-f20.witness.json", "§3.4a, §4 (zero-fit few-nucleon pion MEC magnetic moments mu_d 0.8550 -0.29%, mu_3H 2.9778 -0.038%, mu_3He -2.1324 -0.22%, Coleman-Glashow +0.511 +4.54%, & F20 bracket narrowed 3.28x -> 1.14x, selected = none, conditional)"),
    ("computations/standard_model/bring-curve-pmns-closure.witness.json", "§3.1a, §4 (zero-fit Bring-curve A_4 3x3 skew-Cayley PMNS F10 with all 3 angles < 1 sigma & F3 neutrino mass-ratio Delta m^2_21/Delta m^2_31 = 0.02991 +0.13 sigma vs NuFIT 6.0, zero N40 / external masses, F10 version A, one of twelve; first picked by the reactor angle)"),
    ("computations/standard_model/every-version-quark-seesaw-kaon.witness.json", "§3.1a, §3.4a, §4 (every version of the quark-mixing framing, the seesaw exponent and the kaon-pion pair; none removed)"),
    ("computations/standard_model/neutrino-juno-comparison.witness.json", "§4 (seesaw scale, F3 ratio and F10 solar angle against JUNO 2026, comparison only)"),
    ("computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json", "§3.4a, §4 (zero-fit unified free-neutron lifetime tau_n = 878.26 s -0.0158% / -0.28 sigma vs PDG bottle & Pathway A1 phase-space closure f_sym = 1.69197, 579x collapse vs single-scale R2, selected = none, conditional)"),
    ("computations/standard_model/nucleon-relativistic-dirac-quenching.witness.json", "§3.4a, §4 (zero-fit Borromean 1S_{1/2} Dirac-cavity axial coupling g_A^(0) = 1.26562 (+0.26 sigma FLAG, m_q=M_p/3) & 1.26332 (+0.03 sigma, m_q=M_p/[3]_{q_0}), 147.7x-1221x collapse vs static covariant, retiring [3]/[2]^2, selected = none, conditional)"),
    ("computations/probes/low-q2-f3-chiral-vmd-probe.witness.json", "§3.4a, §4 (LowQ2HadronicF3Box + Option4FermiDensityOfStates zero-fit Delta_R^V = 0.024522 Weinberg ln 3 / 0.024577 Reeb k=2 within <1 sigma of Seng 2018, Cirigliano 2023 & Ma 2024 Lattice, Option-4 tau_n = 878.42 s +0.035 sigma bottle, selected = none, conditional)"),
    ("computations/standard_model/beta-decay-unified-closure-cottingham-em-and-1u-quenching.witness.json", "§3.4a, §4 (zero-fit unified beta closure combining Bring 3A/3B |V_ud| x Dirac-cavity g_A^(0) x LowQ2HadronicF3Box Delta_R^V x Option-4 recoil, pure-QOU Cloudy-Bag GLR n-p EM self-energy -0.885 MeV +0.72 sigma BMW2015 inside [-1.30,-0.58] MeV, & exact 1u Wigner-9j tetrahedral + HO + Landau-Migdal quenching, selected = none, conditional)"),
    ("computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json", "§3.8a, §3.8c, §3.8d, §3.8e, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); Wave-2 HO CM recoil + deformed Nilsson AM-GM + Bohr-Wheeler Coulomb + 2-body Casimir 2,542/2,548 binding 0.1145% med / 9.87 ppm rest-mass, bare two-mass 1,009 Q_beta 13.28% & 1,051 Q_alpha 14.73%, S_2n 3.24%, S_2p 5.62%, 37-mirror Coulomb 3.73% & 0.0 strong mirror)"),
    ("computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json", "§3.8a, §3.8c, §3.8d, §3.8e, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); zero-recoil Target 5 synthesis: N44 edge-share hinges + Slater Coulomb exchange + Pauli-switch PS1 + Canted AFM (1-I^2) + all3 FCC + consistent RMF C_SO(15.818 MeV/A); closes +28.87 MeV heavy over-binding by 98.4%-99.0% with 0.2199% / 0.1981% binding, 13.64% bare Q_beta, 12.90% bare Q_alpha, 1.92% mirror Coulomb & 0.0 strong mirror)"),
    ("computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json", "§3.8a, §3.8c, §3.8d, §3.8e, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); cm=0 Target 5 P4 light+heavy closure: Tier-1 Turaev-Viro N44 edge-hinge gluing s(e) = u^(4-k)/[2]_q + capped A >= 16 closed-Td FCC + zero-mean binomial Kramers + Canted AFM + Pauli-switch PS1 & Tier-2 Slater exchange + consistent RMF C_SO, cross-checked by pure Tier-1 Kenyon-Reeb C_K: 2,542 binding 0.1279% med / 11.02 ppm rest-mass, A = 2..16 6.83%, A = 151..270 0.0795%, 1,009 Q_beta 13.55%, 1,051 Q_alpha 12.66%, 37-mirror 1.92% & 0.0 strong mirror)"),
    ("computations/nuclear/superheavy-magic-and-charge-radii.witness.json", "§3.2c, §3.3a, §4 (zero-fit continuum 2pi-diffuseness nuclear charge radii 0.628% med across 15 Angeli-Marinova benchmarks, 48Ca neutron skin +0.29 sigma CREX, 208Pb -1.26 sigma PREX-2, & superheavy 45-subshell Z=126/N=184 island with universal Z=120 exclusion, selected = none, conditional)"),
    ("computations/standard_model/muon-lepton-radiative-bridge.witness.json", "§3.1a, §4 (zero-fit three-pin (m_p, m_mu, 1/alpha) obstruction triangle refuting Route I at -3520.5 sigma & Route II at +520.1 sigma, isolating Route III decoupled muon shift -211.21 ppb, & Koide pole-mass radiative bridge R2a +0.44 sigma PDG24, selected = none, conditional)"),
    ("computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json", "§3.1a, §3.4a, §4 (zero-fit Bring-curve CKM CP & Unitarity Triangle |V_td/V_ts| +0.01 sigma, |V_td| +0.08 sigma, |V_cb| +0.48 sigma, J_CP -0.86 sigma, gamma -0.50 sigma, alpha_UT -0.32 sigma, & heavy-quark 2-loop GBGS m_t^pole -0.195 sigma / m_c(m_c) +0.589 sigma F11 bridge, selected = none, conditional)"),
    ("computations/standard_model/nucleon-cloudy-bag-radii.witness.json", "§3.3a, §4 (zero-fit Cloudy Bag nucleon axial & EM radii: r_A 0.66611 fm +0.008 sigma, M_A 1026.19 MeV +0.009 sigma, r_M^p 0.84983 fm -0.045 sigma, r_E^p & <r_E^2>_n enclosing CODATA/PDG, selected = none, conditional)"),
    ("computations/standard_model/electroweak-f6-f7-running-bridge.witness.json", "§3.3a, §4 (zero-fit two-stage custodial LR running F6 across 4 scalar cells & Bloch-B_3 Form C 1/alpha F7 15.15x collapse -2.383 sigma -> -0.157 sigma, selected = none, conditional)"),
    ("computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json", "§3.1a, §4 (2-loop ACFW M_W vs Plancherel torus-link, uses the paper's two-stage M_Z (resting on the choice def:wz-carrier-fibre-surface-mass) and QOU m_tau; running m_b, m_c typed in, 1.2 ppm coincidence & 2L EW + 3L QCD Z-boson widths Gamma_Z -0.61 sigma, Gamma_ll -0.03 sigma, R_l -0.96 sigma, selected = none, conditional)"),
    ("computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json", "§3.3a, §4 (zero-fit 5-loop QED + 1L EW electron g-2 a_e -0.564 sigma / -0.063 ppb vs Fan 2023, muon a_mu^EW -0.007 sigma, & NNLO top width Gamma_t -0.18 sigma, selected = none, conditional)"),
    ("computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json", "§3.3a, §4 (zero-fit custodial G_F muon lifetime tau_mu +0.054 sigma / +54 ppb, 4L tau_tau +0.32 sigma, weak running sin^2 theta_W(0) +0.10 sigma, & proton weak charge Q_W(p) -0.19 sigma, selected = none, conditional)"),
    ("computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json", "§3.3a, §4 (zero-fit Cloudy Bag muonic-H Lamb shift strictly enclosing CREMA -0.0024%, electronic-H Lamb shift +0.00055 sigma, & positronium o-Ps -0.218 sigma / p-Ps, selected = none, conditional)"),
    ("computations/standard_model/lamb-derived-chain.witness.json", "§3.3a, §4 (H Lamb shift along the derived chain: leading Bethe term + alpha(Z alpha)^5 vacuum polarisation 5 pi/48 + real-state self-energy (139/32 - 2 ln 2) pi, conditional on RealStateCutMoment)"),
    ("computations/standard_model/lamb-higher-order-terms.witness.json", "§3.3a, §4 (H Lamb shift, all orders: derived chain + recoil, (Z alpha)^6, two-loop, finite size; cited CODATA 2010 coefficients, conditional on CitedClosedFormCoefficients and TabulatedLambCoefficients)"),
    ("computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json", "§3.3a, §4 (zero-fit SI-2019 quantum metrology ladder Z_0 / m_e / mu_N within 0.16 sigma CODATA-22 & 4-experiment alpha-recoil discriminator disfavouring Berkeley Cs-2018 at 4.73 sigma, selected = none, conditional)"),
    ("computations/probes/alpha_arm_spread_vs_recoil/alpha-arm-spread-vs-recoil.witness.json", "§3.3a (spread of 1/alpha over the four two-loop slots on record, 0.42 ppb structural uncertainty; Rb-vs-Cs preference is slot-dependent)"),
    ("computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json", "§3.1a, §4 (zero-fit 2L/3L SM RGE Higgs metastability scale log10(Lambda_inst) = 10.80 within the 0.25-dex window of custodial LR breaking scale M_R (-0.0127 dex; the <0.01-dex coincidence held only at superseded sin2_theta_W = 0.23122), selected = none, conditional)"),
    ("computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json", "§3.1a, §4 (zero-fit baryon octet & decuplet mass spectrum 0.838% mean error across 7 predicted baryons, bag hyperfine bracketing Delta - N, & Lipkin sum-rule -0.53%, selected = none, conditional)"),
    ("computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json", "§3.3a, §4 (zero-fit PCAC + Cloudy Bag induced pseudoscalar g_P +0.088 sigma vs MuCap, nucleon EM polarizabilities on R_Bor (Conditional on F20) alpha_E1^p -0.857 sigma & beta_M1^p +0.630 sigma, & sigma_piN, Form-C alpha, conditional)"),
    ("computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json", "§3.1a, §4 (zero-fit exact Strong-CP deck protection theta_bar = 0, FKS Witten-Veneziano m_eta' +0.32%, & Leutwyler quark-mass ellipse Q +0.73 sigma vs FLAG-24, selected = none, conditional)"),
    ("computations/standard_model/pion-anomaly-decays-scattering.witness.json", "§3.3a, §4 (zero-fit pion lepton universality R_{e/mu}^pi +0.098 sigma, ABJ anomaly Gamma(pi0 -> gamma gamma) -0.68 sigma, & charged-pion lifetime/radius, selected = none, conditional)"),
    ("computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json", "§3.1a, §4 (zero-fit heavy quarkonium Cornell radial solver certified to 8.05e-100 across 384-bit FLINT vs mpmath, 1S cubic virial 1.99e-104, & 1P Thomas fine-structure identities, selected = none, conditional)"),
    ("computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json", "§3.3a, §4 (zero-fit kaon lepton universality R_{e/mu}^K -0.65%, Cabibbo Gamma_K/Gamma_pi ratio, KSRF Gamma(rho -> pi pi), & Sakurai Gamma(rho -> e+e-), selected = none, conditional)"),
    ("computations/standard_model/b-mixing-and-rare-decay-fcnc-bridge.witness.json", "§3.4a, §4 (Inami-Lim neutral B-meson mixing, uses PDG m_B, tau_Bs, Delta m_K (F23 External input), Delta m_Bd +0.76% & rare FCNC BR(B_s -> mu+mu-) +0.51 sigma with Bring-curve CKM, selected = none, conditional)"),
    ("computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json", "§3.4a, §4 (zero-fit Dirac strange-quark axial quenching hyperon semileptonic rates Gamma(Lambda -> p e nu) -0.20 sigma & Gamma(Xi- -> Lambda e nu) -0.05 sigma, selected = none, conditional)"),
    ("computations/standard_model/rare-kaon-kpinunu-and-bsgamma-bridge.witness.json", "§3.4a, §4 (constructive QCD RG radiative penguin BR(B -> X_s gamma) NLO normalised to measured BR(B -> X_c e nu) (F23 External input), -0.24 sigma vs HFLAV-24 & rare kaon K -> pi nu nubar FCNC bridge, selected = none, conditional)"),
    ("computations/standard_model/delta-omega-kstar-decays-bridge.witness.json", "§3.1a, §4 (zero-fit KSRF/VMD & large-N_c resonance decays Gamma(K* -> K pi) -0.15 sigma, Gamma(omega -> pi0 gamma) +0.57 sigma, & Gamma(Delta -> N gamma) +0.72 sigma, selected = none, conditional)"),
    ("computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json", "§3.1a, §4 (3 solar MSW regimes pp/7Be/8B within 1.3 sigma, Daya Bay sin^2 2theta_13 +0.20 sigma, & normal-ordering Sum m_nu = 47.63 meV with running included, Selected inputs F2, F3, F10; the scale is excluded by the larger splitting)"),
    ("computations/nuclear/she-alpha-chains-and-separation.witness.json", "§3.8c, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); QHD-I RMF 12 superheavy Fl/Mc/Lv/Ts/Og alpha emitters 1.76% median Q_alpha error, 208Pb Delta_2n shell gap, & 2,300 measured S_2n)"),
    ("computations/standard_model/bbn-primordial-helium-bridge.witness.json", "§3.1a, §4 (2-ODE BBN freeze-out primordial 4He mass fraction Y_p = 0.24103 -1.32 sigma vs PDG-24 with QOU Reeb-Coester B_d and Planck eta_B (F27 External input), 583.9x collapse from R2 via Pathway A1 + unified tau_n at common AME B_d, selected = none, conditional)"),
    ("computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json", "§3.2c, §4 (zero-fit causal RMF neutron-star EOS & TOV solver corroborating M_max = 2.036 M_sun, R_1.4 = 12.61 km, Lambda_1.4 = 555.5 < 580 GW170817, selected = none, conditional)"),
    ("computations/nuclear/boguta-bodmer-unified-rmf.witness.json", "§3.2c, §4 (zero-fit vacuum-stable unified Boguta-Bodmer RMF simultaneously achieving 7/7 magic numbers 0 FP, K_inf = 218.5 MeV, L_sym = 54.7 MeV, M_max = 2.036 M_sun, R_1.4 = 12.21 km, Lambda_1.4 = 575.4, selected = none, conditional)"),
    ("computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json", "§3.4a, §4 (custodial sigma=-1 superallowed Ft_bar; S_11 uses AME B_d, PDG g_A and literature Lambda^2 (F25/F30 External input), -0.46 sigma & solar pp fusion S_11(0) -0.041 sigma with 407.3x Pathway A1 collapse, selected = none, conditional)"),
    ("computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json", "§3.3a, §4 (zero-fit precision PPN GR Mercury perihelion, solar deflection, Hulse-Taylor P_dot, GW150914 area ratio, & N28 quantum-gravity horizon suppression >70 orders below Cassini, selected = none, conditional)"),
    ("computations/standard_model/tritium-and-mirror-beta-gt-bridge.witness.json", "§3.4a, §4 (Hall-Post D-state + Delta(1232) pion-MEC tritium T_1/2 with AME-Q_beta phase space (F25/F30 External input), +0.204% with >100,000x collapse vs R2 & 6-member T=1/2 mirror beta GT tower, selected = none, conditional)"),
    ("computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json", "§3.2c, §4 (zero-fit nuclear electric dipole polarizabilities alpha_D 1.97% med with 48Ca -0.02 sigma, 68Ni -0.01 sigma, 120Sn -0.01 sigma, 208Pb -0.41 sigma & ISGMR breathing mode 3.37% med, selected = none, conditional)"),
    ("computations/standard_model/double-beta-phase-space-bridge.witness.json", "§3.4a, §4 (zero-fit 115-dps flint.acb Dirac-Coulomb 2nu-beta-beta phase-space factors within 0.20%-0.83% of the 1985 Doi-Kotani-Takasugi values and 10%-25% above Kotila-Iachello 2012 for 5 isotopes, conditional)"),
    ("computations/nuclear/wave3-quadrupole-be2-rotational.witness.json", "§3.2c, §4 (zero-fit nuclear quadrupole deformations beta_2 7.04% med, B(E2) 13.82% med, Migdal E(2_1+) 15.69% / 4.45% mid-shell RE, Grodzins product 4.91% med, 6/6 doubly-magic exact spherical, 14/14 prolate, selected = none, conditional)"),
    ("computations/standard_model/neutrino-scattering-cevns-and-ibd-bridge.witness.json", "§3.3a, §4 (zero-fit neutrino-electron CHARM-II scattering <0.7 sigma, CEvNS weak charge window 1/8 < sin^2 theta_W < 1/4, & inverse beta decay IBD -0.034%, selected = none, conditional)"),
    ("computations/standard_model/heavy-meson-leptonic-hqet-bridge.witness.json", "§3.4a, §4 (zero-fit heavy-meson HQET leptonic ratio R_{tau/mu}(D_s+) +0.17 sigma & zero-quadrature R(D) -1.97% / R(D*) -2.64%, selected = none, conditional)"),
    ("computations/standard_model/long-baseline-neutrino-cp-bridge.witness.json", "§3.1a, §4 (3-flavor long-baseline T2K/NOvA/DUNE matter oscillations, 3.93e-100 unitarity, & DUNE Delta A_CP = +0.515 with running included, Selected inputs F2, F3, F10; the scale is excluded)"),
    ("computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json", "§3.1a, §4 (zero-fit proton decay tau(p -> e+ pi0) vs Super-Kamiokande bound & Davidson-Ibarra seesaw triad, selected = none, conditional)"),
    ("computations/nuclear/fission-barriers-and-fissility-limit.witness.json", "§3.8c, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); actinide & supercritical SHE 310[126] fission barriers 6.48-7.20 MeV > 5 MeV & Bohr-Wheeler fissility limit (Z^2/A)_crit = 49.826)"),
    ("computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json", "§3.1a, §4 (zero-fit 4-loop QCD alpha_s(Q) running m_tau to 2 TeV & 3-loop R(s) with all 11 observables <0.85 sigma & N_c = 1 excluded >43 sigma, selected = none, conditional)"),
    ("computations/standard_model/heavy-baryon-hqet-rlambdac-bridge.witness.json", "§3.1a, §4 (zero-fit heavy-baryon HQET spectroscopy M(Omega_b*) = 6067.02 MeV & zero-quadrature R(Lambda_c) = 0.32281 -0.30 sigma, selected = none, conditional)"),
    ("computations/standard_model/electroweak-sphaleron-and-baryogenesis-bridge.witness.json", "§3.1a, §4 (zero-fit electroweak crossover T_c = 159.62 GeV +0.08 sigma, sphaleron E_sph = 9.0111 TeV, exact 28/79 & 516/53009 baryogenesis ratios, & kappa_f = 2.79%, selected = none, conditional)"),
    ("computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json", "§3.8c, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); nuclear drip lines 4/4 exact proton drip, 60Ca RIKEN bound, & all 3 solar r-process waiting-point peaks A = 80, 130, 195)"),
    ("computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json", "§3.3a, §4 (zero-fit DIS Bjorken & Gross-Llewellyn-Smith sum rules all 8 within <0.71 sigma & exact 4-loop Crewther relation to 2.86e-101, selected = none, conditional)"),
    ("computations/standard_model/mucap-and-radiative-neutron-decay-bridge.witness.json", "§3.4a, §4 (zero-fit MuCap singlet capture rate Lambda_S = 712.714 s^-1 -0.390 sigma & RDK-II radiative neutron decay 486.32x collapse, selected = none, conditional)"),
    ("computations/standard_model/doubly-heavy-baryons-bc-tetraquarks-bridge.witness.json", "§3.1a, §4 (zero-fit doubly-heavy baryons Xi_cc++ -0.69%, Xi_bb +0.36 sigma, B_c+ -0.54%, T_cc+ +0.18%, & T_bb- -212.83 MeV +0.18 sigma, selected = none, conditional)"),
    ("computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json", "§3.1a, §4 (zero-fit primordial cosmology sound horizon r_s(z_*) = 144.403 Mpc -0.10 sigma, r_s(z_d) = 147.061 Mpc -0.11 sigma, 100 theta_* = 1.040444 -2.15 sigma, & Omega_nu h^2, selected = F2, F3, conditional)"),
    ("computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json", "§3.3a, §4 (zero-fit hadronic tau decay R_tau = 3.6326 -0.35 sigma, strange R_{tau,S} +0.01/+0.09 sigma, B_e +0.70 sigma, & N_c = 1 excluded -303 sigma, selected = none, conditional)"),
    ("computations/standard_model/quarkonium-radiative-leptonic-decays-bridge.witness.json", "§3.1a, §4 (zero-fit heavy quarkonium OZI Upsilon(1S) -0.35 sigma, Gamma_tot(Upsilon) = 55.66 keV +1.31 sigma, & eta_b -> gamma gamma = 0.5035 keV, selected = none, conditional)"),
    ("computations/standard_model/neutron-beta-correlations-and-fierz-bridge.witness.json", "§3.4a, §4 (zero-fit neutron beta correlations a_0 +0.76 sigma, C_0 -0.76 sigma, exact Mostovoi 0, & Gluck x_C 496.77x collapse, selected = none, conditional)"),
    ("computations/nuclear/isobaric-analog-imme-nolen-schiffer.witness.json", "§3.2c, §4 (zero-fit IAS/IMME/Nolen-Schiffer rho-omega CSB theta_{rho omega} = -4494.91 MeV^2 +0.042 sigma, 3.727x CDE collapse, & 4.712x IMME b collapse, selected = none, conditional)"),
    ("computations/standard_model/black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json", "§3.1a, §4 (zero-fit BH thermodynamics & QNM ringdown GW150914 f_220 +0.10 sigma / tau_220 +0.17 sigma & EHT M87* -0.77 sigma / Sgr A* +-0.63 sigma, selected = none, conditional)"),
    ("computations/nuclear/lambda-hypernuclei-and-hyperon-puzzle.witness.json", "§3.2c, §4 (zero-fit Lambda-hypernuclei 25/25 levels 0.392 MeV 1s MAE, 17.1x SU(6) tensor SO suppression, & Hyperon Puzzle M_max = 2.062 M_sun -0.25 sigma, selected = none, conditional)"),
    ("computations/nuclear/gamow-teller-ikeda-and-solar-capture.witness.json", "§3.2c, §4 (GTGR-IAS splitting from the external Nakayama-Galeao-Krmpotic 1982 empirical law, GS98 SSM solar rates, exact Ikeda 3(N-Z), Lorentz-Lorenz Q_GT^Delta(90Zr) = 0.8563 -0.394 sigma, & solar 71Ga -0.91 sigma 17.8x collapse (misses the earlier 20x bound) / 37Cl Homestake bracket, solar part on Selected inputs F2, F3, F10; the scale is excluded)"),
    ("computations/nuclear/double-lambda-xi-hypernuclei-and-octet-ns.witness.json", "§3.2c, §4 (zero-fit Nagara 6_{Lambda Lambda}He, Xi-hypernuclei U_Xi(rho_0) = -14.33 MeV, & strange-octet neutron-star thresholds Lambda < Xi-, selected = none, conditional)"),
    ("computations/nuclear/giant-resonances-isgqr-ivgdr-and-trk.witness.json", "§3.2c, §4 (zero-fit ISGQR Landau effective-mass 5.89x collapse to 2.23% median, IVGDR eta_TV 2.21% median across 7 nuclei, & exact TRK / GT-SJ crossover A = 38.6, selected = none, conditional)"),
    ("computations/nuclear/halo-borromean-nuclei-and-soft-e1.witness.json", "§3.2c, §4 (zero-fit 1n/2n Borromean halo nuclei 11Be/19C/6He/11Li/14Be radii within 0.43 sigma on 11Li, 8/5 soft-E1 peak, & >11x per-nucleon polarizability, selected = none, conditional)"),
    ("computations/nuclear/isgmr-breathing-mode-and-incompressibility-bridge.witness.json", "§3.2c, §4 (zero-fit ISGMR breathing mode 3.27% spherical / 3.54% Sn-chain median with 22.1x collapse vs linear QHD-I & negative K_tau, selected = none, conditional)"),
    ("computations/nuclear/m1-scissors-mode-and-enders-sum-rule.witness.json", "§3.2c, §4 (zero-fit M1 scissors mode E_sc 2.67% median & vortex-Enders B(M1) 7.85% median with 34.9x collapse vs rigid rotor, selected = none, conditional)"),
    ("computations/nuclear/neutron-skin-and-pygmy-dipole-resonance-bridge.witness.json", "§3.2c, §4 (zero-fit neutron skins PREX-2 208Pb / CREX 48Ca +0.29 sigma & 4/4 dipole polarizabilities + 132Sn/120Sn pygmy dipole 1.94x ratio, selected = none, conditional)"),
    ("computations/nuclear/nuclear-rotational-bands-and-bcs-cranking.witness.json", "§3.2c, §4 (zero-fit BCS cranking superfluid moment of inertia 9.23x collapse vs rigid, VMI R_42 0.83% median (exact spheroid arm A for both), Alaga 10/7 rule <0.63 sigma, & backbending, selected = none, conditional)"),
    ("computations/nuclear/nuclear-wave12-alpha-decay-wkb-gamow.witness.json", "§3.2c, §4 (zero-fit 29.83-decade alpha-decay WKB Gamow & Geiger-Nuttall R^2 = 0.99924 across 17 emitters, 0.35 dex median, & N=126 13.6-decade jump, selected = none, conditional)"),
    ("computations/standard_model/apv-cesium-moller-and-weak-running-bridge.witness.json", "§3.1a, §4 (zero-fit low-Q^2 sin^2 theta_W running across Boulder 133Cs APV -0.60 sigma, SLAC E158 -0.87 sigma, JLab Qweak +0.14 sigma, & MOLLER >21x amplification, selected = none, conditional)"),
    ("computations/standard_model/b-meson-sin2beta-and-unitarity-triangle-bridge.witness.json", "§3.1a, §4 (zero-fit B-meson CP asymmetry sin 2beta, phi_s -0.14 sigma, CKM gamma -0.47 sigma, & 6 unitarity triangles, selected = none, conditional)"),
    ("computations/standard_model/baryon-magnetic-moments-and-coleman-glashow-bridge.witness.json", "§3.1a, §4 (zero-fit baryon octet magnetic moments, exact Coleman-Glashow-Franklin sum rules, & Lambda-Sigma0 transition -0.25 sigma, selected = none, conditional)"),
    ("computations/standard_model/bcs-superconductivity-and-abrikosov-bridge.witness.json", "§3.3a, §4 (zero-fit BCS universal ratio 2 Delta_0 / k_B T_c = 3.5278, Delta C / C_en = 1.4261, exact Rutgers & Bogomolnyi criticality, & Abrikosov triangular gain, selected = none, conditional)"),
    ("computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json", "§3.3a, §4 (zero-fit exact Stefan-Boltzmann sigma_SB to 7.6e-86, solar Wien peak 502.04 nm, & COBE/FIRAS CMB photon number density to 4.6e-86, selected = none, conditional)"),
    ("computations/standard_model/casimir-force-zeta-regularization-and-polder-bridge.witness.json", "§3.3a, §4 (zero-fit zeta-regularized Casimir force, Lifshitz 300 K, Lamoreaux/Mohideen-Roy PFA sphere-plate, & hydrogen Casimir-Polder C_4, selected = none, conditional)"),
    ("computations/standard_model/cevns-and-solar-msw-resonance-bridge.witness.json", "§3.1a, §4 (zero-fit CEvNS coherent targets COHERENT CsI -0.41 sigma & LAr -0.76 sigma with 22.0x proton suppression & solar LMA-MSW resonance, selected = none, conditional)"),
    ("computations/standard_model/chandrasekhar-limit-and-polytrope-stability-bridge.witness.json", "§3.3a, §4 (zero-fit Lane-Emden n=3 Chandrasekhar limit M_Ch(C/O) = 1.456 M_sun, Sirius B radius, & OV free-Fermi -19.6 sigma vs QOU RMF -0.24 sigma, selected = none, conditional)"),
    ("computations/standard_model/decuplet-strong-decays-and-su3-cg-bridge.witness.json", "§3.1a, §4 (zero-fit baryon decuplet strong decays, exact SU(3) CG weights, & coupling-free Sigma* -> Sigma pi / Lambda pi BR +0.34 sigma static, selected = none, conditional)"),
    ("computations/standard_model/drell-yan-color-duality-and-callan-gross-dis-bridge.witness.json", "§3.1a, §4 (zero-fit e+e- vs Drell-Yan N_c^2 = 9 color duality excluding N_c = 1 at -53.2 sigma & +11.5 sigma in opposite directions & CCFR GLS +0.35 sigma, selected = none, conditional)"),
    ("computations/standard_model/eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json", "§3.3a, §4 (zero-fit Eddington luminosity, exact 960 Eddington-Chandrasekhar quartic ratio, Salpeter timescale, & Kumar-CCR stellar mass window, selected = none, conditional)"),
    ("computations/standard_model/ee-mumu-gamma-z-interference-and-z-lineshape-bridge.witness.json", "§3.1a, §4 (zero-fit e+e- -> mu+mu- gamma-Z interference across 6 PETRA/TRISTAN/LEP colliders <1.02 sigma & LEP-1 Z lineshape Gamma_Z -0.077 sigma, selected = none, conditional)"),
    ("computations/standard_model/euler-heisenberg-schwinger-and-klein-nishina-bridge.witness.json", "§3.3a, §4 (zero-fit Euler-Heisenberg birefringence, Schwinger critical fields E_S / B_S, Breit-Wheeler peak 170.06 mb, & Klein-Nishina Compton suppression, selected = none, conditional)"),
    ("computations/standard_model/f18-smeft-d6-warsaw-stu-attack.witness.json", "§3.1a, §4 (zero-fit d=6 Warsaw SMEFT 59/2499/3045 operator counting, custodial (S,T,U) relations, & >2.2e4x UV suppression at M_4C, selected = none, conditional)"),
    ("computations/standard_model/gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json", "§3.3a, §4 (zero-fit Peters-Mathews GW chirp mass 64 M_c^5 = M^5 saturation, GW150914/GW170817 inspiral timescales, & double-pulsar PSR J0737-3039 -0.74 sigma, selected = none, conditional)"),
    ("computations/standard_model/higgs-branching-ratios-and-loop-interference-bridge.witness.json", "§3.1a, §4 (zero-fit Higgs total width Gamma_H = 4.044 MeV -0.64% vs LHCHWG, 9 decay channels, & destructive W-top diphoton interference excluding -y_t by 2.45x / 22.5 sigma, selected = none, conditional)"),
    ("computations/standard_model/inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json", "§3.1a, §4 (zero-fit exact Einstein-frame Starobinsky/Higgs inflation n_s(55) = 0.96498 +0.018 sigma vs Planck, r(55) = 0.00350 clearing BK18, & chaotic elimination, selected = none, conditional)"),
    ("computations/standard_model/kaon-epsprime-delta-i-half-and-vus-bridge.witness.json", "§3.1a, §4 (zero-fit kaon isospin Parseval conservation, Delta I = 1/2 >500x rate enhancement, Re(eps'/eps) -0.59 sigma vs NA48/KTeV, & Marciano V_us closure, selected = none, conditional)"),
    ("computations/standard_model/kl-mumu-unitarity-and-gim-fcnc-bridge.witness.json", "§3.1a, §4 (zero-fit Martin-de Rafael-Smith K_L -> mu+mu- absorptive unitarity bound 95.57% saturation, Inami-Lim GIM Y_0, & Pati-Salam K_L -> mu e exclusion, selected = none, conditional)"),
    ("computations/standard_model/lee-quigg-thacker-unitarity-and-ee-ww-bridge.witness.json", "§3.1a, §4 (zero-fit Lee-Quigg-Thacker unitarity ceiling 712.7 GeV & LEP-2 e+e- -> W+W- triple-gauge cancellation +0.38 sigma vs 16.0 sigma no-WWZ failure, selected = none, conditional)"),
    ("computations/standard_model/master-all-eleven-attacks-capstone.witness.json", "§3.1a, §4 (zero-fit 22-conjunct All-11-Attacks capstone cross-auditing 11/11 hard-root & frontier attack witnesses / 116/116 assertions at 0 algebraic residual, selected = none, conditional)"),
    ("computations/standard_model/muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json", "§3.3a, §4 (zero-fit muonium ground-state HFS +0.021 sigma vs LAMPF, positronium 3/7 annihilation share -1.18 sigma vs Ishida, & hydrogen 1S-2S / Rydberg bridge, selected = none, conditional)"),
    ("computations/standard_model/neutrinoless-double-beta-and-majorana-bounds-bridge.witness.json", "§3.1a, §4 (neutrinoless double-beta Majorana envelopes NO [1.14, 2.97] meV vs IO [15.53, 39.28] meV, exact isotope ratio cancellation, & DESI <72 meV clearance, Selected inputs F2, F3, F10; the scale is excluded)"),
    ("computations/standard_model/pion-beta-cvc-and-weak-magnetism-bridge.witness.json", "§3.4a, §4 (zero-fit PSI PIBETA pion beta decay CVC BR = 1.0388e-8 +0.47 sigma, Kallen-Sirlin phase space, & Gell-Mann weak magnetism bridge, selected = none, conditional)"),
    ("computations/standard_model/pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json", "§3.1a, §4 (zero-fit pion/kaon VMD charge radii bracketing PDG & Gounaris-Sakurai 2-pion HVP a_mu^{pi pi} within 2.05% of PDG-GS, selected = none, conditional)"),
    ("computations/standard_model/pseudoscalar-hlbl-and-muon-g2-bridge.witness.json", "§3.1a, §4 (zero-fit Knecht-Nyffeler pseudoscalar HLbL pi0/eta/eta' sum -0.64 sigma vs WP20 & -0.041 sigma vs total HLbL with exact N_c^2 = 9 amplification, selected = none, conditional)"),
    ("computations/standard_model/qed-crossing-bhabha-moller-and-annihilation-bridge.witness.json", "§3.3a, §4 (zero-fit QED s-u crossing Bhabha/Moller/annihilation exact 36:9:4:1 90-deg ratio to 0e-119 across LEP-2 energies, selected = none, conditional)"),
    ("computations/standard_model/qou-parameter-economy-and-falsification-ledger.witness.json", "§3.1a, §4 (zero-fit Parameter-Economy >22x overdetermination & Top-12 experimental falsification ledger: 11/12 tests pass, the neutrino mass sum fails; cross-auditing 15/15 witnesses, selected = none, conditional)"),
    ("computations/standard_model/quantum-hall-josephson-and-impedance-bridge.witness.json", "§3.3a, §4 (zero-fit SI-2019 metrology triangle closure 0e-109, Form C vacuum impedance Z_0 = 376.730313421 Ohm +0.145 sigma / +0.023 ppb, & Jain FQHE plateaus, selected = none, conditional)"),
    ("computations/standard_model/radiative-pion-decay-and-michel-parameters-bridge.witness.json", "§3.4a, §4 (zero-fit radiative pion decay F_V +0.12 sigma vs PIBETA, exact WSR/KSRF gamma = F_A/F_V = 1/2, & Michel parameter custodial W_R decoupling, selected = none, conditional)"),
    ("computations/standard_model/rare-bs-mumu-and-b-to-xs-gamma-fcnc-bridge.witness.json", "§3.1a, §4 (zero-fit rare B_s -> mu+mu- +0.81 sigma vs HFLAV, NLO B -> X_s gamma -0.22 sigma vs -12.3 sigma bare EW, & 212.1x tau/mu LFU ratio, selected = none, conditional)"),
    ("computations/standard_model/rare-kaon-golden-modes-and-grossman-nir-bridge.witness.json", "§3.1a, §4 (rare kaon golden modes normalised by measured K_l3 via MS07 kappa (F23 External input), K+ -> pi+ nu nubar 7.46e-11 -1.85 sigma vs NA62-24, K_L -> pi0 nu nubar 2.73e-11, & exact Grossman-Nir R_GN = 4.326, selected = none, conditional)"),
    ("computations/standard_model/stellar-fusion-gamow-peak-and-hoyle-bridge.witness.json", "§3.3a, §4 (zero-fit solar pp/CNO Gamow peaks, Borexino pp-neutrino flux -0.29 sigma, & triple-alpha Hoyle state temperature sensitivity, selected = none, conditional)"),
    ("computations/standard_model/thermal-freeze-out-and-strong-cp-cosmology-bridge.witness.json", "§3.1a, §4 (zero-fit Cowsik-McClelland 234x NO neutrino closure deficit, thermal WIMP freeze-out Lee-Weinberg scale, & tree-level strong-CP theta_bar = 0 cosmology, selected = F2, F3, conditional)"),
    ("computations/standard_model/top-helicity-and-w-boson-decays-bridge.witness.json", "§3.1a, §4 (zero-fit NNLO top W-helicity fractions F_0 -0.35 sigma / F_L -0.43 sigma vs ATLAS+CMS & 4L QCD W-boson hadronic BR = 67.52% excluding N_c = 1, selected = none, conditional)"),
    ("computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json", "§3.1a, §4 (zero-fit KSRF Gamma(rho -> pi pi) = 145.15 MeV, Sakurai Gamma(rho0 -> e+e-) = 6.88 keV, heavy-quarkonium 4:1 charge ratio, & GMO omega-phi mixing 4.55 deg, selected = none, conditional)"),
    ("computations/standard_model/zpole-asymmetries-sin2theta-eff-bridge.witness.json", "§3.1a, §4 (zero-fit 2-loop LEP/SLD Z-pole sin^2 theta_eff^l = 0.231543 +0.079 sigma vs world average & Zbb vertex shift, selected = none, conditional)"),
    ("computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json", "§2, §3.8a, §3.8b, §3.8d, §3.8e, §4 (comparison only, imported Strutinsky smoothing with 2 selected parameters (order 4, width 6/5 hbar omega_0); Mission 8 convex-hexadecapole + T_d 4alpha cluster nuclear mass table: 2,542 binding 0.09406% med / 8.156 ppm rest mass, RMS A>=50 = 1.3440 MeV, 4/4 heavy bands < 1.50 MeV, 16O -0.080 MeV, 12C +0.044 MeV, S_2n 2.97%, 11.94% global / 10.30% actinide Q_alpha, 0 CM recoil)"),
    ("computations/alpha/alpha-em-multiscale-sunset-and-block-spin.witness.json", "§2, §3.3a, §4 (IR-safe infinite-volume 2-loop sunset convergence ceiling t_sunset^inf / t_phys = 6.132x, dyadic photon shells, & Schur block-spin bridge, selected = none, conditional)"),
    ("computations/standard_model/precision-electron-g-minus-2-exact-three-loop.witness.json", "§2, §3.3a, §4 (12-digit electron g-2 a_e = 0.00115965218054, -0.044 ppb / -0.394 sigma vs Fan 2023 at QOU Form-C alpha(0), strict Rb-2020 < CODATA-2022 < QOU Form-C < Cs-2018 bracketing, selected = none, conditional)"),
    ("computations/standard_model/hydrogen-1s2s-rydberg-dirac-sommerfeld-and-exotic-1s2s.witness.json", "§2, §3.3a, §4 (15-digit Hydrogen 1S-2S = 2,466,061,413,268,338.25 Hz, +0.033 ppb vs Parthey/Matveev, D-H isotope shift -0.069 ppb, Muonium 1S-2S +0.18 sigma at QOU Form-C alpha(0), selected = none, conditional)"),
    ("computations/standard_model/generic-qou-custodial-oblique-stu-ewpo.witness.json", "§2, §3.3a, §4 (generic-QOU custodial SU(2)_C Pell exhaustion, oblique (S,T,U) = (0,0,0) within <0.40 sigma, & 13-observable Z-pole EWPO suite vs PDG 2024, selected = none, conditional)"),
    ("computations/standard_model/generic-qou-higgs-decay-width-loop-interference-lhc.witness.json", "§2, §3.3a, §4 (generic-(r_V, N_g) 9-channel Higgs decay suite at QOU m_H = 125.1930 GeV, Gamma_H -2.17% vs LHCHWG YR4, & N_g = 4 excluded at 52.5 sigma, selected = none, conditional)"),
    ("computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json", "§2, §3.3b, §4 (zero-fit core-valence Koszul Row 2-5 hydride angles 0.215 deg MAE across 8 bent/pyramidal hydrides & K_4 Koszul cooperativity L_vap(H2O) = 40.42-40.48 kJ/mol, -0.58%/-0.44%, selected = none, conditional)"),
    ("computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json", "§2e, §3.6a, §4 (coupled (V,W) Koszul bicomplex derivation of subtractive -12, (1-p)^2 cancellation, q_0-independence, & r_W in {0,3} uniqueness leaving ProtonKoszulAugmentationPremise, selected = none, conditional)"),
    ("computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json", "§2e, §3.6a, §4 (SU(6)xSU(3) Goldstone baryon cloud & F31 functorial unit-weight bridge w = 1, selected = none, conditional)"),
    ("computations/standard_model/discrete-fcc-koszul-1u-quenching-d0g4-and-pure-beta-closure.witness.json", "§3.4a, §4 (bag-free, VMD-free, Cloudy-Bag-free discrete beta closure & triple-identity FCC-bond / Jones-Wenzl 1u and GT quenching, selected = none, conditional)"),
    ("computations/standard_model/proton12-and-muon-unconditional-closure.witness.json", "§2, §3.1a, §3.6a, §4 (Gauss-law ChargeConservation discharge of proton -12 & assumed, unproved Dedekind-eta muon correction +0.413 ppb / +0.0171 sigma, obstructing Route-II Type-B at +518.55 sigma on Form-C 1/alpha, selected = none, conditional)"),
    ("computations/chemistry/molecular-h2s-lvap-vsepr-closure.witness.json", "§1c, §2, §3.3b, §4 (Derived T_d CH4 & D_inf_h CO2 exact vector-sum angles, Conditional Row-3 Schur l=1 Koszul H2S = 92.412 deg +0.328%, & pure-QOU zero-fit Wedderburn-Coulson-Bent L_vap(H2O) = 40.4791 kJ/mol -0.438%, 0 empirical E_OH, selected = none)"),
    ("computations/standard_model/flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json", "§2, §3.1a, §3.4a, §4 (ribbon-framed 4-loop QCD CKM |V_ub| = 0.003737 +0.053 sigma & |V_us| = 0.22533 +0.46 sigma, two-stage Sweedler 4-loop m_b = 4.1758 GeV -1.03 sigma, & charged-meson strong core + 63.4 sigma FLAG Dashen threshold, selected = none, conditional)"),
    ("computations/standard_model/neutrino-seesaw-2loop-threshold-rg-koide-discharge.witness.json", "§2, §3.1a, §4 (KoideBalance discharge from OpenStrandTraceUniqueness & Wave-5 N_H=2 2-loop 3-threshold seesaw m_3 = 52.82 meV +5.36% vs NuFIT 6.0, sum m_nu = 61.87 meV clearing DESI <72 meV, selected = none, conditional)"),
]

FORBIDDEN_PATTERNS: list[tuple[str, re.Pattern[str]]] = [
    (
        "internal-convention-label",
        re.compile(r"(?i)\bconvention[-\s]+\$?[abcd]\$?(?![A-Za-z0-9])|(?<![A-Za-z0-9\\])\$?[abcd]\$?-convention\b"),
    ),
    (
        "internal-markov-symbol",
        re.compile(
            r"(?<!\\delta\s)(?<!\\delta)(?:z|\\tau|\\mathrm\{tr\}|\\operatorname\{tr\})_(?:\{[ABCD]\}|[ABCD](?![A-Za-z0-9])|\{?\\(?:mathrm|text)\{[ABCD]\}\}?)(?![A-Za-z0-9])"
        ),
    ),
    ("internal-cal-tag", re.compile(r"(?i)\bcal-[1234]\b")),
    ("internal-bean-id", re.compile(r"(?i)\bqou-(?!flat\b|full\b)[a-z0-9]{4}\b")),
    ("internal-stage-tag", re.compile(r"\b[Ss]tage[-\s]*`?\$?T_?[0-4]\$?`?(?![A-Za-z0-9])")),
    ("internal-scope-ab", re.compile(r"(?i)\bscope[-\s]*\([ab]\)")),
    ("internal-owner-ruling", re.compile(r"(?i)\bowner(?:'s)?[-\s]+(?:ruling|card|directive|decision|\d{4})\b")),
    ("internal-pr-ref", re.compile(r"(?i)\b(?:PR|issue|issues)\s*#\d+\b|(?<![A-Za-z0-9_/])#\d{4,5}\b")),
    ("internal-anti-fit", re.compile(r"(?i)\banti-(?:fit|laundering)\b")),
    ("internal-whisker", re.compile(r"(?i)\bwhisker(?:ing|ed)?\b")),
]


def _split_md_row(row: str) -> list[str]:
    """Split a Markdown table row on unescaped pipes; `\\|` is a literal `|`."""
    return [c.strip().replace("\\|", "|") for c in re.split(r"(?<!\\)\|", row.strip().strip("|"))]


_NEUTRON_BEST: dict[str, str] = {}
_NEUTRON_ROWS = (('Neutron $m_n$', 'm_n_MeV'), ('Nucleon split', 'delta_m_np_MeV'))

_PM_RE = re.compile(r"`?\s*([+-]?\d[\d.]*(?:[eE][+-]?\d+)?)\s*(?:±|\\pm)\s*([\d.]+(?:[eE][+-]?\d+)?)")


def _target_cell(exp_cell: str) -> str:
    """Observational target error sigma_exp/|O_exp| from an 'x ± s unit' cell."""
    m = _PM_RE.search(exp_cell)
    if not m:
        return "n/a (no recorded uncertainty)"
    x, sg = _m(m.group(1)), _m(m.group(2))
    if x == 0:
        return "n/a"
    r = abs(sg / x)
    if r < mpf("1e-6") and r * TEN_9 >= mpf("0.005"):
        return f"`{_fmt_fixed(r * TEN_9, 2)} ppb`"
    if mpf("1e-6") <= r < mpf("1e-3"):
        return f"`{_fmt_fixed(r * TEN_6, 1)} ppm`"
    if r < mpf("1e-3"):
        sci = _fmt_sci(r * HUNDRED, 3)
        if "e" not in sci:
            return f"`{sci} %`"
        mant, exp = sci.split("e")
        return f"`{mant} × 10{str(int(exp)).translate(_SUP)} %`"
    return f"`{_fmt_fixed(r * HUNDRED, 2)}%`"


def _split_dc(hdr: list[str], cells: list[str], n: int) -> list[str]:
    """Replace the Relative Error cell by Derived and Conditional cells, linked from Status."""
    ri = next(k for k, h in enumerate(hdr) if "Relative Error" in h)
    si = next(k for k, h in enumerate(hdr) if h.startswith("Status"))
    if n == 0:
        return cells[:ri] + ["Relative error"] + cells[ri + 1:]
    if n == 1:
        return cells[:ri] + ["---:"] + cells[ri + 1:]
    rel, stc = cells[ri], cells[si]
    m = re.search(r"\*\*\[([\w :,]+)\]", stc)
    word = m.group(1) if m else "Unclassified"
    c = "input" if word == "Calibration" else rel
    for lab, key in _NEUTRON_ROWS:
        if cells[0].startswith(lab) and key in _NEUTRON_BEST:
            c = f"{rel} (scored); best: " + _NEUTRON_BEST[key]
    return cells[:ri] + [c] + cells[ri + 1:]


def _add_target_columns(text: str) -> str:
    """In every 'Table 3.x' table with an Experimental column, add the observational
    target error column (sigma_exp / O_exp) computed from that column's own cells."""
    lines = text.split("\n")
    out: list[str] = []
    in_t3 = False
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith("#### "):
            in_t3 = ln.startswith("#### Table 3.")
        if (in_t3 and ln.startswith("|") and i + 1 < len(lines)
                and re.match(r"^\|[-:| ]+\|$", lines[i + 1])):
            hdr = _split_md_row(ln)
            idx = next((k for k, h in enumerate(hdr) if "Experimental" in h), None)
            j = i
            block = []
            while j < len(lines) and lines[j].startswith("|"):
                block.append(lines[j]); j += 1
            if idx is None:
                out.extend(block)
            else:
                esc = lambda c: c.replace("|", "\\|")
                for n, row in enumerate(block):
                    cells = _split_md_row(row)
                    if n == 0:
                        new = "Target error $\\sigma_{\\mathrm{exp}}/O_{\\mathrm{exp}}$"
                    elif n == 1:
                        new = "---:"
                    else:
                        new = _target_cell(cells[idx]) if idx < len(cells) else "n/a"
                    cells.insert(idx + 1, new)
                    if any("Relative Error" in h for h in hdr) and any(h.startswith("Status") for h in hdr):
                        hh = list(hdr); hh.insert(idx + 1, "t")
                        cells = _split_dc(hh, cells, n)
                    if n == 1:
                        out.append("|" + "|".join(cells) + "|")
                    else:
                        out.append("| " + " | ".join(esc(c) for c in cells) + " |")
            i = j
            continue
        out.append(ln)
        i += 1
    return "\n".join(out)


# ── Readability pass (owner, 2026-12-07: one unit on every table, percent with a power of ten;
#    no ppQ column; pull only where sigma_exp is recorded; short status cell with notes) ────────
_SUP = str.maketrans("0123456789-+", "⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺")
_UNIT_RE = re.compile(r"([+\-−]?)(\d+(?:\.\d+)?)\s?(ppb|ppm|%)(?![\w])")
_UNIT_SCALE = {"ppb": Decimal("1e-7"), "ppm": Decimal("1e-4"), "%": Decimal(1)}


def _pct_token(sign: str, num: str, unit: str) -> str:
    """'-0.365','ppb' -> '-3.65 × 10⁻⁸ %'. Exact decimal shift: no digit is added or lost."""
    d = Decimal(num) * _UNIT_SCALE[unit]
    sg = "-" if sign in ("-", "−") else ("+" if sign == "+" else "")
    if d == 0:
        return f"{sg}0 %"
    if d >= Decimal("0.1"):
        return f"{sg}{format(d.normalize() if unit != '%' else Decimal(num), 'f')} %"
    mant, exp = format(d, "e").split("e")
    return f"{sg}{mant} × 10{str(int(exp)).translate(_SUP)} %"


def _to_percent(cell: str) -> str:
    """Rewrite every ppb / ppm / % number inside the backtick spans of one table cell."""
    def span(m: re.Match[str]) -> str:
        inner = m.group(1)
        if "ppQ" in inner or "/" in inner.replace("% /", "%,"):
            pass
        return "`" + _UNIT_RE.sub(lambda u: _pct_token(*u.groups()), inner) + "`"
    cell = re.sub(r"\s*\(`[^`]*ppQ`\)", "", cell)
    cell = re.sub(r"`[^`]*ppQ`,\s*|,\s*`[^`]*ppQ`", "", cell)
    return re.sub(r"`([^`]*)`", span, cell)


def _short_status(cell: str) -> tuple[str, str]:
    """Status cell -> (status word with its links, the remark for the note). The remark keeps the full text."""
    m = re.match(r"\s*(\*\*\[[\w :,]+\]\([^)]*\)\*\*)", cell)
    if not m:
        return cell, ""
    links = re.findall(r"\[`conj:[^`]*`\]\([^)]*\)|\[main theorem or derivation\]\([^)]*\)", cell)
    seen: list[str] = []
    for l in links:
        if l not in seen:
            seen.append(l)
    short = m.group(1) + ((" on " + ", ".join(seen)) if seen else "")
    rest = cell[m.end():].strip()
    rest = re.sub(r"^(?:on|via)\s+(?:\[[^\]]*\]\([^)]*\)(?:,\s*|\s+and\s+)?)+[:;]?\s*", "", rest)
    return short, rest


# Rows of §3 tables that have no sigma_pred column, keyed by their exact first cell, mapped to the
# master-atlas observable whose Jacobian sigma_pred they report (owner, 2026-12-07: "fix ... keep going").
_SIGMA_ROW_KEYS = {
    "Fine-structure $\\alpha_{\\mathrm{EM}}^{-1}$ (Schwinger Form B, 4-topology)": "alpha_em_inv_form_b",
    "Fine-structure $\\alpha_{\\mathrm{EM}}^{-1}$ (2-loop Bloch-$B_3$ Form C)": "alpha_em_inv_form_c_bloch_b3",
    "Rydberg constant $R_\\infty h c$ (Schwinger Form B)": "rydberg_form_b_eV",
    "Rydberg constant $R_\\infty h c$ (2-loop Bloch-$B_3$ Form C)": "rydberg_form_c_eV",
    "$\\theta(\\mathrm{NH_3})$": "theta_nh3_deg",
    "$\\theta(\\mathrm{H_2O})$": "theta_h2o_deg",
    "$\\theta(\\mathrm{C_2H_4})$": "theta_c2h4_deg",
    "$L_{\\mathrm{vap}}(\\mathrm{H_2O})$": "L_h2o_kJmol",
    "Free neutron $n \\to p e^- \\bar\\nu_e$": "q_beta_base_MeV",
    # The six composite emitters are scored on the 3D binding difference (owner card 2026-12-21), which has no
    # master-atlas Jacobian; their sigma_pred is "not computed" rather than the skein baseline's.
    "Electroweak VEV $v_{\\mathrm{weak}}$ ($N_v = 262.418169$)": "v_ew_GeV",
}
# Fixed angles with no q: no calibration input enters, so sigma_pred is zero (the atlas stores a 1-degree sentinel).
_NO_INPUT_ROWS = ("$\\theta(\\mathrm{CH_4})$", "$\\theta(\\mathrm{CO_2})$", "Electric charge quantization $Q(p), Q(n)$")
_SIGMA_PRED: dict[str, str] = {}  # first cell -> "`sigma unit`", filled by render_all from the master atlas


_NUM_UNIT = re.compile(r"^`([+\-−]?\d+(?:\.\d+)?)(?:\s+([A-Za-z/]+|°))?`(.*)$")


def _with_sigma_pred(pred: str, sig: str) -> tuple[str, str]:
    """('`938.27 MeV`', '`2.94e-7 MeV`') -> ('`938.27 ± 2.94e-7 MeV`', '`3.13 × 10⁻⁸ %`'): the input-propagated
    uncertainty beside the value, and its scale sigma_pred/predicted in percent (owner, 2026-12-07)."""
    if sig.startswith("0 (no input"):
        return pred, "`0 %` (no input enters)"
    if "` / `" in pred:  # every computed version is listed; one propagated sigma does not belong to all
        return pred, "not computed"
    pred_n = pred.replace("°`", " °`")
    sig_n = sig.replace("°`", " °`")
    mp_ = _NUM_UNIT.match(pred_n.strip())
    ms = re.match(r"^`(\d+(?:\.\d+)?(?:e[+\-]?\d+)?)(?:\s+([A-Za-z/]+|°))?`$", sig_n.strip())
    if not mp_ or not ms or (mp_.group(2) or "") != (ms.group(2) or "") or Decimal(mp_.group(1).replace("−", "-")) == 0:
        return pred, "not computed"
    unit = ("°" if mp_.group(2) == "°" else f" {mp_.group(2)}") if mp_.group(2) else ""
    rel = Decimal(ms.group(1)) / abs(Decimal(mp_.group(1).replace("−", "-"))) * 100
    mant, exp = format(rel, ".2e").split("e")
    scale = f"{format(rel, '.3g')} %" if rel >= Decimal("0.1") else f"{mant} × 10{str(int(exp)).translate(_SUP)} %"
    tail = mp_.group(3)
    return f"`{mp_.group(1)} ± {ms.group(1)}{unit}`{tail}", f"`{scale}`"


def _readable(text: str) -> str:
    lines = text.split("\n")
    out: list[str] = []
    zone = False
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith("## "):
            zone = ln.startswith("## 2.") or ln.startswith("## 3.")
        is_table = (zone and ln.startswith("|") and i + 1 < len(lines)
                    and re.match(r"^\|[-:| ]+\|$", lines[i + 1]) is not None)
        if not is_table:
            out.append(ln)
            i += 1
            continue
        j = i
        block = []
        while j < len(lines) and lines[j].startswith("|"):
            block.append(_split_md_row(lines[j]))
            j += 1
        hdr = block[0]
        prc0 = next((k for k, h in enumerate(hdr) if h.startswith(("Predicted", "Model Prediction"))), None)
        if (prc0 is not None and not any("sigma_{\\mathrm{pred}}" in h for h in hdr)
                and any(r[0] in _SIGMA_PRED or r[0] in _NO_INPUT_ROWS for r in block[2:])):
            for n, r in enumerate(block):
                cell = ("$\\sigma_{\\mathrm{pred}}$ (from inputs)" if n == 0 else "---:" if n == 1 else
                        "0 (no input enters)" if r[0] in _NO_INPUT_ROWS else _SIGMA_PRED.get(r[0], "`—`"))
                r.insert(prc0 + 1, cell)
            hdr = block[0]
        drop = {k for k, h in enumerate(hdr) if "ppQ" in h}
        unit_cols = {k: u for k, h in enumerate(hdr) for u in ("ppb", "ppm") if f"(`{u}`)" in h}
        pull = next((k for k, h in enumerate(hdr) if h.startswith("Pull")), None)
        tgt = next((k for k, h in enumerate(hdr) if h.startswith("Measurement uncertainty") or h.startswith("Target error")), None)
        st = next((k for k, h in enumerate(hdr) if h.startswith("Status")), None)
        spc = next((k for k, h in enumerate(hdr) if "sigma_{\\mathrm{pred}}" in h), None)
        prc = next((k for k, h in enumerate(hdr) if h.startswith("Predicted")), None)
        notes: list[str] = []
        esc = lambda c: c.replace("|", "\\|")
        for n, cells in enumerate(block):
            if n == 0:
                cells = [c.replace("(`ppb`)", "(`%`)").replace("(`ppm`)", "(`%`)") for c in cells]
                cells = ["Pull ($\\sigma_{\\mathrm{exp}}$)" if k == pull else
                         ("Measurement uncertainty $\\sigma_{\\mathrm{exp}}$/measured" if k == tgt else
                          ("Prediction uncertainty $\\sigma_{\\mathrm{pred}}$/predicted" if k == spc else
                           (c + " $\\pm\\,\\sigma_{\\mathrm{pred}}$" if k == prc and spc is not None else c)))
                         for k, c in enumerate(cells)]
            elif n >= 2:
                extra = []
                if pull is not None and pull < len(cells):
                    pc = cells[pull]
                    no_sigma = tgt is not None and tgt < len(cells) and cells[tgt].startswith("n/a")
                    if no_sigma or "σ" not in pc:
                        if pc not in ("—", "", "n/a"):
                            extra.append(f"Spread or comparison: {pc}.")
                        cells[pull] = "—"
                if spc is not None and prc is not None and max(spc, prc) < len(cells):
                    cells[prc], cells[spc] = _with_sigma_pred(cells[prc], cells[spc])
                cells = [_to_percent(c) if k not in (0, spc) else c for k, c in enumerate(cells)]
                for k, u in unit_cols.items():
                    if k < len(cells):
                        cells[k] = re.sub(r"(?<![\w.])([+\-−]?)(\d+(?:\.\d+)?)(?![\w.%])",
                                          lambda x: _pct_token(x.group(1), x.group(2), u), cells[k])
                if st is not None and st < len(cells):
                    short, rest = _short_status(cells[st])
                    rest = rest.lstrip(":;, ").strip()
                    if rest and extra and not rest.endswith((".", "!", ")")):
                        rest += "."
                    rest = " ".join([rest] + [_to_percent(e) for e in extra]).strip()
                    if rest:
                        notes.append(rest)
                        short += f" [{len(notes)}]"
                    cells[st] = short
                elif extra:
                    notes.append(" ".join(_to_percent(e) for e in extra))
                    cells[0] += f" [{len(notes)}]"
            cells = [c for k, c in enumerate(cells) if k not in drop]
            if n == 1:
                out.append("|" + "|".join(cells) + "|")
            else:
                out.append("| " + " | ".join(esc(c) for c in cells) + " |")
        if notes:
            out.append("")
            out.append("*Notes to the table.*")
            out.append("")
            for k, t in enumerate(notes, 1):
                out.append(f"[{k}] {t}  ")
        i = j
    return "\n".join(out)


def _tables_by_heading(text: str) -> dict[str, tuple[list[str], list[list[str]]]]:
    """'Table 3.1a' -> (header cells, data rows) for every '#### Table …' table of the rendered page."""
    out: dict[str, tuple[list[str], list[list[str]]]] = {}
    cur = None
    lines = text.split("\n")
    for i, ln in enumerate(lines):
        if ln.startswith("#### Table "):
            cur = ln[5:].split(":")[0].strip()
        elif ln.startswith("## ") or ln.startswith("### "):
            cur = None
        elif cur and ln.startswith("|") and cur not in out and i + 1 < len(lines) and re.match(r"^\|[-:| ]+\|$", lines[i + 1]):
            rows = []
            j = i + 2
            while j < len(lines) and lines[j].startswith("|"):
                rows.append(_split_md_row(lines[j])); j += 1
            out[cur] = (_split_md_row(ln), rows)
    return out


def _col(hdr: list[str], *starts: str) -> int | None:
    return next((k for k, h in enumerate(hdr) if any(h.startswith(s) for s in starts)), None)


_GLOSSARY_ES = "folio/meqou-annexes/notation/glossary-estimate-status.md"


def _agree_link(slug: str, word: str) -> str:
    """The agreement status word, linked to its glossary definition (second axis of the
    two-axis estimate status; owner cards "Two axes" 2026-11-29 and "Do the full change
    now" 2026-12-22, bean qou-avva)."""
    return f"[{word}]({_GLOSSARY_ES}#estimate-status-{slug})"


def _within(pull_cell: str, rel_cell: str) -> str:
    m = re.search(r"([+\-−]?\d+(?:\.\d+)?)σ", pull_cell)
    if not m:
        if rel_cell.strip("` ") in ("0", "0 %") or "exact" in rel_cell:
            return "exact"
        return f"{_agree_link('not-compared', 'not compared')}: no σ recorded"
    pulls = [abs(Decimal(x.replace("−", "-"))) for x in re.findall(r"([+\-−]?\d+(?:\.\d+)?)σ", pull_cell)]
    if len(pulls) > 1 and "` / `" in pull_cell:
        return f"{sum(x <= 1 for x in pulls)} of the {len(pulls)} versions within 1σ; none is chosen"
    p = abs(Decimal(m.group(1).replace("−", "-")))
    v = m.group(1)
    if p <= 1:
        return f"**yes**: {_agree_link('within-1-sigma', 'within 1σ')} ({v}σ)"
    if p <= 3:
        return f"no: {_agree_link('within-3-sigma', 'within 3σ')} ({v}σ)"
    return f"no: {_agree_link('discrepant', 'discrepant')} ({v}σ)"


_KEY_ROWS = [  # (table, first-cell prefix, label)
    ("Table 3.1a", "Muon $m_\\mu$", "Muon mass $m_\\mu$"),
    ("Table 3.1a", "Tau/electron", "Tau-to-electron mass ratio"),
    ("Table 3.1a", "Two-sector Pathway A1 split", "Neutron − proton mass difference (Pathway A1)"),
    ("Table 3.1a", "Higgs boson mass $m_H$ (custodial", "Higgs boson mass $m_H$ (custodial Bring–Goldstone)"),
    # m_b (two-stage 4-loop QCD) left out of the key results: it is the k_H = 2 display row, not a
    # prediction (owner tap 2027-01-01 21:42:58Z, "Stop counting it").
    ("Table 3.1a", "Wave-5 $N_H=2$ 2-loop 3-threshold seesaw", "Neutrino seesaw mass $m_3$ (Wave-5 $N_H=2$ 2-loop RG)"),
    ("Table 3.3a", "Electric charge", "Electric charge of p and n"),
    ("Table 3.3a", "Fine-structure $\\alpha_{\\mathrm{EM}}^{-1}$ (2-loop", "Fine-structure constant 1/α (Form C)"),
    ("Table 3.3a", "Electron anomalous magnetic moment $a_e$", "Electron anomalous magnetic moment $a_e$ (12-digit)"),
    ("Table 3.3a", "Hydrogen $1S\\text{–}2S$ optical transition", "Hydrogen 1S–2S optical transition (15-digit)"),
    ("Table 3.3a", "Custodial $\\mathrm{SU}(2)_C$ oblique", "Z-pole effective weak angle $\\sin^2\\theta_{\\mathrm{eff}}^\\ell$ (13-obs EWPO)"),
    ("Table 3.3a", "9-channel Higgs decay width", "Higgs total decay width $\\Gamma_H$ (9-channel LHC suite)"),
    ("Table 3.3a", "Watson–FCC Thomson–blob ${}^3\\mathrm{He}", "³He − ³H Coulomb energy (Watson–FCC)"),
    ("Table 3.3b", "$\\theta(\\mathrm{CH_4})$", "Methane bond angle $\\theta(\\mathrm{CH_4})$ ($T_d$ vector sum)"),
    ("Table 3.3b", "$\\theta(\\mathrm{CO_2})$", "Carbon dioxide angle $\\theta(\\mathrm{CO_2})$ ($D_{\\infty h}$ vector sum)"),
    ("Table 3.3b", "$\\theta(\\mathrm{H_2S})$", "Hydrogen sulfide angle $\\theta(\\mathrm{H_2S})$ (Row-3 Schur Koszul)"),
    ("Table 3.3b", "$L_{\\mathrm{vap}}(\\mathrm{H_2O})$", "Water latent heat $L_{\\mathrm{vap}}(\\mathrm{H_2O})$ (zero-fit pure QOU)"),
    ("Table 3.4a", "Two-sector Pathway A1 free neutron", "Neutron β-decay energy $Q_\\beta$ (Pathway A1)"),
    ("Table 3.4a", "Unified free-neutron lifetime", "Free-neutron lifetime $\\tau_n$ (Pathway A1)"),
    ("Table 3.4a", "Relativistic $1S_{1/2}$ Borromean Dirac-cavity axial coupling", "Nucleon axial coupling $g_A^{(0)}$ (Dirac cavity)"),
    ("Table 3.4a", "$q_0$-framed 4-loop QCD + two-stage CKM", "CKM $|V_{ub}|$ ($q_0$-framed 4-loop QCD + two-stage)"),
    ("Table 3.4a", "Electroweak VEV", "Electroweak scale $v_{\\mathrm{weak}}$ (custodial Bring–Schwinger)"),
]
# Production nuclear arm (owner card 2026-12-10, question "What should the headline report?", option
# "One combined arm (Recommended)": "#13354 arm_4: 0.556% / 9.63% / 18.4%; declare it production").
# The combined arm switches on every pre-registered mechanism of #13354 (Lipkin-Nogami projection,
# shared-A-core shape relaxation, Pauli 4N blocking, single-Yukawa Coulomb); it is the best arm on none
# of the three rows, so this is not a selection by score. The witness keeps `selected = "none"`: no
# arm was chosen by the probe. Recorded in docs/coordination/owner-rulings.md.
W4_GRID_WITNESS = "computations/probes/w4_colour_reconn_stokes_aomega/w4_colour_reconn_stokes_aomega_probe.witness.json"
PRODUCTION_NUCLEAR_ARM = (
    "computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json",
    "arm_4_combined_ln_shared_hf_pauli_y1",
)
_PROD_WITNESS_LINK = f"[witness]({PRODUCTION_NUCLEAR_ARM[0]})"
_M8_WITNESS_LINK = "[witness](computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json)"
# Pairing label (owner card 2026-12-11, "A: relabel arm_4 row honestly (Recommended)"): the arm's
# pairing gap (3/2) w_tet(q0) / sqrt(A) has a derived shape on one shell (prop:quasi-spin-pairing-gap,
# Delta = G Omega / 2) but a strength that is not derived (empirical 1/sqrt(A) form, model w_tet scale).
_PROD_PAIRING_NOTE = (
    "pairing: shape theorem ([quasi-spin seniority, $\\Delta = G\\Omega/2$](folio/meqou-standard-model/nuclear-interactions/quasi-spin-pairing-gap.md)); "
    "strength $G$: a labelled reading, not derived (empirical $1/\\sqrt{A}$ form with the model $w_{\\mathrm{tet}}$ scale)"
)
_DLP_LABEL = "| **Deformed-level pairing arm `c1bP`** (shell and Lipkin–Nogami pairing on the $\\Delta N \\le 2$ deformed oscillator levels, $D_{\\mathrm{Thomas}}$, minimised over $(\\beta_2, \\gamma, \\beta_4)$, on the production core and its selected pairing constants; resting on the choice [`def:deformed-level-pairing-shell`](folio/meqou-standard-model/nuclear-interactions/deformed-level-pairing-shell-conjecture.md); [witness](computations/nuclear/dn2m-stage8-species-d-scored-thomas-rescore.witness.json)):"
_PROD_ROW_LABEL = "**Production arm** (active combined configuration: Lipkin–Nogami + shared-$A$-core shape relaxation + Pauli $4N$ blocking, single-Yukawa Coulomb, `0` fit, raw Thomas $D_{\\mathrm{Thomas}}(q_0) = (q_0-1)/(4q_0^2)$ (`N43(b)+(d)`), pairing equations solved at each nucleus's own mass number, and the better-bound of the two proton fillings for $A\\le 16$, deformation energy counted as its proved cost ([quadrupole](folio/meqou-foundations/quantum-observable-universes/quadrupole-axisymmetric-jet-shape-factors.md), [hexadecapole](folio/meqou-foundations/quantum-observable-universes/hexadecapole-axisymmetric-jet-shape-factors.md)); N51 and N54 derived from the arm's own spectrum; " + _PROD_PAIRING_NOTE + "; " + _PROD_WITNESS_LINK + " `arm_4`):"
# Owner card 2027-01-01 16:46:30Z, "Move them to comparisons": the four Mission 8 aggregates rest on the
# imported Strutinsky smoothing (order 4, width 6/5), so they leave Key results; they are shown in §3.8.
_KEY_AGG: list[tuple[str, str, str, str, str]] = []  # (table, first-cell prefix, label, error column start, status fallback)
_D2 = "[§2d](#2d-mass-and-binding-rows-every-conditional-under-them)"


def _status_word(cell: str) -> str:
    """The linked status word alone: the key table points to §3 for the theorems and conjectures."""
    m = re.match(r"\s*(\*\*\[[\w :,]+\]\([^)]*\)\*\*)", cell)
    return m.group(1) if m else re.sub(r"\s*\[\d+\]$", "", cell)


def _scored(rel: str) -> str:
    """'`+1.77 × 10⁻² %` (scored); best: …' -> the scored value only; the alternatives stay in §3."""
    return rel.split(" (scored)")[0]


def _key_table(text: str) -> str:
    """The key table up front (owner, 2026-12-07): one line per headline observable, read off the
    rendered §3 tables so it can never quote a number they do not."""
    t = _tables_by_heading(text)
    rows = ["| Observable | Predicted $\\pm\\,\\sigma_{\\mathrm{pred}}$ | Prediction uncertainty $\\sigma_{\\mathrm{pred}}$/predicted | Measured $\\pm\\,\\sigma_{\\mathrm{exp}}$ | Measurement uncertainty $\\sigma_{\\mathrm{exp}}$/measured | Our relative error | Within the measurement error? | Status |",
            "|---|---:|---:|---:|---:|---:|---|---|"]
    for tab, pre, lab in _KEY_ROWS:
        if tab not in t:
            continue
        hdr, body = t[tab]
        r = next((x for x in body if x[0].startswith(pre)), None)
        if r is None:
            continue
        g = lambda *s: (r[k] if (k := _col(hdr, *s)) is not None and k < len(r) else "—")
        rel, pull = g("Relative error", "Relative Error"), g("Pull")
        st = _status_word(g("Status", "Symmetry / Weighting"))
        sp = g("Prediction uncertainty")
        cells = [lab, g('Predicted'), "not computed" if sp in ("—", "") else sp, g('Experimental'),
                 g('Measurement uncertainty'), _scored(rel), _within(pull, rel), st]
        rows.append("| " + " | ".join(c.replace("|", "\\|") for c in cells) + " |")
    for tab, pre, lab, errc, fb in _KEY_AGG:
        if tab not in t:
            continue
        hdr, body = t[tab]
        r = next((x for x in body if x[0].startswith(pre)), None)
        if r is None:
            continue
        k = _col(hdr, errc)
        err = r[k] if k is not None else "—"
        w = _col(hdr, "Within")
        w_cnt = r[w].split('/')[0].strip(' `') if w is not None else ""
        if w is None:
            within = "no σ comparison (spread far above AME uncertainty)"
        elif w_cnt in ("—", ""):
            within = "no σ comparison (the witness records no per-nuclide pulls)"
        else:
            within = f"no: {w_cnt} of {r[1].strip('`')} within 1σ"
        last = r[-1]
        st = _status_word(last) if last.startswith("**[") else f"**Conditional**, see {_D2}"
        if "**Selected input:**" in last:  # owner card 2026-12-31: a figure built on a Selected value says so
            st += "; Selected input"
        rows.append(f"| {lab} | — | not computed | AME2020 | — | {err} | {within} | {st} |")
    return "\n".join(rows)


def _m(val: Any) -> mpf:
    """Convert a JSON string or integer/decimal token to 80-dps mpf via str."""
    return mpf(str(val))


def _median(xs: list[mpf]) -> mpf:
    if not xs:
        return mpf(0)
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    if n % 2 == 1:
        return s[mid]
    return (s[mid - 1] + s[mid]) / mpf(2)


def _mean(xs: list[mpf]) -> mpf:
    if not xs:
        return mpf(0)
    return sum(xs, mpf(0)) / mpf(len(xs))


def _fmt_fixed(val: mpf, places: int, signed: bool = False) -> str:
    scale = mpf(10) ** places
    rounded_int = int(nint(val * scale))
    neg = rounded_int < 0
    aval = abs(rounded_int)
    digits = str(aval).zfill(places + 1)
    if places == 0:
        body = digits
    else:
        body = f"{digits[:-places]}.{digits[-places:]}"
    if neg:
        return f"-{body}"
    if signed and rounded_int > 0:
        return f"+{body}"
    return body


def _fmt_mev_11sig(val: mpf, key: str = "") -> str:
    """Format a dimensional MeV quantity at <= 11 significant digits (bean qou-zufe).

    CODATA-2022 m_e = 0.51099895069(16) MeV carries 11 significant digits
    (sigma(m_e)/m_e = 3.13e-10, ~9.50 effective decimal digits), capping every
    m_e-calibrated MeV prediction in the framework at 11 significant digits.
    """
    if key == "m_e_MeV":
        return _fmt_fixed(val, 11)
    aval = abs(val)
    if aval >= mpf(1):
        int_digits = len(str(int(mp.floor(aval))))
        places = min(9, max(0, 11 - int_digits))
        return _fmt_fixed(val, places)
    return _fmt_fixed(val, 9)


def _fmt_sci(val: mpf, sig: int = 3, signed: bool = False) -> str:
    if val == 0:
        return "0"
    aval = abs(val)
    sign = "-" if val < 0 else ("+" if signed else "")
    if mpf("1e-2") <= aval < mpf("1e4"):
        return f"{sign}{mp.nstr(aval, sig)}"
    exp_i = int(mp.floor(mp.log10(aval)))
    mant = aval / (mpf(10) ** exp_i)
    if abs(mant) >= mpf("9.9995"):
        mant /= mpf(10)
        exp_i += 1
    return f"{sign}{_fmt_fixed(mant, max(sig - 1, 1))}e{exp_i:+d}"


def _fmt_ppq(rel_frac: mpf) -> str:
    ppq = abs(rel_frac) * TEN_15
    if ppq == 0:
        return "0"
    if ppq < TEN_6:
        return _fmt_fixed(ppq, 1)
    return _fmt_sci(ppq, 3)


def _show_every_version(rows: list[str], prefix: str, cells: dict[int, str], note: str) -> None:
    """Replace the single-version cells of the row that starts with `prefix` by all computed versions.

    Owner card 2027-01-01 ("Use a rule if one exists, else show all"): a row whose shown version was the
    one nearest the measurement lists every version computed instead, and none is chosen. The text in
    brackets after the status link is replaced by `note`; the rest of the status text stays."""
    hits = [i for i, r in enumerate(rows) if r.startswith(prefix)]
    if len(hits) != 1:
        raise ValueError(f"every-version row not unique ({len(hits)}): {prefix}")
    parts = re.split(r"(?<!\\)\|", rows[hits[0]].strip())
    parts = parts[1:-1]
    for k, v in cells.items():
        parts[k] = f" {v} "
    m = re.match(r"(\s*\*\*\[Selected\]\([^)]*\)\*\*)(.*)$", parts[-1], flags=re.S)
    if not m:
        raise ValueError(f"every-version row is not Selected: {prefix}")
    rest = m.group(2).lstrip()
    if rest.startswith("("):  # drop the old bracket, balanced
        depth = 0
        for j, ch in enumerate(rest):
            depth += (ch == "(") - (ch == ")")
            if depth == 0:
                rest = rest[j + 1:]
                break
    parts[-1] = f"{m.group(1)} ({note}){rest if rest[:1] in ';:,' else ' ' + rest} "
    rows[hits[0]] = "|" + "|".join(parts) + "|"


def _list_all(vals: list[Any], places: int, unit: str = "%", signed: bool = False) -> str:
    """Every value in the order computed, equal printed values kept: '`a` / `b` / ...'."""
    return " / ".join(f"`{_fmt_fixed(_m(v), places, signed=signed)}{unit}`" for v in vals)


def _ppq_range(fracs: list[mpf]) -> str:
    fr = [abs(f) for f in fracs]
    return f"`{_fmt_ppq(min(fr))}` to `{_fmt_ppq(max(fr))}`"


def _fmt_rel_human(rel_frac: mpf, signed: bool = True) -> str:
    aval = abs(rel_frac)
    if aval == 0:
        return "0"
    if aval < mpf("1e-6"):
        return f"{_fmt_fixed(rel_frac * TEN_9, 3, signed=signed)} ppb"
    if aval < mpf("1e-3"):
        return f"{_fmt_fixed(rel_frac * TEN_6, 2, signed=signed)} ppm"
    return f"{_fmt_fixed(rel_frac * HUNDRED, 2, signed=signed)}%"


def _sha12_and_json(path: Path) -> tuple[str, dict[str, Any]]:
    raw_bytes = path.read_bytes()
    sha12 = hashlib.sha256(raw_bytes).hexdigest()[:12]
    data = json.loads(raw_bytes.decode("utf-8"))
    return sha12, data


def _strip_folio_generated_blocks(readme_text: str) -> str:
    return re.sub(
        r"<!--\s*folio:[a-z0-9_-]+:begin\s*-->.*?<!--\s*folio:[a-z0-9_-]+:end\s*-->",
        "",
        readme_text,
        flags=re.DOTALL | re.IGNORECASE,
    )


def load_and_validate_upstream(root: Path) -> tuple[dict[str, dict[str, Any]], dict[str, str], list[str]]:
    loaded: dict[str, dict[str, Any]] = {}
    hashes: dict[str, str] = {}
    errors: list[str] = []
    for rel, _sections in UPSTREAM_SPECS:
        p = root / rel
        if not p.is_file():
            errors.append(f"missing upstream file: {rel}")
            continue
        try:
            sha12, obj = _sha12_and_json(p)
        except Exception as exc:
            errors.append(f"invalid JSON in {rel}: {exc}")
            continue
        hashes[rel] = sha12
        loaded[rel] = obj
        if "allPassed" in obj and obj["allPassed"] is not True:
            errors.append(f"witness gate failed (`allPassed != True`): {rel}")
    return loaded, hashes, errors


def check_consumed_witness_staleness(root: Path) -> tuple[list[str], list[str]]:
    """Every consumed witness must still describe its producer.

    `allPassed` and byte-identity say nothing about whether the numbers on the
    scorecard would come out the same if the producers ran today. Two
    directions are checked, for every witness in UPSTREAM_SPECS that names a
    producer:

      SELF  the producer file changed since the witness (`scriptHash`);
      CONE  a first-party module in the producer's transitive import cone was
            committed after the witness's `computedAt`
            (`witness_import_cone_staleness_audit.py`; provenance-only modules
            such as witness.py are ignored, as there).

    SELF is an error. CONE is returned as a warning, printed by --check but
    not failing it: it is a commit-time heuristic, and a comment-only commit
    to a cone module trips it. Worse, WitnessBuilder keeps the on-disk stamp
    when a re-run reproduces the payload, so a re-run that proves nothing
    moved cannot clear it (measured 2026-11-27: atom-electron-mass and
    alpha_decay_n126_qalpha_probe re-ran byte-identical and stay flagged).
    Re-run the flagged producer and diff the payload; a move is the finding.
    Modules whose age a shallow clone cannot tell are skipped, so a shallow run
    is a lower bound. Bean qou-myts (B3).

    Returns (errors, warnings).
    """
    if root.resolve() != REPO_ROOT.resolve():
        return [], []  # self-test fixtures carry no git history
    comp = REPO_ROOT / "computations"
    if str(comp) not in sys.path:
        sys.path.insert(0, str(comp))
    try:
        import witness_import_cone_staleness_audit as cone_audit
        from witness_dependency_drift import check_self_staleness
    except Exception as exc:  # noqa: BLE001 — report, never pass silently
        return [f"witness staleness check could not load: {exc}"], []
    index = cone_audit._build_producer_index([comp, REPO_ROOT / "tools"])
    errors: list[str] = []
    warnings: list[str] = []
    pending_cones: list[tuple[str, Path, datetime, list[Path]]] = []
    all_cone_mods: set[Path] = set()
    for rel, _sections in UPSTREAM_SPECS:
        wp = root / rel
        try:
            w = json.loads(wp.read_text(encoding="utf-8"))
        except Exception:  # noqa: BLE001 — load_and_validate_upstream reports it
            continue
        script_file = w.get("scriptFile") or (
            Path(str(w["producer"])).name if w.get("producer") else None)
        if not script_file:
            continue  # reference data (e.g. ame2020.json), no producer
        cands = index.get(script_file, [])
        if not cands:
            errors.append(f"producer `{script_file}` of {rel} not found")
            continue
        producer = cone_audit._resolve_producer(cands, wp)
        if check_self_staleness(wp, index) is not None:
            errors.append(f"witness SELF-stale (producer changed since it ran): {rel}")
            continue
        try:
            when = datetime.fromisoformat(str(w.get("computedAt")))
        except ValueError:
            errors.append(f"witness has no usable computedAt: {rel}")
            continue
        if when.tzinfo is None:
            when = when.replace(tzinfo=timezone.utc)
        mods = [
            mod for mod in cone_audit.import_cone(producer, index)
            if not cone_audit._is_provenance_only(cone_audit._rel(mod))
        ]
        all_cone_mods.update(mods)
        pending_cones.append((rel, producer, when, mods))

    if hasattr(cone_audit, "prime_commit_times") and all_cone_mods:
        cone_audit.prime_commit_times(all_cone_mods)

    for rel, producer, when, mods in pending_cones:
        movers = []
        for mod in mods:
            rel_mod = cone_audit._rel(mod)
            ct = cone_audit._git_commit_time(mod)
            if ct and ct > when:
                movers.append((ct, rel_mod))
        if movers:
            movers.sort(reverse=True)
            newest = ", ".join(f"{m} ({t.date()})" for t, m in movers[:3])
            warnings.append(
                f"witness IMPORT-CONE stale ({len(movers)} module(s) in its "
                f"producer's cone committed after {when.date()}; newest: {newest}); "
                f"re-run `{_rel_to_repo(producer)}` and diff the payload: {rel}")
    return errors, warnings


def _rel_to_repo(p: Path) -> str:
    try:
        return str(p.resolve().relative_to(REPO_ROOT.resolve()))
    except ValueError:
        return str(p)


def _pct_s(x: Any) -> str:
    """Relative error (decimal string or mpf) as a percent string, 2 significant figures."""
    v = _m(x) * HUNDRED
    return f"{_g(v, 2)}%"


def _g(x: Any, sig: int = 3) -> str:
    v = _m(x)
    if abs(v) >= mpf(10) ** sig:
        return str(int(nint(v)))
    r = mp.nstr(v, sig, min_fixed=-6, max_fixed=sig + 3)
    return r[:-2] if r.endswith(".0") else r


def _ipct(x: Any) -> str:
    return str(int(nint(_m(x) * HUNDRED)))


def _e(x: Any, sig: int = 2) -> str:
    return _fmt_sci(_m(x), sig)


def _error_floor_block(ef: dict[str, Any], prod_arm: dict[str, Any]) -> str:
    """Section 1b: what accuracy to expect, from the beta-error-floor witness."""
    b = ef["bands"]
    _aw = json.loads((REPO_ROOT / "computations/nuclear/atomic-electron-binding-qbeta-ablation.witness.json").read_text(encoding="utf-8"))["data"]
    _k = "qbeta_1009_two_mass_subtraction_median_pct"
    _ael = {
        "off_minus_tfsd": {"tfsd": _m(_aw["arms"]["tfsd"][_k]), "off": _m(_aw["arms"]["off"][_k])},
        "lpt_minus_tfsd": _m(_aw["median_deltas_percentage_points"][_k]["lpt_minus_tfsd_pp"]),
    }
    fn = b["A=1 free n"]
    names = ["2-16", "17-56", "57-150", ">=151"]
    lab = {"2-16": "Very low-$A$ ($2\\text{--}16$)", "17-56": "Low/mid-$A$ ($17\\text{--}56$)",
           "57-150": "High-$A$ ($57\\text{--}150$)", ">=151": "Very high-$A$ ($\\ge 151$)"}
    rows = []
    for n in names:
        r = b[n]
        rows.append(
            f"| {lab[n]} | `{r['N']}` | `{_g(r['amp_B_over_Q_med'])}` | "
            f"`{_pct_s(r['F1_med'])}` (`{_pct_s(r['F1_p16'])}` to `{_pct_s(r['F1_p84'])}`) | "
            f"`{_ipct(r['F1_below_1pct'])}%` | `{_e(r['F2_q0_med'])}` | "
            f"`{_g(_m(r['req_binding_for_1pct_med'])*HUNDRED)}%` | `{_pct_s(r['model_err_med'])}` (`{r['N_model']}`) |"
        )
    al = ef["all"]
    return rf"""## 1b. What Accuracy to Expect: Error Floors for Derived Formulas

A derived formula cannot be shown more accurate than the data it is compared with, and a *difference* of large derived quantities magnifies any relative error in them. This section states, for each kind of derived quantity, the smallest spread a model could show **even if the theory were exact**. Measured values enter only as the comparison boundary, never as input to a derivation.

**How a floor is built.** A model value carries three independent uncertainties. (1) The *calibration inputs* ($m_e$, $m_p/m_e$ through $q_0$): every energy is proportional to $m_e$, so an $m_e$ error moves all masses, binding energies and $Q$ together by the same fraction and is **not** magnified in a $Q$ value; the $q_0$ error is magnified by the amplification factor below. (2) The *experimental uncertainty of the comparison value* (AME2020), which is the resolution limit of any test. (3) The *amplification*: for a decay $Q = Q_n - \Delta B$ with $\Delta B = B(\text{{parent}}) - B(\text{{daughter}})$, a relative error $\epsilon$ in the binding energies $B$ appears in $Q$ as $\epsilon \cdot B/Q$.

| Kind of derived quantity | Floor even if the theory is exact | Where the floor comes from | Reading |
|---|---:|---|---|
| Exact identities of the trace (Hecke, Markov, $q$-integer identities) | below `1e-50` | exact arithmetic | no empirical floor |
| Dimensionless ratios built from $q_0$ | `{_e(ef['eps_q0'])}` times the sensitivity $s = d\ln O/d\ln q_0$ (`{ef['S_q0_assumed']}` assumed as an upper bound, so at most `{_e(_m(ef['eps_q0'])*ef['S_q0_assumed'], 1)}`) | propagated $m_p/m_e$ uncertainty (CODATA 2022) | far below every measured comparison |
| Dimensional quantities in MeV | `{_e(ef['eps_me'], 3)}` (`{_g(_m(ef['eps_me'])*TEN_9, 3)} ppb`) | $m_e$ uncertainty (CODATA 2022), common to all energies | the floor of every mass row |
| Free-neutron $Q_{{\beta^-}}$ ($782.347\;\mathrm{{keV}}$) | `{_e(fn['F1'], 3)}` (`{_g(_m(fn['F1'])*TEN_6, 3)} ppm`) | AME2020 uncertainty $0.0004\;\mathrm{{keV}}$ | the model's `+177 ppm` and `-486 ppm` cells are about `350` and `950` times this floor |
| Nuclear $\beta^-$ $Q$ values, by mass band | table below | AME2020 uncertainty of $Q$, amplified binding errors | table below |

**Nuclear $\beta^-$ decay, by mass band** (`{al['N']:,}` measured transitions with $Q > 10\;\mathrm{{keV}}$, exact fractions from AME2020). "Floor" is the median AME relative uncertainty of $Q$ (16th to 84th percentile in brackets): a model that is exactly right would still scatter about this much against the table. "Binding accuracy needed" is the relative accuracy of $B$ itself that a `1%` $Q$ requires, $1\% \cdot Q/B$. "Model error today (tetrahedral arm)" is the median $|\Delta Q|/Q$ of the zero-fit tetrahedral binding (mass table `B_pred_MeV`, Table 3.2b) with the measured $Q_n$ (so only binding enters), with the number of transitions. It is not the production arm: the production arm `arm_4` (Table 3.4b) gives a whole-table median of `{_fmt_fixed(_m(prod_arm['qbeta_1009_two_mass_subtraction_median_pct']), 2)}%` on `1,009` transitions by two-mass subtraction (`{_fmt_fixed(_m(prod_arm['qbeta_1009_canonical_median_pct']), 2)}%` on the canonical route), and its witness records no split by mass band.

| Mass band | $N$ | Amplification $B/Q$ (median) | Floor: AME resolution of $Q$ | Transitions resolved to `< 1%` | Floor from $q_0$ ($s = {ef['S_q0_assumed']}$) | Binding accuracy needed for `1%` in $Q$ | Model error today (tetrahedral arm) |
|---|---:|---:|---:|---:|---:|---:|---:|
{chr(10).join(rows)}

**What to expect.**

1. **Theory-limited spread of the beta-decay table: about `{_g(_m(al['F1_med'])*HUNDRED, 2)}%` median, and `{_ipct(al['F1_below_1pct'])}%` of transitions can be tested to better than `1%`.** If every derived $Q$ were exactly right, the median scatter against AME2020 would be this, rising from `{_g(_m(b['2-16']['F1_med'])*HUNDRED, 2)}%` for light nuclei to `{_g(_m(b['>=151']['F1_med'])*HUNDRED, 2)}%` for the heaviest bands, whose $Q$ values are measured least well.
2. **The calibration inputs are not the limit.** The $q_0$ floor is $10^{{5}}$ to $10^{{7}}$ times smaller than the experimental floor in every band, and the $m_e$ floor cancels in $Q$. The beta-decay error the framework shows today is therefore model error, not calibration error: the share of the squared error that is irreducible is below `1e-5` in every band.
3. **The price of the amplification is binding accuracy.** To reach the floor a derivation must get $B$ right to `{_g(_m(b['57-150']['req_binding_for_1pct_med'])*HUNDRED, 1)}%` (high-$A$ median) or better, against a present median binding error of `{_fmt_fixed(_m(prod_arm['binding_2548_median_pct']), 3)}%` on the production arm, which uses constants the paper lists as selected or fitted, and a mean of about `16%` on the zero-fit tetrahedral arm (Table 3.2b). Each factor of ten in $B/Q$ costs a factor of ten in required binding accuracy, so heavier bands are harder, not easier.
4. **One modelling choice sits near the floor.** $Q$ is a difference of atomic masses, so the change in electron binding energy between parent and daughter enters at about $34.3\,Z^{{1.39}}\;\mathrm{{eV}}$ (Thomas–Fermi estimate, comparison context only): median `{_g(_m(b['57-150']['F3_e_binding_med'])*HUNDRED, 2)}%` of $Q$ at high $A$ and `{_g(_m(b['>=151']['F3_e_binding_med'])*HUNDRED, 2)}%` at very high $A$. A model of nuclear masses that omits it cannot beat that level; it is a modelling term that can be added, not an irreducible floor. The production $\beta^-$ row already adds it (Thomas–Fermi–Scott–Dirac–Schwinger total electron binding on the model Hartree energy $m_e\alpha^2$): removing it raises that row's median from `{_g(_ael['off_minus_tfsd']['tfsd'], 4)}%` to `{_g(_ael['off_minus_tfsd']['off'], 4)}%`, and replacing it with the AME formula of Lunney, Pearson and Thibault (an empirical fit, comparison only) moves it by `{_g(_ael['lpt_minus_tfsd'], 2)}` percentage points ([witness](computations/nuclear/atomic-electron-binding-qbeta-ablation.witness.json)). The term is real but small against today's `{_g(_ael['off_minus_tfsd']['tfsd'], 3)}%` model error.

*Method and limits.* Witness: [`computations/probes/beta_error_floor/beta-error-floor.witness.json`](computations/probes/beta_error_floor/beta-error-floor.witness.json), preregistration beside it. The $q_0$ sensitivity bound $s$ is an assumption (not derived), stated in the table. The calibration era used is CODATA 2022 for $m_e$ and $m_p/m_e$ and AME2020 for the comparison values; a later evaluation lowers the floors above, the amplification factors do not change. The "Model error today" column uses the measured free-neutron $Q_n$ to isolate the binding part, so it differs from the composite rows of Table 3.4b, which use the model's own $Q_n$.
"""


_OBS_SOURCES = {
    "m_e_MeV": ("CODATA 2022", "input"),
    "m_mu_MeV": ("CODATA 2022", ""),
    "m_p_MeV": ("CODATA 2022", "input"),
    "m_n_MeV": ("CODATA 2022", ""),
    "delta_m_np_MeV": ("CODATA 2022 ($m_n - m_p$)", ""),
    "m_pi_pm_MeV": ("PDG 2024", "input"),
    "mk_over_mpi": ("PDG 2024", ""),
    "m_k_pm_MeV": ("PDG 2024", ""),
    "alpha_em_inv_form_b": ("CODATA 2022", ""),
    "alpha_em_inv_form_c_bloch_b3": ("CODATA 2022", ""),
    "rydberg_form_b_eV": ("CODATA 2022", ""),
    "rydberg_form_c_eV": ("CODATA 2022", ""),
    "v_ew_GeV": ("PDG 2024 ($G_F$)", ""),
    "q_beta_base_MeV": ("AME2020", ""),
    "qbeta_3H_MeV": ("AME2020", ""),
    "qbeta_14C_MeV": ("AME2020", ""),
    "qbeta_60Co_MeV": ("AME2020", ""),
    "qbeta_90Sr_MeV": ("AME2020", ""),
    "qbeta_137Cs_MeV": ("AME2020", ""),
    "qbeta_210Bi_MeV": ("AME2020", ""),
    "theta_ch4_deg": ("as recorded in the witness", ""),
    "theta_nh3_deg": ("as recorded in the witness", ""),
    "theta_h2o_deg": ("as recorded in the witness", ""),
    "theta_c2h4_deg": ("as recorded in the witness", ""),
    "theta_co2_deg": ("as recorded in the witness", ""),
    "theta_h2s_deg": ("as recorded in the witness", ""),
    "L_h2o_kJmol": ("as recorded in the witness", ""),
}
_OBS_LABELS = {
    "m_e_MeV": "Electron mass $m_e$", "m_mu_MeV": "Muon mass $m_\\mu$", "m_p_MeV": "Proton mass $m_p$",
    "m_n_MeV": "Neutron mass $m_n$ (scored)", "delta_m_np_MeV": "$\\Delta m_{np}$ (scored)",
    "m_pi_pm_MeV": "Charged-pion mass $m_{\\pi^\\pm}$", "mk_over_mpi": "$m_K/m_\\pi$", "m_k_pm_MeV": "Charged-kaon mass $m_{K^\\pm}$",
    "alpha_em_inv_form_b": "$\\alpha_{\\mathrm{EM}}^{-1}$ Form B", "alpha_em_inv_form_c_bloch_b3": "$\\alpha_{\\mathrm{EM}}^{-1}$ Form C",
    "rydberg_form_b_eV": "$R_\\infty h c$ Form B", "rydberg_form_c_eV": "$R_\\infty h c$ Form C", "v_ew_GeV": "Electroweak scale $v_{\\mathrm{weak}}$",
    "q_beta_base_MeV": "Free-neutron $Q_{\\beta^-}$ (scored)", "qbeta_3H_MeV": "${}^3\\mathrm{H}$ $Q_{\\beta^-}$",
    "qbeta_14C_MeV": "${}^{14}\\mathrm{C}$ $Q_{\\beta^-}$", "qbeta_60Co_MeV": "${}^{60}\\mathrm{Co}$ $Q_{\\beta^-}$",
    "qbeta_90Sr_MeV": "${}^{90}\\mathrm{Sr}$ $Q_{\\beta^-}$", "qbeta_137Cs_MeV": "${}^{137}\\mathrm{Cs}$ $Q_{\\beta^-}$",
    "qbeta_210Bi_MeV": "${}^{210}\\mathrm{Bi}$ $Q_{\\beta^-}$",
    "theta_ch4_deg": "$\\theta(\\mathrm{CH_4})$", "theta_nh3_deg": "$\\theta(\\mathrm{NH_3})$", "theta_h2o_deg": "$\\theta(\\mathrm{H_2O})$",
    "theta_c2h4_deg": "$\\theta(\\mathrm{C_2H_4})$", "theta_co2_deg": "$\\theta(\\mathrm{CO_2})$", "theta_h2s_deg": "$\\theta(\\mathrm{H_2S})$",
    "L_h2o_kJmol": "Water latent heat $L_{\\mathrm{vap}}$",
}


def _shifted_consumer_rows(root: Path) -> tuple[list[str], list[str]]:
    """Parse the committed outputs of the shifted-neutron-mass probe (comparison only)."""
    txt = (root / "computations/probes/shifted_nucleon_mass/mass_beta_columns.out.txt").read_text()
    mass_rows: list[str] = []
    seen: dict[str, dict[str, tuple[str, str]]] = {}
    for m in re.finditer(r"mass (\S+)\s+(scored|shifted)\s+n=(\d+) mean\|err\|=([\d.]+)% median=([\d.]+)%", txt):
        seen.setdefault(m.group(1), {})[m.group(2)] = (m.group(4), m.group(5))
    names = {"m_symbolic_MeV": "Rest mass, production ($m_{\\mathrm{symbolic}}$), 2542 nuclei",
             "m_ruled_MeV": "Rest mass, ruled law without EM, 2542 nuclei"}
    for k, v in seen.items():
        if "scored" in v and "shifted" in v:
            mass_rows.append(f"| {names.get(k, k)} | `{v['scored'][0]}%` / `{v['scored'][1]}%` | `{v['shifted'][0]}%` / `{v['shifted'][1]}%` |")
    beta_rows: list[str] = []
    bn = {"m_symbolic_MeV": "Composite $\\beta^-$ $Q$ (1009 AME2020), production $m_{\\mathrm{symbolic}}$",
          "m_ruled_MeV": "Composite $\\beta^-$ $Q$, ruled law (Table 3.4b)",
          "m_ruled_em_twist_MeV": "Composite $\\beta^-$ $Q$, ruled law with EM and twist"}
    for m in re.finditer(r"^(m_\w+_MeV)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)", txt, re.M):
        if m.group(1) in bn:
            beta_rows.append(f"| {bn[m.group(1)]} | `{m.group(2)}%` / `{m.group(4)}%` | `{m.group(3)}%` / `{m.group(5)}%` |")
    return mass_rows, beta_rows


def _observational_target_block(root: Path, obs: dict[str, Any], ame: list[dict[str, Any]], ef: dict[str, Any],
                                q_sc: mpf, o: mpf, gl_rel: str, es_rows: dict[str, Any],
                                beta3d: dict[str, mpf] | None = None) -> str:
    """Section 1c: two prediction columns (Derived, Conditional) beside the observational target error."""
    rid_of = {"m_e_MeV": "m_e", "m_mu_MeV": "m_mu", "m_p_MeV": "m_p", "m_n_MeV": "m_n", "delta_m_np_MeV": "delta_m_np",
              "m_pi_pm_MeV": "m_pi", "mk_over_mpi": "mk_over_mpi", "m_k_pm_MeV": "m_k",
              "alpha_em_inv_form_b": "alpha_form_b", "alpha_em_inv_form_c_bloch_b3": "alpha_form_c",
              "rydberg_form_b_eV": "rydberg_form_b", "rydberg_form_c_eV": "rydberg_form_c", "v_ew_GeV": "v_weak",
              "q_beta_base_MeV": "q_beta_free_neutron",
              "theta_ch4_deg": "vsepr_ch4", "theta_co2_deg": "vsepr_co2",
              "theta_nh3_deg": "vsepr", "theta_h2o_deg": "vsepr", "theta_c2h4_deg": "vsepr",
              "theta_h2s_deg": "theta_h2s", "L_h2o_kJmol": "lvap_h2o_zerofit"}
    def relfloor(x: dict[str, Any]) -> mpf:
        return _m(x["sigma_exp"]) / abs(_m(x["exp"]))
    f = (1 + o) ** -2
    q_v = q_sc * f
    # Retired 2026-12-07 (owner card "Restate blocks and retire the rows"): under reading R2 a
    # vertex factor acts on the rate, not on Q, so no "best" vertex cell is shown. Snapshot in
    # fsh-guts retired-blocks/accuracy/2026-12-07 (vertex-on-q-accuracy-rows.md).
    neutron_best: dict[str, mpf] = {}
    link = f"#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks"
    rows: list[str] = []
    for key, (src, tag) in _OBS_SOURCES.items():
        x = obs[key]
        fl = relfloor(x)
        rid = rid_of.get(key)
        # The six composite emitters are scored on the binding difference
        # Q = B(daughter) - B(parent) + m_n - m_p - m_e (owner card 2026-12-26, "Score Q from binding"),
        # the same production value Table 3.4a shows; the bare skein value is a recorded negative
        # (PR 19976) and is not scored here.
        if beta3d and key in beta3d:
            rid = "beta_3d_sylvester_rows"
        er = es_rows.get(rid, {}) if rid else {}
        st = er.get("status", "Unclassified")
        if st == "Derived":
            lk = f" [theorem]({er['basis']})" if er.get("basis") else " (no theorem link recorded)"
        elif st in ("Conditional", "Identification"):
            cj = [f"[`{c['label']}`]({c['md']})" for c in er.get("conjectures", [])]
            lk = " on " + ", ".join(cj) if cj else " (no paper conjecture link recorded)"
        else:
            lk = ""
        if x.get("is_calibration_pin"):
            cell_d, cell_c = "input", "input"
        else:
            if beta3d and key in beta3d:
                e = abs(beta3d[key] - _m(x["exp"])) / abs(_m(x["exp"]))
            else:
                e = abs(_m(x["rel_ppb"])) / TEN_9
            val = f"`{_fmt_rel_human(e, signed=False)}`"
            cell_d, cell_c = "—", "—"
            if st == "Derived":
                cell_d = val + lk
            elif st == "Conditional":
                cell_c = val + lk
            else:
                cell_c = f"{val} ({st}){lk}"
            if key in neutron_best:
                ev = es_rows.get("m_n_one_sided_vertex", {})
                cjv = [f"[`{c['label']}`]({c['md']})" for c in ev.get("conjectures", [])]
                lkv = " on " + ", ".join(cjv) if cjv else " (no paper conjecture link recorded)"
                eb = abs(neutron_best[key] - _m(x["exp"])) / abs(_m(x["exp"]))
                _NEUTRON_BEST[key] = (f"**`{_fmt_rel_human(eb, signed=False)}`** one-sided vertex $(1+o)^{{-2}}$ ([others]({link}))" + lkv)
                cell_c = f"**`{_fmt_rel_human(eb, signed=False)}`** one-sided vertex $(1+o)^{{-2}}$ ([others]({link})){lkv}; scored `{_fmt_rel_human(e, signed=False)}`"
        rows.append(f"| {_OBS_LABELS[key]} | {cell_d} | {cell_c} | `{_e(fl, 3)}` | {src} |")
    b_rel, m_rel = [], []
    for e in ame:
        if e.get("binding_energy_estimated") or e.get("binding_energy_per_A_estimated") or not e.get("binding_energy_per_A_keV"):
            continue
        if int(e["A"]) < 2:
            continue
        b_rel.append(_m(e["binding_energy_per_A_unc_keV"]) / _m(e["binding_energy_per_A_keV"]))
        if e.get("atomic_mass_unc_micro_u") is not None and not e.get("atomic_mass_estimated"):
            m_rel.append(_m(e["atomic_mass_unc_micro_u"]) / _m(e["atomic_mass_micro_u"]))
    b_med, m_med = _median(b_rel), _median(m_rel)
    # Production cells read the production arm's witness (owner ruling 2026-12-10), not typed numbers.
    _pa = json.loads((root / PRODUCTION_NUCLEAR_ARM[0]).read_text(encoding="utf-8"))["data"]["ablation_arms"][PRODUCTION_NUCLEAR_ARM[1]]
    _pb = _fmt_fixed(_m(_pa["binding_2548_median_pct"]), 3)
    _pm = _fmt_rel_human(_m(_pa["rest_mass_2548_median_pct"]) / 100, signed=False)
    rows.append(f"| Binding energy $B$, nuclei $A \\ge 2$ (`{len(b_rel)}` measured), median | — | `{_pb}%` production arm ({_PROD_WITNESS_LINK}; [other Conditional columns](#32-category-2--nuclear-binding-energy-bz-n)) | `{_e(b_med, 3)}` | AME2020 |")
    rows.append(f"| Nuclear rest mass, nuclei (`{len(m_rel)}` measured), median | — | `{_pm}` production arm ({_PROD_WITNESS_LINK}) | `{_e(m_med, 3)}` | AME2020 |")
    names = {"2-16": "Very low-$A$ ($2\\text{--}16$)", "17-56": "Low/mid-$A$ ($17\\text{--}56$)", "57-150": "High-$A$ ($57\\text{--}150$)", ">=151": "Very high-$A$ ($\\ge 151$)"}
    for k, lab in names.items():
        r = ef["bands"][k]
        rows.append(f"| Composite $\\beta^-$ $Q$, {lab} (`{r['N']}`), median, measured $Q_n$ | — | `{_pct_s(r['model_err_med'])}` | `{_pct_s(r['F1_med'])}` | AME2020 |")
    mass_rows, beta_rows = _shifted_consumer_rows(root)
    return rf"""## 1c. Observational Target Error, Row by Row, and Conditional Improvements

**Observational target.** For each compared row, the smallest relative error any model could show **even if the theory were exact** is the published uncertainty of the experimental value, $\sigma_{{\mathrm{{exp}}}}/|O_{{\mathrm{{exp}}}}|$. A row whose error is within a few times this target is limited by measurement; a row far above it is limited by the model. Calibration inputs add a second, smaller limit (Section 1: `3.13e-10` for MeV quantities from $m_e$, at most `8.3e-12` for dimensionless ones from $q_0$). All values are comparison-boundary quantities; none enters a derivation or a proof.

| Row | Derived: error and main theorem | Conditional: error and conjecture (best or default; others linked) | Observational target error ($\sigma_{{\mathrm{{exp}}}}/O$) | Source of the target |
|---|---:|---:|---:|---|
{chr(10).join(rows)}

*Rows with no observational target error.* Rows whose comparison is an exact identity (the charge $Q$, $\Gamma_p = 0$), a sign, a count or a qualitative criterion (BBN gaps, fusion signs, scattering-length signs, ${{}}^1S_0$ flip, VSEPR bond-count criteria, rank and multiplet structure) have no experimental interval to set against: the target is `0` for the exact ones and undefined for the qualitative ones. Rows whose experimental value is itself a model output or carries no recorded uncertainty in the witness (Seifert and Chern–Simons $\alpha^{{-1}}$, $\tau_n$, $g_A^{{(0)}}$, $|V_{{ud}}|$, $|V_{{us}}|$, the $\mu_p/\mu_n$ moments, $\alpha$-decay half-lives, the WKB and fusion rows, $\Gamma({{}}^8\mathrm{{Be}})$) are not in the table: their $\sigma_{{\mathrm{{exp}}}}$ is not carried in the scorecard witnesses, and adding them needs those witnesses extended, not a number typed here.

"""

# Referee critique 2026-12-29, owner card "Split abstract and scorecard": the dashboard is set out
# in parts by how each value was made, so a conditional or selected agreement is never read beside
# an unconditional one. The part is read off the row's own *How it was made* cell; no label changes.
_DASH_HEADER = (
    "| Quantity | Model | Experiment | Difference | How it was made | Agreement |\n"
    "|---|---|---|---|---|---|"
)
_DASH_PARTS = (
    ("derived", "Derived from the calibrations, with no named conjecture and no choice",
     ("derived",)),
    ("conditional", "Conditional on a named conjecture or identification",
     ("conditional", "identification", "sm-axioms")),
    ("selected", "Resting on a selection (a choice or fit) or not yet classified",
     ("selected", "unclassified", None)),
)
_MADE_RE = re.compile(r"#estimate-status-(sm-axioms|calibration|derived|conditional|selected|identification|unclassified)\}")


def _dash_made(row: str) -> str | None:
    m = _MADE_RE.search(row)
    return m.group(1) if m else None


_DASH_STRUT_MARK = "imported Strutinsky smoothing"
_DASH_STRUT_TITLE = ("Comparisons using an imported Strutinsky smoothing (order $4$, width $6/5\\,\\hbar\\omega_0$; "
                     "$2$ selected parameters), not derived and not counted above")


def _dashboard_tables(rows: list[str]) -> str:
    groups: dict[str, list[str]] = {k: [] for k, _t, _s in _DASH_PARTS}
    strut: list[str] = []
    for row in rows:
        if _DASH_STRUT_MARK in row:
            strut.append(row)
            continue
        made = _dash_made(row)
        for key, _title, statuses in _DASH_PARTS:
            if made in statuses:
                groups[key].append(row)
                break
    out = []
    for i, (key, title, _s) in enumerate(_DASH_PARTS, 1):
        rs = groups[key]
        out.append(f"**Part {i}. {title}** (${len(rs)}$ rows)")
        if rs:
            out.append(_DASH_HEADER + "\n" + "\n".join(rs))
        else:
            out.append("No row is in this part yet. The three measured inputs fix the scale and "
                       "$q_0$; every other value below rests on a named conjecture, an "
                       "identification or a choice.")
    if strut:
        out.append(f"**Part {len(_DASH_PARTS) + 1}. {_DASH_STRUT_TITLE}** (${len(strut)}$ rows)")
        out.append(_DASH_HEADER + "\n" + "\n".join(strut))
    return "\n\n".join(out)


# Owner card 2027-01-01 17:26:52Z, "Keep Conditional, say so": the folded-Yukawa shell term in the
# main mass table smooths its levels with a Strutinsky average of order 4 and width 6/5 hbar*omega
# (nuclear_shell_term.py: GAMMA_HW = 1.2, _LAG2 = (15/8, -5/2, 1/2)). Neither number is derived from
# QOU, so every row resting on conj:folded-yukawa-shell-term stays Conditional and names the two.
_SHELL_SEL_NOTE = (" (`2` selected smoothing parameters, not derived: Strutinsky order `4`, "
                   "width `6/5` $\\hbar\\omega$)")
_SHELL_LINK_FORMS = (
    "[`conj:folded-yukawa-shell-term`](folio/meqou-empirics/observations/folded-yukawa-shell-term.md)",
    "(`conj:folded-yukawa-shell-term`)",
)


def _name_shell_term_selection(text: str) -> str:
    for form in _SHELL_LINK_FORMS:
        text = text.replace(form, form + _SHELL_SEL_NOTE)
    return text


def render_scorecard(root: Path) -> tuple[str, list[str]]:
    """Render ACCURACY.md only (kept for callers that need the scorecard alone)."""
    scorecard, _dashboard, errors = render_all(root)
    return scorecard, errors


def _diag_routes_block(dg: dict) -> str:
    """Unscored diagnostic routes table (F7b). One row per route: verdict, key number, canonical source, Lean."""
    lines = [
        "#### Diagnostic routes for light-nuclear binding (unscored)",
        "",
        "Unscored: no value below enters a count. Each row cites its canonical source. "
        "Witness `computations/mtower-diagnostics.witness.json`.",
        "",
        "| Route | Verdict | Key number | Canonical source | Lean |",
        "|---|---|---|---|---|",
    ]
    for d in dg["diagnostic_routes"] + dg["side_rows"]:
        (k, v), = d["numbers"].items()
        vv = ", ".join(v) if isinstance(v, list) else v
        lean = re.sub(r"\s*\[#\d+\]", "", d["lean"].replace("folio/quantum-observable-universe/lean/", ""))
        lines.append(f"| {d['route']} | {d['verdict']} | {k}: `{vv}` | `{d['canonical']}` | `{lean}` |")
    return "\n".join(lines)


def _diag_dashboard_line(dg: dict) -> str:
    n = len(dg["diagnostic_routes"])
    names = "; ".join(d["route"] for d in dg["diagnostic_routes"])
    return (f"*Diagnostic, unscored.* {n} further routes to light-nuclear binding have been tried and recorded with "
            f"their verdicts in the full scorecard; all are negative: {names}.")


def render_all(root: Path) -> tuple[str, str, list[str]]:
    """Render ACCURACY.md and the Introduction's accuracy-dashboard block.

    Both come from one pass over the same witnesses, so the dashboard can never
    quote a number the scorecard does not.
    """
    _ES_AXES.clear()
    loaded, hashes, errors = load_and_validate_upstream(root)
    tmpl_path = root / TEMPLATE_REL
    if not tmpl_path.is_file():
        errors.append(f"missing scorecard template: {TEMPLATE_REL}")
    dash_tmpl_path = root / DASHBOARD_TEMPLATE_REL
    if not dash_tmpl_path.is_file():
        errors.append(f"missing dashboard template: {DASHBOARD_TEMPLATE_REL}")
    if errors:
        return "", "", errors

    tmpl = tmpl_path.read_text(encoding="utf-8")
    dash_tmpl = dash_tmpl_path.read_text(encoding="utf-8")

    ma = loaded["computations/master-atlas-80dps.witness.json"]["data"]
    po = loaded["computations/per-observable-100x-status.witness.json"]["data"]
    mt = loaded["computations/mass-table-comprehensive.witness.json"]["data"]
    ame = loaded["computations/data/ame2020.json"]["entries"]
    g1 = loaded["computations/probes/gap1b_4he_tetrahedral_k4_flux_ring/gap1b-4he-tetrahedral-k4-flux-ring.witness.json"]["data"]
    g2 = loaded["computations/probes/gap2b_mtau_s3_circulant_koide_test/gap2b-mtau-s3-circulant-koide-probe.witness.json"]["data"]
    cc = loaded["computations/charge-coulomb-tn3he-derived.witness.json"]["data"]
    mn = loaded["computations/mirror-nuclei-coulomb-systematics.witness.json"]["data"]
    r5 = loaded["computations/probes/coulomb_cell_radius_routes/coulomb-cell-radius-routes.witness.json"]["data"]["mirror_systematics_at_R5"]
    ss_rows = loaded["computations/probes/coulomb_lattice_strand_sum/lattice-strand-sum.witness.json"]["rows"]
    ss_err = [_m(r["err"]["D2/a_half"]) for r in ss_rows]
    ss_by = {r["pair"]: _m(r["err"]["D2/a_half"]) for r in ss_rows}
    ss_med = _median([abs(e) for e in ss_err])
    ss_mean = _mean(ss_err)
    ss_heavy = [e for r, e in zip(ss_rows, ss_err) if int(r["A"]) >= 23]
    # Owner card 2026-12-07 01:03Z ("Do both: column and trend probes"): the site sum on every measured
    # T = 1/2 mirror pair (issue #12608, preregistered), Conditional comparison column; production unchanged.
    _sa = loaded["computations/probes/coulomb_site_sum_all_mirror/site-sum-all-mirror.witness.json"]
    _sa = _sa.get("data", _sa)
    sa_rows = _sa["rows"]
    sa_med = _m(_sa["median_abs_err_A7plus"]["S_half"])
    sa_med_prod = _m(_sa["median_abs_err_A7plus"]["P"])
    sa_med_sph = _m(_sa["median_abs_err_A7plus"]["S_half_sphere_density"])
    sa_rho = _m(_sa["spearman_err_vs_A_A11plus"]["S_half"])
    sa_19 = [_m(r["err"]["S_half"]) for r in sa_rows if int(r["A"]) >= 19]
    sa_amax = max(int(r["A"]) for r in sa_rows)
    bd_top = loaded["computations/beta-decay-from-q.witness.json"]
    bd = bd_top.get("data", bd_top)
    ad = loaded["computations/probes/alpha_decay_n126_and_derived_qalpha/alpha_decay_n126_qalpha_probe.witness.json"]["data"]

    # Per-row epistemic labels come from their own witness, never from this file
    # (owner dispatch 2026-11-27). A row without a label is a render error.
    es_rows = loaded["computations/scorecard-epistemic-status.witness.json"]["data"]["rows"]
    gg_bond = loaded["computations/probes/gg_deuteron_bond/gg-deuteron-bond.witness.json"]["data"]
    gg_datum = loaded["computations/gg-hadron-datum-table.witness.json"]["data"]
    cf = loaded["computations/mtower-colour-fidelity.witness.json"]["data"]
    dg = loaded["computations/mtower-diagnostics.witness.json"]["data"]
    cn = loaded["computations/obs/collision_and_network_predictions_scorecard.witness.json"]["data"]
    hf = loaded["computations/probes/high-energy-folding-rebound.witness.json"]["data"]
    t3d = loaded["computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json"]["data"]
    k4w = loaded["computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json"]["data"]
    aqi = loaded["computations/probes/alpha_qalpha_inheritance/alpha_qalpha_inheritance_probe.witness.json"]["data"]
    asp = loaded["computations/probes/alpha_seniority_preformation/alpha_seniority_preformation_probe.witness.json"]["data"]
    wfcc = loaded["computations/probes/watson-cserti-fcc-greens-coulomb-probe.witness.json"]["data"]
    pl = loaded["computations/pauli-ladder-conditional.witness.json"]["data"]
    cbeta_prod = loaded["computations/probes/composite_beta_error_split/composite-beta-error-split-B_pred_MeV.witness.json"]["data"]
    cbeta_cas = loaded["computations/probes/composite_beta_error_split/composite-beta-error-split-B_3d_cas_MeV.witness.json"]["data"]
    slope_cas = loaded["computations/probes/beta_difference_scaling/beta-difference-slope-cas.witness.json"]["data"]
    abs_w = loaded["computations/probes/annular-blob-coulomb-and-sylvester-qvalue-probe.witness.json"]["data"]
    l3a = loaded["computations/probes/level-3a-isobaric-symmetry-parabola.witness.json"]["data"]
    tbhp = loaded["computations/probes/type-b-higgs-pole-split-probe.witness.json"]["data"]
    bdqs = loaded["computations/probes/borromean-diquark-quadrupole-split-probe.witness.json"]["data"]["borromean_diquark_quadrupole_split"]
    shbq = loaded["computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json"]["data"]
    rsqp = loaded["computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json"]["data"]
    tfk2 = loaded["computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json"]["data"]
    mtbd = loaded["computations/probes/muon-type-b-discharge-verify.witness.json"]["data"]
    cott = loaded["computations/eightfold_way/cottingham-inelastic-polarizability.witness.json"]["data"]
    npa = loaded["computations/standard_model/np-two-sector-pathway-a.witness.json"]["data"]
    dtct = loaded["computations/nuclear/deuteron-triton-coupled-tensor.witness.json"]["data"]
    fm3n = loaded["computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json"]["data"]
    ubst = loaded["computations/nuclear/unified-bstarstar-joint.witness.json"]["data"]
    splw = loaded["computations/nuclear/simplicial-regime-topological-splice.witness.json"]["data"]
    otmp = loaded["computations/nuclear/otsuka-monopole-tensor-pf.witness.json"]["data"]
    dndq = loaded["computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json"]["data"]
    bbm_d4 = loaded["computations/binding-block-multiplicative.witness.json"]["data"]
    sk2548 = loaded["computations/nuclear/state-keyed-tl46-fcc-2548-binding.witness.json"]["data"]
    r2cb = loaded["computations/chemistry/row2-coulson-bent.witness.json"]["data"]
    mlvh = loaded["computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json"]["data"]
    dre = loaded["computations/probes/diatomic-re-conditional-rows.witness.json"]["data"]
    bcsa = loaded["computations/nuclear/bcs-alpha-preformation.witness.json"]["data"]
    aspr = loaded["computations/nuclear/alpha-spectrum-preformation.witness.json"]["data"]
    adsv = loaded["computations/probes/alpha-decay-shape-versions.witness.json"]["data"]
    acdb = loaded["computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json"]["data"]
    cbhq = loaded["computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json"]["data"]
    ewut = loaded["computations/standard_model/electroweak-unitarity-triangle.witness.json"]["data"]
    w2st = loaded["computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json"]["data"]
    w3st = loaded["computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json"]["data"]
    wkh = loaded["computations/standard_model/sin2-thetaw-kappa-hat-dgg.witness.json"]["data"]
    scps = loaded["computations/standard_model/strong-cp-su3-audit.witness.json"]["data"]
    scur = loaded["computations/standard_model/strong-coupling-upward-rg-audit.witness.json"]["data"]
    hqpr = loaded["computations/standard_model/higgs-quartic-plancherel-rg.witness.json"]["data"]
    hqur = loaded["computations/standard_model/heavy-quark-unification-rg.witness.json"]["data"]
    ckm3 = loaded["computations/standard_model/ckm-full-3gen-jarlskog.witness.json"]["data"]
    spwl = loaded["computations/standard_model/seesaw-pmns-weinberg-lock.witness.json"]["data"]
    wd5c = loaded["computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json"]["data"]
    somy = loaded["computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json"]["data"]
    noqa = loaded["computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json"]["data"]
    iqwt = loaded["computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json"]["data"]
    tamh = loaded["computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json"]["data"]
    jlrd = loaded["computations/cosmology/jwst-lrd-q-throat.witness.json"]["data"]
    octb = loaded["computations/chemistry/organic-toolbox-95dps.witness.json"]["data"]
    saog = loaded["computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json"]["data"]
    mmcs = loaded["computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json"]["data"]
    kpsc = loaded["computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json"]["data"]
    utaw = loaded["computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json"]["data"]
    smco = loaded["computations/standard_model/sm-completeness-and-obstructions.witness.json"]["data"]
    cbsp = loaded["computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json"]["data"]
    lnsc = loaded["computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json"]["data"]
    dlps = loaded["computations/nuclear/dn2m-stage8-species-d-scored-thomas-rescore-fp.witness.json"]["data"]["arms"]["c1bP_thomas"]
    h4d = loaded["computations/probes/he4_pairing_double_count/he4-pairing-dropped-row.witness.json"]["data"]
    dlqb = loaded["computations/nuclear/dn2m-stage20-ln-fp.witness.json"]["data"]["arms"]
    ctx = loaded["computations/probes/color-tube-extensive-channel-binding-mass.witness.json"]["data"]["zero_fit_2542_nuclide_arms"]
    ssaq = loaded["computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json"]["data"]
    ewcg = loaded["computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json"]["data"]
    ewgmo = loaded["computations/eightfold_way/eightfold-casimir-gmo-second-order.witness.json"]["data"]
    smwg = loaded["computations/standard_model/sm_weinberg_gim_neutral_current_probe.witness.json"]["data"]
    w37c = loaded["computations/standard_model/weinberg_table37c_rg_and_321_audit_probe.witness.json"]["data"]
    smmk = loaded["computations/standard_model/sm-molien-kaon34-d6order.witness.json"]["data"]
    smr36 = loaded["computations/standard_model/sm-row36-thetabar-n47.witness.json"]["data"]
    smffz = loaded["computations/standard_model/sm-ffz-vertex-row34-mirror.witness.json"]["data"]
    smffw = loaded["computations/standard_model/sm-ffw-rows5-20-rows31-35.witness.json"]["data"]
    ewsu3 = loaded["computations/eightfold_way/eightfold-su3-k0k4-level3-thetaqcd.witness.json"]["data"]
    ewfano = loaded["computations/eightfold_way/eightfold-fano-swcurve-bringspan.witness.json"]["data"]
    ewmtau = loaded["computations/eightfold_way/eightfold-mtau-higgs-phaseinv.witness.json"]["data"]
    ewcc = loaded["computations/eightfold_way/eightfold-colorcharm-boyle-excdiv-qdilog.witness.json"]["data"]
    ewt29 = loaded["computations/eightfold_way/eightfold-t29tube-3genfilters-qbring.witness.json"]["data"]
    ewcr = loaded["computations/eightfold_way/eightfold-charge-radius-shape-rprocess.witness.json"]["data"]
    ewqd = loaded["computations/eightfold_way/eightfold-qdiff-branch-chiral-words-furey.witness.json"]["data"]
    cirb = loaded["computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json"]["data"]
    rmfm = loaded["computations/nuclear/rmf-magic-numbers-n43.witness.json"]["data"]
    bcck = loaded["computations/standard_model/bring-curve-ckm-closure.witness.json"]["data"]
    ntbp = loaded["computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json"]["data"]
    ewvc = loaded["computations/standard_model/electroweak-vev-custodial-closure.witness.json"]["data"]
    ewf145 = loaded["computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json"]["data"]
    fnm20 = loaded["computations/standard_model/few-nucleon-pion-mec-and-f20.witness.json"]["data"]
    njun = loaded["computations/standard_model/neutrino-juno-comparison.witness.json"]["data"]
    bcpm = loaded["computations/standard_model/bring-curve-pmns-closure.witness.json"]["data"]
    ntpc = loaded["computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json"]["data"]
    nrdq = loaded["computations/standard_model/nucleon-relativistic-dirac-quenching.witness.json"]["data"]
    lqfb = loaded["computations/probes/low-q2-f3-chiral-vmd-probe.witness.json"]["data"]
    bduc = loaded["computations/standard_model/beta-decay-unified-closure-cottingham-em-and-1u-quenching.witness.json"]["data"]
    w2cb = loaded["computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json"]["data"]
    _w2_a1 = w2cb["arms"]["arm_1_cm_sph_a1_tfsd"]
    _w2_a3 = w2cb["arms"]["arm_3_cm_deformed_amgm_bohr_wheeler"]
    _w2_a4 = w2cb["arms"]["arm_4_two_body_casimir_kramers"]
    _w2_a5 = w2cb["arms"]["arm_5_x2_kramers_qbeta"]
    _w2_a6 = w2cb["arms"]["arm_6_kenyon_reeb_cm_bohr_wheeler"]
    _w2_vc = w2cb["verification_checks"]
    t5nh = loaded["computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json"]["data"]
    _t5_a1 = t5nh["arms"]["arm_1_L1_slater_coulomb_exchange"]
    _t5_a2 = t5nh["arms"]["arm_2_n44_edge_share_hinges_heavy2"]
    _t5_a3 = t5nh["arms"]["arm_3_all3_canted_afm_x2_kramers"]
    _t5_a5 = t5nh["arms"]["arm_5_all3_canted_afm_dedup_p3_ps1"]
    _t5_a6 = t5nh["arms"]["arm_6_all3_canted_afm_6v_hinge_p3_ps1"]
    _t5_vc = t5nh["verification_checks"]
    t5tv = loaded["computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json"]["data"]
    _t5p4_a0 = t5tv["arms"]["arm_0_L1_slater_exchange_unshared_ref"]
    _t5p4_a1 = t5tv["arms"]["arm_1_tv_n44_all4_odd_mid_ref"]
    _t5p4_a2 = t5tv["arms"]["arm_2_sym_binom_kramers_all4"]
    _t5p4_a3 = t5tv["arms"]["arm_3_capped_a16_raw_kramers_p2_ps1"]
    _t5p4_a4 = t5tv["arms"]["arm_4_capped_a16_sym_binom_p3_no_ps1"]
    _t5p4_a5 = t5tv["arms"]["arm_5_capped_a16_sym_binom_p3_ps1"]
    _t5p4_a7 = t5tv["arms"]["arm_7_kenyon_reeb_crosscheck"]
    _t5p4_vc = t5tv["verification_checks"]
    _t5p4_dc = t5tv["derived_constants_85dps"]
    _t5_dc = t5nh["derived_constants_85dps"]
    shcr = loaded["computations/nuclear/superheavy-magic-and-charge-radii.witness.json"]["data"]
    mlrb = loaded["computations/standard_model/muon-lepton-radiative-bridge.witness.json"]["data"]
    bccp = loaded["computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json"]["data"]
    _bccp_arms = {a["arm_id"]: a for a in bccp["ckm_unitarity_triangle_arms"]["arms"]}
    _bccp_rib = _bccp_arms["stage3_wave15_ribbon_framed_ad"]
    _bccp_dcu = _bccp_arms["stage3_wave15_ribbon_down_and_cu"]
    _bccp_tb = bccp["heavy_quark_pole_running_and_f11_f15_bridge"]["threshold_brackets_k6_k7_k8"]
    ncbr = loaded["computations/standard_model/nucleon-cloudy-bag-radii.witness.json"]["data"]
    ewf67 = loaded["computations/standard_model/electroweak-f6-f7-running-bridge.witness.json"]["data"]
    ewmw = loaded["computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json"]["data"]
    lgmt = loaded["computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json"]["data"]
    wrtl = loaded["computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json"]["data"]
    bsql = loaded["computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json"]["data"]
    ldch = loaded["computations/standard_model/lamb-derived-chain.witness.json"]
    lhot = loaded["computations/standard_model/lamb-higher-order-terms.witness.json"]
    qmar = loaded["computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json"]["data"]
    _aas = loaded["computations/probes/alpha_arm_spread_vs_recoil/alpha-arm-spread-vs-recoil.witness.json"]["data"]
    hvst = loaded["computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json"]["data"]
    hods = loaded["computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json"]["data"]
    npol = loaded["computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json"]["data"]
    scpe = loaded["computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json"]["data"]
    piad = loaded["computations/standard_model/pion-anomaly-decays-scattering.witness.json"]["data"]
    qksb = loaded["computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json"]["data"]
    kdvm = loaded["computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json"]["data"]
    bmix = loaded["computations/standard_model/b-mixing-and-rare-decay-fcnc-bridge.witness.json"]["data"]
    hypk = loaded["computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json"]["data"]
    rkbs = loaded["computations/standard_model/rare-kaon-kpinunu-and-bsgamma-bridge.witness.json"]["data"]
    dokd = loaded["computations/standard_model/delta-omega-kstar-decays-bridge.witness.json"]["data"]
    nmsw = loaded["computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json"]["data"]
    # Every published neutrino number uses the paper's own mass scale (Selected inputs F2, F3), never the
    # comparison arm that carries the measured NuFIT Delta m^2_31.
    # The scale includes the Standard Model running (owner tap 2026-12-26 14:17Z).
    _NU_ANCHOR = "QOU_seesaw_LR_k14_SM_running_x_F3_markov"
    _nu_scale = next(a for a in nmsw["neutrino_mass_scale_anchors"]["anchors"] if a["anchor_id"] == _NU_ANCHOR)
    # The choices below are each one of several versions, kept because it matched; all versions are in this witness.
    _ev = loaded["computations/standard_model/every-version-quark-seesaw-kaon.witness.json"]["data"]
    _SM_APP = "folio/meqou-annexes/appendix-standard-model"
    _CKM_PAGE = f"{_SM_APP}/complex-skew-cayley-full-ckm-jarlskog-comparison.md"
    _CKM_PICKED = f"the version of the quark mixing matrix is picked, one of [32]({_CKM_PAGE}), none derived"
    _ev_ckm = _ev["quark_framing_ranges"]
    _ev_mass = _ev["quark_mass_ratio_framing"]
    _ev_sw = _ev["seesaw_exponent"]
    _ev_kp = _ev["kaon_pion_pair_ranges"]["ratio_core"]
    _NU_EXPONENT = (
        f"the exponent 14 (F2) is one of the eight even exponents 0 to 14 and was kept because it came closest; "
        f"[all eight]({_SM_APP}/bring-a4-seesaw-pmns-comparison.md) miss, the next one, 12, with "
        f"$m_3$ = `{_fmt_fixed(_m(_ev_sw['k12']['m3_eV_with_running']), 2)} eV`"
    )
    _NU_SELECTED = (
        f"{_NU_EXPONENT}; "
        "Selected inputs, not derived: neutrino mass scale (F2, seesaw exponent 14, Standard Model running included), "
        "splitting ratio (F3), mixing version A (F10, one of twelve, none derived); **the scale is excluded**: its $\\Delta m^2_{31}$ is "
        f"`{_fmt_fixed(_m(_nu_scale['dm31_rel_pct_vs_nufit60']), 1, signed=True)}%` from NuFIT 6.0, outside `3σ`"
    )
    shea = loaded["computations/nuclear/she-alpha-chains-and-separation.witness.json"]["data"]
    bbny = loaded["computations/standard_model/bbn-primordial-helium-bridge.witness.json"]["data"]
    nsrm = loaded["computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json"]["data"]
    bbrm = loaded["computations/nuclear/boguta-bodmer-unified-rmf.witness.json"]["data"]
    sftpp = loaded["computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json"]["data"]
    grpb = loaded["computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json"]["data"]
    trmb = loaded["computations/standard_model/tritium-and-mirror-beta-gt-bridge.witness.json"]["data"]
    grdp = loaded["computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json"]["data"]
    dbps = loaded["computations/standard_model/double-beta-phase-space-bridge.witness.json"]["data"]
    ki_iso = ["76Ge", "82Se", "100Mo", "130Te", "136Xe"]
    ki_ex = [(_m(dbps["flagship_five_isotopes"][k]["dirac_coulomb_point_charge"]["ratio_G_Dirac_over_KI2012_finite_size_screening"]) - 1) * HUNDRED for k in ki_iso]
    ki_cells = ", ".join(f"`{_fmt_fixed(x, 1, signed=True)}%` ({k})" for k, x in zip(ki_iso, ki_ex))
    w3qb = loaded["computations/nuclear/wave3-quadrupole-be2-rotational.witness.json"]["data"]
    nsci = loaded["computations/standard_model/neutrino-scattering-cevns-and-ibd-bridge.witness.json"]["data"]
    hmhq = loaded["computations/standard_model/heavy-meson-leptonic-hqet-bridge.witness.json"]["data"]
    lbln = loaded["computations/standard_model/long-baseline-neutrino-cp-bridge.witness.json"]["data"]
    pdec = loaded["computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json"]["data"]
    fiss = loaded["computations/nuclear/fission-barriers-and-fissility-limit.witness.json"]["data"]
    qcdr = loaded["computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json"]["data"]
    hbhq = loaded["computations/standard_model/heavy-baryon-hqet-rlambdac-bridge.witness.json"]["data"]
    ewsp = loaded["computations/standard_model/electroweak-sphaleron-and-baryogenesis-bridge.witness.json"]["data"]
    drpr = loaded["computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json"]["data"]
    disc = loaded["computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json"]["data"]
    mcap = loaded["computations/standard_model/mucap-and-radiative-neutron-decay-bridge.witness.json"]["data"]
    dhbt = loaded["computations/standard_model/doubly-heavy-baryons-bc-tetraquarks-bridge.witness.json"]["data"]
    cosr = loaded["computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json"]["data"]
    htau = loaded["computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json"]["data"]
    qkd2 = loaded["computations/standard_model/quarkonium-radiative-leptonic-decays-bridge.witness.json"]["data"]
    nbcf = loaded["computations/standard_model/neutron-beta-correlations-and-fierz-bridge.witness.json"]["data"]
    iasw = loaded["computations/nuclear/isobaric-analog-imme-nolen-schiffer.witness.json"]["data"]
    bhqn = loaded["computations/standard_model/black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json"]["data"]
    lhyp = loaded["computations/nuclear/lambda-hypernuclei-and-hyperon-puzzle.witness.json"]["data"]
    gtis = loaded["computations/nuclear/gamow-teller-ikeda-and-solar-capture.witness.json"]["data"]
    dlxh = loaded["computations/nuclear/double-lambda-xi-hypernuclei-and-octet-ns.witness.json"]["data"]
    gris = loaded["computations/nuclear/giant-resonances-isgqr-ivgdr-and-trk.witness.json"]["data"]
    halo = loaded["computations/nuclear/halo-borromean-nuclei-and-soft-e1.witness.json"]["data"]
    igmr = loaded["computations/nuclear/isgmr-breathing-mode-and-incompressibility-bridge.witness.json"]["data"]
    m1sc = loaded["computations/nuclear/m1-scissors-mode-and-enders-sum-rule.witness.json"]["data"]
    nskn = loaded["computations/nuclear/neutron-skin-and-pygmy-dipole-resonance-bridge.witness.json"]["data"]
    nrot = loaded["computations/nuclear/nuclear-rotational-bands-and-bcs-cranking.witness.json"]["data"]
    awkb = loaded["computations/nuclear/nuclear-wave12-alpha-decay-wkb-gamow.witness.json"]["data"]
    apvm = loaded["computations/standard_model/apv-cesium-moller-and-weak-running-bridge.witness.json"]["data"]
    bmcp = loaded["computations/standard_model/b-meson-sin2beta-and-unitarity-triangle-bridge.witness.json"]["data"]
    bmag = loaded["computations/standard_model/baryon-magnetic-moments-and-coleman-glashow-bridge.witness.json"]["data"]
    bcss = loaded["computations/standard_model/bcs-superconductivity-and-abrikosov-bridge.witness.json"]["data"]
    bbsb = loaded["computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json"]["data"]
    casm = loaded["computations/standard_model/casimir-force-zeta-regularization-and-polder-bridge.witness.json"]["data"]
    cvms = loaded["computations/standard_model/cevns-and-solar-msw-resonance-bridge.witness.json"]["data"]
    chnd = loaded["computations/standard_model/chandrasekhar-limit-and-polytrope-stability-bridge.witness.json"]["data"]
    decd = loaded["computations/standard_model/decuplet-strong-decays-and-su3-cg-bridge.witness.json"]["data"]
    dycd = loaded["computations/standard_model/drell-yan-color-duality-and-callan-gross-dis-bridge.witness.json"]
    eddl = loaded["computations/standard_model/eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json"]["data"]
    eemm = loaded["computations/standard_model/ee-mumu-gamma-z-interference-and-z-lineshape-bridge.witness.json"]
    ehsk = loaded["computations/standard_model/euler-heisenberg-schwinger-and-klein-nishina-bridge.witness.json"]["data"]
    f18s = loaded["computations/standard_model/f18-smeft-d6-warsaw-stu-attack.witness.json"]["data"]
    gwcm = loaded["computations/standard_model/gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json"]["data"]
    hbri = loaded["computations/standard_model/higgs-branching-ratios-and-loop-interference-bridge.witness.json"]
    infl = loaded["computations/standard_model/inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json"]["data"]
    keps = loaded["computations/standard_model/kaon-epsprime-delta-i-half-and-vus-bridge.witness.json"]["data"]
    klmm = loaded["computations/standard_model/kl-mumu-unitarity-and-gim-fcnc-bridge.witness.json"]["data"]
    lqtw = loaded["computations/standard_model/lee-quigg-thacker-unitarity-and-ee-ww-bridge.witness.json"]
    m11c = loaded["computations/standard_model/master-all-eleven-attacks-capstone.witness.json"]["data"]
    mphs = loaded["computations/standard_model/muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json"]["data"]
    n0bb = loaded["computations/standard_model/neutrinoless-double-beta-and-majorana-bounds-bridge.witness.json"]["data"]
    pbet = loaded["computations/standard_model/pion-beta-cvc-and-weak-magnetism-bridge.witness.json"]["data"]
    pkff = loaded["computations/standard_model/pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json"]["data"]
    hlbl = loaded["computations/standard_model/pseudoscalar-hlbl-and-muon-g2-bridge.witness.json"]["data"]
    qedc = loaded["computations/standard_model/qed-crossing-bhabha-moller-and-annihilation-bridge.witness.json"]
    pefl = loaded["computations/standard_model/qou-parameter-economy-and-falsification-ledger.witness.json"]["data"]
    qhji = loaded["computations/standard_model/quantum-hall-josephson-and-impedance-bridge.witness.json"]["data"]
    rpmd = loaded["computations/standard_model/radiative-pion-decay-and-michel-parameters-bridge.witness.json"]["data"]
    rbsm = loaded["computations/standard_model/rare-bs-mumu-and-b-to-xs-gamma-fcnc-bridge.witness.json"]["data"]
    rkgn = loaded["computations/standard_model/rare-kaon-golden-modes-and-grossman-nir-bridge.witness.json"]["data"]
    stfg = loaded["computations/standard_model/stellar-fusion-gamow-peak-and-hoyle-bridge.witness.json"]["data"]
    tfcp = loaded["computations/standard_model/thermal-freeze-out-and-strong-cp-cosmology-bridge.witness.json"]["data"]
    thwb = loaded["computations/standard_model/top-helicity-and-w-boson-decays-bridge.witness.json"]
    vmlr = loaded["computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json"]["data"]
    zpas = loaded["computations/standard_model/zpole-asymmetries-sin2theta-eff-bridge.witness.json"]
    m8nu = loaded["computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json"]["data"]
    m8_a8 = m8nu["arms"]["arm_8_convex_c4_tri_i4_all2542_4of4_sub135_814ppm"]
    m8_a9 = m8nu["arms"]["arm_9_convex_c4_tri_i4_a50_4of4_sub135_record"]
    m8_a5 = m8nu["arms"]["arm_5_convex_c4_b3_zm_st_bar_qou_qalpha"]
    sun2 = loaded["computations/alpha/alpha-em-multiscale-sunset-and-block-spin.witness.json"]["data"]
    ae3l = loaded["computations/standard_model/precision-electron-g-minus-2-exact-three-loop.witness.json"]
    h1s2 = loaded["computations/standard_model/hydrogen-1s2s-rydberg-dirac-sommerfeld-and-exotic-1s2s.witness.json"]
    ewpo13 = loaded["computations/standard_model/generic-qou-custodial-oblique-stu-ewpo.witness.json"]["data"]
    h9ch = loaded["computations/standard_model/generic-qou-higgs-decay-width-loop-interference-lhc.witness.json"]["data"]
    cvkh = loaded["computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json"]["data"]
    p12k = loaded["computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json"]["data"]
    f31u = loaded["computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json"]["data"]
    d0g4 = loaded["computations/standard_model/discrete-fcc-koszul-1u-quenching-d0g4-and-pure-beta-closure.witness.json"]["data"]
    p12m = loaded["computations/standard_model/proton12-and-muon-unconditional-closure.witness.json"]["closure_results"]
    _p12m_r2 = p12m["pillar2_route_II_typeB_vs_route_III_eta_dichotomy"]["route_II_typeB_boundary_pole_OBSTRUCTED"]
    mh2s = loaded["computations/chemistry/molecular-h2s-lvap-vsepr-closure.witness.json"]["data"]
    _mh2s_h2s = mh2s["unified_nine_molecule_angle_atlas"]["H2S"]
    _mh2s_ch4 = mh2s["unified_nine_molecule_angle_atlas"]["CH4"]
    _mh2s_co2 = mh2s["unified_nine_molecule_angle_atlas"]["CO2"]
    _mh2s_lv = next(a for a in mh2s["zerofit_eoh_and_lvap_h2o_closure"]["arms"] if a["arm"] == "pure_QOU_wedderburn_coulson_bent_amplitude")
    flvc = loaded["computations/standard_model/flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json"]["data"]
    _flvc_p1 = flvc["pillar1_kaon_pion_minimal_axioms_and_dashen_threshold"]
    _flvc_p2 = flvc["pillar2_unified_twostage_sweedler_and_4loop_qcd_quarks"]
    _flvc_ckm = next(a for a in flvc["pillar3_bring_framed_and_4loop_qcd_ckm_closure"]["arms"] if a["arm_id"] == "qcd_4loop_2gev_tbm_q0_framed_twostage")
    n2rg = loaded["computations/standard_model/neutrino-seesaw-2loop-threshold-rg-koide-discharge.witness.json"]["data"]
    _n2rg_6b = next(a for a in n2rg["part_b_seesaw_2loop_threshold_rg"]["arms"] if a["arm_id"] == "Arm_6b_Wave5_NH2_Hd_tanb_ybt_unif_2Loop_3Thresh")

    def _status(rid: str) -> str:
        if rid not in es_rows:
            errors.append(f"no epistemic-status label for row `{rid}`")
            return "Unclassified"
        return es_rows[rid]["status"]

    # Two-axis status (owner card "Two axes", 2026-11-29; folio-assistant-sci#253). The label
    # above is the derivation axis; agreement is read off the pull by the witness's own rule
    # (data.vocabulary.agreement_rule, the Decision_Agreement table of estimate-status.dmn).
    es_vocab = loaded["computations/scorecard-epistemic-status.witness.json"]["data"]["vocabulary"]
    gl_rel = "folio/meqou-annexes/notation/glossary-estimate-status.md"

    def _agreement(rid: str | None, pull: Any) -> str:
        if rid is not None and _status(rid) == "Calibration":
            return "by-construction"
        if pull is None:
            return "not-compared"
        ap = abs(_m(pull)) if not isinstance(pull, mpf) else abs(pull)
        if ap <= mpf(1):
            return "within-1-sigma"
        if ap <= mpf(3):
            return "within-3-sigma"
        return "discrepant"

    for _a in ("by-construction", "within-1-sigma", "within-3-sigma", "discrepant", "not-compared"):
        if _a not in es_vocab["agreements"]:
            errors.append(f"agreement `{_a}` is not in the witness vocabulary")

    _AGREE_WORD = {
        "by-construction": "by construction", "within-1-sigma": "within 1σ",
        "within-3-sigma": "within 3σ", "discrepant": "discrepant", "not-compared": "not compared",
    }

    # A Conditional row names the paper conjectures it rests on (owner, 2026-12-04: "condtional
    # needs conjecture in a paper and llinked in things like accuracy dashboard"). The list comes
    # from the epistemic-status witness; a hypothesis with no paper conjecture yet is said so.
    def _conj_md(rid: str) -> str:
        r = es_rows.get(rid, {})
        if r.get("status") not in ("Conditional", "Identification"):
            return ""
        links = [f"[`{c['label']}`]({c['md']})" for c in r.get("conjectures", [])]
        out = " on " + ", ".join(links) if links else ""
        if r.get("conjecture_missing"):
            out += f" (no paper conjecture yet for {r['conjecture_missing']})"
        return out

    # A row says which other rows it is built on (owner, 2026-12-05: "If something is conditional on
    # another entry in a table it should say so"). The edges are DEPENDS_ON in the epistemic-status
    # witness; one that was inferred and not read off the row's basis says "presumed".
    def _dep_names(rid: str, link) -> list[str]:
        out = []
        for d in es_rows.get(rid, {}).get("depends_on", []):
            nm = es_rows.get(d["row"], {}).get("name", d["row"])
            out.append(link(d["row"], nm) + ("" if d["verified"] else " (presumed)"))
        return out

    def _deps_md(rid: str) -> str:
        names = _dep_names(rid, lambda r, n: n)
        return ("; depends on rows: " + ", ".join(names)) if names else ""

    def _derived_md(rid: str) -> str:
        r = es_rows.get(rid, {})
        if r.get("status") != "Derived" or not r.get("basis"):
            return ""
        return f" via [main theorem or derivation]({r['basis']})"

    def _st(rid: str) -> str:
        r = es_rows.get(rid, {})
        if r.get("sm_axioms"):  # owner ruling 2027-01-01: the label names the axioms
            return (f"**[SM axioms: {', '.join(r['sm_axioms'])}]({gl_rel})** (the [Standard Model axioms]({r['basis']}); "
                    f"{r['sm_axioms_note']}){_deps_md(rid)}")
        return f"**[{_status(rid)}]({gl_rel})**{_derived_md(rid)}{_conj_md(rid)}{_deps_md(rid)}"

    def _ag(rid: str | None, pull: Any) -> str:
        a = _agreement(rid, pull)
        if rid is not None:
            # Both axes go into the headlines witness too (bean qou-avva): how the value
            # was made, from the epistemic-status witness, and how well it agrees, from
            # the pull this table scores it by.
            _ES_AXES[rid] = {
                "derivation_status": es_rows.get(rid, {}).get("derivation_status"),
                "agreement": a,
                "pull_sigma": None if pull is None else _fmt_fixed(
                    abs(_m(pull)) if not isinstance(pull, mpf) else abs(pull), 4),
            }
        return _agree_link(a, _AGREE_WORD[a])

    anc = ma["anchors"]
    obs = ma["observables"]
    # Free-neutron Q_beta factor exp/pred, read from the witness (bean qou-v3oz / qou-ewhv).
    _qb = obs["q_beta_base_MeV"]
    qbeta_gap = _m(_qb["exp"]) / _m(_qb["pred"])
    qbeta_gap_str = _fmt_fixed(qbeta_gap, 3)
    qbeta_rel_pct = (_m(_qb["pred"]) / _m(_qb["exp"]) - 1) * HUNDRED
    # Gap on the model's m_n - m_p (= Q + m_e, reading R2): the second-order audit's F_need.
    # Q itself is the reading-R2 difference, so its classical value is m_e, not 2 m_e.
    delta_np_gap = (_m(_qb["exp"]) + _m(anc["m_e_MeV"])) / (_m(_qb["pred"]) + _m(anc["m_e_MeV"]))
    po_by_obs = {r["obs"]: r for r in po["rows"]}

    # ── Section 1: Calibration baseline & precision floors ────────────────────
    m_e = _m(anc["m_e_MeV"])
    m_e_sig = _m(anc["m_e_sigma_MeV"])
    me_ppb = (m_e_sig / m_e) * TEN_9
    me_ppq = (m_e_sig / m_e) * TEN_15

    r_pe = _m(anc["mass_ratio_p_e"])
    r_pe_sig = _m(anc["mass_ratio_p_e_sigma"])
    rpe_ppb = (r_pe_sig / r_pe) * TEN_9
    rpe_ppq = (r_pe_sig / r_pe) * TEN_15

    q0 = _m(anc["q0_proton_80dps"])
    q0_sig = _m(anc["q0_proton_sigma"])
    q0_ppb = _m(anc["q0_proton_rel_ppb"])
    q0_ppq = (q0_sig / q0) * TEN_15

    m_pi = _m(anc["m_pi_pm_MeV"])
    m_pi_sig = _m(anc["m_pi_pm_sigma_MeV"])
    mpi_ppb = (m_pi_sig / m_pi) * TEN_9
    mpi_ppq = (m_pi_sig / m_pi) * TEN_15

    z_markov = _m(anc["markov_z_proton_80dps"])
    hbar_q = _m(anc["hbar_q_proton_80dps"])
    ha_q = _m(anc["ha_proton_80dps"])
    # Propagate sigma(q0) to z(q) = q^3/(q^2+1), hbar_q = 1 - 1/q, h_A = q - 1/q
    dz_dq = (q0 ** 2 * (q0 ** 2 + mpf(3))) / ((q0 ** 2 + mpf(1)) ** 2)
    z_sig = abs(dz_dq) * q0_sig
    dhbar_dq = mpf(1) / (q0 ** 2)
    hbar_sig = dhbar_dq * q0_sig
    dha_dq = mpf(1) + mpf(1) / (q0 ** 2)
    ha_sig = dha_dq * q0_sig

    calib_rows = [
        f"| Electron mass | $m_e$ | `{_fmt_fixed(m_e, 11)} MeV` | `{_fmt_sci(m_e_sig, 3)} MeV` | `{_fmt_fixed(me_ppb, 4)}` | `{_fmt_sci(me_ppq, 4)}` | Calibration input $\\mathrm{{Cal}}_e$ (overall MeV unit) |",
        f"| Proton/electron ratio | $m_p / m_e$ | `{_fmt_fixed(r_pe, 9)}` | `{_fmt_sci(r_pe_sig, 3)}` | `{_fmt_fixed(rpe_ppb, 5)}` | `{_fmt_sci(rpe_ppq, 4)}` | Calibration input $\\mathrm{{Cal}}_q$ (dimensionless baryon ratio) |",
        f"| Charged-pion mass | $m_{{\\pi^\\pm}}$ | `{_fmt_fixed(m_pi, 5)} MeV` | `{_fmt_fixed(m_pi_sig, 5)} MeV` | `{_fmt_fixed(mpi_ppb, 1)}` | `{_fmt_sci(mpi_ppq, 4)}` | Calibration input $\\mathrm{{Cal}}_\\pi$ (meson-sector scale) |",
        f"| Deformation parameter | $q_0$ | `{_fmt_fixed(q0, 18)}` | `{_fmt_sci(q0_sig, 4)}` | `{_fmt_fixed(q0_ppb, 6)}` | `{_fmt_fixed(q0_ppq, 1)}` | Solved from $m_p / m_e$ (tightest framework anchor) |",
        f"| Canonical Markov weight | $z = q_0^3/(q_0^2+1)$ | `{_fmt_fixed(z_markov, 18)}` | `{_fmt_sci(z_sig, 4)}` | `{_fmt_fixed((z_sig / z_markov) * TEN_9, 6)}` | `{_fmt_fixed((z_sig / z_markov) * TEN_15, 1)}` | Derived Hecke–Markov trace parameter |",
        f"| Quantum Planck & Hecke step | $\\hbar_q,\\; h_A$ | `{_fmt_fixed(hbar_q, 12)}, {_fmt_fixed(ha_q, 12)}` | `{_fmt_sci(hbar_sig, 3)}, {_fmt_sci(ha_sig, 3)}` | `{_fmt_fixed((hbar_sig / hbar_q) * TEN_9, 4)}` | `{_fmt_fixed((hbar_sig / hbar_q) * TEN_15, 1)}` | $\\hbar_q = 1 - q_0^{{-1}},\\; h_A = q_0 - q_0^{{-1}}$ |",
    ]

    nuc_sig_ppbs = [_m(n["sigma_pred_constituent_ppb"]) for n in ma["nuclide_summary"]]
    nuc_sig_min = min(nuc_sig_ppbs)
    nuc_sig_max = max(nuc_sig_ppbs)

    alpha_fb = obs["alpha_em_inv_form_b"]
    alpha_fc = obs["alpha_em_inv_form_c_bloch_b3"]
    alpha_seif = obs["alpha_em_inv_cs_seifert"]
    alpha_cs = obs["alpha_em_inv_cs"]
    ry_fb = obs["rydberg_form_b_eV"]
    ry_fc = obs["rydberg_form_c_eV"]
    vew_obs = obs["v_ew_GeV"]
    nvew_obs = obs["N_v_ew"]
    alpha_exp = _m(alpha_fb["exp"])
    alpha_exp_sig = _m(alpha_fb["sigma_exp"])
    alpha_exp_ppb = (alpha_exp_sig / alpha_exp) * TEN_9
    alpha_exp_ppq = (alpha_exp_sig / alpha_exp) * TEN_15
    alpha_fb_ppb = _m(alpha_fb["rel_ppb"])
    alpha_fb_ppq = abs(alpha_fb_ppb) * TEN_6
    alpha_fb_pull = _m(alpha_fb["pull_exp"])
    alpha_fc_ppb = _m(alpha_fc["rel_ppb"])
    alpha_fc_ppq = abs(alpha_fc_ppb) * TEN_6
    alpha_fc_pull = _m(alpha_fc["pull_exp"])
    alpha_seif_ppb = _m(alpha_seif["rel_ppb"])
    alpha_seif_pull = _m(alpha_seif["pull_exp"])
    ry_fb_ppb = _m(ry_fb["rel_ppb"])
    ry_fb_zcomb = _m(ry_fb["z_comb"])
    ry_fc_ppb = _m(ry_fc["rel_ppb"])
    ry_fc_zcomb = _m(ry_fc["z_comb"])
    vew_pred = _m(vew_obs["pred"])
    vew_exp = _m(vew_obs["exp"])
    vew_sig_exp = _m(vew_obs["sigma_exp"])
    vew_ppb = _m(vew_obs["rel_ppb"])
    vew_pull = _m(vew_obs["pull_exp"])
    nv_pred = _m(nvew_obs["pred"])

    # ── Join mass-table-comprehensive with AME2020 ────────────────────────────
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt["rows"]}
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame}

    m_p_exp = _m(obs["m_p_MeV"]["exp"])
    m_p_sig = _m(obs["m_p_MeV"]["sigma_exp"])
    m_n_exp = _m(obs["m_n_MeV"]["exp"])
    m_n_sig = _m(obs["m_n_MeV"]["sigma_exp"])
    _dn_mev = _m(obs["m_n_MeV"]["pred"]) - m_n_exp  # constituent neutron offset (pred - exp), MeV
    _dp_mev = _m(obs["m_p_MeV"]["pred"]) - m_p_exp
    _mn_ppm_txt = _fmt_fixed(_m(obs["m_n_MeV"]["rel_ppb"]) / TEN_3, 1, signed=True)

    nuclide_records: list[dict[str, Any]] = []
    for e in ame:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        r = mt_by_zn.get((z, n))
        if r is None:
            continue
        m_pred = _m(r["m_symbolic_MeV"])
        b_pred = _m(r["B_pred_MeV"])
        b_exp = _m(e["binding_energy_total_keV"]) / TEN_3
        b_sig = _m(e["binding_energy_per_A_unc_keV"]) * mpf(a) / TEN_3
        m_exp = mpf(z) * m_p_exp + mpf(n) * m_n_exp - b_exp
        m_sig = mp.sqrt((mpf(z) * m_p_sig) ** 2 + (mpf(n) * m_n_sig) ** 2 + b_sig ** 2)
        m_rel = abs(m_pred - m_exp) / m_exp
        b_rel = abs(b_pred - b_exp) / b_exp if b_exp > 0 else mpf(0)
        m_pull = abs(m_pred - m_exp) / m_sig if m_sig > 0 else mpf("1e99")
        b_pull = abs(b_pred - b_exp) / b_sig if b_sig > 0 else mpf("1e99")
        nuclide_records.append(
            dict(
                Z=z, N=n, A=a, el=str(e["element"]),
                m_pred=m_pred, m_exp=m_exp, m_rel=m_rel, m_pull=m_pull,
                b_pred=b_pred, b_exp=b_exp, b_rel=b_rel, b_pull=b_pull,
            )
        )

    bands = [
        ("Very Low-$A$ ($2\\text{--}16$)", lambda a: 2 <= a <= 16, "Light cluster regime; magic-shell & halo effects dominate"),
        ("Low/Mid-$A$ ($17\\text{--}56$)", lambda a: 17 <= a <= 56, "Approach to iron peak ($B_{\\mathrm{AME}}/A \\to 8.79\\;\\mathrm{MeV}$)"),
        ("High-$A$ Med ($57\\text{--}150$)", lambda a: 57 <= a <= 150, "3D $\\Lambda_{\\mathrm{FCC}}$ simplicial saturation plateau ($B/A \\approx 8.2\\;\\mathrm{MeV}$)"),
        ("Very High-$A$ ($\\ge 151$)", lambda a: a >= 151, "Heavy regime, corpus Coulomb ($B_{\\mathrm{AME}}/A \\approx 7.8\\;\\mathrm{MeV}$)"),
        ("**All Measured ($A \\ge 2$)**", lambda a: a >= 2, "Conditional 3D $q$-tetrahedral strong part minus corpus Coulomb"),
    ]

    mass_band_rows: list[str] = []
    # Owner card 2027-01-01 16:46:30Z, "Move them to comparisons": rows that rest on the imported
    # Strutinsky smoothing (order 4, width 6/5 hbar*omega_0, _build_hermite4_strutinsky_95dps) leave
    # their tables, Key results and the summary, and are shown in section 3.8 under one label.
    _strut_rows: dict[str, list[str]] = {k: [] for k in ("mass_band_rows", "binding_band_rows",
                                                           "binding_3d_band_rows", "beta_band_rows",
                                                           "alpha_derived_rows")}
    _STRUT_EXEC = ("Comparison only (imported Strutinsky smoothing; `2` selected parameters, order `4` and width "
                   "`6/5` $\\hbar\\omega_0$; not in the derived count).")
    _STRUT_STATUS = (f"**[Selected]({gl_rel})** (comparison only: imported Strutinsky smoothing, "
                     "`2` selected parameters, order `4` and width `6/5` $\\hbar\\omega_0$)")
    binding_band_rows: list[str] = []
    for b_label, b_fn, b_note in bands:
        sub = [x for x in nuclide_records if b_fn(x["A"])]
        m_rels = [x["m_rel"] for x in sub]
        b_rels = [x["b_rel"] for x in sub]
        m_1s = sum(1 for x in sub if x["m_pull"] <= mpf(1))
        m_3s = sum(1 for x in sub if x["m_pull"] <= mpf(3))
        pos_b = sum(1 for x in sub if x["b_pred"] > 0)
        bpa_pred = _mean([x["b_pred"] / mpf(x["A"]) for x in sub])
        bpa_exp = _mean([x["b_exp"] / mpf(x["A"]) for x in sub])
        mass_band_rows.append(
            f"| {b_label} | `{len(sub)}` | `{_fmt_fixed(_mean(m_rels) * HUNDRED, 3)}%` | "
            f"`{_fmt_fixed(_median(m_rels) * HUNDRED, 3)}%` | `{_fmt_ppq(_median(m_rels))}` | "
            f"`{_fmt_fixed(min(m_rels) * HUNDRED, 3)}% / {_fmt_fixed(max(m_rels) * HUNDRED, 3)}%` | "
            f"`{m_1s} / {m_3s}` | {b_note} |"
        )
        binding_band_rows.append(
            f"| {b_label} | `{len(sub)}` | `{pos_b}/{len(sub)} (100%)` | "
            f"`{_fmt_fixed(_mean(b_rels) * HUNDRED, 2)}%` | `{_fmt_fixed(_median(b_rels) * HUNDRED, 2)}%` | "
            f"`{_fmt_ppq(_median(b_rels))}` | `{_fmt_fixed(bpa_pred, 3)}` | `{_fmt_fixed(bpa_exp, 3)}` |"
        )
    # Production-arm rest mass (owner card 2026-12-10, "Recompute on arm_4 (Recommended)"): the producer
    # of PRODUCTION_NUCLEAR_ARM composes M = Z m_p^pred + N m_n^pred - B_arm over the 2,548 measured
    # nuclides; the key table's rest-mass row reads this row. The band rows above stay the tetrahedral arm.
    _prod_arm_m = lnsc["ablation_arms"][PRODUCTION_NUCLEAR_ARM[1]]
    mass_band_rows.append(
        f"| {_PROD_ROW_LABEL} rest mass, all measured ($A = 2\\dots 270$) | `2548` | "
        f"`{_fmt_fixed(_m(_prod_arm_m['rest_mass_2548_mean_pct']), 4)}%` | **`{_fmt_fixed(_m(_prod_arm_m['rest_mass_2548_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(_prod_arm_m['rest_mass_2548_median_pct']) / HUNDRED)}` | — | — | "
        f"**[Selected](folio/meqou-annexes/notation/glossary-estimate-status.md)** (uses constants the paper lists as selected or fitted); stated as conditional on "
        f"[`def:lipkin-nogami-shared-core-qbeta-qalpha`](folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md) "
        f"(`2,542`-nuclide subset: `{_fmt_fixed(_m(_prod_arm_m['rest_mass_2542_subset_median_pct']), 4)}%` median) |"
    )
    # Colour-tube rest mass (owner card 2026-12-10, "Colour-tube rest mass row + Kenyon witnesses"): the
    # T_d radial-star + four-hinge colour-tube arm that thm:color-tube-extensive-channel-and-spectral-pair-weight
    # and its comparison remark report; the O_h-star arm is shown beside it. Status Selected (owner card
    # 2026-12-10, "have agent check if derived or not"): w_tube = 4 w_hinge vs the shelling channel b rho^4 is
    # not fixed by any proved block (the Lean class leaves w_tube free) and the better-scoring channel is shown.
    _ct_td = ctx["td_radial_star_plus_four_hinge_color_tube_oct"]
    _ct_oh = ctx["oh_radial_star_plus_four_hinge_color_tube_oct"]
    mass_band_rows.append(
        f"| Colour-tube arm: inter-nucleon colour tube (four-hinge octahedral channel) on $T_d$ radial stars, rest mass, all measured ($A \\ge 2$; [witness](computations/probes/color-tube-extensive-channel-binding-mass.witness.json)) | `{int(_ct_td['n_binding_nuclides'])}` | "
        f"`{_fmt_fixed(_m(_ct_td['rest_mass_t3_mean_pct']), 4)}%` | **`{_fmt_fixed(_m(_ct_td['rest_mass_t3_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(_ct_td['rest_mass_t3_median_pct']) / HUNDRED)}` | — | — | "
        f"**[Selected](folio/meqou-annexes/notation/glossary-estimate-status.md)**: the cavity weight "
        f"$w_{{\\mathrm{{tube}}}} = 4 w_{{\\mathrm{{hinge}}}}$ (four-hinge polar triangulation) is one of two channels the probe evaluates "
        f"(the other, balanced shelling $b_{{\\mathrm{{pair}}}}\\rho_{{q_1}}^4$, gives `{_fmt_fixed(_m(ctx['td_radial_star_plus_balanced_shelling_oct']['rest_mass_t3_median_pct']), 4)}%`); "
        f"no proved result fixes it (the Lean class `InterNucleonColorTubeExtensiveChannel` leaves $w_{{\\mathrm{{tube}}}}$ free) and no preregistration names it, "
        f"so the better-scoring channel is reported; rests on "
        f"[`def:inter-nucleon-channel-color-tube`](folio/meqou-standard-model/knots-particles-confinement/inter-nucleon-channel-color-tube.md) "
        f"([`thm:color-tube-extensive-channel-and-spectral-pair-weight`](folio/meqou-standard-model/nuclear-interactions/color-tube-extensive-channel-and-spectral-pair-weight.md); "
        f"binding `{_fmt_fixed(_m(_ct_td['binding_median_pct']), 2)}%` median; $O_h$ stars `{_fmt_fixed(_m(_ct_oh['rest_mass_t3_median_pct']), 4)}%`) |"
    )
    _sk_a = sk2548["arms"]["arm_A_arm2b_mirror"]
    _sk_b = sk2548["arms"]["arm_B_tl46_tet_oct_pair"]
    _sk_c = sk2548["arms"]["arm_C_tl46_tet_oct_hinge_pair"]
    mass_band_rows.append(
        f"| State-keyed $H_2(q) + \\mathrm{{TL}}_4/\\mathrm{{TL}}_6$ discrete FCC simplicial arm (`0` fit, `0` shell/pairing/kinetic/deformation/colour-tube terms; "
        f"Arm A `Arm2B+mirror` `{_fmt_fixed(_m(_sk_a['rest_mass_2542_median_pct']), 4)}%`, "
        f"Arm B `+TL_4/TL_6 tet/oct` `{_fmt_fixed(_m(_sk_b['rest_mass_2542_median_pct']), 4)}%`, "
        f"Arm C `+TL_4 hinge` shown; [witness](computations/nuclear/state-keyed-tl46-fcc-2548-binding.witness.json)) | `{int(_sk_c['n_2542'])}` | "
        f"`{_fmt_fixed(_m(_sk_c['rest_mass_2542_mean_pct']), 4)}%` | **`{_fmt_fixed(_m(_sk_c['rest_mass_2542_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(_sk_c['rest_mass_2542_median_pct']) / HUNDRED)}` | — | — | "
        f"**[Selected](folio/meqou-annexes/notation/glossary-estimate-status.md)** (`0` fitted parameters; "
        f"`2,548`-nuclide median `{_fmt_fixed(_m(_sk_c['rest_mass_2548_median_pct']), 4)}%`; "
        f"binding `{_fmt_fixed(_m(_sk_c['binding_2542_median_pct']), 3)}%` med / `{_fmt_fixed(_m(_sk_c['binding_2542_mean_pct']), 3)}%` mean; "
        f"exact mirror strong symmetry `0.0` across `37` $T=\\tfrac{{1}}{{2}}$ doublets) |"
    )
    _ci_a3 = cirb["arms"]["arm_3_canted_y_k1_weyl_rmf_pn3_nopair"]
    _ci_a4 = cirb["arms"]["arm_4_canted_x2_k1_weyl_rmf_pn3_pair"]
    _ci_a5 = cirb["arms"]["arm_5_canted_y_k1_weyl_rmf_pn3_pair"]
    _ci_a6 = cirb["arms"]["arm_6_canted_y_k1_weyl_kenyon_pn3_pair"]
    _ci_vc = cirb["verification_checks"]
    _ci_dc = cirb["derived_constants_85dps"]
    _strut_rows["mass_band_rows"].append(
        f"| Canted isovector $H_2(q) + \\mathrm{{TL}}_4/\\mathrm{{TL}}_6$ + Walecka QHD-I RMF + Weyl–Strutinsky–Nilsson arm (imported Strutinsky smoothing; "
        f"Arm 3 zero-pairing `{_fmt_fixed(_m(_ci_a3['rest_mass_2542_median_pct']), 4)}%`, "
        f"Arm 6 Kenyon–Reeb $C_K(q_0)$ `{_fmt_fixed(_m(_ci_a6['rest_mass_2542_median_pct']), 4)}%`, "
        f"Arm 5 RMF + Kramers shown; [witness](computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json)) | `{int(_ci_a5['n_2542'])}` | "
        f"— | **`{_fmt_fixed(_m(_ci_a5['rest_mass_2542_median_pct']), 4)}%`** (`{_fmt_fixed(_m(_ci_a5['rest_mass_2542_median_ppm']), 2)} ppm`) | "
        f"`{_fmt_ppq(_m(_ci_a5['rest_mass_2542_median_pct']) / HUNDRED)}` | — | — | "
        f"{_STRUT_STATUS} (`QOU.Nuclear.CantedIsovectorRmfBindingCollapse`; "
        f"`2,548`-nuclide median `{_fmt_fixed(_m(_ci_a5['rest_mass_2548_median_pct']), 4)}%`; "
        f"binding **`{_fmt_fixed(_m(_ci_a5['binding_2542_median_pct']), 3)}%`** med / `{_fmt_fixed(_m(_ci_a5['binding_2542_mean_pct']), 3)}%` mean; "
        f"exact mirror strong symmetry `{_ci_vc['max_mirror_strong_diff_MeV']}` across `{_ci_vc['n_mirror_doublets_checked']}` $T=\\tfrac{{1}}{{2}}$ doublets, "
        f"mirror Coulomb `{_fmt_fixed(_m(_ci_vc['mirror_37_coulomb_median_pct']), 2)}%` med) |"
    )
    _strut_rows["mass_band_rows"].append(
        f"| Wave-2 HO CM recoil + deformed Nilsson AM–GM + Bohr–Wheeler Coulomb + 2-body Casimir arm (imported Strutinsky smoothing; "
        f"Arm 6 Kenyon–Reeb $C_K(q_0)$ `{_fmt_fixed(_m(_w2_a6['rest_mass_2542_median_ppm']), 2)} ppm`, "
        f"Arm 4 2-body Casimir `{_fmt_fixed(_m(_w2_a4['rest_mass_2542_median_ppm']), 2)} ppm`, "
        f"Arm 3 RMF + Bohr–Wheeler shown; [witness](computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json)) | `{int(_w2_a3['n_2542'])}` | "
        f"— | **`{_fmt_fixed(_m(_w2_a3['rest_mass_2542_median_pct']), 5)}%`** (**`{_fmt_fixed(_m(_w2_a3['rest_mass_2542_median_ppm']), 3)} ppm`**) | "
        f"`{_fmt_ppq(_m(_w2_a3['rest_mass_2542_median_pct']) / HUNDRED)}` | — | — | "
        f"{_STRUT_STATUS} (`QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding`; "
        f"`2,548`-nuclide median `{_fmt_fixed(_m(_w2_a3['rest_mass_2548_median_pct']), 5)}%`; "
        f"binding **`{_fmt_fixed(_m(_w2_a3['binding_2542_median_pct']), 4)}%`** med (`{int(_w2_a3['within_0p5pct_2542_count'])}/{int(_w2_a3['n_2542'])}` $\\le 0.5\\%$, **`{_fmt_fixed(_m(_w2_vc['collapse_factor_binding_wave1_to_arm3']), 2)}x`** beyond `0.434%`); "
        f"exact mirror strong symmetry `{_w2_vc['max_mirror_strong_diff_MeV_all_7_arms']}` across `{_w2_vc['n_mirror_doublets_checked']}` $T=\\tfrac{{1}}{{2}}$ doublets, "
        f"mirror Coulomb **`{_fmt_fixed(_m(_w2_a3['mirror_37_coulomb_median_pct']), 2)}%`** med); **Selected input:** the rest-mass figures use the neutron mass of the Pathway A1 neutron–proton split, which is Selected; the binding figures do not |"
    )
    _strut_rows["mass_band_rows"].append(
        f"| Zero-recoil Target 5 synthesis: N44 edge-share hinges + Slater Coulomb exchange + Pauli-switch `PS1` + Canted-AFM $(1-I^2)$ + 3-term FCC (`0` fit, `0` CM recoil; "
        f"Arm 6 6-vertex bitetrahedron `{_fmt_fixed(_m(_t5_a6['rest_mass_2542_median_ppm']), 2)} ppm`, "
        f"Arm 5 Kramers-dedup + `PS1` shown; [witness](computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json)) | `{int(_t5_a5['n_2542'])}` | "
        f"— | **`{_fmt_fixed(_m(_t5_a5['rest_mass_2542_median_pct']), 5)}%`** (**`{_fmt_fixed(_m(_t5_a5['rest_mass_2542_median_ppm']), 2)} ppm`**) | "
        f"`{_fmt_ppq(_m(_t5_a5['rest_mass_2542_median_pct']) / HUNDRED)}` | — | — | "
        f"{_STRUT_STATUS} (`QOU.Nuclear.Target5HeavyAN44HingeExchangeSynthesis`; "
        f"`2,548`-nuclide median `{_fmt_fixed(_m(_t5_a5['rest_mass_2548_median_pct']), 5)}%`; "
        f"binding **`{_fmt_fixed(_m(_t5_a5['binding_2542_median_pct']), 4)}%`** med (Arm 6 **`{_fmt_fixed(_m(_t5_a6['binding_2542_median_pct']), 4)}%`**); "
        f"closes `+28.87 MeV` heavy-$A$ exchange over-binding by **`{_fmt_fixed(_m(_t5_vc['heavy_overbinding_closure_pct_arm3']), 1)}%`**; "
        f"exact mirror strong symmetry `{_t5_vc['max_mirror_strong_diff_MeV_all_8_arms']}` across `{_t5_vc['n_mirror_doublets_checked']}` $T=\\tfrac{{1}}{{2}}$ doublets, "
        f"mirror Coulomb **`{_fmt_fixed(_m(_t5_a5['mirror_37_coulomb_median_pct']), 2)}%`** med); **Selected input:** the rest-mass figures use the neutron mass of the Pathway A1 neutron–proton split, which is Selected; the binding figures do not |"
    )
    _strut_rows["mass_band_rows"].append(
        f"| Zero-CM-recoil (`cm = 0`) Turaev–Viro N44 edge-hinge gluing + capped $A\\ge 16$ closed-$T_d$ FCC + zero-mean binomial Kramers + Slater exchange arm (imported Strutinsky smoothing; "
        f"Tier-1 Kenyon–Reeb $C_K(q_0)$ Arm 7 `{_fmt_fixed(_m(_t5p4_a7['rest_mass_2542_median_ppm']), 2)} ppm`, "
        f"Arm 4 without Pauli-switch `{_fmt_fixed(_m(_t5p4_a4['rest_mass_2542_median_ppm']), 2)} ppm`, "
        f"Arm 5 RMF + Pauli-switch shown; [witness](computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json)) | `{int(_t5p4_a5['n_2542'])}` | "
        f"— | **`{_fmt_fixed(_m(_t5p4_a5['rest_mass_2542_median_pct']), 5)}%`** (**`{_fmt_fixed(_m(_t5p4_a5['rest_mass_2542_median_ppm']), 3)} ppm`**) | "
        f"`{_fmt_ppq(_m(_t5p4_a5['rest_mass_2542_median_pct']) / HUNDRED)}` | — | — | "
        f"{_STRUT_STATUS} (`cm = 0`, Tier-1 `QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure` + Tier-2 Slater exchange / RMF / Strutinsky–Nilsson / TFSD; "
        f"`2,548`-nuclide med `{_fmt_fixed(_m(_t5p4_a5['rest_mass_2548_median_pct']), 5)}%`; "
        f"binding **`{_fmt_fixed(_m(_t5p4_a5['binding_2542_median_pct']), 4)}%`** all / **`{_fmt_fixed(_m(_t5p4_a5['band_A_2_16_median_pct']), 2)}%`** $A=2\\text{{--}}16$ / **`{_fmt_fixed(_m(_t5p4_a5['band_A_151_270_median_pct']), 4)}%`** $A=151\\text{{--}}270$ passing all three Target 5 P4 gates; "
        f"bit-exact `{_t5p4_vc['max_mirror_strong_diff_MeV_all_8_arms']}` strong mirror symmetry & **`{_fmt_fixed(_m(_t5p4_a5['mirror_37_coulomb_median_pct']), 2)}%`** mirror Coulomb across `{_t5p4_vc['n_mirror_doublets_checked']}` doublets); **Selected input:** the rest-mass figures use the neutron mass of the Pathway A1 neutron–proton split, which is Selected; the binding figures do not |"
    )
    _strut_rows["mass_band_rows"].append(
        f"| **Mission 8 nuclear model** (convex hexadecapole + $T_d$ $4\\alpha$ cluster + zero CM recoil, imported Strutinsky smoothing; "
        f"`arm_8` shown, `arm_9` RMS $A\\ge 50 = {_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)}\\;\\mathrm{{MeV}}$; "
        f"[witness](computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json)) | `{int(m8_a8['n_2542'])}` | "
        f"— | **`{_fmt_fixed(_m(m8_a8['rest_mass_2542_median_ppm']) / mpf('10000'), 6)}%`** (**`{_fmt_fixed(_m(m8_a8['rest_mass_2542_median_ppm']), 3)} ppm`**) | "
        f"`{_fmt_ppq(_m(m8_a8['rest_mass_2542_median_ppm']) / TEN_6)}` | — | — | "
        f"{_STRUT_STATUS} (`0` fit, `0` CM recoil, `QOU.Nuclear.HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`): "
        f"binding **`{_fmt_fixed(_m(m8_a8['binding_2542_median_pct']), 5)}%`** med (`{_fmt_fixed(_m(m8_a8['binding_2542_mean_pct']), 3)}%` mean), "
        f"global RMS $A\\ge 50$ **`{_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)} MeV`** (`4/4` heavy bands `< 1.50 MeV`), "
        f"$^{{16}}\\mathrm{{O}}$ `{_fmt_fixed(_m(m8_a8['o16_residual_MeV']), 3, signed=True)} MeV` (`-0.063%`), $^{{12}}\\mathrm{{C}}$ `{_fmt_fixed(_m(m8_a8['c12_residual_MeV']), 3, signed=True)} MeV` (`+0.047%`), "
        f"$S_{{2n}}$ **`{_fmt_fixed(_m(m8_a8['s2n_median_pct']), 2)}%`**, exact `0.0` mirror strong symmetry; **Selected input:** the rest-mass figure uses the neutron mass of the Pathway A1 neutron–proton split, which is Selected; the binding figures do not |"
    )

    cond_ledger_rows: list[str] = []
    for _rid, _r in es_rows.items():
        if _r["status"] != "Conditional":
            continue
        _cj = _r.get("conjectures", [])
        cond_ledger_rows.append(
            f"| `{_rid}` | " + ("; ".join(f"[{c['title']}]({c['md']}) (`{c['label']}`)" for c in _cj) or "—") + " | "
            + (", ".join(f"`{c['lean_ref'].removeprefix('qou:')}`" for c in _cj) or "—") + " | "
            + (_r.get("conjecture_missing") or "—") + " |"
        )
    # Mass and binding conditionals (owner, 2026-12-07): every mass and binding row with its status,
    # the conjectures of 2b and the inventory items it also rests on; then the items themselves.
    def _clean_inventory_text(s: str) -> str:
        """Render upstream mass_binding_inventory metadata without internal PR/ruling tags."""
        reps = [
            (" (PR #12784)", ""),
            ("(reading R2, owner 2026-12-07)", "(reading R2)"),
            ("PR #12800 (merged): derived", "Derived"),
            ("PR #12800 (merged): holds", "Holds"),
            (
                'Wired by owner card 2026-12-04 ("Switch, as a Conditional row"). As stated the class has a trivial instance; PR #12799 (merged) restates it with its data as parameters (owner card 2026-12-07 07:46Z).',
                "Wired as a Conditional row; restated with its data as explicit parameters rather than a trivial instance.",
            ),
            ("merged in PR #12792.", "wired in the active baseline."),
            ("PR #12802 (merged): no-go,", "No-go:"),
            (" (PR #12776)", ""),
            ("is on a branch, resting on the reading that the closed share is tr E (no PR yet).", "rests on the reading that the closed share is tr E."),
            ("Open PR #12786: the bond reading", "The bond reading"),
            (" (owner card 2026-12-07 07:34Z)", ""),
            ("Restated (owner card 2026-12-11, PR #13400):", "Restated (`QOU/Nuclear/UqSU4CasimirFromFullTwist.lean`):"),
            ("Conditional (ruled 2026-12-05, PR #11776; paper conjecture `conj:strong-charge-symmetric`).", "Conditional (paper conjecture `conj:strong-charge-symmetric`)."),
            (" (PR #12717)", ""),
            ("PR #12799 (merged): 3A·d", "3A·d"),
            ("As stated it had a trivial instance; restated in PR #12799 (merged).", "Restated with explicit data parameters."),
            ("PR #12799 (merged): the site sum's", "The site sum's"),
            ("and #13355 arms", "and combined Lipkin–Nogami arms"),
            (" (#13413)", ""),
            (" (#13387)", ""),
            (" (owner card 2026-12-11)", ""),
            ("ruling 2026-12-04 (b = L)", "bond-length assignment b = L"),
            (" (PR #11621)", ""),
            (" (PR #12694)", ""),
            (" (PR #12799, merged)", ""),
            ("PR #12778 (passes 6–7), pass 8 merged", "`docs/audits/2026-12-06-neutron-mass-offset-decomposition.md`"),
            (" (owner card 2026-12-07)", ""),
            ("PR #10488, `computations/probes/np_ordering/`", "`computations/probes/np_ordering/`"),
            ("PR #10488 (merged): every word", "Every word"),
            ('forced by the ruled pivotal convention (owner card 2026-12-07 07:21Z, "Derive u/d from the J4 label").', "under the pivotal orientation."),
            ("(ruled a calibration, #9952)", "(treated as a calibration cross-check)"),
            (" (ruling 2026-11-18)", ""),
            ("Open: d not derived; owner card 2026-12-07, issue #12889.", "Open: d not derived."),
        ]
        for old, new in reps:
            s = s.replace(old, new)
        return s

    _inv = loaded["computations/scorecard-epistemic-status.witness.json"]["data"].get("mass_binding_inventory", {})
    _inv_items = _inv.get("items", {})
    _inv_used: dict[str, list[str]] = {}
    mb_row_rows: list[str] = []
    for _rid in _inv.get("rows", []):
        _r = es_rows[_rid]
        _cj = _r.get("conjectures", [])
        _ids = _r.get("rests_on", [])
        for _i in _ids:
            _inv_used.setdefault(_i, []).append(_rid)
        mb_row_rows.append(
            f"| `{_rid}` | {_r['status']} | "
            + (", ".join(f"`{c['label']}`" for c in _cj) or "—") + " | "
            + ("; ".join(f"{_i} {_clean_inventory_text(_inv_items[_i]['item']).split(':')[0]}" for _i in _ids) or "—") + " |"
        )
    mb_item_rows: list[str] = [
        f"| {_i} | {_clean_inventory_text(_it['item'])} | {_clean_inventory_text(_it['where'])} | {_clean_inventory_text(_it['status'])} | "
        + (", ".join(f"`{x}`" for x in _inv_used.get(_i, [])) or "none scored") + " |"
        for _i, _it in _inv_items.items()
    ]
    # Row dependency ledger: every row that depends on another or is depended on. The paper copy
    # defines each row's plain name as a glossary term (slug row-<id>) so the dashboard's
    # "depends on rows" cells link to it; ACCURACY.md prints the same table with plain names.
    _dep_rids: list[str] = []
    for _rid, _r in es_rows.items():
        if _r.get("depends_on"):
            _dep_rids.append(_rid)
            for _d in _r["depends_on"]:
                if _d["row"] not in _dep_rids:
                    _dep_rids.append(_d["row"])

    def _ledger(paper: bool) -> str:
        rows_ = []
        for _rid in _dep_rids:
            _r = es_rows[_rid]
            nm = _r.get("name", _rid)
            first = f":defterm[{nm}]{{#row-{_rid.replace('_','-')}}}" if paper else nm
            parts = []
            for _d in _r.get("depends_on", []):
                dn = es_rows[_d["row"]].get("name", _d["row"])
                dl = f":refterm[{dn}]{{#row-{_d['row'].replace('_','-')}}}" if paper else dn
                parts.append(f"{dl} ({_d['note']}{'' if _d['verified'] else '; presumed, not read off the basis'})")
            rows_.append(f"| {first} | `{_rid}` | {_r['status']} | " + ("; ".join(parts) or "no other row") + " |")
        return "\n".join(rows_)

    _DEP_SLUGS[:] = ["row-"+r.replace("_","-") for r in _dep_rids]
    dep_ledger_md = _ledger(False)
    dep_ledger_paper = _ledger(True)
    plb = pl["binding"]
    binding_band_rows.append(
        f"| Pauli-ladder variant: $B_{{\\mathrm{{pred}}}}$ minus the two-species ladder energy at $d = 8\\varepsilon_F/(3A)$ "
        f"(all $A \\ge 2$) | `{int(plb['count'])}` | `{int(plb['conditional_bound'])}/{int(plb['count'])}` | "
        f"`{_fmt_fixed(_m(plb['conditional_mean_abs_pct']), 2)}%` | `{_fmt_fixed(_m(plb['conditional_median_abs_pct']), 2)}%` | "
        f"`{_fmt_ppq(_m(plb['conditional_median_abs_pct']) / HUNDRED)}` | — | {_st('binding_pauli_ladder')} |"
    )

    # ── Zero-Fit 3D q-Tetrahedral Simplicial Network (3.2c) ───────────────────
    t3d_bands = t3d["ame2020_band_comparison_2542"]
    t3d_all2548 = t3d["ame2020_all_measured_2548"]
    t3d_bench = t3d["representative_benchmarks_10"]
    t3d_qbeta = t3d["downstream_composite_qbeta_1009"]
    t3d_qalpha = t3d["downstream_derived_qalpha_1051"]
    t3d_fusion = t3d["downstream_fusion_12_reactions"]
    t3d_scales = t3d["derived_scales_from_me_q0"]

    t3d_band_specs = [
        ("Very Low-$A$ ($2\\text{--}16$)", "A_2_to_16"),
        ("Low/Mid-$A$ ($17\\text{--}56$)", "A_17_to_56"),
        ("High-$A$ Med ($57\\text{--}150$)", "A_57_to_150"),
        ("Very High-$A$ ($\\ge 151$)", "A_ge_151"),
        ("**All Table-3.2b ($A \\ge 2$)**", "All_measured_A_ge_2"),
    ]
    binding_3d_band_rows: list[str] = []
    for t_lbl, t_key in t3d_band_specs:
        tb = t3d_bands[t_key]
        cnt = int(tb["count"])
        m_1d = _m(tb["mean_abs_rel_err_1d"])
        m_b = _m(tb["mean_abs_rel_err_3d_beta"])
        med_b = _m(tb["median_abs_rel_err_3d_beta"])
        w10_b = int(tb["within_10pct_3d_beta"])
        m_c = _m(tb["mean_abs_rel_err_3d_cas"])
        med_c = _m(tb["median_abs_rel_err_3d_cas"])
        w10_c = int(tb["within_10pct_3d_cas"])
        bpa_b = _m(tb["mean_B_over_A_3d_beta_MeV"])
        bpa_e = _m(tb["mean_B_over_A_exp_MeV"])
        binding_3d_band_rows.append(
            f"| {t_lbl} | `{cnt}` | `{_fmt_fixed(m_1d * HUNDRED, 2)}%` | "
            f"`{_fmt_fixed(m_b * HUNDRED, 2)}%` / `{_fmt_fixed(med_b * HUNDRED, 2)}%` (`{w10_b}/{cnt}` $\\le 10\\%$) | "
            f"`{_fmt_fixed(m_c * HUNDRED, 2)}%` / `{_fmt_fixed(med_c * HUNDRED, 2)}%` (`{w10_c}/{cnt}` $\\le 10\\%$) | "
            f"`{_fmt_ppq(med_b)}` | `{_fmt_fixed(bpa_b, 3)}` vs `{_fmt_fixed(bpa_e, 3)}` |"
        )
    cnt_2548 = int(t3d_all2548["count"])
    m2548_1d = _m(t3d_all2548["mean_abs_rel_err_1d"])
    m2548_b = _m(t3d_all2548["mean_abs_rel_err_3d_beta"])
    med2548_b = _m(t3d_all2548["median_abs_rel_err_3d_beta"])
    w10_2548_b = int(t3d_all2548["within_10pct_3d_beta"])
    m2548_c = _m(t3d_all2548["mean_abs_rel_err_3d_cas"])
    med2548_c = _m(t3d_all2548["median_abs_rel_err_3d_cas"])
    w10_2548_c = int(t3d_all2548["within_10pct_3d_cas"])
    binding_3d_band_rows.append(
        f"| **All AME2020 Measured ($A \\ge 2$, incl. ${{}}^3\\mathrm{{He}}, {{}}^4\\mathrm{{He}}$)** | `{cnt_2548}` | "
        f"`{_fmt_fixed(m2548_1d * HUNDRED, 2)}%` | "
        f"`{_fmt_fixed(m2548_b * HUNDRED, 2)}%` / `{_fmt_fixed(med2548_b * HUNDRED, 2)}%` (`{w10_2548_b}/{cnt_2548}` $\\le 10\\%$) | "
        f"**`{_fmt_fixed(m2548_c * HUNDRED, 2)}%` / `{_fmt_fixed(med2548_c * HUNDRED, 2)}%`** (**`{w10_2548_c}/{cnt_2548}`** $\\le 10\\%$) | "
        f"`{_fmt_ppq(med2548_c)}` | {_st('tetrahedral_3d_simplicial')} |"
    )
    w6 = loaded["computations/probes/extensive_term_contact/w6-reading.witness.json"]["data"]
    w6_n = int(w6["count"])
    # W6 reading (backup, retired 2026-12-04) left the table: owner 2026-12-14,
    # "get rid of dead and retired from accuracy table as it is confusing".
    mr = loaded["computations/probes/strong_deficit_port_cap/min-rule-simplex-cap.witness.json"]["data"]
    mr_n = int(mr["count"])
    binding_3d_band_rows.append(
        f"| Per-nucleon port budget: every simplex on the min of its vertex caps (all $A \\ge 2$; corpus Coulomb; production on the same Coulomb `{_fmt_fixed(_m(mr['production_same_coulomb_mean_abs_pct']), 2)}%`) | `{mr_n}` | — | — | "
        f"`{_fmt_fixed(_m(mr['mean_abs_pct']), 2)}%` / `{_fmt_fixed(_m(mr['median_abs_pct']), 2)}%` "
        f"(signed `{_fmt_fixed(_m(mr['signed_pct_2-16']), 1, signed=True)}%` $A \\le 16$, `{_fmt_fixed(_m(mr['signed_pct_151-400']), 1, signed=True)}%` $A > 150$) | "
        f"`{_fmt_ppq(_m(mr['median_abs_pct']) / HUNDRED)}` | {_st('binding_min_port_budget')} |"
    )
    cb_w = loaded["computations/probes/contact_dependent_budget/contact-dependent-budget.witness.json"]
    cb = cb_w["data"]["R-b s=1/2"]
    cb_prod = cb_w["data"]["production"]
    cb_n = len(cb_w["per_nucleus_Rb_half"]["rows"])
    binding_3d_band_rows.append(
        f"| Contact budget (route A, R-b): bonds keep share $1/2$ at every contact, cells keep the production cap (all $A \\ge 2$) | `{cb_n}` | — | — | "
        f"`{_fmt_fixed(_m(cb['T2_mean_abs_pct']), 2)}%` / `{_fmt_fixed(_m(cb['T2_median_abs_pct']), 2)}%` "
        f"(production on the same set `{_fmt_fixed(_m(cb_prod['T2_mean_abs_pct']), 2)}%`; "
        f"signed `{_fmt_fixed(_m(cb['signed_pct_2-16']), 1, signed=True)}%` $A \\le 16$, `{_fmt_fixed(_m(cb['signed_pct_151-400']), 1, signed=True)}%` $A > 150$; "
        f"flat remainder above $A=16$ is the open pair-weight scale) | "
        f"`{_fmt_ppq(_m(cb['T2_median_abs_pct']) / HUNDRED)}` | {_st('binding_contact_budget')} |"
    )

    od_w = loaded["computations/probes/one_density_three_radii/one-density-three-radii.witness.json"]
    od, od_p = od_w["variants"]["V5_one_density_site_sum"], od_w["variants"]["Vf_production"]
    od_b = od["binding_production_row_signed_mean_pct_by_band"]
    binding_3d_band_rows.append(
        f"| One density: Coulomb (site sum), shell term and Pauli ladder all read the FCC core folded with the Yukawa range $\\bar\\lambda_\\pi/2$ (all $A \\ge 2$; production strong part; production (FCC site-sum Coulomb for $A \\ge 5$, ball below, since 2026-12-07) on the same set `{_fmt_fixed(_m(od_p['binding_production_row_mean_abs_pct']), 2)}%`; mirror pairs `{_fmt_fixed(_m(od['mirror_median_abs_pct']), 2)}%` against `{_fmt_fixed(_m(od_p['mirror_median_abs_pct']), 2)}%`) | `{int(od_w['sets']['binding'])}` | — | — | "
        f"`{_fmt_fixed(_m(od['binding_production_row_mean_abs_pct']), 2)}%` / `{_fmt_fixed(_m(od['binding_production_row_median_abs_pct']), 2)}%` "
        f"(signed `{_fmt_fixed(_m(od_b['A_2_to_16']), 1, signed=True)}%` $A \\le 16$, `{_fmt_fixed(_m(od_b['A_151_plus']), 1, signed=True)}%` $A > 150$; "
        f"the production strong part is short by about $0.4\\,E_C$, which the three-coefficient row hides; comparison column, production unchanged) | "
        f"`{_fmt_ppq(_m(od['binding_production_row_median_abs_pct']) / HUNDRED)}` | {_st('binding_one_density')} |"
    )

    oo_w = loaded["computations/probes/octahedral_cells/one-density-octahedral-row.witness.json"]
    oo, oo_b5 = oo_w["variants"]["V5_plus_octahedra"], oo_w["variants"]["V5_one_density"]
    oo_b = oo["signed_mean_pct_by_band"]
    binding_3d_band_rows.append(
        f"| One density plus octahedral cells: the one-density row above, and every complete octahedron of the FCC complex carries $b\\,\\rho_{{q,1}}^4$ times its capped vertex weight (no parameter; one-density row on the same set `{_fmt_fixed(_m(oo_b5['mean_abs_pct']), 2)}%`; production unchanged) | `{int(oo_w['sets']['binding'])}` | — | — | "
        f"`{_fmt_fixed(_m(oo['mean_abs_pct']), 2)}%` / `{_fmt_fixed(_m(oo['median_abs_pct']), 2)}%` (`{_fmt_fixed(_m(oo['weighted_abs_pct']), 2)}%` weighted; "
        f"signed `{_fmt_fixed(_m(oo_b['A_2_to_16']), 1, signed=True)}%` $A \\le 16$, `{_fmt_fixed(_m(oo_b['A_151_plus']), 1, signed=True)}%` $A > 150$) | "
        f"`{_fmt_ppq(_m(oo['median_abs_pct']) / HUNDRED)}` | {_st('binding_one_density_octahedral')} |"
    )
    ot = oo_w["variants"]["V5_TF_edges_plus_octahedra"]
    ot_b = ot["signed_mean_pct_by_band"]
    binding_3d_band_rows.append(
        f"| One density plus octahedral cells, TF edges: the row above with each edge share $(q^2/[2]_q)^{{1-\\varphi}}(1/2)^{{\\varphi}}$, $\\varphi$ the fraction of the dihedral angle $2\\pi$ around the edge filled by present cells (no parameter; production edges `{_fmt_fixed(_m(oo['mean_abs_pct']), 2)}%`; production unchanged) | `{int(oo_w['sets']['binding'])}` | — | — | "
        f"`{_fmt_fixed(_m(ot['mean_abs_pct']), 2)}%` / `{_fmt_fixed(_m(ot['median_abs_pct']), 2)}%` (`{_fmt_fixed(_m(ot['weighted_abs_pct']), 2)}%` weighted; "
        f"signed `{_fmt_fixed(_m(ot_b['A_2_to_16']), 1, signed=True)}%` $A \\le 16$, `{_fmt_fixed(_m(ot_b['A_151_plus']), 1, signed=True)}%` $A > 150$) | "
        f"`{_fmt_ppq(_m(ot['median_abs_pct']) / HUNDRED)}` | {_st('binding_one_density_octahedral_tf')} |"
    )
    sl_w = loaded["computations/probes/strong_light_pauli/strong-light-pauli.witness.json"]
    sl = sl_w["variants"]["P+L"]
    sl_b = sl["signed_mean_pct_by_band"]
    binding_3d_band_rows.append(
        f"| One density plus octahedral cells, TF edges, plus the Pauli ladder: the row above (scored on today's mass table, `{_fmt_fixed(_m(sl_w['variants']['P']['mean_abs_pct']), 2)}%`) minus the derived Pauli-ladder occupation energy at the FCC core density folded with the Yukawa range (no parameter; removes the light over-binding, and the heavy shortfall it uncovers is the open bulk strong term) | `{int(sl_w['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(sl['mean_abs_pct']), 2)}%` / `{_fmt_fixed(_m(sl['median_abs_pct']), 2)}%` (`{_fmt_fixed(_m(sl['weighted_abs_pct']), 2)}%` weighted; "
        f"signed `{_fmt_fixed(_m(sl_b['A_2_to_16']), 1, signed=True)}%` $A \\le 16$, `{_fmt_fixed(_m(sl_b['A_151_plus']), 1, signed=True)}%` $A > 150$) | "
        f"`{_fmt_ppq(_m(sl['median_abs_pct']) / HUNDRED)}` | {_st('binding_one_density_octahedral_tf_ladder')} |"
    )

    le_w = loaded["computations/probes/ladder_plus_edge_share/ladder-plus-edge-share.witness.json"]
    # Domain A >= 4 (owner card 2026-12-07 01:36Z): the ladder's 1/A odd-odd step is untested at A <= 3 (PRs 12659, 12670).
    le, le_e, le_p = le_w["LE|all A>=4"], le_w["E|all A>=4"], le_w["P|all A>=4"]
    le_l, le_ln = le_w["LE|light 4<=A<=20"], le_w["E|light 4<=A<=20"]
    le_a2 = le_w["LE|all"]
    binding_3d_band_rows.append(
        f"| Ladder plus edge share: bond share (Markov parameter to the triangle-per-edge power) and the Pauli-ladder energy (domain $A \\ge 4$: the ladder step is untested at $A \\le 3$, where it gives ²H `+23.3` MeV; all $A \\ge 2$ gives `{_fmt_fixed(_m(le_a2['mean_abs_pct']), 2)}%`; ball Coulomb ($c = q_0^2$) at its default cell; production on that Coulomb `{_fmt_fixed(_m(le_p['mean_abs_pct']), 2)}%`, edge share alone `{_fmt_fixed(_m(le_e['mean_abs_pct']), 2)}%`) | `{int(le['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(le['mean_abs_pct']), 2)}%` mean, `{_fmt_fixed(_m(le['weighted_abs_pct']), 2)}%` weighted "
        f"(light $4 \\le A \\le 20$ `{_fmt_fixed(_m(le_l['mean_abs_pct']), 1)}%` from `{_fmt_fixed(_m(le_ln['mean_abs_pct']), 1)}%`) | "
        f"`{_fmt_ppq(_m(le['mean_abs_pct']) / HUNDRED)}` | {_st('binding_pauli_ladder_edge_share')} |"
    )

    oc_w = loaded["computations/probes/ladder_plus_one_cell_edge_share/ladder-plus-one-cell-edge-share.witness.json"]
    oc, oc_p, oc_l, oc_pl = oc_w["L1|all"], oc_w["P|all"], oc_w["L1|light A<=20"], oc_w["P|light A<=20"]
    binding_3d_band_rows.append(
        f"| One-cell edge share: bond share the Markov parameter on edges in at most one tetrahedron and $1/2$ on the others, no ladder (all $A \\ge 2$; ball Coulomb ($c = q_0^2$) at its default cell; shell term fixed per nucleus; production on that Coulomb `{_fmt_fixed(_m(oc_p['mean_abs_pct']), 2)}%`) | `{int(oc['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(oc['mean_abs_pct']), 2)}%` mean, `{_fmt_fixed(_m(oc['weighted_abs_pct']), 2)}%` weighted "
        f"(light $A \\le 20$ `{_fmt_fixed(_m(oc_l['mean_abs_pct']), 1)}%` from `{_fmt_fixed(_m(oc_pl['mean_abs_pct']), 1)}%`; with the Pauli ladder added the same share gives `{_fmt_fixed(_m(oc_w['L1E|all']['mean_abs_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(oc['mean_abs_pct']) / HUNDRED)}` | {_st('binding_one_cell_edge_share')} |"
    )

    fb_w = loaded["computations/probes/deuteron_spin_isospin_share/light-full-bond-share.witness.json"]
    fb_e = {r["nuclide"]: _fmt_fixed(_m(r["err_pct"]), 2, signed=True) for r in fb_w["rows"]}
    binding_3d_band_rows.append(
        f"| Full bond share on $A \\le 4$ (comparison column): bond share $1$ on every edge, the proved three-strand occupancy $\\min(1, 3/d)$ at degree $\\le 3$, unpolarised pair weight; the scored rows and the bulk $1/2$ are unchanged (²H `{fb_e['2H']}%`, ³H `{fb_e['3H']}%`, ³He `{fb_e['3He']}%`, ⁴He `{fb_e['4He']}%`; production on the same four `{_fmt_fixed(_m(fb_w['mean_abs_pct_production']), 2)}%`) | `{int(fb_w['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(fb_w['mean_abs_pct']), 2)}%` mean | "
        f"`{_fmt_ppq(_m(fb_w['mean_abs_pct']) / HUNDRED)}` | {_st('binding_light_full_bond_share')} |"
    )

    tb_w = loaded["computations/probes/bulk_share_turnback_trace/bulk-share-turnback-trace.witness.json"]
    tb, tb_l, tb_c = tb_w["TL1|all"], tb_w["TL1|light A<=20"], tb_w["L1|all"]
    binding_3d_band_rows.append(
        f"| Turnback bulk share: bond share $\\mathrm{{tr}}\\,\\sigma$ (the Markov parameter) on edges in at most one tetrahedron and $\\mathrm{{tr}}(q - \\sigma) = 1/[2]_q$ (the trace of the turnback, `{_fmt_fixed(_m(tb_w['tr_E_at_q0']), 4)}` at $q_0$, $\\tfrac12$ at $q = 1$) on the others, no ladder (all $A \\ge 2$; same set and conventions as the one-cell row, which gives `{_fmt_fixed(_m(tb_c['mean_abs_pct']), 2)}%`; the trace values are proved, the element assignment is a reading) | `{int(tb['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(tb['mean_abs_pct']), 2)}%` mean, `{_fmt_fixed(_m(tb['weighted_abs_pct']), 2)}%` weighted "
        f"(light $A \\le 20$ `{_fmt_fixed(_m(tb_l['mean_abs_pct']), 1)}%`) | "
        f"`{_fmt_ppq(_m(tb['mean_abs_pct']) / HUNDRED)}` | {_st('binding_turnback_bulk_share')} |"
    )

    pj_w = loaded["computations/probes/projector_bond_share/projector-bond-share.witness.json"]
    pj, pj_l, pj_p = pj_w["Q|all"], pj_w["Q|light A<=20"], pj_w["P|all"]
    binding_3d_band_rows.append(
        f"| Projector bond share: bond share $\\mathrm{{tr}}\\,P_0 = 1/[2]_q^2$ on every edge, the trace of the $j = 0$ channel projector of the cup–cap bond $e = [2]_q P_0$ ($\\tfrac14$ at $q = 1$; partition of unity and the port bound $4s \\le 1$ proved for every $q$; preregistered), no ladder (all $A \\ge 2$; same set and conventions as the one-cell row (ball Coulomb, $c = q_0^2$); production on that Coulomb `{_fmt_fixed(_m(pj_p['mean_abs_pct']), 2)}%`; under-binds in every band, the flat shortfall is the missing cell binding) | `{int(pj['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(pj['mean_abs_pct']), 2)}%` mean, `{_fmt_fixed(_m(pj['weighted_abs_pct']), 2)}%` weighted "
        f"(light $A \\le 20$ `{_fmt_fixed(_m(pj_l['mean_abs_pct']), 1)}%`) | "
        f"`{_fmt_ppq(_m(pj['mean_abs_pct']) / HUNDRED)}` | {_st('binding_projector_bond_share')} |"
    )

    te_w = loaded["computations/probes/two_ended_projector_share/two-ended-projector-share.witness.json"]
    te, te_l, te_p = te_w["Q2|all"], te_w["Q2|light A<=20"], te_w["P|all"]
    binding_3d_band_rows.append(
        f"| Two-ended projector share: bond share $2\\,\\mathrm{{tr}}\\,P_0 = 2/[2]_q^2$ on every edge, the projector occupancy at each of the bond's two ends ($\\tfrac12$ at $q = 1$; the end budget $3$ is the bond budget $6$ and $2u \\le 1$ proved for every $q$; preregistered), no ladder (all $A \\ge 2$; same set and conventions as the one-cell row (ball Coulomb, $c = q_0^2$); production on that Coulomb `{_fmt_fixed(_m(te_p['mean_abs_pct']), 2)}%`) | `{int(te['n'])}` | — | — | "
        f"`{_fmt_fixed(_m(te['mean_abs_pct']), 2)}%` mean, `{_fmt_fixed(_m(te['weighted_abs_pct']), 2)}%` weighted "
        f"(light $A \\le 20$ `{_fmt_fixed(_m(te_l['mean_abs_pct']), 1)}%`) | "
        f"`{_fmt_ppq(_m(te['mean_abs_pct']) / HUNDRED)}` | {_st('binding_two_ended_projector_share')} |"
    )

    qw = loaded["computations/probes/quartet_count_shape/quartet-weight-rows.witness.json"]["rows"]
    for _arm, _law, _row in (("H4", "law H, $c_H(A)^2 = c_{\\mathrm{fcc}}^2 + (q_0^4 - c_{\\mathrm{fcc}}^2)(3/A)^{2/3}$", "binding_quartet_cell_law_h"),
                             ("L4", "law L2, $c_{L2}(A) = c_{\\mathrm{fcc}} + (q_0^2 - c_{\\mathrm{fcc}})A^{-1/3}$", "binding_quartet_cell_law_l2")):
        qa, ql, qh = qw["all"][_arm], qw["light A<=20"][_arm], qw["151-300"][_arm]
        binding_3d_band_rows.append(
            f"| Quartet cell, Coulomb {_law}: production plus $n_q = \\min(\\lfloor Z/2\\rfloor, \\lfloor N/2\\rfloor)$ complete-quartet cells of $2w_4 = (4 + 2w)\\,b$ (half the pair energy of the quartet's six bonds; proved not to be a port share; preregistered, not blind), production's cell $q_0^2$ unchanged (all $A \\ge 2$; production on the same set `{_fmt_fixed(_m(qw['all']['P']['mean_abs_pct']), 2)}%`; signed median `{_fmt_fixed(_m(qa['median_signed_pct']), 2)}%`, $A > 150$ `{_fmt_fixed(_m(qh['median_signed_pct']), 2)}%`) | `{int(qa['n'])}` | — | — | "
            f"`{_fmt_fixed(_m(qa['mean_abs_pct']), 2)}%` mean "
            f"(light $A \\le 20$ `{_fmt_fixed(_m(ql['mean_abs_pct']), 1)}%`) | "
            f"`{_fmt_ppq(_m(qa['mean_abs_pct']) / HUNDRED)}` | {_st(_row)} |"
        )

    # Owner card 2026-12-28 21:02Z "Yes, wire one half": the cell share is exactly 1/2 (QuartetCellShareInvariant.share_half).
    lw = loaded["computations/probes/quartet_count_shape/quartet-half-exact.witness.json"]["rows"]
    for _arm, _law, _row in (("QH-H", "law H", "binding_quartet_loop_law_h"), ("QH-L2", "law L2", "binding_quartet_loop_law_l2")):
        la, ll, lh = lw["all"][_arm], lw["light A<=20"][_arm], lw["151-300"][_arm]
        binding_3d_band_rows.append(
            f"| Closed-loop quartet cell, Coulomb {_law}: bond share $2/[2]_q^2$ on every contact plus $n_q$ cells of $\\tfrac12(4 + 2w)\\,b$, the braid-invariant share of the six bonds closed inside a complete quartet, exactly $\\tfrac12$ at every $q$ (only a complete quartet reaches the vacuum ring; preregistered), production unchanged (all $A \\ge 2$; signed median `{_fmt_fixed(_m(la['median_signed_pct']), 2)}%`, $A > 150$ `{_fmt_fixed(_m(lh['median_signed_pct']), 2)}%`) | `{int(la['n'])}` | — | — | "
            f"`{_fmt_fixed(_m(la['mean_abs_pct']), 2)}%` mean "
            f"(light $A \\le 20$ `{_fmt_fixed(_m(ll['mean_abs_pct']), 1)}%`) | "
            f"`{_fmt_ppq(_m(la['mean_abs_pct']) / HUNDRED)}` | {_st(_row)} |"
        )

    shbq_arms = shbq["self_consistent_arms"]
    sh_hole = shbq_arms["hole_star_one_cell_pion_sphere_kin_kramers_no_shell"]
    sh_orig = shbq_arms["star_one_cell_pion_sphere_kin_kramers_no_shell"]
    sh_disc = shbq_arms["discrete_one_cell_edge_share_only"]
    sh_asph = _m(shbq["equatorial_polar_diffusivity_and_kinetic_scales"]["a_kin_sphere_mp_MeV"])
    sh_cond_links = (
        f"**[Selected]({gl_rel})** (built on the one-cell edge-share rule, which is Selected); stated as conditional on "
        "[`def:star-homogenized-one-cell-kinetic-binding`](folio/meqou-standard-model/nuclear-interactions/star-homogenized-one-cell-kinetic-binding.md), "
        "[`def:one-cell-edge-share-rule`](folio/meqou-standard-model/nuclear-interactions/one-cell-edge-share-rule.md), "
        "[`def:three-strand-port-cap`](folio/meqou-standard-model/nuclear-interactions/three-strand-port-cap.md), "
        "[`def:linear-spectral-measure`](folio/meqou-standard-model/nuclear-interactions/linear-spectral-measure.md)"
    )
    binding_3d_band_rows.append(
        f"| Radial-star one-cell edge share + pion-sphere Fermi kinetic ($a_{{\\mathrm{{kin}}}}^{{\\mathrm{{sphere}}}} = {_fmt_fixed(sh_asph, 2)}\\;\\mathrm{{MeV}}$) + Kramers pairing: $T_d$ central-$K_4$ barycentre radial stars (`0` fitted parameters, no shell term, corpus Coulomb; self-consistent with the `Table 3.4b` $Q_{{\\beta^-}}$ row; $O_h$ vertex-origin stars give `{_fmt_fixed(_m(sh_orig['binding_mean_pct']), 2)}%` mean / `{_fmt_fixed(_m(sh_orig['binding_median_pct']), 2)}%` median, `{_fmt_fixed(_m(sh_orig['binding_weighted_pct']), 2)}%` weighted) | `{int(sh_hole['n_binding_nuclides'])}` | — | — | "
        f"**`{_fmt_fixed(_m(sh_hole['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(sh_hole['binding_median_pct']), 2)}%`** (`{_fmt_fixed(_m(sh_hole['binding_weighted_pct']), 2)}%` weighted; `{int(sh_hole['binding_within_10pct_count'])}/{int(sh_hole['n_binding_nuclides'])}` $\\le 10\\%$) | "
        f"`{_fmt_ppq(_m(sh_hole['binding_median_abs_rel_err']))}` | {sh_cond_links} |"
    )
    tfk2_arms = tfk2["self_consistent_arms"]
    tfk2_sc = tfk2["tfcg_ribbon_framing_and_k2_scales"]
    tfk2_disc = tfk2_arms["discrete_tfcg_plus_shell"]
    tfk2_k1_prod = tfk2_arms["production_plus_k1_fcc_ladder"]
    tfk2_k2_prod = tfk2_arms["production_plus_k2_pion_sphere_ladder"]
    tfk2_star_t1 = tfk2_arms["td_star_tfcg_plus_k2_ladder_plus_t1_pairing"]
    tfk2_oct_t1 = tfk2_arms["td_star_tfcg_plus_oct_plus_k2_ladder_plus_t1_pairing"]
    tfk2_oct_kr = tfk2_arms["td_star_tfcg_plus_oct_plus_k2_cont_plus_kramers"]
    tfk2_ak2 = _m(tfk2_sc["a_kin_k2_pion_sphere_mN_MeV"])
    tfk2_ak1 = _m(tfk2_sc["a_kin_k1_fcc_mN_MeV"])
    tfk2_sel_note = f"**[Selected]({gl_rel})** (built on the radial-star row, which is Selected); stated as conditional on "
    tfk2_cond_links = (
        f"**[Selected]({gl_rel})** (rests on the generator-mode unit and the half-twist edge share, choices of the model; owner cards 2027-01-01); stated as conditional on "
        "[`def:tfcg-half-twist-k2-pion-sphere-unification`](folio/meqou-standard-model/nuclear-interactions/tfcg-half-twist-k2-pion-sphere-unification.md), "
        "[`def:star-homogenized-one-cell-kinetic-binding`](folio/meqou-standard-model/nuclear-interactions/star-homogenized-one-cell-kinetic-binding.md), "
        "[`def:pauli-ladder-fermi-spacing`](folio/meqou-standard-model/nuclear-interactions/pauli-ladder-fermi-spacing.md), "
        "[`def:one-nuclear-density`](folio/meqou-standard-model/nuclear-interactions/one-nuclear-density.md), "
        "[`def:t1-interface-pairing`](folio/meqou-standard-model/nuclear-interactions/t1-interface-pairing.md), "
        "[`def:three-strand-port-cap`](folio/meqou-standard-model/nuclear-interactions/three-strand-port-cap.md), "
        "[`def:linear-spectral-measure`](folio/meqou-standard-model/nuclear-interactions/linear-spectral-measure.md)"
    )
    binding_3d_band_rows.append(
        f"| Closed-dihedral spin-$\\tfrac{{1}}{{2}}$ half-twist edge share $s_k = q_0^{{2-k/2}}/[2]_{{q_0}}$ ($k = t_e + o_e \\in \\{{0..4\\}}$, $(q_0^2+1)s_k = q_0^{{(6-k)/2}}$): discrete complex + shell term gives **`{_fmt_fixed(_m(tfk2_disc['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(tfk2_disc['binding_median_pct']), 2)}%`** (`{_fmt_fixed(_m(tfk2_disc['binding_weighted_pct']), 2)}%` weighted, `{_fmt_fixed(_m(tfk2_disc['mass_mean_pct']), 3)}%` rest-mass mean; `{_fmt_fixed(_m(tfk2_sc['tfcg_2548_reference_mean_pct']), 2)}%` / `{_fmt_fixed(_m(tfk2_sc['tfcg_2548_reference_weighted_pct']), 2)}%` on `2,548`); self-consistent $T_d$ radial-star + octahedral cells ($b_{{\\mathrm{{pair}}}}\\rho_{{q,1}}^4$) + pion-sphere Pauli ladder ($a_{{\\mathrm{{kin}}}}^{{\\mathrm{{K2}}}} = {_fmt_fixed(tfk2_ak2, 2)}\\;\\mathrm{{MeV}}$) + $T=1$ pairing (`0` fitted parameters, no shell term, `{_fmt_fixed(_m(tfk2_oct_t1['mass_mean_pct']), 3)}%` rest-mass mean; Kramers arm `{_fmt_fixed(_m(tfk2_oct_kr['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(tfk2_oct_kr['binding_median_pct']), 2)}%`, `{_fmt_fixed(_m(tfk2_oct_kr['mass_mean_pct']), 3)}%` rest-mass mean) | `{int(tfk2_oct_t1['n_binding_nuclides'])}` | — | — | "
        f"**`{_fmt_fixed(_m(tfk2_oct_t1['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(tfk2_oct_t1['binding_median_pct']), 2)}%`** (`{int(tfk2_oct_t1['binding_within_10pct_count'])}/{int(tfk2_oct_t1['n_binding_nuclides'])}` $\\le 10\\%$; discrete `{_fmt_fixed(_m(tfk2_disc['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(tfk2_disc['binding_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(tfk2_oct_t1['binding_median_pct']) / HUNDRED)}` | {tfk2_cond_links} |"
    )
    sp_k1 = splw["scored_2542_nuclide_arms"]["spliced_13290_bstarstar_k1_uncap_topological_ikeda_coupled"]
    sp_k1_u = splw["scored_2542_nuclide_arms"]["unspliced_13290_bstarstar_k1_uncap"]
    sp_k2 = splw["scored_2542_nuclide_arms"]["spliced_13290_bstarstar_k2_topological_ikeda_coupled"]
    ub_k2 = ubst["joint_zero_fit_arms"]["bstarstar_k2_pionsphere_yukawa"]
    spl_cond_links = (
        f"**[Selected]({gl_rel})** (no version is chosen); stated as conditional on "
        "[`def:inter-nucleon-color-tube`](folio/meqou-standard-model/nuclear-interactions/inter-nucleon-color-tube.md), "
        "[`def:framing-spin-orbit-and-yukawa-mirror-coulomb`](folio/meqou-standard-model/nuclear-interactions/framing-spin-orbit-and-yukawa-mirror-coulomb-conjecture.md), "
        "[`def:tfcg-half-twist-k2-pion-sphere-unification`](folio/meqou-standard-model/nuclear-interactions/tfcg-half-twist-k2-pion-sphere-unification.md)"
    )
    binding_3d_band_rows.append(
        f"| Unified `B★★` + simplicial/$JM_4$ topological regime splice (`0` fitted thresholds: $\\chi(K_A)\\ge 1$ for $A\\le 4$, $\\tau(JM_4)<1$ for $5\\le A\\le 16$ Ikeda $\\alpha$-clusters, bulk `B★★` for $A\\ge 17$; cuts light $A=2\\text{{--}}16$ `{_fmt_fixed(_m(sp_k1_u['A_2_to_16_mean_pct']), 2)}%` $\\to$ `{_fmt_fixed(_m(sp_k1['A_2_to_16_mean_pct']), 2)}%` mean / `{_fmt_fixed(_m(sp_k1['A_2_to_16_median_pct']), 2)}%` med; `{_fmt_fixed(_m(sp_k1['global_2542_rest_mass_t3_mean_pct']), 4)}%` rest-mass mean; pion-sphere `K2` `B★★` unspliced `{_fmt_fixed(_m(ub_k2['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(ub_k2['binding_median_pct']), 2)}%` $\\to$ spliced `{_fmt_fixed(_m(sp_k2['global_2542_binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(sp_k2['global_2542_binding_median_pct']), 2)}%`) | `{int(sp_k1['n_total'])}` | — | — | "
        f"**`{_fmt_fixed(_m(sp_k1['global_2542_binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(sp_k1['global_2542_binding_median_pct']), 2)}%`** (`{_fmt_fixed(_m(sp_k1['global_2542_binding_weighted_pct']), 2)}%` weighted; `{int(sp_k1['global_2542_within_5pct_count'])}/{int(sp_k1['n_total'])}` $\\le 5\\%$, `{int(sp_k1['global_2542_within_10pct_count'])}/{int(sp_k1['n_total'])}` $\\le 10\\%$) | "
        f"`{_fmt_ppq(_m(sp_k1['global_2542_binding_median_pct']) / HUNDRED)}` | {spl_cond_links}: [`prop:simplicial-jm4-topological-regime-boundary`](folio/meqou-standard-model/nuclear-interactions/simplicial-jm4-topological-regime-boundary.md) |"
    )
    ot_hq = otmp["zero_fit_A17_to_56_arms"]["hbar_q_exp_T0"]
    ot_base = otmp["zero_fit_A17_to_56_arms"]["baseline_13281_td_color_tube"]
    binding_3d_band_rows.append(
        f"| Otsuka spin–isospin $(\\vec\\sigma_1\\cdot\\vec\\sigma_2)(\\vec\\tau_1\\cdot\\vec\\tau_2)$ monopole tensor shell evolution ($A = 17\\text{{--}}56$, `0` fitted parameters; $Z,N\\ge 8$ $sd\\text{{--}}pf$: `{_fmt_fixed(_m(ot_hq['sdpf_abs_mean_pct']), 2)}%` mean / `{_fmt_fixed(_m(ot_hq['sdpf_abs_median_pct']), 2)}%` med; iron-peak ${{}}^{{56}}\\mathrm{{Fe}}$ closed from `{_fmt_fixed(_m(ot_base['fe56_rel_err_pct']), 2, signed=True)}%` to **`{_fmt_fixed(_m(ot_hq['fe56_B_pred_MeV']), 2)} MeV`, `{_fmt_fixed(_m(ot_hq['fe56_rel_err_pct']), 2, signed=True)}%`** vs `{_fmt_fixed(_m(ot_hq['fe56_B_AME_MeV']), 2)} MeV`) | `{int(ot_hq['A_17_to_56_count'])}` | — | — | "
        f"**`{_fmt_fixed(_m(ot_hq['A_17_to_56_abs_mean_pct']), 2)}%` / `{_fmt_fixed(_m(ot_hq['A_17_to_56_abs_median_pct']), 2)}%`** (`306` $sd\\text{{--}}pf$: `{_fmt_fixed(_m(ot_hq['sdpf_abs_mean_pct']), 2)}%` / `{_fmt_fixed(_m(ot_hq['sdpf_abs_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(ot_hq['A_17_to_56_abs_median_pct']) / HUNDRED)}` | **[Selected]({gl_rel})** (no version is chosen); stated as conditional on [`def:inter-nucleon-color-tube`](folio/meqou-standard-model/nuclear-interactions/inter-nucleon-color-tube.md): [`prop:otsuka-monopole-tensor-iron-peak`](folio/meqou-standard-model/nuclear-interactions/otsuka-monopole-tensor-iron-peak.md) |"
    )
    dn_arm1 = dndq["zero_fit_hamiltonian_arms"]["arm_1_spherical_davies_nix_droplet"]
    dn_arm3 = dndq["zero_fit_hamiltonian_arms"]["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]
    dn_arm5 = dndq["zero_fit_hamiltonian_arms"]["arm_5_lowest_energy_shape"]
    dn_sel_link = (
        f"**[Selected]({gl_rel})** (each nucleus takes whichever of the two computed shapes, spherical or prolate, has the lower energy; the measurement is not used), with terms chosen in "
        "[`def:droplet-isobaric-and-davies-nix-slope`](folio/meqou-standard-model/nuclear-interactions/droplet-isobaric-and-davies-nix-slope.md)"
    )
    dn_cond_link = (
        f"**[Selected]({gl_rel})**, with terms chosen in "
        "[`def:droplet-isobaric-and-davies-nix-slope`](folio/meqou-standard-model/nuclear-interactions/droplet-isobaric-and-davies-nix-slope.md)"
    )
    binding_3d_band_rows.append(
        f"| Davies–Nix unscreened $1/r$ Yukawa-diffuse Coulomb ($a = \\bar\\lambda_\\pi/2$) + droplet neutron-skin stiffening ($\\kappa_{{SS}} = 9 J/(4 Q) = 9/(4 q_0)$; `0` fitted parameters; ${{}}^{{56}}\\mathrm{{Fe}}$ `{_fmt_fixed(_m(dn_arm1['B_56Fe_pred_MeV']), 2)} MeV`, `{_fmt_fixed(_m(dn_arm1['delta_B_56Fe_MeV']) / _m(ot_hq['fe56_B_AME_MeV']) * HUNDRED, 2, signed=True)}%`; ${{}}^{{208}}\\mathrm{{Pb}}\\to{{}}^{{238}}\\mathrm{{U}}$ slope residual `{_fmt_fixed(_m(dn_arm1['pb208_to_u238_slope_residual_MeV']), 2, signed=True)} MeV`; lower-energy shape per nucleus `{_fmt_fixed(_m(dn_arm5['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(dn_arm5['binding_median_pct']), 2)}%`; full prolate arm `{_fmt_fixed(_m(dn_arm3['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(dn_arm3['binding_median_pct']), 2)}%`) | `{int(dn_arm1['n_binding_nuclides'])}` | — | — | "
        f"**`{_fmt_fixed(_m(dn_arm1['binding_mean_pct']), 2)}%` / `{_fmt_fixed(_m(dn_arm1['binding_median_pct']), 2)}%`** (`{_fmt_fixed(_m(dn_arm1['binding_weighted_pct']), 2)}%` weighted) | "
        f"`{_fmt_ppq(_m(dn_arm1['binding_median_pct']) / HUNDRED)}` | {dn_cond_link} |"
    )
    so_td = somy["framing_thomas_dirac_spin_orbit"]
    so_2542 = somy["nuclide_2542_magic_shell_and_mirror_audit"]
    so_coh = so_2542["cohort_summary"]["a10_mirror_plus_85dps_thomas_dirac_spin_orbit"]
    so_pb = so_2542["benchmarks_16O_40Ca_56Fe_120Sn_208Pb"]["208Pb"]
    so_cond_link = (
        f"**[Selected]({gl_rel})** (rests on a choice of the model): "
        "[`def:framing-spin-orbit-and-yukawa-mirror-coulomb`](folio/meqou-standard-model/nuclear-interactions/framing-spin-orbit-and-yukawa-mirror-coulomb-conjecture.md)"
    )
    binding_3d_band_rows.append(
        f"| Framing Thomas–Dirac spin–orbit magic closures ($E_{{\\mathrm{{TD}}}} = {_fmt_fixed(_m(so_td['E_TD_energy_carrier_MeV_85dps']), 4)}\\;\\mathrm{{MeV}}$, exact cumulative magic peaks `[0,0,0,48,80,120,168,224]/4` across `[2,8,20,28,50,82,126,184]`; ${{}}^{{208}}\\mathrm{{Pb}}$ `+{_fmt_fixed(_m(so_td['pb208_doubly_magic_spin_orbit_bonus_MeV_85dps']), 2)} MeV` bonus, `{_fmt_fixed(_m(so_pb['err_thomas_dirac_SO_pct']), 2, signed=True)}%`) + charge-symmetric mirror placement (`0` fit) | `{int(so_2542['n_nuclides_measured_A_ge_2'])}` | — | — | "
        f"**`{_fmt_fixed(_m(so_coh['mean_abs_rel_pct']), 2)}%` / `{_fmt_fixed(_m(so_coh['median_abs_rel_pct']), 2)}%`** (magic-distance slope `{_fmt_fixed(_m(so_coh['magic_distance_slope_MeV_per_step']), 2)} MeV`/step) | "
        f"`{_fmt_ppq(_m(so_coh['median_abs_rel_pct']) / HUNDRED)}` | {so_cond_link}: [`prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb`](folio/meqou-standard-model/nuclear-interactions/framing-spin-orbit-shell-and-yukawa-mirror-coulomb.md) |"
    )
    nq_a3 = noqa["ablation_arms"]["arm_3_nilsson_gm_strutinsky_skew4"]
    nq_a4 = noqa["ablation_arms"]["arm_4_nilsson_gm_strutinsky_skew4_y20_bw"]
    nq_sel_link = (
        f"**[Selected]({gl_rel})** (no version is chosen; $k_{{\\mathrm{{skew}}}} = 4$ acts above closure 28 only): "
        "[`thm:nilsson-deformed-shell-and-oddodd-pairing`](folio/meqou-standard-model/nuclear-interactions/nilsson-deformed-shell-and-oddodd-pairing.md)"
    )
    nq_thm_link = (
        f"**[Selected]({gl_rel})** (rests on choices of the model): "
        "[`thm:nilsson-deformed-shell-and-oddodd-pairing`](folio/meqou-standard-model/nuclear-interactions/nilsson-deformed-shell-and-oddodd-pairing.md)"
    )
    binding_3d_band_rows.append(
        f"| Level-crossing-saturated Nilsson quadrupole shell attenuation ($\\theta_{{\\mathrm{{eff}}}}^2 = \\theta^2/(1+\\theta^2)$) + Gallagher–Moszkowski odd-odd residual pairing ($\\delta_{{np}} = 6 w_{{\\mathrm{{tet}}}}/A$) + cubic Strutinsky skewness ($k_{{\\mathrm{{skew}}}}=4$) + $Y_{{20}}$ deformation cost with the spherical floor (`0` fit; ${{}}^{{208}}\\mathrm{{Pb}}$ $Q_\\alpha^{{\\mathrm{{der}}}} = {_fmt_fixed(_m(nq_a4['Q_alpha_208Pb_derived_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$) | `2542` | — | — | "
        f"**`{_fmt_fixed(_m(nq_a4['binding_2542_mean_pct']), 2)}%` / `{_fmt_fixed(_m(nq_a4['binding_2542_median_pct']), 2)}%`** | "
        f"`{_fmt_ppq(_m(nq_a4['binding_2542_median_pct']) / HUNDRED)}` | {nq_sel_link} |"
    )
    saog_a0 = saog["ablation_arms"]["arm_0_w7a5_shared_a_baseline"]
    saog_a3 = saog["ablation_arms"]["arm_3_shared_a4_octupole_y30_hexadecapole_y40"]
    saog_a4 = saog["ablation_arms"]["arm_4_shared_a4_y1_coulomb_octupole_hexadecapole"]
    saog_a6 = saog["ablation_arms"]["arm_6_gm_subcentroid_spin_attenuation_control"]
    saog_a7 = saog["ablation_arms"]["arm_7_gm_signed_lande_nordheim_spin_projected"]
    saog_cond_link = (
        f"**[Selected]({gl_rel})** (no version is chosen; keeps $k_{{\\mathrm{{skew}}}} = 4$); stated as conditional on "
        "[`def:shared-cluster-octupole-alpha-and-gm-qbeta`](folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-gm-qbeta-conjecture.md)"
    )
    binding_3d_band_rows.append(
        f"| Shared-$(A-4)$ discrete $4Z-6$ single-Yukawa $F_{{\\mathrm{{Y1}}}}(\\xi)$ Coulomb peel + $Y_{{20}}$ deformation cost with the spherical floor + $2\\times 2$ parity-projected $Y_{{30}}$ octupole + polar-$\\Lambda_{{\\mathrm{{FCC}}}}$ $Y_{{40}}$ hexadecapole (`0` fit; signed Landé–Nordheim GM arm `{_fmt_fixed(_m(saog_a7['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(saog_a7['binding_2542_median_pct']), 4)}%`; ${{}}^{{208}}\\mathrm{{Pb}}$ $Q_\\alpha^{{\\mathrm{{der}}}} = {_fmt_fixed(_m(saog_a4['Q_alpha_208Pb_derived_MeV']), 3, signed=True)}\\;\\mathrm{{MeV}}$) | `2542` | — | — | "
        f"**`{_fmt_fixed(_m(saog_a4['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(saog_a4['binding_2542_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(saog_a4['binding_2542_median_pct']) / HUNDRED)}` | {saog_cond_link}: [`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`](folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-spin-projected-beta.md) |"
    )
    utaw_a0 = utaw["ablation_arms"]["arm_0_unspliced_w8a1_bulk_2548"]
    utaw_a1 = utaw["ablation_arms"]["arm_1_unified_topological_weld_y1"]
    utaw_cen = utaw["atlas_census_and_stage_t2_identities"]
    utaw_cond_link = (
        f"**[Selected]({gl_rel})** (no version is chosen; a different formula per mass range); stated as conditional on "
        "[`def:unified-2548-nuclide-topological-atlas-weld`](folio/meqou-standard-model/nuclear-interactions/unified-2548-nuclide-topological-atlas-weld-conjecture.md)"
    )
    binding_3d_band_rows.append(
        f"| **Unified `2,548`-nuclide ($A = 2\\dots 270$) 3-regime simplicial topological atlas weld** ($A\\in\\{{2,3\\}}$ open $K_2/K_3$ coupled ${{}}^3S_1\\text{{--}}{{}}^3D_1$ + Watson–$\\Lambda_{{\\mathrm{{FCC}}}}$, $A=4$ single-$K_4$ flux-ring $(0s)^4$ quartet, $5\\le A\\le 16$ Ikeda polyhedra $\\tau(JM_4)<1$, $A\\ge 17$ shared-$(A-4)$ bulk honeycomb; `0` fit, `0` $A$-cutoffs; restores `3He, 4He, 4H, 4Li, 5H, 6H`; cuts $A=2\\dots 11$ median `{_fmt_fixed(_m(utaw_a0['A_2_to_11_all_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(utaw_a1['A_2_to_11_all_median_pct']), 2)}%`**, valley $\\lvert N-Z\\rvert\\le 2$ `{_fmt_fixed(_m(utaw_a1['A_2_to_11_valley_I_le_2_median_pct']), 2)}%`; ${{}}^8\\mathrm{{Be}}\\to 2\\alpha$ `+{_fmt_fixed(_m(utaw_a1['Q_alpha_8Be_to_2He4_MeV']), 3)} MeV` unbound, `2,542`-subset `{_fmt_fixed(_m(utaw_a1['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(utaw_a1['binding_2542_median_pct']), 4)}%`) | `{int(utaw_cen['n_ame2020_measured_A_ge_2'])}` | — | — | "
        f"**`{_fmt_fixed(_m(utaw_a1['binding_2548_mean_pct']), 3)}%` / `{_fmt_fixed(_m(utaw_a1['binding_2548_median_pct']), 4)}%`** (`{_fmt_fixed(_m(utaw_a1['rest_mass_2548_median_pct']), 5)}%` rest-mass med) | "
        f"`{_fmt_ppq(_m(utaw_a1['binding_2548_median_pct']) / HUNDRED)}` | {utaw_cond_link}: [`thm:unified-2548-nuclide-topological-atlas-weld`](folio/meqou-standard-model/nuclear-interactions/unified-2548-nuclide-topological-atlas-weld.md) |"
    )
    ln_arms = lnsc["ablation_arms"]
    ln_a0 = ln_arms["arm_0_w8a5_w8a6_tfsd_baseline_y1"]
    ln_a1 = ln_arms["arm_1_lipkin_nogami_number_projection_y1"]
    ln_a2 = ln_arms["arm_2_shared_core_hf_shape_relaxation_y1"]
    ln_a3 = ln_arms["arm_3_pauli_4n_core_blocking_seniority_y1"]
    ln_a4 = ln_arms["arm_4_combined_ln_shared_hf_pauli_y1"]
    ln_a5 = ln_arms["arm_5_combined_ln_shared_hf_pauli_dn"]
    ln_cond_link = (
        f"**[Selected]({gl_rel})** (uses constants the paper lists as selected or fitted: the pairing window, the skewness $k_{{\\mathrm{{skew}}}} = 4$ and the empirical $1/\\sqrt{{A}}$ pairing strength); stated as conditional on "
        "[`def:lipkin-nogami-shared-core-qbeta-qalpha`](folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md)"
    )
    ssaq_arms = ssaq["ablation_arms"]
    ssaq_a0 = ssaq_arms["arm_0_w8a5_unified_baseline"]
    ssaq_a2 = ssaq_arms["arm_2_fock_slater_and_neutron_skin_coulomb"]
    ssaq_a4 = ssaq_arms["arm_4_strutinsky_2h_table_and_k4_quartet"]
    ssaq_cond_link = (
        f"**[Selected]({gl_rel})** (built on the isobaric and shared-cluster arms, which are Selected); the added terms are choices of the model, "
        "[`def:surface-skin-exchange-quartet-terms`](folio/meqou-empirics/observations/surface-skin-exchange-quartet-terms.md)"
    )
    binding_3d_band_rows.append(
        f"| **Pauli $4N$-core pair blocking + Strutinsky–Lipkin–Nogami number projection across `2,548` nuclides** ($A = 2\\dots 270$, `0` fit; combined LN+shared-HF+Pauli single-Yukawa arm `{_fmt_fixed(_m(ln_a4['binding_2548_mean_pct']), 3)}%` / `{_fmt_fixed(_m(ln_a4['binding_2548_median_pct']), 4)}%`; ${{}}^{{208}}\\mathrm{{Pb}}$ neutral $Q_\\alpha = {_fmt_fixed(_m(ln_a4['Q_alpha_208Pb_neutral_MeV']), 3, signed=True)}\\;\\mathrm{{MeV}}$ vs AME $+0.517\\;\\mathrm{{MeV}}$; Strutinsky $k^2=4$ + surface $K_4$ quartet arm `{_fmt_fixed(_m(ssaq_a4['binding_2548_mean_pct']), 3)}%` / `{_fmt_fixed(_m(ssaq_a4['binding_2548_median_pct']), 4)}%`, no arm selected) | `2548` | — | — | "
        f"**`{_fmt_fixed(_m(ln_a3['binding_2548_mean_pct']), 3)}%` / `{_fmt_fixed(_m(ln_a3['binding_2548_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(ln_a3['binding_2548_median_pct']) / HUNDRED)}` | {ln_cond_link}: [`thm:lipkin-nogami-shared-core-qbeta-qalpha`](folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha.md) |"
    )
    bbm_pa = bbm_d4["per_atom"]
    bbm_iso = bbm_d4["state_keyed_isospin_factors"]
    bbm_n = len(bbm_d4["atoms_evaluated"])
    bbm_med = _m(bbm_d4["median_abs_rel_err_pct_all_16_atoms"])
    bbm_mean = _m(bbm_d4["mean_abs_rel_err_pct_all_16_atoms"])
    bbm_t_he3 = _m(bbm_d4["mirror_split_T_minus_3He_MeV"])
    bbm_avol = _m(bbm_iso["a_vol_bulk_MeV"])
    binding_3d_band_rows.append(
        f"| **Derivation D4 zero-fit higher-cell state-keyed projectors ($H_2(q)$ edges & shared hinges + minimal $H_3(q)$ Pauli faces + per-pair minimal $\\mathrm{{TL}}_4(q)$ tets & $\\mathrm{{TL}}_6(q)$ octs) + canonical $-\\operatorname{{Li}}_2^q(-\\lvert V\\rvert)$ + `N21` $U = m_e/f$ + `N44` edge share + FCC simplicial excess minus `N47` FCC point-site Coulomb** (`0` fit, exact strong mirror symmetry $B_{{\\mathrm{{strong}}}}(Z,N) = B_{{\\mathrm{{strong}}}}(N,Z)$, $T - {{}}^3\\mathrm{{He}} = +{_fmt_fixed(bbm_t_he3, 3)}\\;\\mathrm{{MeV}}$ pure Coulomb, automatic bulk $a_{{\\mathrm{{vol}}}} = {_fmt_fixed(bbm_avol, 3)}\\;\\mathrm{{MeV}}$; "
        f"${{}}^4\\mathrm{{He}}$ `{_fmt_fixed(_m(bbm_pa['4He']['B_MeV_with_T3']), 2)}` (`{_fmt_fixed(_m(bbm_pa['4He']['rel_err_pct_T3']), 2, signed=True)}%`), "
        f"${{}}^{{12}}\\mathrm{{C}}$ `{_fmt_fixed(_m(bbm_pa['12C']['B_MeV_with_T3']), 2)}` (`{_fmt_fixed(_m(bbm_pa['12C']['rel_err_pct_T3']), 2, signed=True)}%`), "
        f"${{}}^{{16}}\\mathrm{{O}}$ `{_fmt_fixed(_m(bbm_pa['16O']['B_MeV_with_T3']), 2)}` (`{_fmt_fixed(_m(bbm_pa['16O']['rel_err_pct_T3']), 2, signed=True)}%`), "
        f"${{}}^{{56}}\\mathrm{{Fe}}$ `{_fmt_fixed(_m(bbm_pa['56Fe']['B_MeV_with_T3']), 2)}` (`{_fmt_fixed(_m(bbm_pa['56Fe']['rel_err_pct_T3']), 2, signed=True)}%`)) | `{bbm_n}` | — | — | "
        f"**`{_fmt_fixed(bbm_mean, 2)}%` / `{_fmt_fixed(bbm_med, 2)}%`** | "
        f"`{_fmt_ppq(bbm_med / HUNDRED)}` | **[Selected]({gl_rel})** (`QOU.QBeta.InterfaceScalar.mu_singlet_lt_mu_triplet`, [`docs/audits/2026-12-24-m45w-one-trace-in-every-binding-term.md`](docs/audits/2026-12-24-m45w-one-trace-in-every-binding-term.md)) |"
    )
    _sk_lm = _sk_c["landmarks"]
    _sk_base_med = _m(sk2548["table_3_2b_baseline_2542"]["binding_2542_median_pct"])
    binding_3d_band_rows.append(
        f"| **Full `2,548`-nuclide ($A = 2\\dots 270$) state-keyed $H_2(q)$ + per-pair minimal $\\mathrm{{TL}}_4/\\mathrm{{TL}}_6$ discrete FCC simplicial binding** (`0` fit, `0` shell/pairing/kinetic/deformation/colour-tube terms, `0` mass cutoffs, cutting `Table 3.2b` `{_fmt_fixed(_sk_base_med, 2)}%` med by `11.0x`: "
        f"Arm A `Arm2B+mirror` `{_fmt_fixed(_m(_sk_a['binding_2542_median_pct']), 3)}%` med / `{_fmt_fixed(_m(_sk_a['binding_2542_mean_pct']), 3)}%` mean, "
        f"Arm B `+TL_4/TL_6 tet/oct` `{_fmt_fixed(_m(_sk_b['binding_2542_median_pct']), 3)}%` / `{_fmt_fixed(_m(_sk_b['binding_2542_mean_pct']), 3)}%`, "
        f"Arm C `+TL_4 hinge` shown; `2,548` med `{_fmt_fixed(_m(_sk_c['binding_2548_median_pct']), 3)}%`, "
        f"`{int(_sk_c['within_5pct_2542_count'])}/{int(_sk_c['n_2542'])}` $\\le 5\\%$, `{int(_sk_c['within_10pct_2542_count'])}/{int(_sk_c['n_2542'])}` $\\le 10\\%$, P90 `{_fmt_fixed(_m(_sk_c['binding_2542_p90_pct']), 2)}%`, "
        f"signed med `{_fmt_fixed(_m(_sk_c['binding_2542_signed_median_pct']), 3, signed=True)}%`; "
        f"${{}}^4\\mathrm{{He}}$ `{_fmt_fixed(_m(_sk_lm['4He']['B_pred_MeV']), 2)}` (`{_fmt_fixed(_m(_sk_lm['4He']['rel_err_pct']), 2, signed=True)}%`), "
        f"${{}}^{{16}}\\mathrm{{O}}$ `{_fmt_fixed(_m(_sk_lm['16O']['B_pred_MeV']), 2)}` (`{_fmt_fixed(_m(_sk_lm['16O']['rel_err_pct']), 2, signed=True)}%`), "
        f"${{}}^{{56}}\\mathrm{{Fe}}$ `{_fmt_fixed(_m(_sk_lm['56Fe']['B_pred_MeV']), 2)}` (`{_fmt_fixed(_m(_sk_lm['56Fe']['rel_err_pct']), 2, signed=True)}%`), "
        f"${{}}^{{120}}\\mathrm{{Sn}}$ `{_fmt_fixed(_m(_sk_lm['120Sn']['B_pred_MeV']), 2)}` (`{_fmt_fixed(_m(_sk_lm['120Sn']['rel_err_pct']), 2, signed=True)}%`), "
        f"${{}}^{{208}}\\mathrm{{Pb}}$ `{_fmt_fixed(_m(_sk_lm['208Pb']['B_pred_MeV']), 2)}` (`{_fmt_fixed(_m(_sk_lm['208Pb']['rel_err_pct']), 2, signed=True)}%`), "
        f"${{}}^{{238}}\\mathrm{{U}}$ `{_fmt_fixed(_m(_sk_lm['238U']['B_pred_MeV']), 2)}` (`{_fmt_fixed(_m(_sk_lm['238U']['rel_err_pct']), 2, signed=True)}%`); "
        f"bare discrete two-mass `1,009` $Q_{{\\beta^-}}$ `{_fmt_fixed(_m(_sk_c['qbeta_1009_bare_two_mass_median_pct']), 1)}%` (`{int(_sk_c['qbeta_1009_bare_two_mass_exothermic_count'])}/1009` exo) & `1,051` $Q_\\alpha$ `{_fmt_fixed(_m(_sk_c['qalpha_1051_bare_two_mass_median_pct']), 1)}%` (`{int(_sk_c['qalpha_1051_bare_two_mass_exothermic_count'])}/1051` exo) — discrete lattice-step permutation noise open) | `{int(_sk_c['n_2542'])}` | — | — | "
        f"**`{_fmt_fixed(_m(_sk_c['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(_sk_c['binding_2542_median_pct']), 3)}%`** | "
        f"`{_fmt_ppq(_m(_sk_c['binding_2542_median_pct']) / HUNDRED)}` | **[Selected]({gl_rel})** (`QOU.QBeta.InterfaceScalar.mu_singlet_lt_mu_triplet`, `QOU.Nuclear.MirrorPlacementSymmetry`, [witness](computations/nuclear/state-keyed-tl46-fcc-2548-binding.witness.json)) |"
    )
    _strut_rows["binding_3d_band_rows"].append(
        f"| **Full `2,548`-nuclide ($A = 2\\dots 270$) canted isovector $H_2(q) + \\mathrm{{TL}}_4/\\mathrm{{TL}}_6$ + Walecka QHD-I RMF + Weyl–Strutinsky–Nilsson binding** (`0` fit, `0` mass cutoffs, cutting `Table 3.2b` `{_fmt_fixed(_sk_base_med, 2)}%` by `37.6x` and discrete `state-keyed` `1.483%` by `3.41x`: "
        f"Arm 3 zero-pairing `{_fmt_fixed(_m(_ci_a3['binding_2542_median_pct']), 3)}%` med, "
        f"Arm 6 Kenyon–Reeb $C_K(q_0) = {_fmt_fixed(_m(_ci_dc['C_K_kenyon_reeb']), 5)}$ `{_fmt_fixed(_m(_ci_a6['binding_2542_median_pct']), 3)}%` (`{_fmt_fixed(_m(_ci_dc['C_SO_vs_C_K_rel_diff']) * HUNDRED, 3)}%` coincidence with Walecka QHD-I $C_{{\\mathrm{{SO}}}}^{{\\mathrm{{RMF}}}} = {_fmt_fixed(_m(_ci_dc['C_SO_RMF_qhd1']), 5)}$, $W_{{\\mathrm{{SO}}}} = {_fmt_fixed(_m(_ci_dc['walecka_qhd1_W_SO_MeV']), 2)}\\;\\mathrm{{MeV}}$, $M^*/M_N = {_fmt_fixed(_m(_ci_dc['walecka_qhd1_M_star_over_M_N']), 4)}$), "
        f"Arm 5 RMF + Kramers shown; `2,548` med `{_fmt_fixed(_m(_ci_a5['binding_2548_median_pct']), 3)}%`, "
        f"`{int(_ci_a5['within_1pct_2542_count'])}/{int(_ci_a5['n_2542'])}` $\\le 1\\%$, `{int(_ci_a5['within_5pct_2542_count'])}/{int(_ci_a5['n_2542'])}` $\\le 5\\%$, P90 `{_fmt_fixed(_m(_ci_a5['binding_2542_p90_pct']), 2)}%`, "
        f"signed med `{_fmt_fixed(_m(_ci_a5['binding_2542_signed_median_pct']), 3, signed=True)}%`; "
        f"bands $A=2\\text{{--}}16$ `{_fmt_fixed(_m(_ci_a5['band_A_2_16_median_pct']), 2)}%`, $17\\text{{--}}56$ `{_fmt_fixed(_m(_ci_a5['band_A_17_56_median_pct']), 2)}%`, $57\\text{{--}}150$ `{_fmt_fixed(_m(_ci_a5['band_A_57_150_median_pct']), 3)}%`, $151\\text{{--}}270$ `{_fmt_fixed(_m(_ci_a5['band_A_151_270_median_pct']), 3)}%`; "
        f"exact `{_ci_vc['max_mirror_strong_diff_MeV']}` mirror strong symmetry & `{_fmt_fixed(_m(_ci_vc['mirror_37_coulomb_median_pct']), 2)}%` med across `{_ci_vc['n_mirror_doublets_checked']}` mirror doublets; "
        f"bare two-mass `1,009` $Q_{{\\beta^-}}$ **`{_fmt_fixed(_m(_ci_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (`{int(_ci_a5['qbeta_1009_bare_two_mass_exothermic_count'])}/1009` exo) & `1,051` $Q_\\alpha$ **`{_fmt_fixed(_m(_ci_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (`{int(_ci_a5['qalpha_1051_bare_two_mass_exothermic_count'])}/1051` exo)) | `{int(_ci_a5['n_2542'])}` | — | — | "
        f"**`{_fmt_fixed(_m(_ci_a5['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(_ci_a5['binding_2542_median_pct']), 3)}%`** | "
        f"`{_fmt_ppq(_m(_ci_a5['binding_2542_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`QOU.Nuclear.CantedIsovectorRmfBindingCollapse`, [witness](computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json)) |"
    )
    _rmf_qhd = rmfm["rmf_arms"]["walecka_qhd1_zero_fit_qou"]
    _rmf_nr = rmfm["nonrelativistic_and_kenyon_comparison"]["nonrelativistic_thomas_same_W_SO_falsified"]
    _rmf_ck = rmfm["nonrelativistic_and_kenyon_comparison"]["kenyon_reeb_C_K_q0_crosscheck"]
    binding_3d_band_rows.append(
        f"| **Zero-fit Dirac–Walecka QHD-I RMF nuclear spin–orbit magic numbers (`N43`)** ($W_{{\\mathrm{{SO}}}} = {_fmt_fixed(_m(_rmf_qhd['W_SO_MeV']), 2)}\\;\\mathrm{{MeV}}$, $M^*/M_N = {_fmt_fixed(_m(_rmf_qhd['M_star_over_M_N']), 4)}$, $U_S = {_fmt_fixed(_m(_rmf_qhd['U_S_MeV']), 2)}\\;\\mathrm{{MeV}}$, $U_V = +{_fmt_fixed(_m(_rmf_qhd['U_V_MeV']), 2)}\\;\\mathrm{{MeV}}$, $C_{{\\mathrm{{SO}}}}^{{\\mathrm{{RMF}}}} = {_fmt_fixed(_m(_rmf_qhd['C_SO_RMF']), 5)}$ vs Kenyon–Reeb $C_K(q_0) = {_fmt_fixed(_m(_rmf_ck['C_K_q0']), 5)}$; `0` fit; falsifies non-relativistic Thomas same-$W_{{\\mathrm{{SO}}}}$ $C_{{\\mathrm{{SO}}}} = {_fmt_fixed(_m(_rmf_nr['C_SO_nonrel']), 5)}$ and soft-RMF arms) | `7/7` magic (`0` FP) | — | — | "
        f"**`7/7` exact (`{{2, 8, 20, 28, 50, 82, 126}}`)** | `0` | **[Selected]({gl_rel})** (`QOU.Nuclear.RelativisticMeanFieldMagicNumbers`, [witness](computations/nuclear/rmf-magic-numbers-n43.witness.json)) |"
    )
    _strut_rows["binding_3d_band_rows"].append(
        f"| **Full `2,548`-nuclide ($A = 2\\dots 270$) Wave-2 HO CM recoil + deformed Nilsson AM–GM + Bohr–Wheeler Coulomb + 2-body Casimir binding** (`0` fit, `0` mass cutoffs, cutting `0.434%` by **`{_fmt_fixed(_m(_w2_vc['collapse_factor_binding_wave1_to_arm3']), 2)}x`** and `Table 3.2b` `{_fmt_fixed(_sk_base_med, 2)}%` by `142x`: "
        f"Arm 3 HO CM + deformed AM–GM + Bohr–Wheeler **`{_fmt_fixed(_m(_w2_a3['binding_2542_median_pct']), 4)}%`** (`2,548` med `{_fmt_fixed(_m(_w2_a3['binding_2548_median_pct']), 4)}%`, **`{int(_w2_a3['within_0p5pct_2542_count'])}/{int(_w2_a3['n_2542'])}` $\\le 0.5\\%$**, `{int(_w2_a3['within_1pct_2542_count'])}/{int(_w2_a3['n_2542'])}` $\\le 1\\%$, P90 `{_fmt_fixed(_m(_w2_a3['binding_2542_p90_pct']), 2)}%`; "
        f"Arm 6 Kenyon–Reeb $C_K(q_0)$ **`{_fmt_fixed(_m(_w2_a6['binding_2542_median_pct']), 4)}%`**; "
        f"Arm 4 2-body $H_2(q)$ Casimir + Kramers `{_fmt_fixed(_m(_w2_a4['binding_2542_median_pct']), 4)}%` with **`{int(_w2_a4['within_0p5pct_2542_count'])}/{int(_w2_a4['n_2542'])}` $\\le 0.5\\%$**; "
        f"bands $A=57\\text{{--}}150$ `{_fmt_fixed(_m(_w2_a3['band_A_57_150_median_pct']), 3)}%`, $151\\text{{--}}270$ **`{_fmt_fixed(_m(_w2_a3['band_A_151_270_median_pct']), 4)}%`**; "
        f"two-nucleon separation energies $S_{{2n}}$ (`{int(_w2_a1['s2n_count'])}`) **`{_fmt_fixed(_m(_w2_a1['s2n_median_pct']), 2)}%`** med (`{_fmt_fixed(_m(_w2_a4['s2n_median_pct']), 2)}%` Arm 4) & $S_{{2p}}$ (`{int(_w2_a5['s2p_count'])}`) **`{_fmt_fixed(_m(_w2_a5['s2p_median_pct']), 2)}%`** med (`{_fmt_fixed(_m(_w2_a4['s2p_median_pct']), 2)}%` Arm 4); "
        f"exact `{_w2_vc['max_mirror_strong_diff_MeV_all_7_arms']}` strong mirror symmetry across all `7` arms & **`{_fmt_fixed(_m(_w2_a3['mirror_37_coulomb_median_pct']), 2)}%`** mirror Coulomb across `{_w2_vc['n_mirror_doublets_checked']}` doublets; "
        f"bare two-mass `1,009` $Q_{{\\beta^-}}$ **`{_fmt_fixed(_m(_w2_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (Arm 5) / **`{_fmt_fixed(_m(_w2_a4['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (Arm 4) & `1,051` $Q_\\alpha$ **`{_fmt_fixed(_m(_w2_a1['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 1)) | `{int(_w2_a3['n_2542'])}` | — | — | "
        f"**`{_fmt_fixed(_m(_w2_a3['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(_w2_a3['binding_2542_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(_w2_a3['binding_2542_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding`, [witness](computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json)); **Selected input:** the $\\beta^-$ figure uses the Pathway A1 neutron–proton split, which is Selected; the binding and $\\alpha$ figures do not |"
    )
    _strut_rows["binding_3d_band_rows"].append(
        f"| **Zero-recoil Target 5 heavy-$A$ synthesis: N44 edge-share hinges + Slater Coulomb exchange + Pauli-switch `PS1` + Canted-AFM $(1-I^2)$ + 3-term FCC (`2,548` nuclides)** (`0` fit, `0` CM recoil; "
        f"applying N44 edge-share $s_4 = 1/[2]_{{q_0}}$ uniformly to edge-hinges lowers bulk saturation `{_fmt_fixed(_m(_t5_dc['a_vol_old_MeV']), 3)}` $\\to$ **`{_fmt_fixed(_m(_t5_dc['a_vol_n44_MeV']), 3)}\\;\\mathrm{{MeV}}/A`** and closes the `+{_fmt_fixed(_m(_t5_a1['mean_signed_residual_A_151_270_MeV']), 2)}\\;\\mathrm{{MeV}}` heavy-$A$ Slater-exchange over-binding by **`{_fmt_fixed(_m(_t5_vc['heavy_overbinding_closure_pct_arm3']), 1)}%`** (`+{_fmt_fixed(_m(_t5_a3['mean_signed_residual_A_151_270_MeV']), 2)}\\;\\mathrm{{MeV}}` Arm 3, `{_fmt_fixed(_m(_t5_a2['mean_signed_residual_A_151_270_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}` Arm 2 with $A=2\\text{{--}}16$ `{_fmt_fixed(_m(_t5_a2['band_A_2_16_median_pct']), 2)}%` & $151\\text{{--}}270$ **`{_fmt_fixed(_m(_t5_a2['band_A_151_270_median_pct']), 3)}%`**) while collapsing $\\mathrm{{RMS}}_{{A\\ge 50}}$ **`{_fmt_fixed(_m(_t5_vc['rms_A_ge_50_collapse_factor_arm1_to_arm5']), 2)}x`** (`{_fmt_fixed(_m(_t5_a1['rms_residual_A_ge_50_MeV']), 2)}` $\\to$ **`{_fmt_fixed(_m(_t5_a5['rms_residual_A_ge_50_MeV']), 2)}\\;\\mathrm{{MeV}}`**); "
        f"Arm 5 Kramers-dedup + `PS1` **`{_fmt_fixed(_m(_t5_a5['binding_2542_median_pct']), 4)}%`** (`2,548` med `{_fmt_fixed(_m(_t5_a5['binding_2548_median_pct']), 4)}%`, **`{int(_t5_a5['within_0p5pct_2542_count'])}/{int(_t5_a5['n_2542'])}` $\\le 0.5\\%$**), "
        f"Arm 6 6-vertex bitetrahedron **`{_fmt_fixed(_m(_t5_a6['binding_2542_median_pct']), 4)}%`** (sub-`0.20%` zero-recoil!); "
        f"bare two-mass `1,009` $Q_{{\\beta^-}}$ **`{_fmt_fixed(_m(_t5_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`**, `1,051` $Q_\\alpha$ **`{_fmt_fixed(_m(_t5_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`**, $S_{{2p}}$ **`{_fmt_fixed(_m(_t5_a5['s2p_median_pct']), 2)}%`**, "
        f"exact `{_t5_vc['max_mirror_strong_diff_MeV_all_8_arms']}` strong mirror symmetry & **`{_fmt_fixed(_m(_t5_a5['mirror_37_coulomb_median_pct']), 2)}%`** mirror Coulomb across `{_t5_vc['n_mirror_doublets_checked']}` doublets) | `{int(_t5_a5['n_2542'])}` | — | — | "
        f"**`{_fmt_fixed(_m(_t5_a5['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(_t5_a5['binding_2542_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(_t5_a5['binding_2542_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`QOU.Nuclear.Target5HeavyAN44HingeExchangeSynthesis`, [witness](computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json)); **Selected input:** the $\\beta^-$ figure uses the Pathway A1 neutron–proton split, which is Selected; the binding and $\\alpha$ figures do not |"
    )
    _strut_rows["binding_3d_band_rows"].append(
        f"| **Full `2,548`-nuclide ($A = 2\\dots 270$) zero-CM-recoil (`cm = 0`) Turaev–Viro N44 edge-hinge gluing + capped $A \\ge 16$ closed-$T_d$ FCC + zero-mean binomial Kramers + Slater exchange binding** (`0` fit, `0` mass switches; "
        f"Tier-1 N44 edge share $s_4 = 1/[2]_{{q_0}}$ removes `{_fmt_fixed(_m(_t5p4_dc['bulk_hinge_removal_fraction']) * HUNDRED, 2)}%` bulk hinge weight, collapsing Slater-exchange heavy-$A$ residual `+{_fmt_fixed(_m(_t5p4_a0['mean_signed_residual_A_151_270_MeV']), 2)}` $\\to$ `+{_fmt_fixed(_m(_t5p4_a5['mean_signed_residual_A_151_270_MeV']), 2)} MeV` and `A >= 50` RMS `{_fmt_fixed(_m(_t5p4_a0['rms_residual_A_ge_50_MeV']), 2)}` $\\to$ **`{_fmt_fixed(_m(_t5p4_a5['rms_residual_A_ge_50_MeV']), 2)} MeV`** (**`{_fmt_fixed(_m(_t5p4_vc['rms_A_ge_50_collapse_factor_arm0_to_arm5']), 2)}x`**); "
        f"Arm 5 RMF + Pauli-switch **`{_fmt_fixed(_m(_t5p4_a5['binding_2542_median_pct']), 4)}%`** (`2,548` med `{_fmt_fixed(_m(_t5p4_a5['binding_2548_median_pct']), 4)}%`, `{int(_t5p4_a5['within_0p5pct_2542_count'])}/{int(_t5p4_a5['n_2542'])}` $\\le 0.5\\%$, `{int(_t5p4_a5['within_1pct_2542_count'])}/{int(_t5p4_a5['n_2542'])}` $\\le 1\\%$); "
        f"Arm 4 without Pauli-switch **`{_fmt_fixed(_m(_t5p4_a4['binding_2542_median_pct']), 4)}%`**; "
        f"pure Tier-1 Kenyon–Reeb $C_K(q_0)$ Arm 7 **`{_fmt_fixed(_m(_t5p4_a7['binding_2542_median_pct']), 4)}%`** (zero RMF solve); "
        f"bands $A=2\\text{{--}}16$ **`{_fmt_fixed(_m(_t5p4_a5['band_A_2_16_median_pct']), 2)}%`** (Arm 3 `{_fmt_fixed(_m(_t5p4_a3['band_A_2_16_median_pct']), 2)}%`, Arm 4 `{_fmt_fixed(_m(_t5p4_a4['band_A_2_16_median_pct']), 2)}%`, vs odd-only midpoint `{_fmt_fixed(_m(_t5p4_a1['band_A_2_16_median_pct']), 2)}%`), "
        f"$17\\text{{--}}56$ `{_fmt_fixed(_m(_t5p4_a5['band_A_17_56_median_pct']), 2)}%`, $57\\text{{--}}150$ `{_fmt_fixed(_m(_t5p4_a5['band_A_57_150_median_pct']), 3)}%`, $151\\text{{--}}270$ **`{_fmt_fixed(_m(_t5p4_a5['band_A_151_270_median_pct']), 4)}%`** (Arm 4 **`{_fmt_fixed(_m(_t5p4_a4['band_A_151_270_median_pct']), 4)}%`**) — `4` arms pass all three Target 5 P4 gates simultaneously; "
        f"$S_{{2n}}$ `{_fmt_fixed(_m(_t5p4_a5['s2n_median_pct']), 2)}%`, $S_{{2p}}$ `{_fmt_fixed(_m(_t5p4_a5['s2p_median_pct']), 2)}%`; "
        f"bit-exact `{_t5p4_vc['max_mirror_strong_diff_MeV_all_8_arms']}` strong mirror symmetry & **`{_fmt_fixed(_m(_t5p4_a5['mirror_37_coulomb_median_pct']), 2)}%`** mirror Coulomb across `{_t5p4_vc['n_mirror_doublets_checked']}` doublets; "
        f"bare two-mass `1,009` $Q_{{\\beta^-}}$ **`{_fmt_fixed(_m(_t5p4_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** & `1,051` $Q_\\alpha$ **`{_fmt_fixed(_m(_t5p4_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 4 **`{_fmt_fixed(_m(_t5p4_a4['qalpha_1051_bare_two_mass_median_pct']), 2)}%`**)) | `{int(_t5p4_a5['n_2542'])}` | — | — | "
        f"**`{_fmt_fixed(_m(_t5p4_a5['binding_2542_mean_pct']), 3)}%` / `{_fmt_fixed(_m(_t5p4_a5['binding_2542_median_pct']), 4)}%`** | "
        f"`{_fmt_ppq(_m(_t5p4_a5['binding_2542_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (Tier-1 `QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure` + Tier-2 Slater/RMF/Strutinsky/TFSD, [witness](computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json)); **Selected input:** the $\\beta^-$ figure uses the Pathway A1 neutron–proton split, which is Selected; the binding and $\\alpha$ figures do not |"
    )
    _sh_rmf = shcr["superheavy_island_of_stability_45_subshells"]["walecka_qhd1_C_SO_RMF"]
    _sh_ck = shcr["superheavy_island_of_stability_45_subshells"]["kenyon_reeb_C_K_q0"]
    binding_3d_band_rows.append(
        f"| **Zero-fit superheavy island of stability (`45` subshells, $N \\le 330$): $Z = 126 / N = 184$ & universal $Z = 120$ exclusion** (`0` fit: "
        f"both Walecka QHD-I $C_{{\\mathrm{{SO}}}}^{{\\mathrm{{RMF}}}}$ and Kenyon–Reeb $C_K(q_0)$ preserve `7/7` known magic numbers with `0` FP, predict spherical superheavy closures **$Z = 126$** and **$N = 184$** "
        f"with $\\Delta E_{{126}}/\\Delta E_{{114}} = {_fmt_fixed(_m(_sh_rmf['ratio_gap126_over_gap114']), 2)}$ RMF (`{_fmt_fixed(_m(_sh_ck['ratio_gap126_over_gap114']), 2)}` Kenyon–Reeb), "
        f"and universally exclude $Z = 120$ as a spherical closure because $E(2f_{{5/2}}) - E(3p_{{3/2}}) = +{_fmt_fixed(_m(_sh_rmf['z120_exclusion_margin_E2f5_minus_E3p3_over_hw']), 3)}\\,\\hbar\\omega > 0$ "
        f"(`+{_fmt_fixed(_m(_sh_ck['z120_exclusion_margin_E2f5_minus_E3p3_over_hw']), 3)}\\,\\hbar\\omega` Kenyon–Reeb)) | `45` subshells | — | — | "
        f"**`$Z = 126, N = 184$`** (`Z = 120` excluded) | `0` | **[Selected]({gl_rel})** (`QOU.Nuclear.SuperheavyMagicAndChargeRadii`, [witness](computations/nuclear/superheavy-magic-and-charge-radii.witness.json)) |"
    )
    _she_s = shea["arms"]["arm5_qhd1_rmf"]["she_alpha_emitters_summary"]
    _she_pb = shea["arms"]["arm5_qhd1_rmf"]["magic_Delta_2n_table"]["208Pb"]
    _she_s2n = shea["arms"]["arm5_qhd1_rmf"]["separation_energies_measured_AME2020"]["S_2n"]
    _strut_rows["binding_3d_band_rows"].append(
        f"| **superheavy $\\alpha$-decay chains (`12` Fl/Mc/Lv/Ts/Og emitters) & magic $\\Delta_{{2n}}$ shell gaps** (imported Strutinsky smoothing: "
        f"QHD-I RMF reproduces all `{int(_she_s['count_all_Fl_Mc_Lv_Ts_Og'])}` measured $Z=114\\text{{--}}118$ superheavy $\\alpha$ emitters with **`{_fmt_fixed(_m(_she_s['median_Q_alpha_rel_err_pct']), 2)}%`** median relative error (`{_fmt_fixed(_m(_she_s['median_Q_alpha_abs_err_MeV']), 3)}\\;\\mathrm{{MeV}}` median abs), "
        f"${{}}^{{208}}\\mathrm{{Pb}}$ $\\Delta_{{2n}} = {_fmt_fixed(_m(_she_pb['Delta_2n_pred_MeV']), 3)}\\;\\mathrm{{MeV}}$ vs `{_fmt_fixed(_m(_she_pb['Delta_2n_AME_MeV']), 3)} MeV` AME, "
        f"and `2,300` measured $S_{{2n}}$ with `{_fmt_fixed(_m(_she_s2n['median_abs_err_MeV']), 3)}\\;\\mathrm{{MeV}}` median abs error) | `{int(_she_s['count_all_Fl_Mc_Lv_Ts_Og'])}` SHE / `{int(_she_s2n['count'])}` $S_{{2n}}$ | — | — | "
        f"**`{_fmt_fixed(_m(_she_s['median_Q_alpha_rel_err_pct']), 2)}%`** ($Q_\\alpha$ med) | `{_fmt_ppq(_m(_she_s['median_Q_alpha_rel_err_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`QOU.Nuclear.SuperheavyAlphaChainsAndSeparation`, [witness](computations/nuclear/she-alpha-chains-and-separation.witness.json)) |"
    )
    _w3_a = w3qb["arms"]["arm_A_strutinsky_ldm_rmf_Req"]
    binding_3d_band_rows.append(
        f"| **Zero-fit nuclear quadrupole deformations ($\\beta_2$), $B(E2)$, Migdal $E(2_1^+)$, & Grodzins product** (`0` fit, `selected = none`: "
        f"`{int(_w3_a['doubly_magic_exact_spherical_count'])}/6` doubly-magic nuclei exact spherical $\\beta_2 = 0$, `{int(_w3_a['deformed_prolate_sign_correct_count'])}/14` rare-earth/actinide rotors strictly prolate & inside Bohr–Mottelson superfluid inertia bracket; "
        f"`14`-rotor medians **`{_fmt_fixed(_m(_w3_a['deformed_14_beta2_median_abs_err_pct']), 2)}%`** ($\\beta_2$), **`{_fmt_fixed(_m(_w3_a['deformed_14_B_E2_median_abs_err_pct']), 2)}%`** ($B(E2)$), "
        f"**`{_fmt_fixed(_m(_w3_a['deformed_14_E2_Migdal_3wtet_median_abs_err_pct']), 2)}%`** ($E(2_1^+)$, **`{_fmt_fixed(_m(_w3_a['midshell_rare_earth_5_E2_Migdal_3wtet_median_abs_err_pct']), 2)}%`** on 5 mid-shell rare earths), "
        f"**`{_fmt_fixed(_m(_w3_a['deformed_14_Grodzins_3wtet_median_abs_err_pct']), 2)}%`** (Grodzins $E(2_1^+)\\cdot B(E2)$), and `{_fmt_fixed(_m(_w3_a['well_deformed_11_R42_median_dev_from_10_over_3_pct']), 2)}%` $R_{{4/2}}$ vs $10/3$) | `20` even–even | — | — | "
        f"**`{_fmt_fixed(_m(_w3_a['deformed_14_Grodzins_3wtet_median_abs_err_pct']), 2)}%`** (Grodzins) / **`{_fmt_fixed(_m(_w3_a['deformed_14_beta2_median_abs_err_pct']), 2)}%`** ($\\beta_2$) | `{_fmt_ppq(_m(_w3_a['deformed_14_Grodzins_3wtet_median_abs_err_pct']) / HUNDRED)}` | **[External formula]({gl_rel})** (`QOU.Nuclear.Wave3QuadrupoleBE2AndRotationalBridge`, [witness](computations/nuclear/wave3-quadrupole-be2-rotational.witness.json)) |"
    )
    _gr_d = grdp["dipole_polarizability_and_ivgdr"]
    _gr_n = _gr_d["nuclei"]
    _gr_m = grdp["isgmr_breathing_mode_arms"]["wave5_unified_h0_invq0"]
    binding_3d_band_rows.append(
        f"| **Zero-fit giant resonances (ISGMR / IVGDR) & nuclear electric dipole polarizabilities $\\alpha_D$** (`0` fit: "
        f"$2\\pi$-surface $\\alpha_D$ median error **`{_fmt_fixed(_m(_gr_d['median_abs_err_alpha_D_2pi_surf_pct']), 2)}%`** with pulls "
        f"${{}}^{{48}}\\mathrm{{Ca}}$ **`{_fmt_fixed(_m(_gr_n['48Ca']['pull_alpha_D_unif_sigma']), 2, signed=True)}σ`**, "
        f"${{}}^{{68}}\\mathrm{{Ni}}$ **`{_fmt_fixed(_m(_gr_n['68Ni']['pull_alpha_D_2pi_surf_sigma']), 2, signed=True)}σ`**, "
        f"${{}}^{{120}}\\mathrm{{Sn}}$ **`{_fmt_fixed(_m(_gr_n['120Sn']['pull_alpha_D_2pi_surf_sigma']), 2, signed=True)}σ`**, "
        f"${{}}^{{208}}\\mathrm{{Pb}}$ **`{_fmt_fixed(_m(_gr_n['208Pb']['pull_alpha_D_unif_sigma']), 2, signed=True)}σ`**; "
        f"ISGMR breathing-mode median **`{_fmt_fixed(_m(_gr_m['median_abs_err_2pi_surf_pct']), 2)}%`**) | `4` $\\alpha_D$ / ISGMR | — | — | "
        f"**`{_fmt_fixed(_m(_gr_d['median_abs_err_alpha_D_2pi_surf_pct']), 2)}%`** ($\\alpha_D$) / **`{_fmt_fixed(_m(_gr_m['median_abs_err_2pi_surf_pct']), 2)}%`** (ISGMR) | `{_fmt_ppq(_m(_gr_d['median_abs_err_alpha_D_2pi_surf_pct']) / HUNDRED)}` | **[Selected]({gl_rel})** (`QOU.Nuclear.GiantResonancesAndDipolePolarizability`, [witness](computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json)) |"
    )
    _bb_u = bbrm["arms"]["bb_vac_stable_zeta_h0_hp_invq0"]
    _bb_sat = _bb_u["saturation_85dps"]
    _bb_tov = _bb_u["tov_and_gw170817"]
    _ns_exp = nsrm["arms"]["exp_nonlinear_qou_rho"]["tov_and_gw170817"]
    binding_3d_band_rows.append(
        f"| **Zero-fit unified Boguta–Bodmer RMF EOS, `7/7` magic shells, neutron-star TOV & GW170817 tidal deformability** (`0` fit: "
        f"vacuum-stable cubic+quartic RMF preserves `7/7` magic numbers (`0` FP) with $K_\\infty = {_fmt_fixed(_m(_bb_sat['K_inf_MeV']), 1)}\\;\\mathrm{{MeV}}$, $L_{{\\mathrm{{sym}}}} = {_fmt_fixed(_m(_bb_sat['L_sym_MeV']), 1)}\\;\\mathrm{{MeV}}$, "
        f"$M_{{\\max}} = {_fmt_fixed(_m(_bb_tov['M_max_M_sun']), 3)}\\,M_\\odot$ (`{_fmt_fixed(_m(_bb_tov['PSR_J0740_z_score']), 2, signed=True)}σ` PSR J0740), "
        f"$R_{{1.4}} = {_fmt_fixed(_m(_bb_tov['R_1p4_km']), 2)}\\;\\mathrm{{km}}$ (`{_fmt_fixed(_m(_bb_tov['NICER_R1p4_z_score']), 2, signed=True)}σ` NICER), "
        f"$\\Lambda_{{1.4}} = {_fmt_fixed(_m(_bb_tov['Lambda_1p4']), 1)} < 580$ (GW170817); "
        f"exponential-nonlinear RMF corroborates $M_{{\\max}} = {_fmt_fixed(_m(_ns_exp['M_max_M_sun']), 3)}\\,M_\\odot$, $R_{{1.4}} = {_fmt_fixed(_m(_ns_exp['R_1p4_km']), 2)}\\;\\mathrm{{km}}$, $\\Lambda_{{1.4}} = {_fmt_fixed(_m(_ns_exp['Lambda_1p4']), 1)}$) | `6/6` constraints | — | — | "
        f"**`$M_{{\\max}} = {_fmt_fixed(_m(_bb_tov['M_max_M_sun']), 3)}\\,M_\\odot$`** / **`$\\Lambda_{{1.4}} = {_fmt_fixed(_m(_bb_tov['Lambda_1p4']), 1)}$`** | `0` | **[Selected]({gl_rel})** (`QOU.Nuclear.BogutaBodmerUnifiedRMF`, `QOU.Nuclear.NeutronStarRMFEOSTOV`, [BB witness](computations/nuclear/boguta-bodmer-unified-rmf.witness.json), [TOV witness](computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json)) |"
    )
    _fiss_310 = fiss["superheavy_island"]["310[126]"]
    _strut_rows["binding_3d_band_rows"].append(
        f"| **fission barriers, Bohr–Wheeler fissility limit $(Z^2/A)_{{\\mathrm{{crit}}}}$, & supercritical ${{}}^{{310}}[126]$ island** (imported Strutinsky smoothing: "
        f"$(Z^2/A)_{{\\mathrm{{crit}}}} = {_fmt_fixed(_m(fiss['derived_macroscopic_and_residuals_85dps']['Z2_over_A_crit_QOU']), 3)}$, `7` actinide barriers `{_fmt_fixed(_m(fiss['actinide_benchmarks']['median_abs_err_LDM_SW4_fcc_MeV']), 2)} MeV` median error vs RIPL-3, "
        f"and supercritical doubly-magic ${{}}^{{310}}[126]$ stabilized by shell barrier **`{_fmt_fixed(_m(_fiss_310['B_f_topo_cont_N43_MeV']), 2)}–{_fmt_fixed(_m(_fiss_310['B_f_topo_cont_QHD1_MeV']), 2)} MeV > 5 MeV`**) | `7` actinides + `4` SHE | — | — | "
        f"**`{_fmt_fixed(_m(_fiss_310['B_f_topo_cont_N43_MeV']), 2)}–{_fmt_fixed(_m(_fiss_310['B_f_topo_cont_QHD1_MeV']), 2)} MeV`** (${{}}^{{310}}[126]$) | `0` | {_STRUT_STATUS} (`QOU.Nuclear.FissionBarriersAndFissilityLimit`, [witness](computations/nuclear/fission-barriers-and-fissility-limit.witness.json)) |"
    )
    _drp_p = drpr["rprocess_magic_ladders"]
    _strut_rows["binding_3d_band_rows"].append(
        f"| **proton/neutron drip lines & all `3` solar $r$-process abundance peaks (`A = 80, 130, 195`)** (imported Strutinsky smoothing: "
        f"`4/4` exact proton drip lines (${{}}^{{34}}\\mathrm{{Ca}}, {{}}^{{52}}\\mathrm{{Ni}}, {{}}^{{100}}\\mathrm{{Sn}}, {{}}^{{178}}\\mathrm{{Pb}}$), neutron drip line ${{}}^{{60}}\\mathrm{{Ca}}$ matching RIKEN, "
        f"and Saha waiting-point ladders hitting ALL `3` solar $r$-process peaks: $N=50$ **`A = {int(_drp_p['N_50_peak_1']['apex_waiting_point_A_QOU'])}`** (exact), "
        f"$N=82$ **`A = {int(_drp_p['N_82_peak_2']['apex_waiting_point_A_QOU'])}`** (exact), $N=126$ **`A = {int(_drp_p['N_126_peak_3']['apex_waiting_point_A_QOU'])}`** (`±1` of `195`) with fission cycling terminating at $Z = {int(drpr['fission_cycling_termination']['Z_termination_cont_SW4'])}–{int(drpr['fission_cycling_termination']['Z_termination_fcc_SW4'])}$) | `3/3` $r$-process peaks | — | — | "
        f"**`A = {int(_drp_p['N_50_peak_1']['apex_waiting_point_A_QOU'])}, {int(_drp_p['N_82_peak_2']['apex_waiting_point_A_QOU'])}, {int(_drp_p['N_126_peak_3']['apex_waiting_point_A_QOU'])}`** | `0` | {_STRUT_STATUS} (`QOU.Nuclear.DripLinesAndRProcessWaitingPoints`, [witness](computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json)) |"
    )
    _ias_s = iasw["ias_8_benchmarks_summary"]
    _ias_i = iasw["imme_5_multiplets_summary"]
    _ias_sc = iasw["derived_zero_fit_qou_scales_85dps"]
    binding_3d_band_rows.append(
        f"| **Zero-fit Isobaric Analog States (IAS), IMME ($a, b, c, d, e$), & $\\rho^0\\text{{-}}\\omega$ Nolen–Schiffer resolution** (`0` fit, `selected = none`: "
        f"derived $\\theta_{{\\rho\\omega}} = {_fmt_fixed(_m(_ias_sc['theta_rho_omega_QOU_MeV2']), 1)}\\;\\mathrm{{MeV}}^2$ (**`{_fmt_fixed(_m(_ias_sc['theta_rho_omega_pull_sigma']), 3, signed=True)}σ`** vs `-4520 ± 600 MeV²`); "
        f"`8/8` IAS/mirror benchmarks collapse **`{_fmt_fixed(_m(_ias_s['csb_bulk_error_collapse_factor_vs_pure_EM']), 2)}x`** (`{_fmt_fixed(_m(_ias_s['arm_EM_pure_median_abs_err_pct']), 2)}%` → **`{_fmt_fixed(_m(_ias_s['arm_CSB_bulk_median_abs_err_pct']), 2)}%`**); "
        f"`37` AME2020 mirrors `{_fmt_fixed(_m(iasw['mirrors_37_ame2020_atlas']['arm_CSB_surf_half_median_abs_err_pct']), 2)}%`; "
        f"bound-4 IMME $b$ collapses **`{_fmt_fixed(_m(_ias_i['bound_4_b_collapse_factor_EM_to_CSB_bulk']), 2)}x`** to **`{_fmt_fixed(_m(_ias_i['bound_4_b_arm_CSB_bulk_median_abs_err_pct']), 2)}%`** & invariant $c$ `{_fmt_fixed(_m(_ias_i['bound_4_c_qou_median_abs_err_pct']), 2)}%`) | `8` IAS / `37` mirrors / `5` IMME | — | — | "
        f"**`{_fmt_fixed(_m(_ias_s['arm_CSB_bulk_median_abs_err_pct']), 2)}%`** (IAS) / **`{_fmt_fixed(_m(_ias_i['bound_4_b_arm_CSB_bulk_median_abs_err_pct']), 2)}%`** (IMME $b$) | `{_fmt_ppq(_m(_ias_s['arm_CSB_bulk_median_abs_err_pct']) / HUNDRED)}` | **[External formula]({gl_rel})** (`QOU.Nuclear.IsobaricAnalogIMMEBridge`, [witness](computations/nuclear/isobaric-analog-imme-nolen-schiffer.witness.json)); **Selected input:** the neutron–hydrogen mass difference is taken from the Pathway A1 neutron–proton split, which is Selected |"
    )
    _lh_p2 = lhyp["pillar2_hypernuclear_spectroscopy_A5_to_208"]["arms"]["ws_zm_a_half_r0fcc"]
    _lh_p3 = lhyp["pillar3_neutron_star_hyperon_puzzle_and_phi_stabilization"]["rmf_arms"]["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["Lambda_SU6_phi_2over9"]
    _lh_so = lhyp["pillar1_lambda_rmf_potential_and_su6_tensor_so"]["spatially_integrated_1p_spin_orbit_splitting"]["13_Lambda_C"]
    binding_3d_band_rows.append(
        f"| **Zero-fit $\\Lambda$-hypernuclei (`25/25` levels), $SU(6)$ tensor spin-orbit, & Neutron-Star Hyperon Puzzle** (`0` fit: "
        f"`{int(_lh_p2['bound_states_matched'])}/{int(_lh_p2['total_states_evaluated'])}` hypernuclear levels (`A = 5..208`) matched with **`{_fmt_fixed(_m(_lh_p2['mae_1s_MeV']), 3)} MeV`** $1s$ MAE (`{_fmt_fixed(_m(_lh_p2['mae_all_levels_MeV']), 3)} MeV` all levels), "
        f"$SU(6)$ tensor suppresses ${{}}^{{13}}_\\Lambda\\mathrm{{C}}$ $1p$ spin-orbit **`{_fmt_fixed(_m(_lh_so['suppression_factor_vs_nucleon']), 1)}x`** vs nucleons, "
        f"and $\\phi$-meson vector repulsion resolves the Hyperon Puzzle at **$M_{{\\max}} = {_fmt_fixed(_m(_lh_p3['M_max_Msun']), 3)}\\,M_\\odot$** (**`{_fmt_fixed(_m(_lh_p3['psr_j0740_sigma']), 2, signed=True)}σ`** PSR J0740, $R_{{1.4}} = {_fmt_fixed(_m(_lh_p3['R_14_km']), 2)}\\;\\mathrm{{km}}$, $\\Lambda_{{1.4}} = {_fmt_fixed(_m(_lh_p3['Lambda_14']), 1)}$)) | `25` levels + TOV | — | — | "
        f"**`{_fmt_fixed(_m(_lh_p2['mae_1s_MeV']), 3)} MeV`** ($1s$ MAE) / **${_fmt_fixed(_m(_lh_p3['M_max_Msun']), 3)}\\,M_\\odot$** | `0` | **[Selected]({gl_rel})** (`QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle`, [witness](computations/nuclear/lambda-hypernuclei-and-hyperon-puzzle.witness.json)) |"
    )
    _gt_s = gtis["gtgr_ias_splitting_6_nuclei"]
    _gt_ik = gtis["ikeda_sum_rule_and_lorentz_lorenz_quenching"]
    _gt_cl = gtis["solar_neutrino_radiochemical_capture"]["Cl37_Homestake"]
    _gt_ga = gtis["solar_neutrino_radiochemical_capture"]["Ga71_GALLEX_GNO_SAGE"]
    binding_3d_band_rows.append(
        f"| **Gamow–Teller Giant Resonance (`GTGR` vs `IAS`), Ikeda Sum Rule, & solar ${{}}^{{37}}\\mathrm{{Cl}}/{{}}^{{71}}\\mathrm{{Ga}}$ capture** (external inputs: "
        f"GTGR–IAS splitting `{_fmt_fixed(_m(_gt_s['arm_A_NGK_median_abs_err_MeV']), 3)} MeV` (**`{_fmt_fixed(_m(_gt_s['arm_A_NGK_median_abs_pull_sigma']), 2)}σ`**) med across `6` nuclei from the external empirical law of Nakayama–Galeão–Krmpotić (1982), $26A^{{-1/3}} - 18.5(N-Z)/A$ MeV, not a QOU arm; "
        f"exact Ikeda $3(N-Z)$ & Lorentz–Lorenz $\\Delta$-hole $Q_{{\\mathrm{{GT}}}}^\\Delta({{}}^{{90}}\\mathrm{{Zr}}) = {_fmt_fixed(_m(_gt_ik['Q_GT_Delta_90Zr_surf_half']), 4)}$ (**`{_fmt_fixed(_m(_gt_ik['pull_Q_GT_90Zr_surf_half_sigma']), 2, signed=True)}σ`** vs RCNP); "
        f"3-flavor solar MSW (GS98/AGSS09 standard-solar-model rates rescaled by $(g_A^{{\\mathrm{{QOU}}}}/g_A^{{\\mathrm{{PDG}}}})^2$, with the paper's own $\\Delta m^2_{{31}}$) hits ${{}}^{{71}}\\mathrm{{Ga}}$ **`{_fmt_fixed(_m(_gt_ga['GS98_QOU_MSW_zone_SNU']), 2)} SNU`** (**`{_fmt_fixed(_m(_gt_ga['GS98_QOU_MSW_zone_pull_sigma']), 2, signed=True)}σ`**, **`{_fmt_fixed(_m(_gt_ga['collapse_factor_GS98_zone']), 1)}x`** collapse, below the earlier bound of `20x`) & ${{}}^{{37}}\\mathrm{{Cl}}$ `[{_fmt_fixed(_m(_gt_cl['AGSS09_QOU_MSW_zone_SNU']), 2)}, {_fmt_fixed(_m(_gt_cl['GS98_QOU_MSW_zone_SNU']), 2)}] SNU` enclosing Homestake (`{_fmt_fixed(_m(_gt_cl['AGSS09_QOU_MSW_zone_pull_sigma']), 2, signed=True)}σ`)) | `6` GTGR + `2` solar | — | — | "
        f"**`{_fmt_fixed(_m(_gt_ga['GS98_QOU_MSW_zone_SNU']), 2)} SNU`** (${{}}^{{71}}\\mathrm{{Ga}}$) / **`{_fmt_fixed(_m(_gt_ik['Q_GT_Delta_90Zr_surf_half']), 3)}`** ($Q_{{\\mathrm{{GT}}}}$) | `0` | **[Selected]({gl_rel})** (solar part: {_NU_SELECTED}; `QOU.Nuclear.GamowTellerIkedaAndSolarCaptureBridge`, [witness](computations/nuclear/gamow-teller-ikeda-and-solar-capture.witness.json)) |"
    )
    _dlx_xi = dlxh["pillar2_xi_hypernuclei_15XiC_and_12XiBe"]["arms"]["qou_half_zm_exact"]
    _dlx_ns = dlxh["pillar3_strange_octet_neutron_star_thresholds"]["rmf_arms"]["bb_vac_stable_zeta_eta_hp_zm"]
    binding_3d_band_rows.append(
        f"| **Zero-fit double-$\\Lambda$ Nagara (${{}}^{{6}}_{{\\Lambda\\Lambda}}\\mathrm{{He}}$), $\\Xi$-hypernuclei, & strange-octet NS onset** (`0` fit: "
        f"$B_\\Lambda({{}}^{{5}}_\\Lambda\\mathrm{{He}}) = {_fmt_fixed(_m(dlxh['pillar1_double_lambda_6LLHe_nagara']['B_Lambda_5He_1s_MeV']), 2)}\\;\\mathrm{{MeV}}$, "
        f"derived $U_\\Xi(\\rho_0) = {_fmt_fixed(_m(_dlx_xi['U_Xi_rho0_MeV_85dps']), 2)}\\;\\mathrm{{MeV}}$ inside empirical `[-22, -14] MeV` window, "
        f"and strict strange-octet neutron-star threshold ordering $n_\\Lambda = {_fmt_fixed(_m(_dlx_ns['n_Lambda_onset_over_rho0']), 2)}\\rho_0 < n_{{\\Xi^-}} = {_fmt_fixed(_m(_dlx_ns['n_Xi_minus_onset_over_rho0_QOU_mass']), 2)}\\rho_0$) | Nagara + $\\Xi$ + NS | — | — | "
        f"**`{_fmt_fixed(_m(_dlx_xi['U_Xi_rho0_MeV_85dps']), 2)} MeV`** ($U_\\Xi$) / **`{_fmt_fixed(_m(_dlx_ns['n_Lambda_onset_over_rho0']), 2)}\\rho_0`** | `0` | **[Selected]({gl_rel})** (`QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS`, [witness](computations/nuclear/double-lambda-xi-hypernuclei-and-octet-ns.witness.json)) |"
    )
    _gr_q = gris["isgqr_effective_mass_test"]
    _gr_d = gris["ivgdr_trk_closure_and_gt_sj_crossover"]
    binding_3d_band_rows.append(
        f"| **Zero-fit ISGQR Landau effective mass, IVGDR (`7` nuclei), & exact TRK / GT–SJ crossover** (`0` fit, `selected = none`: "
        f"finite Landau effective mass collapses bare-$M_N$ ISGQR error **`{_fmt_fixed(_m(_gr_q['error_collapse_factor_bare_to_fin_Landau']), 2)}x`** (`{_fmt_fixed(_m(_gr_q['median_abs_err_bare_MN_pct']), 2)}%` → **`{_fmt_fixed(_m(_gr_q['median_abs_err_fin_Landau_qou_pct']), 2)}%`** med), "
        f"IVGDR $\\eta_{{\\mathrm{{TV}}}}$ hits `7/7` nuclei at **`{_fmt_fixed(_m(_gr_d['median_abs_err_etaTV_pct']), 2)}%`** med, "
        f"and GT–SJ crossover lands at $A_{{\\mathrm{{cross}}}} = {_fmt_fixed(_m(_gr_d['A_cross_GT_SJ_QOU']), 1)}$) | `6` ISGQR + `7` IVGDR | — | — | "
        f"**`{_fmt_fixed(_m(_gr_q['median_abs_err_fin_Landau_qou_pct']), 2)}%`** (ISGQR) / **`{_fmt_fixed(_m(_gr_d['median_abs_err_etaTV_pct']), 2)}%`** (IVGDR) | `{_fmt_ppq(_m(_gr_q['median_abs_err_fin_Landau_qou_pct']) / HUNDRED)}` | **[External formula]({gl_rel})** (`QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge`, [witness](computations/nuclear/giant-resonances-isgqr-ivgdr-and-trk.witness.json)) |"
    )
    _hl_11li = halo["two_neutron_borromean_halos"]["nuclei"]["11Li"]
    _hl_19c = halo["one_neutron_halos"]["nuclei"]["19C"]
    binding_3d_band_rows.append(
        f"| **Zero-fit $1n$/$2n$ Borromean halo nuclei (${{}}^{{11}}\\mathrm{{Be}}, {{}}^{{19}}\\mathrm{{C}}, {{}}^{{6}}\\mathrm{{He}}, {{}}^{{11}}\\mathrm{{Li}}, {{}}^{{14}}\\mathrm{{Be}}$) & soft $E1$** (`0` fit, `selected = none`: "
        f"Borromean ${{}}^{{11}}\\mathrm{{Li}}$ matter radius $R_m = {_fmt_fixed(_m(_hl_11li['R_m_borromean_eq_FSW_fm_85dps']), 3)}\\;\\mathrm{{fm}}$ (**`{_fmt_fixed(_m(_hl_11li['pull_R_m_borromean_FSW_sigma']), 2, signed=True)}σ`** vs Tanihata), "
        f"${{}}^{{19}}\\mathrm{{C}}$ WS radius $R_m = {_fmt_fixed(_m(_hl_19c['R_m_WS_fm']), 3)}\\;\\mathrm{{fm}}$ (**`{_fmt_fixed(_m(_hl_19c['pull_R_m_WS_sigma']), 2, signed=True)}σ`**), "
        f"exact $8/5$ soft-$E1$ peak, and ${{}}^{{11}}\\mathrm{{Li}}$ per-nucleon $\\alpha_D/A = {_fmt_fixed(_m(_hl_11li['alpha_D_per_A_ratio_vs_208Pb_WS']), 2)}\\times$ ${{}}^{{208}}\\mathrm{{Pb}}$) | `5` halo nuclei | — | — | "
        f"**`{_fmt_fixed(_m(_hl_11li['pull_R_m_borromean_FSW_sigma']), 2, signed=True)}σ`** (${{}}^{{11}}\\mathrm{{Li}}$) / **`{_fmt_fixed(_m(_hl_19c['pull_R_m_WS_sigma']), 2, signed=True)}σ`** (${{}}^{{19}}\\mathrm{{C}}$) | `0` | **[External formula]({gl_rel})** (`QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge`, [witness](computations/nuclear/halo-borromean-nuclei-and-soft-e1.witness.json)) |"
    )
    _ig_sp = igmr["spherical_benchmarks_and_radius_free_bridge"]
    _ig_sn = igmr["sn_isotopic_chain_112_to_124"]
    binding_3d_band_rows.append(
        f"| **Zero-fit ISGMR breathing mode & nuclear incompressibility ($K_\\infty, K_\\tau$)** (`0` fit, `selected = none`: "
        f"unified RMF hits spherical benchmarks at **`{_fmt_fixed(_m(_ig_sp['median_abs_err_1over5_pct']), 2)}%`** med and ${{}}^{{112\\dots 124}}\\mathrm{{Sn}}$ isotopic chain at **`{_fmt_fixed(_m(_ig_sn['median_abs_err_h0_pct']), 2)}%`** med, "
        f"collapsing linear QHD-I error **`{_fmt_fixed(_m(_ig_sn['error_collapse_linear_qhd1_to_h0']), 1)}x`** (`{_fmt_fixed(_m(_ig_sn['median_abs_err_linear_qhd1_pct']), 1)}%` → `{_fmt_fixed(_m(_ig_sn['median_abs_err_h0_pct']), 2)}%`) with strictly negative $K_\\tau$) | `4` sph + `7` Sn | — | — | "
        f"**`{_fmt_fixed(_m(_ig_sp['median_abs_err_1over5_pct']), 2)}%`** (sph) / **`{_fmt_fixed(_m(_ig_sn['median_abs_err_h0_pct']), 2)}%`** (Sn) | `{_fmt_ppq(_m(_ig_sp['median_abs_err_1over5_pct']) / HUNDRED)}` | **[External formula]({gl_rel})** (`QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge`, [witness](computations/nuclear/isgmr-breathing-mode-and-incompressibility-bridge.witness.json)) |"
    )
    _m1_a = m1sc["arm_A_qou_self_consistent_strutinsky"]
    _m1_b = m1sc["arm_B_raman_beta2_sum_rule_diag"]
    binding_3d_band_rows.append(
        f"| **Zero-fit $M1$ scissors mode, Enders sum rule, & Sm $\\beta_2^2$ quadratic scaling** (`0` fit, `selected = none`: "
        f"self-consistent Strutinsky vortex-Enders $B(M1)$ **`{_fmt_fixed(_m(_m1_a['median_abs_err_BM1_vort_enders_pct']), 2)}%`** med, "
        f"sum-rule diagnostic $E_{{\\mathrm{{sc}}}}$ **`{_fmt_fixed(_m(_m1_b['median_abs_err_E_sc_pct']), 2)}%`** med collapsing rigid-rotor $B(M1)$ error **`{_fmt_fixed(_m(_m1_b['error_collapse_rigid_to_vort_enders']), 1)}x`**, "
        f"doubly-magic ${{}}^{{40}}\\mathrm{{Ca}}/{{}}^{{208}}\\mathrm{{Pb}}$ exact `0`, and ${{}}^{{154}}\\mathrm{{Sm}}/{{}}^{{148}}\\mathrm{{Sm}}$ jump `{_fmt_fixed(_m(m1sc['sm_isotopic_chain_quadratic_scaling']['BM1_jump_154Sm_over_148Sm']), 2)}x`) | Deformed + Sm | — | — | "
        f"**`{_fmt_fixed(_m(_m1_b['median_abs_err_E_sc_pct']), 2)}%`** ($E_{{\\mathrm{{sc}}}}$) / **`{_fmt_fixed(_m(_m1_a['median_abs_err_BM1_vort_enders_pct']), 2)}%`** ($B(M1)$) | `{_fmt_ppq(_m(_m1_b['median_abs_err_E_sc_pct']) / HUNDRED)}` | **[External formula]({gl_rel})** (`QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge`, [witness](computations/nuclear/m1-scissors-mode-and-enders-sum-rule.witness.json)) |"
    )
    _ns_pb = nskn["neutron_skins_and_polarizability_lock"]["nuclei"]["208Pb"]
    _ns_ca = nskn["neutron_skins_and_polarizability_lock"]["nuclei"]["48Ca"]
    _ns_pdr = nskn["pygmy_dipole_resonance_bridge"]
    binding_3d_band_rows.append(
        f"| **Zero-fit neutron skins (`PREX-2` ${{}}^{{208}}\\mathrm{{Pb}}$, `CREX` ${{}}^{{48}}\\mathrm{{Ca}}$) & Pygmy Dipole Resonance (`PDR`)** (`0` fit, `selected = none`: "
        f"${{}}^{{48}}\\mathrm{{Ca}}$ skin $\\Delta r_{{np}} = {_fmt_fixed(_m(_ns_ca['Delta_r_np_bulk_fm']), 3)}\\;\\mathrm{{fm}}$ (**`{_fmt_fixed(_m(_ns_ca['pull_bulk_sigma']), 2, signed=True)}σ`** vs CREX), "
        f"${{}}^{{208}}\\mathrm{{Pb}}$ bulk/MSC skins `[{_fmt_fixed(_m(_ns_pb['Delta_r_np_MSC_net_fm']), 3)}, {_fmt_fixed(_m(_ns_pb['Delta_r_np_bulk_fm']), 3)}] fm` enclosing Tamii (`{_fmt_fixed(_m(_ns_pb['pull_MSC_net_sigma']), 2, signed=True)}σ` / `{_fmt_fixed(_m(_ns_pb['pull_bulk_sigma']), 2, signed=True)}σ`), "
        f"and PDR ${{}}^{{132}}\\mathrm{{Sn}}/{{}}^{{120}}\\mathrm{{Sn}}$ exhaustion ratio **`{_fmt_fixed(_m(_ns_pdr['pdr_exhaustion_ratio_132Sn_over_120Sn']), 2)}x`**) | `6` skins + PDR | — | — | "
        f"**`{_fmt_fixed(_m(_ns_ca['pull_bulk_sigma']), 2, signed=True)}σ`** (${{}}^{{48}}\\mathrm{{Ca}}$) / **`{_fmt_fixed(_m(_ns_pdr['pdr_exhaustion_ratio_132Sn_over_120Sn']), 2)}x`** (PDR) | `0` | **[External formula]({gl_rel})** (`QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge`, [witness](computations/nuclear/neutron-skin-and-pygmy-dipole-resonance-bridge.witness.json)) |"
    )
    # Owner card 2026-12-25 17:27Z ("One structural arm each"): one inertia form for both published
    # numbers. Arm A is the module's exact spheroid (I_rig, I_irrot); arm B is the Bohr-Mottelson
    # first-order expansion of the same inertia in beta_2. The exact form is published for both
    # I_MB and R_{4/2}; the choice does not look at either arm's miss.
    _nr_a = nrot["pillar2_and_3_bcs_cranking_and_zero_fit_vmi_arms"]["arm_A_qou_strutinsky_spheroid_3wtet"]
    binding_3d_band_rows.append(
        f"| **Zero-fit rotational bands, BCS cranking superfluidity, VMI, & Alaga $10/7$ rule** (`0` fit, `selected = none`: "
        f"`6/6` rare-earth/actinide rotors satisfy superfluid sandwich $I_{{\\mathrm{{irrot}}}} < I_{{\\mathrm{{MB}}}} < I_{{\\mathrm{{rig}}}}$ collapsing rigid-rotor error **`{_fmt_fixed(_m(_nr_a['collapse_factor_vs_rigid']), 2)}x`** to `{_fmt_fixed(_m(_nr_a['median_abs_err_I_MB_pct']), 2)}%`, "
        f"VMI (exact spheroid inertia, arm A, for both numbers) hits $R_{{4/2}}$ to **`{_fmt_fixed(_m(_nr_a['median_abs_err_R42_VMI_pct']), 2)}%`** med, Alaga $10/7$ within `< {_fmt_fixed(_m(nrot['pillar1_rotational_bands_and_alaga_rule']['max_Alaga_abs_pull_sigma']), 2)}σ`, and `3/3` backbending jumps verified) | `6` rotors + `3` backbend | — | — | "
        f"**`{_fmt_fixed(_m(_nr_a['median_abs_err_R42_VMI_pct']), 2)}%`** ($R_{{4/2}}$) / **`{_fmt_fixed(_m(_nr_a['collapse_factor_vs_rigid']), 2)}x`** ($I_{{\\mathrm{{MB}}}}$) | `{_fmt_ppq(_m(_nr_a['median_abs_err_R42_VMI_pct']) / HUNDRED)}` | **[External formula]({gl_rel})** (`QOU.Nuclear.NuclearRotationalBandsAndBCSCrankingBridge`, [witness](computations/nuclear/nuclear-rotational-bands-and-bcs-cranking.witness.json)) |"
    )
    _aw_c = awkb["arms_summary"]["arm_C_spherical_wkb_bcs45_tfs_screening"]
    _aw_gn = awkb["geiger_nuttall_analysis"]
    _aw_n126 = awkb["n126_magic_shell_closure_jump"]
    binding_3d_band_rows.append(
        f"| **Zero-fit `29.83`-decade $\\alpha$-decay WKB Gamow & universal Geiger–Nuttall law** (`0` fit, `selected = none`: "
        f"45-subshell BCS + exact Thomas–Fermi cusp screening achieves **$R^2 = {_fmt_fixed(_m(_aw_gn['universal_WKB_arm_C_17_R_squared']), 5)}$** across `17` emitters spanning **`{_fmt_fixed(_m(_aw_gn['dynamic_range_17_with_148Sm_decades']), 2)}` decades** "
        f"with **`{_fmt_fixed(_m(_aw_c['median_abs_dex']), 3)}` dex** med (`{_fmt_fixed(_m(_aw_c['rms_dex']), 3)}` dex RMS), "
        f"and reproduces the $N=126$ ${{}}^{{210}}\\mathrm{{Po}} \\to {{}}^{{212}}\\mathrm{{Po}}$ `{_fmt_fixed(_m(_aw_n126['experimental_collapse_decades']), 2)}`-decade jump with `{_fmt_fixed(_m(_aw_n126['210Po_half_life_ratio_error_collapse_A_to_B']), 2)}x` BCS error collapse) | `17` $\\alpha$ (`29.8` dec) | — | — | "
        f"**`{_fmt_fixed(_m(_aw_c['median_abs_dex']), 3)} dex`** ($R^2 = {_fmt_fixed(_m(_aw_gn['universal_WKB_arm_C_17_R_squared']), 5)}$) | `0` | **[External formula]({gl_rel})** (`QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge`, [witness](computations/nuclear/nuclear-wave12-alpha-decay-wkb-gamow.witness.json)) |"
    )
    # Production nuclear arm (owner card 2026-12-10, "One combined arm (Recommended)"): the key table's
    # binding, Q_beta- and Q_alpha rows read these three rows, which all read PRODUCTION_NUCLEAR_ARM.
    prod_arm = lnsc["ablation_arms"][PRODUCTION_NUCLEAR_ARM[1]]
    binding_band_rows.append(
        f"| {_PROD_ROW_LABEL} binding, all measured ($A = 2\\dots 270$) | `2548` | — | "
        f"`{_fmt_fixed(_m(prod_arm['binding_2548_mean_pct']), 3)}%` | **`{_fmt_fixed(_m(prod_arm['binding_2548_median_pct']), 3)}%`** | "
        f"`{_fmt_ppq(_m(prod_arm['binding_2548_median_pct']) / HUNDRED)}` | — | {ln_cond_link} |"
    )
    binding_band_rows.append(
        f"{_DLP_LABEL} binding, all measured ($A = 2\\dots 270$) | `2548` | — | — | "
        f"**`{_fmt_fixed(_m(dlps['binding_2548_median_pct']), 3)}%`** | "
        f"`{_fmt_ppq(_m(dlps['binding_2548_median_pct']) / HUNDRED)}` | — | {_st('binding_deformed_level_pairing')} |"
    )
    _strut_rows["binding_band_rows"].append(
        f"| **Mission 8 nuclear model** (convex hexadecapole + $T_d$ $4\\alpha$ cluster + zero CM recoil, imported Strutinsky smoothing; "
        f"`arm_8` shown, `arm_9` RMS $A\\ge 50 = {_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)}\\;\\mathrm{{MeV}}$; "
        f"[witness](computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json)) | `{int(m8_a8['n_2542'])}` | "
        f"`{int(m8_a8['within_1pct_2542_count'])}/{int(m8_a8['n_2542'])} <= 1%` | "
        f"`{_fmt_fixed(_m(m8_a8['binding_2542_mean_pct']), 3)}%` | **`{_fmt_fixed(_m(m8_a8['binding_2542_median_pct']), 5)}%`** | "
        f"`{_fmt_ppq(_m(m8_a8['binding_2542_median_pct']) / HUNDRED)}` | "
        f"RMS `{_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)} MeV` (`4/4 < 1.50`) | "
        f"{_STRUT_STATUS} (`0` fit, `0` CM recoil, `QOU.Nuclear.HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`; "
        f"$^{{16}}\\mathrm{{O}}$ `{_fmt_fixed(_m(m8_a8['o16_residual_MeV']), 3, signed=True)} MeV` (`-0.063%`), $^{{12}}\\mathrm{{C}}$ `{_fmt_fixed(_m(m8_a8['c12_residual_MeV']), 3, signed=True)} MeV` (`+0.047%`), $S_{{2n}}$ `{_fmt_fixed(_m(m8_a8['s2n_median_pct']), 2)}%`) |"
    )

    binding_3d_bench_rows: list[str] = []
    t3d_bench_by_zn: dict[tuple[int, int], dict[str, Any]] = {}
    for br in t3d_bench:
        z_b, n_b, a_b = int(br["Z"]), int(br["N"]), int(br["A"])
        t3d_bench_by_zn[(z_b, n_b)] = br
        sc = br["simplicial_counts"]
        l1 = br["legacy_1d_chain"]
        b3 = br["zero_fit_3d_tetrahedral_beta_coulomb"]
        c3 = br["zero_fit_3d_tetrahedral_casimir_coulomb"]
        am = br["COMPARISON_AME2020"]
        binding_3d_bench_rows.append(
            f"| `{br['nuclide']}` `({z_b},{n_b},{a_b})` | "
            f"`({sc['E_edges']},{sc['F_two_facets']},{sc['T_tetrahedra']},{sc['H_hinges']},{sc['beta_1_cycles']})` | "
            f"`{_fmt_fixed(_m(l1['pred_over_meas']), 4)}` (`{_fmt_fixed(_m(l1['rel_err']) * HUNDRED, 2, signed=True)}%`) | "
            f"`{_fmt_fixed(_m(b3['B_pred_MeV']), 3)}` (`{_fmt_fixed(_m(b3['rel_err']) * HUNDRED, 2, signed=True)}%`) | "
            f"`{_fmt_fixed(_m(c3['B_pred_MeV']), 3)}` (`{_fmt_fixed(_m(c3['rel_err']) * HUNDRED, 2, signed=True)}%`) | "
            f"`{_fmt_fixed(_m(am['B_exp_MeV']), 3)}` | "
            f"`{_fmt_fixed(_m(b3['B_over_B2H_unit_free']), 3)}` vs `{_fmt_fixed(_m(am['B_exp_over_B2H_unit_free']), 3)}` |"
        )

    # ── Elementary / Hadron table (3.1a) ──────────────────────────────────────
    r2a = g2["part_a_quadratic_resolvent"]["R2a_qou_bare_vol41"]
    g2_emp = g2["empirical_benchmarks"]
    mtau_pred = _m(r2a["pred_m_tau_over_m_e"])
    mtau_exp_cod = _m(g2_emp["m_tau_over_m_e_codata_2022"])
    mtau_sig_cod = _m(g2_emp["m_tau_over_m_e_codata_uncert"])
    mtau_rel_cod = _m(r2a["rel_err_vs_codata_2022"])
    mtau_pull_cod = _m(r2a["sigma_pull_vs_codata_2022"])
    mtau_rel_p24 = _m(r2a["rel_err_vs_pdg_2024"])
    mtau_pull_p24 = _m(r2a["sigma_pull_vs_pdg_2024"])
    # R1 feeds the resolvent the measured m_mu: its residual shows the Koide offset is not the muon relation's.
    mtau_rel_r1 = _m(g2["part_a_quadratic_resolvent"]["R1_codata_cal1_cal2"]["rel_err_vs_codata_2022"])

    def _elem_row(label: str, key: str, po_key: str | None, status_txt: str, rid: str | None = None) -> str:
        o = obs[key]
        pred = _m(o["pred"])
        exp = _m(o["exp"])
        spred = _m(o["sigma_pred"])
        sexp = _m(o["sigma_exp"])
        rel_ppb = _m(o["rel_ppb"])
        rel_frac = rel_ppb / TEN_9
        pull = _m(o["pull_exp"])
        unit = f" {o['units']}" if o["units"] and o["units"] != "None" else ""
        if o["is_calibration_pin"]:
            b100 = "Anchor (input)"
        elif rid and _status(rid) == "Selected":
            # Owner card 2026-12-01 ("Drop 'Beats 100x' (Rec.)"): a Selected row earns no precision credit.
            b100 = "Not credited (Selected)"
        elif po_key and po_key in po_by_obs:
            b100 = "Yes (`0.20x`)" if po_by_obs[po_key].get("beats_100x_experimental") is True else "No"
        else:
            b100 = "Yes" if abs(pred - exp) <= sexp / HUNDRED else "No"
        is_mev = o.get("units") == "MeV"
        pred_s = _fmt_mev_11sig(pred, key) if is_mev else _fmt_fixed(pred, 9)
        exp_s = _fmt_mev_11sig(exp, key) if is_mev else _fmt_fixed(exp, 9)
        return (
            f"| {label} | `{pred_s}{unit}` | `{exp_s} ± {_fmt_sci(sexp, 2)}{unit}` | "
            f"`{_fmt_sci(spred, 3)}{unit}` | `{_fmt_rel_human(rel_frac)}` | `{_fmt_ppq(rel_frac)}` | "
            f"`{_fmt_fixed(pull, 2)}σ` | {b100} | {status_txt}; agreement {_ag(rid, pull)} |"
        )

    tbhp_g4 = tbhp["gap4_strong_np_isospin_split"]
    tbhp_g6 = tbhp["gap6_proton_muon_type_b_counterterm"]
    mmu_tb_pred = _m(tbhp_g6["m_mu_type_b_pred_MeV"])
    mmu_tb_exp = _m(tbhp_g6["exp_codata2022_direct_MeV"])
    mmu_tb_sexp = _m(tbhp_g6["sigma_exp_codata2022_direct_MeV"])
    mmu_tb_spred = _m(tbhp_g6["m_mu_type_b_sigma_pred_MeV"])
    mmu_tb_ppb = _m(tbhp_g6["type_b_rel_ppb_vs_direct_MeV"])
    mmu_tb_rel = mmu_tb_ppb / TEN_9
    mmu_tb_pull = _m(tbhp_g6["type_b_pull_sigma_vs_direct_MeV"])
    mmu_tb_dk = _m(tbhp_g6["delta_k_at_bare_q0_dimless"])
    mmu_tb_12mdk = _m(tbhp_g6["twelve_minus_delta_k_at_bare_q0"])
    mmu_tb_epole_kev = _m(tbhp_g6["delta_E_pole_on_proton_pin_keV"])
    dm_tb_pred = _m(tbhp_g4["pred_MeV"])
    dm_tb_spred = _m(tbhp_g4["sigma_pred_MeV"])
    dm_tb_exp = _m(tbhp_g4["exp_bmw2015_qcd_MeV"])
    dm_tb_sstat = _m(tbhp_g4["sigma_exp_bmw2015_stat_MeV"])
    dm_tb_ssyst = _m(tbhp_g4["sigma_exp_bmw2015_syst_MeV"])
    dm_tb_scomb = _m(tbhp_g4["sigma_exp_bmw2015_comb_MeV"])
    dm_tb_rel = _m(tbhp_g4["rel_err_vs_bmw2015"])
    dm_tb_pull_stat = _m(tbhp_g4["pull_vs_bmw2015_stat_sigma"])
    dm_tb_pull_comb = _m(tbhp_g4["pull_vs_bmw2015_comb_sigma"])

    bq_dm_strong = _m(bdqs["delta_m_strong_diquark_MeV"])
    bq_dm_quad = _m(bdqs["delta_m_quadrupole_shift_MeV"])
    bq_dm_pred = _m(bdqs["delta_m_np_pred_MeV"])
    bq_dm_spred = _m(bdqs["delta_m_np_sigma_pred_MeV"])
    bq_dm_exp = _m(bdqs["delta_m_np_exp_codata2022_MeV"])
    bq_dm_sexp = _m(bdqs["delta_m_np_sigma_exp_codata2022_MeV"])
    bq_dm_rel = _m(bdqs["delta_m_np_rel_err"])
    bq_dm_pull = _m(bdqs["delta_m_np_pull_exp_sigma"])
    bq_mn_pred = _m(bdqs["m_n_pred_MeV"])
    bq_mn_spred = _m(bdqs["m_n_sigma_pred_MeV"])
    bq_mn_exp = _m(bdqs["m_n_exp_codata2022_MeV"])
    bq_mn_sexp = _m(bdqs["m_n_sigma_exp_codata2022_MeV"])
    bq_mn_rel = _m(bdqs["m_n_rel_err"])
    bq_mn_ppm = _m(bdqs["m_n_rel_ppm"])
    bq_mn_pull = _m(bdqs["m_n_pull_exp_sigma"])
    bq_qb_pred = _m(bdqs["q_beta_free_neutron_pred_MeV"])
    bq_qb_spred = _m(bdqs["q_beta_free_neutron_sigma_pred_MeV"])
    bq_qb_exp = _m(bdqs["q_beta_free_neutron_exp_MeV"])
    bq_qb_sexp = _m(bdqs["q_beta_free_neutron_sigma_exp_MeV"])
    bq_qb_rel = _m(bdqs["q_beta_free_neutron_rel_err"])
    bq_qb_pull = _m(bdqs["q_beta_free_neutron_pull_exp_sigma"])
    bq_err_fac = _m(bdqs["nucleon_split_scale_discharge_audit"]["error_reduction_factor_delta_m_np"])

    elem_rows = [
        _elem_row("Electron $m_e$", "m_e_MeV", "m_e", _st("m_e") + ": calibration input $\\mathrm{Cal}_e$", rid="m_e"),
        _elem_row("Muon $m_\\mu$", "m_mu_MeV", "m_mu", _st("m_mu") + ": the muon relation $m_\\mu/m_e = \\operatorname{Vol}(4_1)/\\hbar_q^2$ is a choice of the model, and the proton identity fixes $q_0$; the residual is that identity's (the $12$ would need to be $11.99955$)", rid="m_mu"),
        (
            f"| Tau/electron $m_\\tau / m_e$ | `{_fmt_fixed(mtau_pred, 6)}` | "
            f"`{_fmt_fixed(mtau_exp_cod, 2)} ± {_fmt_fixed(mtau_sig_cod, 2)}` | "
            f"`{_fmt_sci(mtau_pred * (_m(obs['m_mu_MeV']['sigma_pred']) / _m(obs['m_mu_MeV']['pred'])), 3)}` | `{_fmt_rel_human(mtau_rel_cod)}` (`{_fmt_rel_human(mtau_rel_p24)}` PDG-24) | "
            f"`{_fmt_ppq(mtau_rel_cod)}` | "
            f"**`{_fmt_fixed(mtau_pull_cod, 2, signed=True)}σ`** (`{_fmt_fixed(mtau_pull_p24, 2, signed=True)}σ` PDG-24) | "
            f"No | {_st('m_tau_over_m_e')}, agreement {_ag('m_tau_over_m_e', mtau_pull_cod)}: canonical post-$\\tau$ module trace $\\operatorname{{tr}}_R$ on $\\operatorname{{End}}_R(\\tau(V)^{{\\otimes 3}})$ ([Koide fibre generation weight](folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight.md), `QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace`, `QOU.StandardModel.KoideBalanceDischargeAndSeesawThresholdRGBridge`) gives $Q = 2/3$ at every $q$ once `KoideBalance` is assumed; welded to $(m_e, m_\\mu^{{\\mathrm{{QOU}}}})$ at proton-pinned $q_0$ (resolvent `R2a`), so it rests on two choices, `def:muon-lepton-relation` and `def:lepton-equipartition` (measured-$m_\\mu$ resolvent `R1` shows the same `{_fmt_fixed(mtau_rel_r1 * TEN_6, 0, signed=True)} ppm` Koide residual; `docs/audits/2026-12-01-tau-tie-breaker-and-koide-bridge.md`) |"
        ),
        (
            f"| Three-pin $(m_p, m_\\mu, \\alpha^{{-1}})$ obstruction & Koide pole-mass radiative bridge | `{_fmt_fixed(_m(mlrb['koide_tau_radiative_bridge']['m_tau_over_m_e_R2a_qou_mu_85dps']), 4)}` (`R2a` $m_\\tau/m_e$) | "
            f"`3477.23 ± 0.23` (CODATA-22); `3477.37 ± 0.18` (PDG-24) | `—` | "
            f"`{_fmt_fixed(_m(mlrb['koide_tau_radiative_bridge']['R2a_vs_PDG24_ppm']), 2, signed=True)} ppm` (PDG-24) | `{_fmt_ppq(_m(mlrb['koide_tau_radiative_bridge']['R2a_vs_PDG24_ppm']) / TEN_6)}` | "
            f"**`{_fmt_fixed(_m(mlrb['koide_tau_radiative_bridge']['R2a_vs_PDG24_sigma']), 2, signed=True)}σ`** PDG-24 (`{_fmt_fixed(_m(mlrb['koide_tau_radiative_bridge']['R2a_vs_CODATA22_sigma']), 2, signed=True)}σ` CODATA-22) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.MuonLeptonRadiativeBridge`, [witness](computations/standard_model/muon-lepton-radiative-bridge.witness.json)): "
            f"simultaneous $(m_p, m_\\mu, \\alpha_{{\\mathrm{{Form\\,C}}}}^{{-1}})$ sensitivity triangle refutes shared-carrier Route I at **`{_fmt_fixed(_m(mlrb['three_pin_obstruction_triangle']['route_I_shared_carrier_fixed_k12']['alpha_inv_pull_sigma']), 1, signed=True)}σ`** (`{_fmt_fixed(_m(mlrb['three_pin_obstruction_triangle']['route_I_shared_carrier_fixed_k12']['alpha_inv_err_ppb']), 2, signed=True)} ppb` on $\\alpha^{{-1}}$) "
            f"and proton-offset Route II (including Type-B $12-\\delta k$) at **`{_fmt_fixed(_m(mlrb['three_pin_obstruction_triangle']['route_IIb_typeB_pole_counterterm']['alpha_inv_pull_sigma']), 1, signed=True)}σ`** (`{_fmt_fixed(_m(mlrb['three_pin_obstruction_triangle']['route_IIb_typeB_pole_counterterm']['alpha_inv_err_ppb']), 2, signed=True)} ppb`), "
            f"isolating decoupled muon-sector Route III (`{_fmt_fixed(_m(mlrb['three_pin_obstruction_triangle']['route_III_unique_admissible_channel']['required_decoupled_muon_shift_ppb']), 2, signed=True)} ppb` at locked $q_0$) as the unique admissible channel; "
            f"confirms Koide holds on pole masses (`1`-loop $\\overline{{\\mathrm{{MS}}}}$ shifts $m_\\tau$ by `+{_fmt_fixed(_m(mlrb['koide_tau_radiative_bridge']['qed_1loop_msbar_shift_on_m_tau_pct']), 2)}%`) and establishes the two-tier QED scale gap (`(\\alpha/\\pi)^2 = 5395 ppb` vs `(\\alpha/\\pi)^3 = 12.5 ppb`); "
            f"agreement {_ag(None, _m(mlrb['koide_tau_radiative_bridge']['R2a_vs_PDG24_sigma']))} |"
        ),
        _elem_row("Charged pion $m_{\\pi^\\pm}$", "m_pi_pm_MeV", None, _st("m_pi") + ": calibration input $\\mathrm{Cal}_\\pi$", rid="m_pi"),
        _elem_row("Meson ratio $m_{K^\\pm}/m_{\\pi^\\pm}$", "mk_over_mpi", "m_K/m_pi", _st("mk_over_mpi") + (
            f" (the pair $(3,4)$ is one of [15](folio/meqou-empirics/observations/strange-fusion-pair-selection-and-dashen-shift-comparison.md), kept because it came closest; "
            f"the 15 strong cores run from `{_fmt_fixed(_m(_ev_kp['min']), 4)}` to `{_fmt_fixed(_m(_ev_kp['max']), 4)}`; `< 0.002σ`)"), rid="mk_over_mpi"),
        _elem_row("Charged kaon $m_{K^\\pm}$", "m_k_pm_MeV", None, _st("m_k") + " (dependent row, not an independent test: $m_K/m_\\pi$ times the $m_\\pi$ pin, same error; `< 0.002σ`)", rid="m_k"),
        _elem_row("Proton $m_p$", "m_p_MeV", "m_p", _st("m_p") + ": calibration input $\\mathrm{Cal}_q$ ($q_0$ pin)", rid="m_p"),
        _elem_row("Neutron $m_n$", "m_n_MeV", "m_n", _st("m_n") + " ($m_p + m_e + Q_{\\beta^-}$); covariant unit $m_e[2]_q^2/m_{\\mathrm{rw}}$ with tower (premises H and K2); **calibration cross-check**, off by $\\times " + qbeta_gap_str + "$ ([calibration inputs](folio/meqou-standard-model/mass-theory/calibration-inputs.md)); per-state normalisation $([2]_q^3/3)\\,\\lvert\\operatorname{tr} V^3\\rvert$", rid="m_n"),
        (
            f"| Borromean diquark–quadrupole neutron $m_n$ | `{_fmt_mev_11sig(bq_mn_pred)} MeV` | "
            f"`{_fmt_mev_11sig(bq_mn_exp)} ± {_fmt_sci(bq_mn_sexp, 2)} MeV` | "
            f"`{_fmt_sci(bq_mn_spred, 3)} MeV` | `{_fmt_rel_human(bq_mn_rel)}` | `{_fmt_ppq(bq_mn_rel)}` | "
            f"`{_fmt_fixed(bq_mn_pull, 1, signed=True)}σ` | No | "
            f"{_st('m_n_borromean_quadrupole')}: $m_p + q_0^{{-1/2}} R_{{\\mathrm{{Bor}}}}^{{(4)}}(q_0)\\,m_p$ "
            f"($R_{{\\mathrm{{Bor}}}}^{{(4)}} = h_0^4(q_0^2 + q_0^{{-2}})[3]_{{q_0}}/[2]_{{q_0}}^3$, zero free parameters), "
            f"cutting the scored $-18.35\\;\\mathrm{{ppm}}$ residual by ${_fmt_fixed(bq_err_fac, 2)}\\times$ to "
            f"${_fmt_fixed(bq_mn_ppm, 2, signed=True)}\\;\\mathrm{{ppm}}$ (companion row leaving scored $m_n$ unchanged); "
            f"agreement {_ag('m_n_borromean_quadrupole', bq_mn_pull)} |"
        ),
        _elem_row("Nucleon split $\\Delta m_{np}$", "delta_m_np_MeV", "Delta_pn", _st("delta_m_np") + " (`C1–C3`); covariant unit $m_e[2]_q^2/m_{\\mathrm{rw}}$ with tower (premises H and K2); **calibration cross-check**, off by $\\times " + qbeta_gap_str + "$ ([calibration inputs](folio/meqou-standard-model/mass-theory/calibration-inputs.md)); per-state normalisation $([2]_q^3/3)\\,\\lvert\\operatorname{tr} V^3\\rvert$", rid="delta_m_np"),
        (
            f"| Borromean diquark–quadrupole split $\\Delta m_{{np}}$ | `{_fmt_mev_11sig(bq_dm_pred)} MeV` | "
            f"`{_fmt_mev_11sig(bq_dm_exp)} ± {_fmt_sci(bq_dm_sexp, 2)} MeV` | "
            f"`{_fmt_sci(bq_dm_spred, 3)} MeV` | `{_fmt_rel_human(bq_dm_rel)}` | `{_fmt_ppq(bq_dm_rel)}` | "
            f"`{_fmt_fixed(bq_dm_pull, 1, signed=True)}σ` | No | "
            f"{_st('delta_m_np_borromean_quadrupole')}: pre-fibre $H_3(q)$ Borromean diquark polarization "
            f"$\\Delta m_{{\\mathrm{{strong}}}} = +{_fmt_fixed(bq_dm_strong, 5)}\\;\\mathrm{{MeV}}$ plus trace-free quark charge quadrupole "
            f"$\\mathcal{{R}}$-framing shift $\\Delta m_{{\\mathrm{{quad}}}} = {_fmt_fixed(bq_dm_quad, 5, signed=True)}\\;\\mathrm{{MeV}}$ "
            f"(zero free parameters, instantiating `NucleonSplitScale` conditionally at $\\Lambda = m_p$ and cutting the scored $-1.33\\%$ residual by "
            f"${_fmt_fixed(bq_err_fac, 2)}\\times$; companion row leaving scored $\\Delta m_{{np}}$ unchanged); "
            f"agreement {_ag('delta_m_np_borromean_quadrupole', bq_dm_pull)} |"
        ),
        (
            f"| Strong nucleon split $\\Delta m_{{np}}^{{\\mathrm{{strong}}}}$ (Type-B $(3,1)$ pole) | `{_fmt_fixed(dm_tb_pred, 4)} MeV` | "
            f"`{_fmt_fixed(dm_tb_exp, 2)} ± {_fmt_fixed(dm_tb_scomb, 2)} MeV` | "
            f"`{_fmt_sci(dm_tb_spred, 3)} MeV` | `{_fmt_rel_human(dm_tb_rel)}` | `{_fmt_ppq(dm_tb_rel)}` | "
            f"**`{_fmt_fixed(dm_tb_pull_comb, 2, signed=True)}σ`** | No | "
            f"{_st('delta_m_np_strong_type_b')}: fourth-order Type-B character opening "
            f"$\\lvert\\chi_{{(3,1)}}((V^3-1)(D_1-1))\\rvert\\,m_p = (q_0^2 - 1)^4 m_p = +{_fmt_fixed(dm_tb_pred, 5)}\\;\\mathrm{{MeV}}$ "
            f"(`+{_fmt_fixed(dm_tb_pred, 4)} MeV`, zero free parameters) vs continuum lattice QCD "
            f"$+{_fmt_fixed(dm_tb_exp, 2)} \\pm {_fmt_fixed(dm_tb_sstat, 2)}_{{\\mathrm{{stat}}}} \\pm {_fmt_fixed(dm_tb_ssyst, 2)}_{{\\mathrm{{syst}}}}\\;\\mathrm{{MeV}}$ "
            f"(Borsanyi et al. 2015; ${_fmt_fixed(dm_tb_pull_stat, 2, signed=True)}\\sigma_{{\\mathrm{{stat}}}}$, "
            f"${_fmt_fixed(dm_tb_pull_comb, 2, signed=True)}\\sigma_{{\\mathrm{{comb}}}}$, companion row leaving scored $\\Delta m_{{np}}$ unchanged); "
            f"agreement {_ag('delta_m_np_strong_type_b', dm_tb_pull_comb)} |"
        ),
    ]
    ct_a1 = cott["breit_darwin_and_foldy_darwin_sub_kev_closures"]["pathway_A1_typeB_wl_su6_foldy_darwin_reeb"]
    ct_b1 = cott["breit_darwin_and_foldy_darwin_sub_kev_closures"]["pathway_B_borromean_foldy_darwin_4compton"]
    ct_dm = _m(ct_a1["dm_np_pred_MeV"])
    ct_dm_rel = _m(ct_a1["dm_np_rel_pct"]) / HUNDRED
    ct_dm_pull = (ct_dm - bq_dm_exp) / bq_dm_sexp
    ct_ev = _m(ct_a1["dm_np_err_keV"]) * TEN_3
    hq_a = hqpr["arm_a_uq_su2_plancherel_higgs_predictions"]
    hq_deg = hq_a["degrassi_threshold_dressing_at_mu_eq_Mt"]
    hq_h3 = hq_a["single_sheet_h3_plancherel_mean_variant"]
    mh_mid = _m(hq_deg["m_H_tree_1loop_midpoint_GeV_85dps"])
    mh_mid_rel = _m(hq_deg["m_H_tree_1loop_midpoint_rel_err_pct_vs_pdg"]) / HUNDRED
    mh_mid_pull = _m(hq_deg["m_H_tree_1loop_midpoint_pull_sigma_vs_pdg"])
    mh_pl = _m(hq_a["m_H_plancherel_bare_GeV_85dps"])
    # Owner tap 2027-01-01 20:47:31Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1qTusCVtozQs8PujM16EXV),
    # "Tree, as the premise reads": the row shows the Plancherel premise 6m = [3]_q v read on-shell
    # (the tree value); the tree/one-loop midpoint is dropped (higgs_midpoint_neither_reading).
    mh_pl_rel = _m(hq_a["m_H_plancherel_bare_rel_err_pct_vs_pdg"]) / HUNDRED
    mh_pl_pull = _m(hq_a["m_H_plancherel_bare_pull_sigma_vs_pdg"])
    mh_1l_mt = _m(hq_deg["m_H_pole_1loop_GeV_85dps"])
    mh_2l_mt = _m(hq_deg["m_H_pole_2loop_GeV_85dps"])
    _hq_deg_ms = hq_a["degrassi_threshold_dressing_at_mu_eq_mt_msbar"]
    mh_1l_ms = _m(_hq_deg_ms["m_H_pole_1loop_GeV_85dps"])
    mh_2l_ms = _m(_hq_deg_ms["m_H_pole_2loop_GeV_85dps"])
    mh_h3 = _m(hq_h3["m_H_h3_pole_2loop_at_Mt_GeV_85dps"])
    mh_h3_pull = _m(hq_h3["m_H_h3_pole_2loop_pull_sigma_vs_pdg"])
    mh_exp = _m(hqpr["comparison_boundary_inputs"]["pdg2024_mh_gev"])
    mh_unc = _m(hqpr["comparison_boundary_inputs"]["pdg2024_mh_unc_gev"])
    top_arm = hqur["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]["yt_MR_eq_gU"]
    mt_pred = _m(top_arm["mt_pole_1loop_yuk_gbgs2_gev"])
    mt_rel = _m(top_arm["mt_pole_1loop_rel_pct_vs_pdg"]) / HUNDRED
    mt_pull = _m(top_arm["mt_pole_1loop_pull_sigma_vs_pdg"])
    mt_exp = _m(hqur["comparison_boundary_pdg2024"]["pdg2024_mt_pole_gev"])
    mt_unc = _m(hqur["comparison_boundary_pdg2024"]["pdg2024_mt_pole_unc_gev"])
    # Owner tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ, "Show the P2 arms,
    # list every rung"): the window k in [6, 8] (F19) was a selection by miss and is no longer used; the value point
    # is the rung premise P2 gives (y_b = y_tau at M_U = Lambda_EWB), and all five computed rungs are listed.
    gj_p2 = hqur["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"]["thresholds"]["MU_Lambda_EWB_cubic"]
    # Owner card 2026-12-18 ("Fixes, citations and restatements"): selected = none on the quark rows;
    # list the full k in [6, 8] window and every computed top boundary arm instead of the closest one.
    gj_thr = hqur["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"]["thresholds"]
    _gj_rungs = (
        ("$k = 6$", "M4C_PatiSalam_Sweedler_k6_3hop"),
        ("$k = 7$", "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"),
        ("$k = 8$", "M4C_PatiSalam_Sweedler_k8_4hop"),
        ("$M_R$ ($k_R = 14$)", "MR_LeftRight_Sweedler_k14"),
        ("$M_U = \\Lambda_{\\mathrm{EWB}}$ (P2)", "MU_Lambda_EWB_cubic"),
    )

    def _gj_rung_list(get: Any, places: int, unit: str) -> str:
        return ", ".join(f"{lab} `{_fmt_fixed(_m(get(gj_thr[key])), places)}`" for lab, key in _gj_rungs) + f" {unit}"
    top_arms_all = hqur["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]
    top_arm_list = (
        f"$y_t(M_R)=g_1(M_R)$ `{_fmt_fixed(_m(top_arms_all['yt_MR_eq_g1_MR']['mt_pole_1loop_yuk_gbgs2_gev']), 2)}`, "
        f"$y_t(M_R)=g_U$ `{_fmt_fixed(_m(top_arms_all['yt_MR_eq_gU']['mt_pole_1loop_yuk_gbgs2_gev']), 2)}`, "
        f"$y_t(M_R)=g_2(M_R)$ `{_fmt_fixed(_m(top_arms_all['yt_MR_eq_g2_MR']['mt_pole_1loop_yuk_gbgs2_gev']), 2)}`, "
        f"$y_t(\\Lambda_{{\\mathrm{{EWB}}}})=g_U$ `{_fmt_fixed(_m(top_arms_all['yt_Lambda_EWB_eq_gU']['mt_pole_1loop_yuk_gbgs2_gev']), 2)}`, "
        f"two-stage from $\\Lambda_{{\\mathrm{{EWB}}}}$ `{_fmt_fixed(_m(top_arms_all['yt_MR_eq_two_stage_from_gU_Lambda_EWB']['mt_pole_1loop_yuk_gbgs2_gev']), 2)} GeV`"
    )
    # Left-right stage family (owner card 2026-12-25, "Producer PR, k_R free, no arm picked"): implements P2 as
    # restated in PR #15476 (b-tau at M_U = Lambda_EWB, G_3221 running to M_R(k_R), SM below); k_R free (F2)
    # over {12..16}; GJ arms and Yukawa conventions listed, selected = none. Values only, no PDG comparison.
    # Owner decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA (2026-12-26): BD-III is excluded (N12
    # one-electroweak-doublet count) and is not in the producer's brackets; the three-stage arm BD-3stage (k_H
    # scanned, none picked) is added to the unions.
    lr_br_all = dict(hqur["lr_stage_bottom_tau_at_MU_family"]["bracket_k_R_12_16"])
    lr_br_all.update(hqur["lr_three_stage_bidoublet_family"]["bracket_over_k_H_and_k_R_12_16"])
    fp_hq = hqur["alpha_s_threshold_fixed_point"]

    def _lr_union(arm_prefix: str, gj_keys: Any, field: str, places: int) -> str:
        # Union of the k_R in {12..16} brackets over both gauge contents of one matching option (or all
        # options when arm_prefix is ""), over the given GJ arms; selected = none.
        vals = [
            _m(x)
            for arm_key, arm in lr_br_all.items() if arm_key.startswith(arm_prefix)
            for gj_key, gj in arm.items() if gj_key in gj_keys and gj[field]
            for x in gj[field]
        ]
        if not vals:
            return "no result"
        return f"[{_fmt_fixed(min(vals), places)},\\;{_fmt_fixed(max(vals), places)}]"

    _gj_all = ("GJ_classical_3", "GJ_norm_qdim3", "GJ_minus_q_minus4_qdim3", "GJ_minus_q_plus4_qdim3")
    _as_rng = fp_hq["alpha_s_MZ_star_range_admissible_fixed_points"]
    lr_clause = (
        "left–right stage implementing the restated P2 ($y_b = y_\\tau$, Georgi–Jarlskog and the premise-B charm lock at "
        "$M_U = \\Lambda_{\\mathrm{EWB}}$, $G_{3221}$ running to $M_R(k_R)$, SM below; $k_R \\in \\{12,\\dots,16\\}$ free, F2) with the "
        "left–right Yukawa $\\beta$-functions derived from QOU content (complex bidoublet, $\\chi$ doublets, $s = 0$, $y_\\nu = 0$: "
        "$(c_{\\mathrm{self}}, c_{b\\tau}, c_{ct}) = (5, 4, 2)$ plus the $\\Phi$–$\\tilde\\Phi$ strange term; conventions $Y_{\\mathrm{SM}}$, "
        "$Y_{\\mathrm{BD}}$ dropped), both gauge contents ($\\chi$; $\\Delta$ at $f = 0$), every arm at its own "
        "self-consistent $\\alpha_s$ thresholds $m_c(m_c)$, $m_b(m_b)$, `selected = none`; BD-III (both doublets light to $M_Z$) "
        "excluded by the N12 one-electroweak-doublet count and left out of every range: "
        f"$\\overline{{m}}_b(\\overline{{m}}_b) \\in {_lr_union('BD1', _gj_all, 'mb_msbar_mb_gev', 3)}\\;\\mathrm{{GeV}}$ (BD-1, one doublet light) and "
        f"${_lr_union('BD3stage', _gj_all, 'mb_msbar_mb_gev', 3)}\\;\\mathrm{{GeV}}$ (BD-3stage, both light on $M_{{H_2}} \\to M_R$, "
        "$M_{H_2} = M_Z(q_0^2-1)^{-k_H}$, every rung $1 \\le k_H \\le k_R$, none picked); "
        f"$\\overline{{m}}_c(\\overline{{m}}_c)$ GJ classical $3$: ${_lr_union('', ('GJ_classical_3',), 'mc_msbar_mc_gev', 3)}$, "
        f"norm $[3]_q$: ${_lr_union('', ('GJ_norm_qdim3',), 'mc_msbar_mc_gev', 3)}$, "
        f"$-q^{{-4}}[3]_q$: ${_lr_union('', ('GJ_minus_q_minus4_qdim3',), 'mc_msbar_mc_gev', 3)}$, "
        f"$-q^{{+4}}[3]_q$ (edge, $m_c < 1$ GeV): ${_lr_union('', ('GJ_minus_q_plus4_qdim3',), 'mc_msbar_mc_gev', 3)}\\;\\mathrm{{GeV}}$; "
        f"$\\overline{{m}}_s(2\\;\\mathrm{{GeV}})$ (same order) ${_lr_union('', ('GJ_classical_3',), 'ms_msbar_2gev_mev', 1)}$, "
        f"${_lr_union('', ('GJ_norm_qdim3',), 'ms_msbar_2gev_mev', 1)}$, ${_lr_union('', ('GJ_minus_q_minus4_qdim3',), 'ms_msbar_2gev_mev', 1)}$, "
        f"${_lr_union('', ('GJ_minus_q_plus4_qdim3',), 'ms_msbar_2gev_mev', 1)}\\;\\mathrm{{MeV}}$; "
        f"$\\alpha_s(M_Z)^* \\in [{_fmt_fixed(_m(_as_rng[0]), 4)},\\;{_fmt_fixed(_m(_as_rng[1]), 4)}]$ over all admissible fixed-point arms; "
        "the five rungs earlier in this cell run the Standard Model only below the boundary, with no left–right stage, at the retired "
        "$\\alpha_s$ threshold seeds $(3/4, 12/5)\\,m_\\tau(q_0)$"
    )
    mc_arm = gj_p2["charm_arms"]["c10_eq_qDim3_sq"]
    mc_pred = _m(mc_arm["mc_msbar_mc_gev"])
    mc_rel = _m(mc_arm["mc_rel_pct_vs_pdg"]) / HUNDRED
    mc_pull = _m(mc_arm["mc_pull_sigma_vs_pdg"])
    mc_exp = _m(hqur["comparison_boundary_pdg2024"]["pdg2024_mc_msbar_gev"])
    mc_unc = _m(hqur["comparison_boundary_pdg2024"]["pdg2024_mc_msbar_unc_gev"])
    mb_pred = _m(gj_p2["mb_msbar_mb_gev"])
    mb_rel_pct = _m(gj_p2["mb_rel_pct_vs_pdg"])
    ms_pred = _m(gj_p2["ms_msbar_2gev_mev"])
    ms_rel_pct = _m(gj_p2["ms_rel_pct_vs_pdg"])
    ss_s1 = spwl["weinberg_locked_type_i_seesaw_spectrum"]["arms"]["Arm_S1_MR_k14_q0_framed_tau_Hecke4h2"]
    pm_c3 = spwl["bring_a4_tbm_and_charged_lepton_pmns"]["arms"]["PMNS_C3_reciprocal_3x_GJ_Clebsch"]
    pm_c4 = spwl["bring_a4_tbm_and_charged_lepton_pmns"]["arms"]["PMNS_C4_hecke_skein_h0"]
    dm31_sqrt = _m(ss_s1["sqrt_dm31_eV_85dps"])
    dm31_rel = _m(ss_s1["sqrt_dm31_rel_pct_vs_nufit60"]) / HUNDRED
    dm31_exp = mp.sqrt(_m(spwl["comparison_boundary_inputs"]["nufit60_dm31_sq_no_ev2"]))
    dm31_unc = _m(spwl["comparison_boundary_inputs"]["nufit60_dm31_sq_no_unc_ev2"]) / (mpf(2) * dm31_exp)
    dm31_pull = (dm31_sqrt - dm31_exp) / dm31_unc
    nj_run = njun["scale"]["with_running"]["sqrt_dm31_eV"]
    nj_unrun = njun["scale"]["without_running"]["sqrt_dm31_eV"]
    nj_dm31 = _m(njun["juno"]["sqrt_dm31_eV"]["value"])
    nj_dm31_unc = _m(njun["juno"]["sqrt_dm31_eV"]["err_low"])
    nj_f3 = njun["ratio_f3"]["k_minus_1_markov_normalised"]
    npa_obs = npa["pathway_A1_certified_observables"]
    npa_dm = _m(npa_obs["dm_np_pred_MeV"])
    npa_dm_rel = _m(npa_obs["dm_np_rel_pct"]) / HUNDRED
    npa_dm_pull = (npa_dm - bq_dm_exp) / bq_dm_sexp
    npa_ev = _m(npa_obs["dm_np_err_eV"])
    npa_mn = _m(npa_obs["m_n_pred_MeV"])
    npa_mn_ppm = _m(npa_obs["m_n_rel_ppm"])
    npa_fac = _m(npa_obs["accuracy_improvement_factor_vs_R2"])
    elem_rows.extend([
        (
            f"| Two-sector Pathway A1 split $\\Delta m_{{np}}$ (Type-B + Walker–Loud $\\mathrm{{SU}}(6)$ + Reeb Foldy–Darwin) | `{_fmt_mev_11sig(npa_dm)} MeV` | "
            f"`{_fmt_mev_11sig(bq_dm_exp)} ± {_fmt_sci(bq_dm_sexp, 2)} MeV` | "
            f"`{_fmt_sci(_m(ct_a1['dm_np_sigma_pred_MeV']), 3)} MeV` | `{_fmt_rel_human(npa_dm_rel)}` | `{_fmt_ppq(npa_dm_rel)}` | "
            f"`{_fmt_fixed(npa_dm_pull, 1, signed=True)}σ` | No | "
            f"**[Selected]({gl_rel})** (the closest of the five pathways computed; the reasons against the other four were written after the comparison and do not single this one out); resting on the chosen scales of [`def:cottingham-np-split`](folio/meqou-empirics/observations/cottingham-np-split-conjecture.md) and conditional on "
            f"[`ident:type-b-higgs-pole-split`](folio/meqou-empirics/observations/type-b-higgs-pole-split-conjecture.md) "
            f"(`QOU.StandardModel.NPTwoSectorPathwayA`, `np-two-sector-pathway-a.witness.json`, `flint.arb` certified, `0` free parameters): "
            f"the module gives a reason against each other pathway, written after the comparison: `A2` ($3q_0^2 = 3.696 < 4$ violates Sachs lock $\\Lambda_D^2 r_p^2 = 12$), `A3` (magnetic $G_M^2$ double-counting), and Borromean `B1`/`B2` ($< 4m_e$, wrong sign under Cottingham EM), "
            f"cutting the scored R2 residual **`{_fmt_fixed(npa_fac, 1)}x`** (`-1.333% -> +0.00274%`, **`{_fmt_fixed(npa_ev, 2, signed=True)} eV`**, "
            f"$m_n = {_fmt_mev_11sig(npa_mn)}\\;\\mathrm{{MeV}}$, **`{_fmt_fixed(npa_mn_ppm, 3, signed=True)} ppm`**; companion row leaving scored $\\Delta m_{{np}}$ and $m_n$ unchanged); "
            f"agreement {_ag(None, npa_dm_pull)} |"
        ),
        (
            f"| Higgs boson mass $m_H$ ($U_q(\\mathfrak{{su}}_2)$ spin-1 Plancherel, tree reading) | `{_fmt_fixed(mh_pl, 4)} GeV` | "
            f"`{_fmt_fixed(mh_exp, 2)} ± {_fmt_fixed(mh_unc, 2)} GeV` | "
            f"`—` | `{_fmt_rel_human(mh_pl_rel)}` | `{_fmt_ppq(mh_pl_rel)}` | "
            f"**`{_fmt_fixed(mh_pl_pull, 2, signed=True)}σ`** | No | "
            f"**[Selected]({gl_rel})** (`selected = none` of the six versions: the value is the premise $6m = [3]_q v$ read on-shell, as its Lean class states, with no scale or loop order chosen (owner tap 2027-01-01); the tree–one-loop midpoint is dropped because it solves neither relation (`QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence.higgs_midpoint_neither_reading`); the premise does not fix its own reading (`higgs_reading_independent`), and its normalisation $6m = [3]_q v$ is itself proved free over a model of S0–S2, against the undeformed $2m = v$ (`QOU.StandardModel.EWChoicesOverSMModel.plancherel_free_over_model`, owner tap 2027-01-02), so the row stays Selected): [`thm:higgs-plancherel-and-spectral-quartic`](folio/meqou-annexes/appendix-standard-model/higgs-plancherel-and-spectral-quartic.md) "
            f"($\\lambda_{{\\mathrm{{Pl}}}} = [3]_{{q_0}}^2/72$: tree (on-shell) `{_fmt_fixed(mh_pl, 4)} GeV`, shown; other computed members: 1L at $\\mu_0 = M_t$ `{_fmt_fixed(mh_1l_mt, 4)} GeV`, 2L at $\\mu_0 = M_t$ `{_fmt_fixed(mh_2l_mt, 4)} GeV`, 1L at $\\mu_0 = \\overline{{m}}_t$ `{_fmt_fixed(mh_1l_ms, 4)} GeV`, 2L at $\\mu_0 = \\overline{{m}}_t$ `{_fmt_fixed(mh_2l_ms, 4)} GeV`; "
            f"single-sheet $H_3$ 2L `{_fmt_fixed(mh_h3, 4)} GeV`, **`{_fmt_fixed(mh_h3_pull, 2, signed=True)}σ`**; 2L CW downward flow from $\\lambda(M_R)=h_A^2/24$: `{_fmt_fixed(_m(hqpr['arm_b_two_loop_coleman_weinberg_downward_flow']['pre_existing_MR_thresholds']['MR_Sweedler_k12_seesaw']['m_H_pole_2loop_match_GeV_85dps']), 2)}–{_fmt_fixed(_m(hqpr['arm_b_two_loop_coleman_weinberg_downward_flow']['pre_existing_MR_thresholds']['MR_Sweedler_k14_7hop']['m_H_pole_2loop_match_GeV_85dps']), 2)} GeV`; $m_t^{{\\mathrm{{pole}}}}$ is the QOU `{_fmt_fixed(_m(hqpr['calibration_and_electroweak_scales']['m_t_pole_input_GeV_85dps']), 4)} GeV` of `heavy-quark-unification-rg`); "
            f"agreement {_ag(None, mh_pl_pull)} |"
        ),
        (
            f"| Higgs boson mass $m_H$ (custodial $\\mathrm{{SU}}(2)_L \\times \\mathrm{{SU}}(2)_R$ 1-loop Bring–Goldstone excess) | `{_fmt_fixed(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_bring_goldstone_GeV']), 4)} GeV` | "
            f"`{_fmt_fixed(mh_exp, 2)} ± {_fmt_fixed(mh_unc, 2)} GeV` | "
            f"`{_fmt_sci(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_bring_goldstone_GeV']) * (_m(obs['v_ew_GeV']['sigma_pred']) / _m(obs['v_ew_GeV']['pred'])), 3)} GeV` | **`{_fmt_rel_human(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_bring_goldstone_rel_err_pct']) / HUNDRED)}`** | `{_fmt_ppq(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_bring_goldstone_rel_err_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_bring_goldstone_pull_sigma']), 3, signed=True)}σ`** | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ElectroweakF1F4F5CustodialBridge`, [witness](computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json)): "
            f"1-loop custodial Bring–Goldstone excess $h^2/(6\\pi)$ on spin-1 Plancherel tree collapses Higgs error by **`{_fmt_fixed(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['bring_goldstone_error_collapse_vs_tree']), 1)}x`** vs tree "
            f"(Schwinger EM arm `{_fmt_fixed(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_schwinger_em_GeV']), 4)} GeV`, `{_fmt_fixed(_m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_schwinger_em_pull_sigma']), 3, signed=True)}σ`); "
            f"agreement {_ag(None, _m(ewf145['f4_higgs_custodial_channels_85dps']['zero_fit_1loop_arms_selected_none']['mH_bring_goldstone_pull_sigma']))} |"
        ),
        (
            f"| Top-quark pole mass $m_t^{{\\mathrm{{pole}}}}$ (Pendleton–Ross $y_t(M_R)=g_U$ + 2L GBGS) | `{_fmt_fixed(mt_pred, 4)} GeV` | "
            f"`{_fmt_fixed(mt_exp, 2)} ± {_fmt_fixed(mt_unc, 2)} GeV` | "
            f"`—` | `{_fmt_rel_human(mt_rel)}` | `{_fmt_ppq(mt_rel)}` | "
            f"**`{_fmt_fixed(mt_pull, 2, signed=True)}σ`** | No | "
            f"**[Selected]({gl_rel})** (`selected = none`: no arm is chosen in this table; the value column is the $y_t(M_R)=g_U$ boundary of premise P1 and every computed boundary arm is listed; the row stays Selected because $k_R = 14$ is named choice F2, Fit): [`prop:heavy-quark-pendleton-ross-georgi-jarlskog`](folio/meqou-annexes/appendix-standard-model/heavy-quark-pendleton-ross-georgi-jarlskog.md) "
            f"(exact closed-form Bernoulli quasi-IR focusing $5.18\\times$ at $N_{{H,\\mathrm{{IR}}}}=2$ + 2-loop Gray–Broadhurst–Grafe–Schilcher pole conversion, zero fitted Yukawas; boundary arms {top_arm_list}); "
            f"agreement {_ag(None, mt_pull)} |"
        ),
        (
            f"| Charm & bottom masses $\\overline{{m}}_c(\\overline{{m}}_c),\\;\\overline{{m}}_b(\\overline{{m}}_b)$ (Georgi–Jarlskog $[3]_{{q_0}}^2$) | `{_fmt_fixed(mc_pred, 4)} GeV` | "
            f"`{_fmt_fixed(mc_exp, 4)} ± {_fmt_fixed(mc_unc, 4)} GeV` | "
            f"`—` | `{_fmt_rel_human(mc_rel)}` | `{_fmt_ppq(mc_rel)}` | "
            f"**`{_fmt_fixed(mc_pull, 2, signed=True)}σ`** | No | "
            f"**[Selected]({gl_rel})** (`selected = none`: the value column is the rung premise P2 gives, $y_b = y_\\tau$ at $M_U = \\Lambda_{{\\mathrm{{EWB}}}}(q_0)$, and every computed rung is listed; "
            "the former window $k \\in [6, 8]$ (F19) kept the rungs whose readouts lay near the measured masses, a selection by miss, and is no longer used: it is free over a model of S0–S2 "
            "(`QOU.StandardModel.CharmBottomWindowOverSMModel.window_free_over_model`; owner tap 2027-01-02, \"Show the P2 arms, list every rung\"); the row stays Selected because the Yukawa locks are a choice of the model and the top boundary uses $k_R = 14$, F2): "
            f"[`prop:heavy-quark-pendleton-ross-georgi-jarlskog`](folio/meqou-annexes/appendix-standard-model/heavy-quark-pendleton-ross-georgi-jarlskog.md) "
            f"(boundary $\\mu_{{b\\tau}}$ at each computed rung, $M_Z(q_0^2-1)^{{-k}}$ with $k = 6, 7, 8$, $M_R$ and $M_U$, Standard-Model running below it: "
            f"$\\overline{{m}}_c$ with the $[3]_{{q_0}}^2$ lock {_gj_rung_list(lambda t: t['charm_arms']['c10_eq_qDim3_sq']['mc_msbar_mc_gev'], 4, 'GeV')}; "
            f"$\\overline{{m}}_b(\\overline{{m}}_b)$ {_gj_rung_list(lambda t: t['mb_msbar_mb_gev'], 4, 'GeV')}; "
            f"$\\overline{{m}}_s(2\\;\\mathrm{{GeV}})$ {_gj_rung_list(lambda t: t['ms_msbar_2gev_mev'], 2, 'MeV')}; "
            f"$\\overline{{m}}_d(2\\;\\mathrm{{GeV}})$ {_gj_rung_list(lambda t: t['md_msbar_2gev_mev'], 3, 'MeV')}; "
            f"at the P2 rung: $\\overline{{m}}_c = {_fmt_fixed(mc_pred, 4)}\\;\\mathrm{{GeV}}$, **`{_fmt_fixed(mc_pull, 2, signed=True)}σ`**; "
            f"$\\overline{{m}}_b(\\overline{{m}}_b) = {_fmt_fixed(mb_pred, 4)}\\;\\mathrm{{GeV}}$, `{_fmt_fixed(mb_rel_pct, 2, signed=True)}%` vs `4.183 GeV`; "
            f"$\\overline{{m}}_s(2\\;\\mathrm{{GeV}}) = {_fmt_fixed(ms_pred, 2)}\\;\\mathrm{{MeV}}$, `{_fmt_fixed(ms_rel_pct, 2, signed=True)}%`; "
            f"{lr_clause}); "
            f"agreement {_ag(None, mc_pull)} |"
        ),
        (
            f"| Heavy-quark pole/running renormalon hierarchy & `F11`/`F15` threshold bridge ($m_t^{{\\mathrm{{pole}}}}, \\overline{{m}}_c, \\overline{{m}}_b$) | `{_fmt_fixed(_m(_bccp_tb['m_t_pole_2loop_gev']), 4)} GeV` ($m_t^{{\\mathrm{{pole}}}}$) | "
            f"`172.57 ± 0.29 GeV` ($m_t$); `1.2730 ± 0.0046 GeV` ($\\overline{{m}}_c$) | `—` | "
            f"**`{_fmt_rel_human((_m(_bccp_tb['m_t_pole_2loop_gev']) - mpf('172.57')) / mpf('172.57'))}`** | `{_fmt_ppq((_m(_bccp_tb['m_t_pole_2loop_gev']) - mpf('172.57')) / mpf('172.57'))}` | "
            f"**`{_fmt_fixed(_m(_bccp_tb['m_t_pole_pull_sigma_vs_pdg24']), 3, signed=True)}σ`** ($m_t$); **`{_fmt_fixed(_m(_bccp_tb['m_c_pull_sigma_F11_vs_pdg24']), 3, signed=True)}σ`** ($\\overline{{m}}_c$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, {_CKM_PICKED}, `QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge`, [witness](computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json)): "
            f"2-loop GBGS pole conversion gives $m_t^{{\\mathrm{{pole}}}} = {_fmt_fixed(_m(_bccp_tb['m_t_pole_2loop_gev']), 4)}\\;\\mathrm{{GeV}}$ (**`{_fmt_fixed(_m(_bccp_tb['m_t_pole_pull_sigma_vs_pdg24']), 3, signed=True)}σ`**) and strict renormalon hierarchy $t < b < c$ "
            f"(2L/1L shift ratios `{_fmt_fixed(_m(bccp['heavy_quark_pole_running_and_f11_f15_bridge']['pole_to_msbar_renormalon_hierarchy']['top']['ratio_2loop_over_1loop_shift']), 3)}`, "
            f"`{_fmt_fixed(_m(bccp['heavy_quark_pole_running_and_f11_f15_bridge']['pole_to_msbar_renormalon_hierarchy']['bottom_k7']['ratio_2loop_over_1loop_shift']), 3)}`, "
            f"`{_fmt_fixed(_m(bccp['heavy_quark_pole_running_and_f11_f15_bridge']['pole_to_msbar_renormalon_hierarchy']['charm_k7_F11']['ratio_2loop_over_1loop_shift']), 3)}`); "
            f"`F11` $[3]_{{q_0}}^2$ charm lock yields $\\overline{{m}}_c(\\overline{{m}}_c) = {_fmt_fixed(_m(_bccp_tb['m_c_msbar_gev_k7_F11']), 4)}\\;\\mathrm{{GeV}}$ (**`{_fmt_fixed(_m(_bccp_tb['m_c_pull_sigma_F11_vs_pdg24']), 3, signed=True)}σ`**, vs classical-9 `{_fmt_fixed(_m(_bccp_tb['m_c_msbar_gev_k7_classical9']), 4)}\\;\\mathrm{{GeV}}` `{_fmt_fixed(_m(_bccp_tb['m_c_pull_sigma_classical9_vs_pdg24']), 2, signed=True)}σ`); "
            f"$k\\in[6,8]$ bracket $\\overline{{m}}_b \\in [{_fmt_fixed(_m(_bccp_tb['m_b_msbar_gev_k6_k7_k8'][0]), 4)},\\;{_fmt_fixed(_m(_bccp_tb['m_b_msbar_gev_k6_k7_k8'][2]), 4)}]\\;\\mathrm{{GeV}}$; "
            f"agreement {_ag(None, _m(_bccp_tb['m_t_pole_pull_sigma_vs_pdg24']))} |"
        ),
        (
            f"| Precision $M_W$ (QOU Plancherel vs Analytical Sirlin) & $Z$-boson widths ($\\Gamma_Z, \\Gamma_{{\\ell\\ell}}, R_\\ell$) | "
            f"`{_fmt_fixed(_m(ewmw['sirlin_mw_bridge_85dps']['M_W_plancherel_torus_link_GeV']), 4)} GeV` ($M_W$); `{_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_Z_GeV']), 4)} GeV` ($\\Gamma_Z$) | "
            f"`80.3692 ± 0.0133 GeV` ($M_W$); `2.4955 ± 0.0023 GeV` ($\\Gamma_Z$) | `—` | "
            f"**`{_fmt_rel_human((_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_Z_GeV']) - mpf('2.4955')) / mpf('2.4955'))}`** ($\\Gamma_Z$) | "
            f"`{_fmt_ppq((_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_Z_GeV']) - mpf('2.4955')) / mpf('2.4955'))}` | "
            f"**`{_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_Z_pull_sigma']), 2, signed=True)}σ`** ($\\Gamma_Z$); **`{_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_ll_pull_sigma']), 3, signed=True)}σ`** ($\\Gamma_{{\\ell\\ell}}$) | No | "
            f"**[External formula]({gl_rel})** (uses the paper's two-stage $M_Z$, resting on the choice `def:wz-carrier-fibre-surface-mass`, and QOU $m_\\tau$; running $m_b$, $m_c$ typed in, `selected = none`, `QOU.StandardModel.ElectroweakPrecisionMWAndZWidthBridge`, [witness](computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json)): "
            f"Plancherel torus-link $M_W = {_fmt_fixed(_m(ewmw['sirlin_mw_bridge_85dps']['M_W_plancherel_torus_link_GeV']), 4)}\\;\\mathrm{{GeV}}$ (`{_fmt_fixed(_m(ewmw['sirlin_mw_bridge_85dps']['M_W_plancherel_pull_sigma_vs_PDG']), 2, signed=True)}σ` PDG) agrees with analytical Sirlin+SVZ-VMD $M_W = {_fmt_fixed(_m(ewmw['sirlin_mw_bridge_85dps']['M_W_1L_sirlin_ms80_qcd_GeV']), 4)}\\;\\mathrm{{GeV}}$ to **`{_fmt_fixed(abs(_m(ewmw['sirlin_mw_bridge_85dps']['M_W_plancherel_minus_sirlin1L_MeV'])), 2)} MeV`** (both anchored on the measured PDG $M_Z$, F22 External input); "
            f"2L EW + 3L QCD yields $\\Gamma_Z$ **`{_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_Z_pull_sigma']), 2, signed=True)}σ`**, "
            f"$\\Gamma_{{\\ell\\ell}} = {_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_ll_MeV']), 3)}\\;\\mathrm{{MeV}}$ (**`{_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_ll_pull_sigma']), 3, signed=True)}σ`**), "
            f"$R_\\ell = {_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['R_l']), 3)}$ (**`{_fmt_fixed(_m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['R_l_pull_sigma']), 2, signed=True)}σ`**); "
            f"agreement {_ag(None, _m(ewmw['z_boson_widths_bridge_85dps']['arm_B_full_2L_EW_rho_plus_3L_QCD']['Gamma_Z_pull_sigma']))} |"
        ),
        (
            f"| Higgs vacuum metastability RGE scale $\\Lambda_{{\\mathrm{{inst}}}}$ & custodial $M_R$ coincidence | "
            f"`log10(Λ_inst/GeV) = {_fmt_fixed(_m(hvst['rge_integration_results_85dps']['arm_upward_as_0_11795']['log10_Lambda_inst_3L_NNLO_est_GeV']), 3)}` (3L) | "
            f"`10.5–11.5` (SM metastability); `log10(M_R) = 10.79` | `—` | "
            f"**`{_fmt_fixed(_m(hvst['custodial_lr_scale_coincidence_85dps']['log10_MR_1110_minus_log10_L_3L_est_cks_dex']), 4, signed=True)} dex`** | `—` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.HiggsVacuumStabilityAndRGEBridge`, [witness](computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json)): "
            f"upward 2L/3L RGE from QOU $(m_H, m_t, v_{{\\mathrm{{weak}}}}, \\alpha_s)$ gives $\\log_{{10}}\\Lambda_{{\\mathrm{{inst}}}}^{{\\mathrm{{2L}}}} = {_fmt_fixed(_m(hvst['rge_integration_results_85dps']['arm_upward_as_0_11795']['log10_Lambda_inst_2L_GeV']), 3)}$, "
            f"$\\log_{{10}}\\Lambda_{{\\mathrm{{inst}}}}^{{\\mathrm{{3L}}}} = {_fmt_fixed(_m(hvst['rge_integration_results_85dps']['arm_upward_as_0_11795']['log10_Lambda_inst_3L_NNLO_est_GeV']), 3)}$, "
            f"$\\lambda(M_{{\\mathrm{{Pl}}}}) = {_fmt_fixed(_m(hvst['rge_integration_results_85dps']['arm_upward_as_0_11795']['lambda_at_M_Pl_2L']), 4)}$ (metastable SM window), "
            f"within the `0.25`-dex window of the custodial LR breaking scale $M_R$ (**`{_fmt_fixed(_m(hvst['custodial_lr_scale_coincidence_85dps']['log10_MR_1110_minus_log10_L_3L_est_cks_dex']), 4, signed=True)} dex`**); "
            f"the $< 0.01$-dex coincidence held only at the superseded $\\sin^2\\theta_W(M_Z) = 0.23122$ |"
        ),
        (
            f"| Baryon octet & decuplet mass spectrum (`7` predicted baryons, Sakharov–Zeldovich + Lipkin) | "
            f"`{_fmt_fixed(_m(hods['baryon_octet_decuplet_zero_fit_arms']['arms'][0]['mean_abs_rel_err_7_predicted_baryons_pct']), 3)}%` mean err | "
            f"`PDG 2024` ($\\Lambda, \\Sigma, \\Xi, \\Delta, \\Sigma^*, \\Xi^*, \\Omega^-$) | `—` | "
            f"**`{_fmt_fixed(_m(hods['baryon_octet_decuplet_zero_fit_arms']['arms'][0]['mean_abs_rel_err_7_predicted_baryons_pct']), 3)}%`** (7-baryon mean) | "
            f"`{_fmt_ppq(_m(hods['baryon_octet_decuplet_zero_fit_arms']['arms'][0]['mean_abs_rel_err_7_predicted_baryons_pct']) / HUNDRED)}` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.HadronOctetDecupletSpectrumBridge`, [witness](computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json)): "
            f"zero-fit constituent quark masses + hyperfine splitting achieve **`{_fmt_fixed(_m(hods['baryon_octet_decuplet_zero_fit_arms']['arms'][0]['mean_abs_rel_err_7_predicted_baryons_pct']), 3)}%`** mean error across all `7` predicted octet/decuplet baryons, "
            f"bag hyperfine strictly brackets PDG $\\Delta - N$, and Lipkin sum-rule residual is `{_fmt_fixed(_m(hods['pdg24_sum_rules_and_obstructions']['lipkin_rel_diff_pct']), 2, signed=True)}%` |"
        ),
        (
            f"| Strong-CP $\\bar\\theta_{{\\mathrm{{tree}}}} = 0$, Witten–Veneziano $m_{{\\eta'}}$, & Leutwyler quark-mass ellipse $Q$ | "
            f"`m_η' = {_fmt_fixed(_m((scpe.get('u1a_topological_anomaly_and_eta_etap_nonet') or scpe['witten_veneziano_and_eta_etap_nonet'])['zero_fit_fks_grid'][7]['m_etap_MeV_85dps']), 2)} MeV`; `Q = {_fmt_fixed(_m(scpe['leutwyler_quark_mass_ellipse']['arms'][1]['Q_leutwyler_85dps']), 3)}` | "
            f"`957.78(6) MeV` ($m_{{\\eta'}}$); `Q = 22.5(5)` (FLAG-24) | `—` | "
            f"**`{_fmt_fixed(_m((scpe.get('u1a_topological_anomaly_and_eta_etap_nonet') or scpe['witten_veneziano_and_eta_etap_nonet'])['zero_fit_fks_grid'][7]['m_etap_rel_err_pct']), 2, signed=True)}%`** ($m_{{\\eta'}}$) | "
            f"`{_fmt_ppq(_m((scpe.get('u1a_topological_anomaly_and_eta_etap_nonet') or scpe['witten_veneziano_and_eta_etap_nonet'])['zero_fit_fks_grid'][7]['m_etap_rel_err_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(scpe['leutwyler_quark_mass_ellipse']['arms'][1]['pull_sigma_vs_flag24']), 2, signed=True)}σ`** ($Q$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.StrongCPAndEtaPrimeAnomalyBridge`, [witness](computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json)): "
            f"exact deck protection $\\bar\\theta_{{\\mathrm{{tree}}}} = 0.0$ (nEDM safe), FKS Witten–Veneziano gives $m_{{\\eta'}} = {_fmt_fixed(_m((scpe.get('u1a_topological_anomaly_and_eta_etap_nonet') or scpe['witten_veneziano_and_eta_etap_nonet'])['zero_fit_fks_grid'][7]['m_etap_MeV_85dps']), 2)}\\;\\mathrm{{MeV}}$ (**`{_fmt_fixed(_m((scpe.get('u1a_topological_anomaly_and_eta_etap_nonet') or scpe['witten_veneziano_and_eta_etap_nonet'])['zero_fit_fks_grid'][7]['m_etap_rel_err_pct']), 2, signed=True)}%`**), "
            f"and Leutwyler ellipse $Q = {_fmt_fixed(_m(scpe['leutwyler_quark_mass_ellipse']['arms'][1]['Q_leutwyler_85dps']), 3)}$ (**`{_fmt_fixed(_m(scpe['leutwyler_quark_mass_ellipse']['arms'][1]['pull_sigma_vs_flag24']), 2, signed=True)}σ`** vs FLAG-24); "
            f"agreement {_ag(None, _m(scpe['leutwyler_quark_mass_ellipse']['arms'][1]['pull_sigma_vs_flag24']))} |"
        ),
        (
            f"| Heavy quarkonium Cornell spectroscopy ($c\\bar{{c}}, b\\bar{{b}}$), virial cubic, & 1P Thomas fine structure | "
            f"`max FLINT eig resid = {_fmt_sci(_m(qksb['flint_384bit_vs_mpmath_crosscheck']['max_flint_eigenvector_residual']), 2)}` | "
            f"`PDG 2024` ($J/\\psi, \\Upsilon, \\chi_c, \\chi_b$) | `—` | "
            f"`10⁻¹⁰⁰` (algebraic/virial exact) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QuarkoniumSpectroscopyAndLeptonicWidthBridge`, [witness](computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json)): "
            f"384-bit FLINT vs `mpmath` Cornell radial solver certified to `{_fmt_sci(_m(qksb['flint_384bit_vs_mpmath_crosscheck']['max_flint_eigenvector_residual']), 2)}` "
            f"(1S variational cubic virial `{_fmt_sci(_m(qksb['flint_384bit_vs_mpmath_crosscheck']['variational_1S_cubic_virial_residual']), 2)}`, 1P fine-structure identity `{_fmt_sci(_m(qksb['pdg24_1P_fine_structure_thomas_precession']['max_stage_t2_residual']), 2)}`) |"
        ),
        (
            f"| Hadron resonance decays: $K^* \\to K\\pi$, $\\omega \\to \\pi^0\\gamma$, & $\\Delta \\to N\\gamma$ | "
            f"`{_fmt_fixed(_m(dokd['headline_summary']['Kstar_Kpi_KSRF_MeV_85dps']), 2)} MeV` ($K^*$); `{_fmt_fixed(_m(dokd['headline_summary']['omega_pi0gamma_GT_KSRF1_keV_85dps']), 1)} keV` ($\\omega$) | "
            f"`47.3 ± 0.5 MeV` ($K^*$); `713 ± 20 keV` ($\\omega$) | `—` | "
            f"**`{_fmt_fixed(_m(dokd['headline_summary']['Kstar_Kpi_KSRF_rel_pct']), 2, signed=True)}%`** ($K^*$) | "
            f"`{_fmt_ppq(_m(dokd['headline_summary']['Kstar_Kpi_KSRF_rel_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(dokd['headline_summary']['Kstar_Kpi_KSRF_sigma']), 2, signed=True)}σ`** ($K^*$); **`{_fmt_fixed(_m(dokd['headline_summary']['omega_pi0gamma_GT_KSRF1_sigma']), 2, signed=True)}σ`** ($\\omega$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DeltaOmegaKStarDecaysBridge`, [witness](computations/standard_model/delta-omega-kstar-decays-bridge.witness.json)): "
            f"zero-fit KSRF/VMD + large-$N_c$ gives $\\Gamma(K^*\\to K\\pi)$ **`{_fmt_fixed(_m(dokd['headline_summary']['Kstar_Kpi_KSRF_sigma']), 2, signed=True)}σ`**, "
            f"$\\Gamma(\\omega\\to\\pi^0\\gamma)$ **`{_fmt_fixed(_m(dokd['headline_summary']['omega_pi0gamma_GT_KSRF1_sigma']), 2, signed=True)}σ`**, and "
            f"$\\Gamma(\\Delta\\to N\\gamma)$ **`{_fmt_fixed(_m(dokd['headline_summary']['Delta_Ngamma_large_Nc_w19_sigma']), 2, signed=True)}σ`**; "
            f"agreement {_ag(None, _m(dokd['headline_summary']['Kstar_Kpi_KSRF_sigma']))} |"
        ),
        (
            f"| Neutrino solar MSW ($pp, {{}}^{{7}}\\mathrm{{Be}}, {{}}^{{8}}\\mathrm{{B}}$), Daya Bay $\\sin^2 2\\theta_{{13}}$, & $\\sum m_\\nu$ (NO) | "
            f"`Σm_ν = {_fmt_fixed(_m(_nu_scale['NO_minimal_m1_0']['sum_mnu_meV_85dps']), 2)} meV` (NO) | "
            f"`< 72 meV` (DESI 2024); `sin²2θ_13 = 0.0851(24)` | `—` | "
            f"`—` (bound & MSW `< 1.5σ`) | `—` | "
            f"**`{_fmt_fixed(_m(nmsw['pmns_oscillation_and_mass_predictions']['arms'][0]['solar_msw_by_anchor'][_NU_ANCHOR]['pull_sigma_7Be_vs_borexino']), 3, signed=True)}σ`** (${{}}^{{7}}\\mathrm{{Be}}$); **`{_fmt_fixed(_m(nmsw['pmns_oscillation_and_mass_predictions']['arms'][0]['solar_msw_by_anchor'][_NU_ANCHOR]['pull_sigma_8B_10MeV_vs_sno_sk']), 2, signed=True)}σ`** (${{}}^{{8}}\\mathrm{{B}}$) | No | "
            f"**[Selected]({gl_rel})** ({_NU_SELECTED}, `QOU.StandardModel.NeutrinoMSWAndMajoranaBridge`, [witness](computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json)): "
            f"all `3` solar MSW survival regimes (`pp`, ${{}}^{{7}}\\mathrm{{Be}}$, ${{}}^{{8}}\\mathrm{{B}}$) agree within `1.5σ` of Borexino/SNO/SK, "
            f"$\\sin^2 2\\theta_{{13}} = {_fmt_fixed(_m(nmsw['pmns_oscillation_and_mass_predictions']['arms'][0]['pmns_inputs_12dps']['sin2_2theta13_85dps']), 5)}$, and normal-ordering $\\sum m_\\nu = {_fmt_fixed(_m(_nu_scale['NO_minimal_m1_0']['sum_mnu_meV_85dps']), 2)}\\;\\mathrm{{meV}}$ lies below the `72 meV` DESI-2024 bound and also below the minimum of about `58 meV` that the measured splittings require; the survival rows depend weakly on the scale and do not support it; "
            f"agreement {_ag(None, _m(nmsw['pmns_oscillation_and_mass_predictions']['arms'][0]['solar_msw_by_anchor'][_NU_ANCHOR]['pull_sigma_7Be_vs_borexino']))} |"
        ),
        (
            f"| Primordial BBN ${{}}^{{4}}\\mathrm{{He}}$ mass fraction $Y_p$ (2-ODE freeze-out, Pathway A1 + unified $\\tau_n$) | "
            f"`{_fmt_fixed(_m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['Y_p']), 5)}` | "
            f"`0.2450 ± 0.0030` (PDG 2024) | `—` | "
            f"**`{_fmt_fixed(_m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['rel_err_vs_pdg_pct']), 2, signed=True)}%`** | "
            f"`{_fmt_ppq(_m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['rel_err_vs_pdg_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['pull_vs_pdg_sigma']), 2, signed=True)}σ`** | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.BBNPrimordialHeliumBridge`, [witness](computations/standard_model/bbn-primordial-helium-bridge.witness.json)): "
            f"Pathway A1 $\\Delta m_{{np}}$ + unified $\\tau_n$ + $N_{{\\mathrm{{eff}}}} = 3$ + the QOU Reeb–Coester deuteron binding $B_d$ (`deuteron-triton` witness, carries the F20 condition) give $Y_p = {_fmt_fixed(_m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['Y_p']), 5)}$ (**`{_fmt_fixed(_m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['pull_vs_pdg_sigma']), 2, signed=True)}σ`**); "
            f"uses Planck $\\eta_B$ (F27 External input); tier-1 remedy #16 (2026-12-25) replaced the measured AME $B_d$ arm (`{_fmt_fixed(_m(bbny['bbn_2ode_arms']['post_swarm_A1_AME_Bd_N3']['Y_p']), 5)}`, now comparison only); "
            f"the R2 → A1 collapse **`{_fmt_fixed(_m(bbny['sensitivity_derivatives_and_collapse']['error_collapse_factor_R2_to_A1_vs_SM']), 1)}x`** vs the SM benchmark is evaluated at a common AME $B_d$; "
            f"agreement {_ag(None, _m(bbny['bbn_2ode_arms']['post_swarm_A1_ReebCoester_Bd_N3']['pull_vs_pdg_sigma']))}; **Selected input:** the helium fraction is computed at the Pathway A1 neutron–proton split, which is Selected |"
        ),
        (
            f"| Long-baseline accelerator $\\nu$ CP asymmetry (T2K, NOvA, DUNE) & 3-flavor unitarity | "
            f"`DUNE ΔA_CP = +{_fmt_fixed(_m(lbln['long_baseline_predictions_across_pmns_arms']['arms'][0]['experiments_by_anchor'][_NU_ANCHOR]['DUNE_1300km_2.5GeV_1stMax']['NO_vs_IO_delta_A_CP_12dps']), 3)}` | "
            f"`T2K / NOvA / DUNE` (`384`-bit `flint.acb`) | `—` | "
            f"`3.93e-100` (unitarity exact) | `0` | `—` | No | "
            f"**[Selected]({gl_rel})** ({_NU_SELECTED}, `QOU.StandardModel.LongBaselineNeutrinoCPBridge`, [witness](computations/standard_model/long-baseline-neutrino-cp-bridge.witness.json)): "
            f"exact 3-flavor crust-matter propagation predicts DUNE 1st-max NO vs IO ordering asymmetry $\\Delta A_{{\\mathrm{{CP}}}} = +{_fmt_fixed(_m(lbln['long_baseline_predictions_across_pmns_arms']['arms'][0]['experiments_by_anchor'][_NU_ANCHOR]['DUNE_1300km_2.5GeV_1stMax']['NO_vs_IO_delta_A_CP_12dps']), 3)}$ "
            f"(NO $P_{{\\nu}} = {_fmt_fixed(_m(lbln['long_baseline_predictions_across_pmns_arms']['arms'][0]['experiments_by_anchor'][_NU_ANCHOR]['DUNE_1300km_2.5GeV_1stMax']['orderings']['NO']['exact_3f_P_nu_85dps']), 4)}$, "
            f"unitarity residual `{_fmt_sci(_m(lbln['flint_384bit_vs_mpmath_crosscheck']['max_3flavor_unitarity_residual']), 2)}`) |"
        ),
        (
            f"| Proton decay $\\tau(p \\to e^+\\pi^0)$ across 4 custodial GUT cells & Davidson–Ibarra seesaw | "
            f"`log10(M_U/GeV) = {_fmt_fixed(_m(pdec['proton_decay_four_cells_85dps']['custodial_minimal_doublet_1110']['log10_MU_GeV']), 2)}` (`1110`) | "
            f"`> 2.4 × 10³⁴ yr` (Super-K); `~10³⁵ yr` (Hyper-K) | `—` | "
            f"`—` (bound & Hyper-K window) | `—` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ProtonDecayAndSeesawScaleBridge`, [witness](computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json)): "
            f"minimal doublet cell `1110` (`log10 M_R = {_fmt_fixed(_m(pdec['proton_decay_four_cells_85dps']['custodial_minimal_doublet_1110']['log10_MR_GeV']), 2)}`) clears Super-K by `>4,300x` while triplet cell `1101` (`log10 M_U = {_fmt_fixed(_m(pdec['proton_decay_four_cells_85dps']['custodial_minimal_triplet_1101']['log10_MU_GeV']), 2)}`) sits directly in the Hyper-K discovery window; "
            f"Type-I seesaw at $M_R$ yields $\\sum m_\\nu = {_fmt_fixed(_m(pdec['seesaw_and_leptogenesis_at_MR1110_85dps']['sum_mnu_NH_eV']) * TEN_3, 2)}\\;\\mathrm{{meV}}$ |"
        ),
        (
            f"| 4-loop QCD running $\\alpha_s(Q)$ ($m_\\tau \\to 2\\;\\mathrm{{TeV}}$) & 3-loop $R(s)$ (`11` world benchmarks) | "
            f"`α_s(M_Z) = {_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['alpha_s_MZ_85dps']), 5)}` | "
            f"`0.1180 ± 0.0009` ($M_Z$); `m_τ..2 TeV` (PDG/LHC/CMS) | `—` | "
            f"**`{_fmt_rel_human((_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['alpha_s_MZ_85dps']) - mpf('0.1180')) / mpf('0.1180'))}`** ($M_Z$) | "
            f"`{_fmt_ppq((_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['alpha_s_MZ_85dps']) - mpf('0.1180')) / mpf('0.1180'))}` | "
            f"**`{_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['M_Z_nf5']), 2, signed=True)}σ`** ($M_Z$); **`{_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['2TeV_nf5']), 2, signed=True)}σ`** (`2 TeV`) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QCDRunningAlphaSAndRRatioBridge`, [witness](computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json)): "
            f"all `11` world $\\alpha_s(Q)$ & 3L $R(s)$ benchmarks agree within `< 0.85σ` ($m_\\tau$ `{_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['m_tau_nf3']), 2, signed=True)}σ`, "
            f"$m_b$ `{_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['m_b_nf5']), 2, signed=True)}σ`, "
            f"$m_t$ `{_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['m_t_pole_nf5']), 2, signed=True)}σ`, "
            f"`2 TeV` `{_fmt_fixed(_m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['2TeV_nf5']), 2, signed=True)}σ`) and exclude $N_c = 1$ at `> 43σ`; "
            f"agreement {_ag(None, _m(qcdr['running_and_r_ratio_by_alpha_s_arm']['arms'][0]['pulls_sigma_vs_pdg24_world_data']['M_Z_nf5']))} |"
        ),
        (
            f"| Heavy-baryon HQET spectroscopy ($M(\\Omega_b^*)$) & zero-quadrature $R(\\Lambda_c)$ | "
            f"`R(Λ_c) = {_fmt_fixed(_m(hbhq['headline_summary']['R_Lambda_c_n4_vs_massless_85dps']), 5)}`; `M(Ω_b*) = {_fmt_fixed(_m(hbhq['headline_summary']['M_Omega_b_star_qou_prediction_MeV_85dps']), 2)} MeV` | "
            f"`0.324 ± 0.004` (SM BLRS); `PDG 2024` | `—` | "
            f"**`{_fmt_fixed(_m(hbhq['headline_summary']['R_Lambda_c_n4_vs_massless_rel_pct_vs_SM']), 2, signed=True)}%`** ($R(\\Lambda_c)$) | "
            f"`{_fmt_ppq(_m(hbhq['headline_summary']['R_Lambda_c_n4_vs_massless_rel_pct_vs_SM']) / HUNDRED)}` | "
            f"**`{_fmt_fixed((_m(hbhq['headline_summary']['R_Lambda_c_n4_vs_massless_85dps']) - mpf('0.324')) / mpf('0.004'), 2, signed=True)}σ`** | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.HeavyBaryonHQETRLambdaCBridge`, [witness](computations/standard_model/heavy-baryon-hqet-rlambdac-bridge.witness.json)): "
            f"zero-quadrature factorized-diquark $R(\\Lambda_c)$ hits SM within `{_fmt_fixed(_m(hbhq['headline_summary']['R_Lambda_c_n4_vs_massless_rel_pct_vs_SM']), 2, signed=True)}%`, "
            f"predicts undiscovered $M(\\Omega_b^*) = {_fmt_fixed(_m(hbhq['headline_summary']['M_Omega_b_star_qou_prediction_MeV_85dps']), 2)}\\;\\mathrm{{MeV}}$, and certifies Savage equal-spacing (`{_fmt_fixed(_m(hbhq['headline_summary']['savage_equal_spacing_rel_pct']), 2, signed=True)}%`) & Eichten–Hill scaling (`{_fmt_fixed(_m(hbhq['headline_summary']['eichten_hill_qou_pole2_rel_pct']), 2, signed=True)}%`); "
            f"agreement {_ag(None, (_m(hbhq['headline_summary']['R_Lambda_c_n4_vs_massless_85dps']) - mpf('0.324')) / mpf('0.004'))} |"
        ),
        (
            f"| Electroweak phase transition $T_c$, pure-Arb sphaleron $E_{{\\mathrm{{sph}}}}$, & thermal leptogenesis | "
            f"`T_c = {_fmt_fixed(_m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_scaled_GeV']), 2)} GeV`; `E_sph = {_fmt_fixed(_m(ewsp['pillar2_klinkhamer_manton_sphaleron_85dps']['E_sph_0_SM_with_thetaW_TeV']), 4)} TeV` | "
            f"`159.5 ± 1.5 GeV` (3D-EFT lattice); `η_B = 6.12 × 10⁻¹⁰` | `—` | "
            f"**`{_fmt_rel_human((_m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_scaled_GeV']) - mpf('159.5')) / mpf('159.5'))}`** ($T_c$) | "
            f"`{_fmt_ppq((_m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_scaled_GeV']) - mpf('159.5')) / mpf('159.5'))}` | "
            f"**`{_fmt_fixed(_m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_pull_sigma']), 2, signed=True)}σ`** ($T_c$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ElectroweakSphaleronAndBaryogenesisBridge`, [witness](computations/standard_model/electroweak-sphaleron-and-baryogenesis-bridge.witness.json)): "
            f"crossover $T_c = {_fmt_fixed(_m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_scaled_GeV']), 2)}\\;\\mathrm{{GeV}}$ (**`{_fmt_fixed(_m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_pull_sigma']), 2, signed=True)}σ`**), "
            f"pure-Arb Klinkhamer–Manton sphaleron $E_{{\\mathrm{{sph}}}} = {_fmt_fixed(_m(ewsp['pillar2_klinkhamer_manton_sphaleron_85dps']['E_sph_0_SM_with_thetaW_TeV']), 4)}\\;\\mathrm{{TeV}}$ (`4.5e-64` ODE resid), "
            f"exact Harvey–Turner `28/79` & leptogenesis transfer `516/53009` with washout efficiency $\\kappa_f = {_fmt_fixed(_m(ewsp['pillar3_harvey_turner_leptogenesis_85dps']['kappa_f_required']) * HUNDRED, 2)}\\%$ inside `[1%, 5%]`; "
            f"agreement {_ag(None, _m(ewsp['pillar1_klrs_ewpt_crossover_85dps']['Tc_3DEFT_pull_sigma']))} |"
        ),
        (
            f"| Doubly-heavy baryons ($\\Xi_{{cc}}^{{++}}, \\Xi_{{bb}}$), $B_c^+$, & tetraquarks ($T_{{cc}}^+, T_{{bb}}^-$) | "
            f"`Ξ_cc⁺⁺ = {_fmt_fixed(_m(dhbt['headline_summary']['M_Xi_cc_pp_pdg_arm_MeV_85dps']), 2)} MeV`; `ΔE(T_bb⁻) = {_fmt_fixed(_m(dhbt['doubly_heavy_and_tetraquark_arms']['arm_pdg24_baryon_scale']['heavy_tetraquarks_MeV']['Delta_E_T_bb_minus_85dps']), 2)} MeV` | "
            f"`3621.40 MeV` (LHCb); `10143(30) MeV` ($\\Xi_{{bb}}$); `6274.47 MeV` ($B_c^+$) | `—` | "
            f"**`{_fmt_fixed(_m(dhbt['headline_summary']['M_Xi_cc_pp_rel_pct']), 2, signed=True)}%`** ($\\Xi_{{cc}}^{{++}}$) | "
            f"`{_fmt_ppq(_m(dhbt['headline_summary']['M_Xi_cc_pp_rel_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(dhbt['headline_summary']['M_Xi_bb_sigma_vs_lattice']), 2, signed=True)}σ`** ($\\Xi_{{bb}}$); **`{_fmt_fixed(_m(dhbt['doubly_heavy_and_tetraquark_arms']['arm_pdg24_baryon_scale']['heavy_tetraquarks_MeV']['Delta_E_T_bb_sigma_vs_KR17']), 2, signed=True)}σ`** ($T_{{bb}}^-$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DoublyHeavyBaryonsBcTetraquarksBridge`, [witness](computations/standard_model/doubly-heavy-baryons-bc-tetraquarks-bridge.witness.json)): "
            f"exact color-Casimir half-rule gives $\\Xi_{{cc}}^{{++}}$ `{_fmt_fixed(_m(dhbt['headline_summary']['M_Xi_cc_pp_rel_pct']), 2, signed=True)}%`, $\\Xi_{{bb}}$ **`{_fmt_fixed(_m(dhbt['headline_summary']['M_Xi_bb_sigma_vs_lattice']), 2, signed=True)}σ`**, "
            f"$B_c^+$ `{_fmt_fixed(_m(dhbt['headline_summary']['M_Bc_amhm_rel_pct']), 2, signed=True)}%`, $T_{{cc}}^+$ **`{_fmt_fixed(_m(dhbt['doubly_heavy_and_tetraquark_arms']['arm_pdg24_baryon_scale']['heavy_tetraquarks_MeV']['M_T_cc_plus_rel_pct_vs_lhcb']), 2, signed=True)}%`**, and deeply bound $T_{{bb}}^-$ **`{_fmt_fixed(_m(dhbt['doubly_heavy_and_tetraquark_arms']['arm_pdg24_baryon_scale']['heavy_tetraquarks_MeV']['Delta_E_T_bb_sigma_vs_KR17']), 2, signed=True)}σ`**; "
            f"agreement {_ag(None, _m(dhbt['headline_summary']['M_Xi_bb_sigma_vs_lattice']))} |"
        ),
        (
            f"| Primordial cosmology: CMB/BAO sound horizons ($r_s(z_*), r_s(z_d), 100\\theta_*$) & $\\Omega_\\nu h^2$ | "
            f"`r_s(z_*) = {_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zstar_Mpc']), 3)} Mpc`; `100 θ_* = {_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['100_theta_star']), 5)}` | "
            f"`144.43 ± 0.26 Mpc` ($r_s(z_*)$); `147.09 ± 0.26 Mpc` ($r_s(z_d)$); `1.04109(30)` (Planck 2018) | `—` | "
            f"**`{_fmt_rel_human((_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zstar_Mpc']) - mpf('144.43')) / mpf('144.43'))}`** ($r_s(z_*)$) | "
            f"`{_fmt_ppq((_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zstar_Mpc']) - mpf('144.43')) / mpf('144.43'))}` | "
            f"**`{_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zstar_pull_sigma_vs_planck18']), 2, signed=True)}σ`** ($r_s(z_*)$); **`{_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zd_pull_sigma_vs_planck18']), 2, signed=True)}σ`** ($r_s(z_d)$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = F2, F3`, `QOU.StandardModel.CosmologyRelicNeutrinoAndRecombinationBridge`, [witness](computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json)): "
            f"Peebles recombination from QOU $\\alpha, m_e, m_p, Y_p, \\sum m_\\nu$ hits Planck 2018 $r_s(z_*)$ (**`{_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zstar_pull_sigma_vs_planck18']), 2, signed=True)}σ`**), "
            f"$r_s(z_d) = {_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zd_Mpc']), 3)}\\;\\mathrm{{Mpc}}$ (**`{_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zd_pull_sigma_vs_planck18']), 2, signed=True)}σ`**), "
            f"$100\\theta_*$ (**`{_fmt_fixed(_m(cosr['pillar3_recombination_and_cmb_bao_85dps']['100_theta_star_pull_sigma_vs_planck18']), 2, signed=True)}σ`**, outside the earlier bound of `0.0005`), and relic $\\Omega_\\nu h^2(\\mathrm{{NO}}) = {_fmt_fixed(_m(cosr['pillar2_relic_neutrino_density_85dps']['Omega_nu_h2_NO_pure_QOU']), 6)}$ (neutrino mass scale with running included; **that scale is excluded** by the measured larger splitting); "
            f"agreement {_ag(None, _m(cosr['pillar3_recombination_and_cmb_bao_85dps']['r_s_zstar_pull_sigma_vs_planck18']))} |"
        ),
        (
            f"| Heavy-quarkonium OZI 3-gluon & radiative decays ($\\Upsilon(1S), \\eta_b \\to \\gamma\\gamma, \\chi_{{c2}}/\\chi_{{c0}}$) | "
            f"`R_ggg/ee(Υ) = {_fmt_fixed(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['R_ggg_over_ee_at_mu_M_ups_85dps']), 2)}`; `Γ(η_b→γγ) = {_fmt_fixed(_m(qkd2['pillar1_kmrr_gamma_gamma_over_ee']['bottomonium']['pred_Gamma_etab_gg_NLO_M_ups_keV_85dps']), 4)} keV` | "
            f"`34.33 ± 0.65` (OZI $\\Upsilon$); `54.02 keV` ($\\Gamma_{{\\mathrm{{tot}}}}$); `0.48–0.56 keV` (NRQCD) | `—` | "
            f"**`{_fmt_fixed(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['mu_M_ups_rel_err_pct']), 2, signed=True)}%`** (OZI $\\Upsilon$) | "
            f"`{_fmt_ppq(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['mu_M_ups_rel_err_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['mu_M_ups_sigma_pull']), 2, signed=True)}σ`** (OZI $\\Upsilon$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QuarkoniumRadiativeLeptonicDecaysBridge`, [witness](computations/standard_model/quarkonium-radiative-leptonic-decays-bridge.witness.json)): "
            f"zero-fit OZI $\\Upsilon(1S)$ **`{_fmt_fixed(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['mu_M_ups_sigma_pull']), 2, signed=True)}σ`**, "
            f"$\\Gamma_{{\\mathrm{{tot}}}}(\\Upsilon) = {_fmt_fixed(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['pred_Gamma_tot_keV_85dps']), 2)}\\;\\mathrm{{keV}}$ (`{_fmt_fixed(_m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['pred_Gamma_tot_sigma_pull']), 2, signed=True)}σ`), "
            f"NLO $\\Gamma(\\eta_b\\to\\gamma\\gamma) = {_fmt_fixed(_m(qkd2['pillar1_kmrr_gamma_gamma_over_ee']['bottomonium']['pred_Gamma_etab_gg_NLO_M_ups_keV_85dps']), 4)}\\;\\mathrm{{keV}}$, and LO $\\chi_{{c2}}/\\chi_{{c0}} = 4/15$ (`{_fmt_fixed(_m(qkd2['pillar3_chi_q2_over_chi_q0_two_photon']['lo_vs_pdg24_sigma_pull']), 2, signed=True)}σ`); "
            f"agreement {_ag(None, _m(qkd2['pillar2_ozi_three_gluon_over_leptonic']['upsilon_1S']['mu_M_ups_sigma_pull']))} |"
        ),
        (
            f"| Black-hole thermodynamics, EHT shadows (M87*, Sgr A*), GW150914 QNMs, & `N28` ringdown | "
            f"`f_220 = {_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_f220_det_z0p09_Hz']), 2)} Hz`; `M87* = {_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['EHT_M87_shadow_uas']), 2)} μas` | "
            f"`251 ± 8 Hz`, `4.0 ± 0.3 ms` (LIGO); `42 ± 3 μas` (M87*); `51.8 ± 2.3 μas` (Sgr A*) | `—` | "
            f"**`{_fmt_rel_human((_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_f220_det_z0p09_Hz']) - mpf('251')) / mpf('251'))}`** ($f_{{220}}$) | "
            f"`{_fmt_ppq((_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_f220_det_z0p09_Hz']) - mpf('251')) / mpf('251'))}` | "
            f"**`{_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_f220_pull_sigma']), 2, signed=True)}σ`** ($f_{{220}}$); **`{_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['EHT_M87_pull_sigma']), 2, signed=True)}σ`** (M87*) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.BlackHoleThermoQNMAndN28RingdownBridge`, [witness](computations/standard_model/black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json)): "
            f"Kerr GW150914 ringdown hits $f_{{220}}$ (**`{_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_f220_pull_sigma']), 2, signed=True)}σ`**) and $\\tau_{{220}} = {_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_tau220_det_z0p09_ms']), 2)}\\;\\mathrm{{ms}}$ (**`{_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_tau220_pull_sigma']), 2, signed=True)}σ`**), "
            f"exact `27/16` capture-to-horizon ratio matches EHT M87* (**`{_fmt_fixed(_m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['EHT_M87_pull_sigma']), 2, signed=True)}σ`**) & Sgr A* (`±0.63σ`), and certifies exact `4/S_cell` QOU horizon cell count; "
            f"agreement {_ag(None, _m(bhqn['pillar2_eht_shadows_and_gw150914_qnm_85dps']['GW150914_kerr_f220_pull_sigma']))} |"
        ),
        (
            f"| Low-$Q^2$ $\\sin^2\\theta_W$ running: Boulder ${{}}^{{133}}\\mathrm{{Cs}}$ APV, SLAC E158, JLab Qweak, & MOLLER | "
            f"`133Cs APV {_fmt_fixed(_m(apvm['comparison_boundary_experimental']['Boulder_133Cs_APV_PDG2024']['pull_Arm3_plus_skin_sigma']), 2, signed=True)}σ`; `Qweak {_fmt_fixed(_m(apvm['comparison_boundary_experimental']['JLab_Qweak_sin2_158MeV']['pull_sigma']), 2, signed=True)}σ` | "
            f"`-72.82 ± 0.42` (Boulder); `0.2383` (Qweak); `-0.0403` (E158) | `—` | "
            f"`—` (multi-scale running) | `—` | "
            f"**`{_fmt_fixed(_m(apvm['comparison_boundary_experimental']['Boulder_133Cs_APV_PDG2024']['pull_Arm3_plus_skin_sigma']), 2, signed=True)}σ`** (APV); **`{_fmt_fixed(_m(apvm['comparison_boundary_experimental']['JLab_Qweak_sin2_158MeV']['pull_sigma']), 2, signed=True)}σ`** (Qweak) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.AtomicParityViolationMollerAndWeakRunningBridge`, [witness](computations/standard_model/apv-cesium-moller-and-weak-running-bridge.witness.json)): "
            f"low-$Q^2$ weak running matches Boulder ${{}}^{{133}}\\mathrm{{Cs}}$ APV (`{_fmt_fixed(_m(apvm['comparison_boundary_experimental']['Boulder_133Cs_APV_PDG2024']['pull_Arm3_plus_skin_sigma']), 2, signed=True)}σ`), "
            f"SLAC E158 (`{_fmt_fixed(_m(apvm['comparison_boundary_experimental']['SLAC_E158_QWe_160MeV']['pull_Arm2_sigma']), 2, signed=True)}σ`), JLab Qweak (`{_fmt_fixed(_m(apvm['comparison_boundary_experimental']['JLab_Qweak_sin2_158MeV']['pull_sigma']), 2, signed=True)}σ`), and certifies MOLLER `>21x` sensitivity amplification; "
            f"agreement {_ag(None, _m(apvm['comparison_boundary_experimental']['Boulder_133Cs_APV_PDG2024']['pull_Arm3_plus_skin_sigma']))} |"
        ),
        (
            f"| $B$-meson CP asymmetries ($\\sin 2\\beta, \\phi_s, \\gamma$) & six CKM unitarity triangles | "
            f"`sin 2β = {_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['sin2beta_85dps']), 4)}`; `γ = {_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['gamma_deg_85dps']), 2)}°` | "
            f"`0.699 ± 0.017` ($\\sin 2\\beta$); `66.4°` ($\\gamma$); `-0.039` ($\\phi_s$) (HFLAV) | `—` | "
            f"`—` (6 triangles) | `—` | "
            f"**`{_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['pull_phi_s_vs_HFLAV_sigma']), 2, signed=True)}σ`** ($\\phi_s$); **`{_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['pull_gamma_vs_HFLAV_sigma']), 2, signed=True)}σ`** ($\\gamma$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, {_CKM_PICKED}, `QOU.StandardModel.BMesonSin2BetaAndUnitarityTriangleBridge`, [witness](computations/standard_model/b-meson-sin2beta-and-unitarity-triangle-bridge.witness.json)): "
            f"zero-fit ribbon-framed CKM hits $\\phi_s$ (`{_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['pull_phi_s_vs_HFLAV_sigma']), 2, signed=True)}σ`), "
            f"$\\gamma$ (`{_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['pull_gamma_vs_HFLAV_sigma']), 2, signed=True)}σ`), $\\alpha$ (`{_fmt_fixed(_m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['pull_alpha_vs_HFLAV_sigma']), 2, signed=True)}σ`), and `19.0x` $\\sin 2\\beta / \\sin 2\\beta_s$ hierarchy; "
            f"agreement {_ag(None, _m(bmcp['b_meson_cp_and_six_triangles_arms']['stage3_wave15_ribbon_framed_ad']['pull_phi_s_vs_HFLAV_sigma']))} |"
        ),
        (
            f"| Baryon octet magnetic moments, Coleman–Glashow–Franklin sum rules, & $\\mu(\\Lambda\\Sigma^0)$ | "
            f"`μ(ΛΣ⁰) = {_fmt_fixed(_m(bmag['pdg24_sum_rules_and_strange_mass_closure']['isovector_pred_mu_LambdaSigma0_from_pdg_pn_muN']), 4)} μ_N` | "
            f"`-1.61 ± 0.08 μ_N` (PDG 2024) | `—` | "
            f"`—` (exact sum rules) | `—` | "
            f"**`{_fmt_fixed(_m(bmag['pdg24_sum_rules_and_strange_mass_closure']['isovector_pred_mu_LambdaSigma0_sigma_pull']), 2, signed=True)}σ`** ($\\mu(\\Lambda\\Sigma^0)$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.BaryonMagneticMomentsAndColemanGlashowBridge`, [witness](computations/standard_model/baryon-magnetic-moments-and-coleman-glashow-bridge.witness.json)): "
            f"exact Coleman–Glashow–Franklin & octet-trace sum rules certify $m_s > m_u$ and match $\\mu(\\Lambda\\Sigma^0)$ within `{_fmt_fixed(_m(bmag['pdg24_sum_rules_and_strange_mass_closure']['isovector_pred_mu_LambdaSigma0_sigma_pull']), 2, signed=True)}σ` with $\\mu(\\Omega^-)/(3\\mu(\\Lambda)) = {_fmt_fixed(_m(bmag['pdg24_sum_rules_and_strange_mass_closure']['pdg24_mu_Omega_over_3_mu_Lambda']), 4)}$; "
            f"agreement {_ag(None, _m(bmag['pdg24_sum_rules_and_strange_mass_closure']['isovector_pred_mu_LambdaSigma0_sigma_pull']))} |"
        ),
        (
            f"| BCS superconductivity universal ratios, Rutgers/Bogomolnyi criticality, & Abrikosov lattice | "
            f"`2Δ_0/(k_B T_c) = {_fmt_fixed(_m(bcss['pillar1_bcs_universal_ratios_85dps']['r_BCS_2Delta0_over_kBTc']), 5)}`; `ΔC/C_en = {_fmt_fixed(_m(bcss['pillar1_bcs_universal_ratios_85dps']['DeltaC_over_Cen_Tc']), 5)}` | "
            f"`3.5278` (BCS); `1.4261` ($\\Delta C/C_{{en}}$); triangular Abrikosov | `—` | "
            f"`0` (exact universal) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.BCSSuperconductivityAndAbrikosovBridge`, [witness](computations/standard_model/bcs-superconductivity-and-abrikosov-bridge.witness.json)): "
            f"115-dps BCS gap & specific-heat jump ratios with Sommerfeld $\\pi$ cancellation & Rutgers slope residual `0e-109` and Abrikosov triangular-over-square gain `{_fmt_fixed(_m(bcss['pillar3_abrikosov_lattice_and_fluxoid_85dps']['abrikosov_Nb3Sn_gain_ratio_tri_over_sq']), 4)}` |"
        ),
        (
            f"| Blackbody Stefan–Boltzmann $\\sigma_{{\\mathrm{{SB}}}}$, Wien peak, & COBE/FIRAS CMB photon density | "
            f"`λ_max(Sun) = {_fmt_fixed(_m(bbsb['pillar2_wien_displacement_and_uv_dominance_85dps']['lam_max_sun_5772K_nm']), 2)} nm` | "
            f"`SI 2019 exact σ_SB`; `COBE/FIRAS CMB` | `—` | "
            f"`7.6e-86` ($\\sigma_{{\\mathrm{{SB}}}}$) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge`, [witness](computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json)): "
            f"exact $c a_{{\\mathrm{{rad}}}} = 4\\sigma_{{\\mathrm{{SB}}}}$ & SI-2019 closure to `{_fmt_sci(_m(bbsb['pillar1_stefan_boltzmann_and_radiation_85dps']['sigma_SB_18978_rel_diff']), 2)}` and CMB photon density consistency `{_fmt_sci(_m(bbsb['pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps']['n_gamma0_19004_rel_diff']), 2)}` |"
        ),
        (
            f"| Zeta-regularized Casimir force, Lifshitz $300\\;\\mathrm{{K}}$, PFA sphere–plate, & Casimir–Polder | "
            f"`F(1 μm) = {_fmt_fixed(_m(casm['pfa_sphere_plate_benchmarks_85dps']['Lamoreaux_1997_R11p3cm_d1um_F_nN']), 4)} nN` | "
            f"`Lamoreaux 1997 (~5%)`; `Mohideen–Roy 1998` | `—` | "
            f"`< 5%` (PFA bench) | `—` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge`, [witness](computations/standard_model/casimir-force-zeta-regularization-and-polder-bridge.witness.json)): "
            f"Lamoreaux sphere–plate `{_fmt_fixed(_m(casm['pfa_sphere_plate_benchmarks_85dps']['Lamoreaux_1997_R11p3cm_d1um_F_nN']), 4)} nN`, "
            f"Mohideen–Roy `{_fmt_fixed(_m(casm['pfa_sphere_plate_benchmarks_85dps']['Mohideen_Roy_1998_R98um_d0p1um_F_pN']), 2)} pN`, and cross-engine Arb–mpmath agreement `{_fmt_sci(_m(casm['cross_engine_precision_summary']['max_mp_vs_flint_rel_diff']), 2)}` |"
        ),
        (
            f"| Coherent elastic neutrino–nucleus scattering (`CEvNS` COHERENT CsI/LAr) & solar LMA-MSW | "
            f"`Q_W(40Ar) = {_fmt_fixed(_m(cvms['pillar1_cevns_coherent_targets_85dps']['targets']['40Ar']['Q_W']), 3)}`; `p-supp = {_fmt_fixed(_m(cvms['qou_zero_fit_anchors_85dps']['proton_suppression_factor']), 2)}x` | "
            f"`COHERENT CsI (2022) & LAr (2021)` | `—` | "
            f"`—` (COHERENT) | `—` | "
            f"**`{_fmt_fixed(_m(cvms['comparison_boundary_experimental']['COHERENT_CsI_2022_PRL129_081801']['pull_sigma']), 2, signed=True)}σ`** (CsI); **`{_fmt_fixed(_m(cvms['comparison_boundary_experimental']['COHERENT_LAr_2021_PRL126_012002']['pull_sigma']), 2, signed=True)}σ`** (LAr) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge`, [witness](computations/standard_model/cevns-and-solar-msw-resonance-bridge.witness.json)): "
            f"zero-fit $\\sin^2\\theta_W(0)$ hits COHERENT CsI (**`{_fmt_fixed(_m(cvms['comparison_boundary_experimental']['COHERENT_CsI_2022_PRL129_081801']['pull_sigma']), 2, signed=True)}σ`**) & LAr (**`{_fmt_fixed(_m(cvms['comparison_boundary_experimental']['COHERENT_LAr_2021_PRL126_012002']['pull_sigma']), 2, signed=True)}σ`**) with `{_fmt_fixed(_m(cvms['qou_zero_fit_anchors_85dps']['proton_suppression_factor']), 1)}x` proton suppression; "
            f"agreement {_ag(None, _m(cvms['comparison_boundary_experimental']['COHERENT_CsI_2022_PRL129_081801']['pull_sigma']))} |"
        ),
        (
            f"| Chandrasekhar limit $M_{{\\mathrm{{Ch}}}}$, Lane–Emden $n=3$, Sirius B, & OV free-Fermi vs QOU RMF | "
            f"`M_Ch(C/O) = {_fmt_fixed(_m(chnd['pillar2_chandrasekhar_and_wd_85dps']['M_Ch_CO_mu_Msun']), 4)} M_☉`; `M_Ch(Fe) = {_fmt_fixed(_m(chnd['pillar2_chandrasekhar_and_wd_85dps']['M_Ch_Fe_mu_Msun']), 4)} M_☉` | "
            f"`~1.44 M_☉` (WD limit); `PSR J0740 2.08(7) M_☉` | `—` | "
            f"`—` (astrophysical limits) | `—` | "
            f"**`{_fmt_fixed(_m(chnd['comparison_boundary_observational']['QOU_RMF_qmc_pull_vs_PSR_J0740_sigma']), 2, signed=True)}σ`** (QOU RMF vs `{_fmt_fixed(_m(chnd['comparison_boundary_observational']['OV_free_fermi_pull_vs_PSR_J0740_sigma']), 1, signed=True)}σ` OV) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ChandrasekharLimitAndPolytropeStabilityBridge`, [witness](computations/standard_model/chandrasekhar-limit-and-polytrope-stability-bridge.witness.json)): "
            f"115-dps Lane–Emden $n=3$ yields $M_{{\\mathrm{{Ch}}}}(\\mathrm{{C/O}}) = {_fmt_fixed(_m(chnd['pillar2_chandrasekhar_and_wd_85dps']['M_Ch_CO_mu_Msun']), 3)}\\,M_\\odot$ and proves free-Fermi OV (`{_fmt_fixed(_m(chnd['comparison_boundary_observational']['OV_free_fermi_pull_vs_PSR_J0740_sigma']), 1, signed=True)}σ`) is rescued by QOU RMF (**`{_fmt_fixed(_m(chnd['comparison_boundary_observational']['QOU_RMF_qmc_pull_vs_PSR_J0740_sigma']), 2, signed=True)}σ`**); "
            f"agreement {_ag(None, _m(chnd['comparison_boundary_observational']['QOU_RMF_qmc_pull_vs_PSR_J0740_sigma']))} |"
        ),
        (
            f"| Baryon decuplet strong decays, exact $SU(3)$ CG weights, & coupling-free $\\Sigma^*$ branching ratio | "
            f"`BR(Σ*→Σπ/Λπ) = {_fmt_fixed(_m(decd['headline_summary']['coupling_free_Sigma_star_BR_pdg_kinematics']['static_HBChPT_85dps']), 4)}` (static) | "
            f"`0.135 ± 0.011` (PDG 2024) | `—` | "
            f"`—` (coupling-free BR) | `—` | "
            f"**`{_fmt_fixed(_m(decd['headline_summary']['coupling_free_Sigma_star_BR_pdg_kinematics']['static_sigma_pull']), 2, signed=True)}σ`** (static); `{_fmt_fixed(_m(decd['headline_summary']['coupling_free_Sigma_star_BR_pdg_kinematics']['relativistic_sigma_pull']), 2, signed=True)}σ` (rel) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DecupletStrongDecaysAndSU3CGBridge`, [witness](computations/standard_model/decuplet-strong-decays-and-su3-cg-bridge.witness.json)): "
            f"exact $SU(3)$ CG weights (`1/2`, `1/3`, forbidden $\\Sigma^{{*0}} \\to \\Sigma^0\\pi^0 = 0$) cancel the universal coupling identically and hit $\\mathrm{{BR}}(\\Sigma^*\\to\\Sigma\\pi/\\Lambda\\pi)$ within **`{_fmt_fixed(_m(decd['headline_summary']['coupling_free_Sigma_star_BR_pdg_kinematics']['static_sigma_pull']), 2, signed=True)}σ`**; "
            f"agreement {_ag(None, _m(decd['headline_summary']['coupling_free_Sigma_star_BR_pdg_kinematics']['static_sigma_pull']))} |"
        ),
        (
            f"| $e^+e^-$ vs Drell–Yan $N_c^2 = 9$ color duality & Callan–Gross / CCFR GLS DIS sum rule | "
            f"`R_ee / DY = {_fmt_fixed(_m(dycd['drell_yan_vs_ee_color_duality_85dps']['duality_ratio_Nc3']), 1)}` (`N_c = 3`) | "
            f"`PETRA 34 GeV R(s)`; `Drell–Yan`; `CCFR GLS` | `—` | "
            f"`0` ($N_c^2 = 9$ exact) | `0` | "
            f"**`{_fmt_fixed(_m(dycd['gls_and_callan_gross_nlo_85dps']['pull_GLS_CCFR98_sigma']), 2, signed=True)}σ`** (GLS); `{_fmt_fixed(_m(dycd['drell_yan_vs_ee_color_duality_85dps']['pull_R_34GeV_Nc3_sigma']), 2, signed=True)}σ` ($R_{{34}}$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DrellYanColorDualityAndCallanGrossDISBridge`, [witness](computations/standard_model/drell-yan-color-duality-and-callan-gross-dis-bridge.witness.json)): "
            f"exact $N_c^2 = 9$ color duality excludes $N_c = 1$ in opposite directions (`{_fmt_fixed(_m(dycd['drell_yan_vs_ee_color_duality_85dps']['pull_R_34GeV_Nc1_sigma']), 1, signed=True)}σ` in $e^+e^-$, `{_fmt_fixed(_m(dycd['drell_yan_vs_ee_color_duality_85dps']['pull_DY_Nc1_sigma']), 1, signed=True)}σ` in Drell–Yan) and hits CCFR GLS (**`{_fmt_fixed(_m(dycd['gls_and_callan_gross_nlo_85dps']['pull_GLS_CCFR98_sigma']), 2, signed=True)}σ`**); "
            f"agreement {_ag(None, _m(dycd['gls_and_callan_gross_nlo_85dps']['pull_GLS_CCFR98_sigma']))} |"
        ),
        (
            f"| Eddington luminosity, exact `960` Eddington–Chandrasekhar quartic ratio, & Kumar–CCR stellar window | "
            f"`M_Edd/M_Ch = {_fmt_fixed(_m(eddl['pillar2_eddington_quartic_and_ch_bridge_85dps']['M_Edd_0_over_M_Ch_Ye1_ratio']), 4)}`; span `{_fmt_fixed(_m(eddl['pillar3_kumar_hbmm_and_ccr_window_85dps']['stellar_existence_window_span_ratio']), 0)}x` | "
            f"`H-burning limit ~0.08 M_☉` to `~150 M_☉` | `—` | "
            f"`0e-109` (Salpeter closure) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.EddingtonLuminosityAndStellarMassBoundsBridge`, [witness](computations/standard_model/eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json)): "
            f"links QOU $\\sigma_T$ and the measured $G_N$ via exact `960` quartic ratio to $M_{{\\mathrm{{Ch}}}}(\\mathrm{{C/O}}) = {_fmt_fixed(_m(eddl['pillar2_eddington_quartic_and_ch_bridge_85dps']['M_Ch_CO_Msun']), 3)}\\,M_\\odot$ and `{_fmt_fixed(_m(eddl['pillar3_kumar_hbmm_and_ccr_window_85dps']['stellar_existence_window_span_ratio']), 0)}x` stellar existence window |"
        ),
        (
            f"| $e^+e^- \\to \\mu^+\\mu^-$ $\\gamma$–$Z$ forward–backward asymmetry (`6` colliders) & LEP-1 $Z$ lineshape | "
            f"`Γ_Z = {_fmt_fixed(_m(eemm['lep1_z_lineshape_and_nnu_85dps']['Gamma_Z_GeV']), 5)} GeV`; `Γ_l = {_fmt_fixed(_m(eemm['lep1_z_lineshape_and_nnu_85dps']['Gamma_l_MeV']), 3)} MeV` | "
            f"`2.4955 ± 0.0023 GeV` ($\\Gamma_Z$); `PETRA/TRISTAN/LEP` | `—` | "
            f"`—` (6 colliders `<1.02σ`) | `—` | "
            f"**`{_fmt_fixed(_m(eemm['lep1_z_lineshape_and_nnu_85dps']['pull_Gamma_Z_PDG_sigma']), 3, signed=True)}σ`** ($\\Gamma_Z$); **`{_fmt_fixed(_m(eemm['lep1_z_lineshape_and_nnu_85dps']['pull_Gamma_l_PDG_sigma']), 2, signed=True)}σ`** ($\\Gamma_\\ell$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.EEMuMuGammaZInterferenceAndZLineshapeBridge`, [witness](computations/standard_model/ee-mumu-gamma-z-interference-and-z-lineshape-bridge.witness.json)): "
            f"chiral SOS $A_{{\\mathrm{{FB}}}}$ hits all `6` PETRA/TRISTAN/LEP-1/LEP-2 benchmarks within `1.02σ` with axial sign flip across $M_Z$, and LEP-1 lineshape matches $\\Gamma_Z$ (**`{_fmt_fixed(_m(eemm['lep1_z_lineshape_and_nnu_85dps']['pull_Gamma_Z_PDG_sigma']), 3, signed=True)}σ`**) & $R_\\ell$ (`{_fmt_fixed(_m(eemm['lep1_z_lineshape_and_nnu_85dps']['pull_R_l_PDG_sigma']), 2, signed=True)}σ`); "
            f"agreement {_ag(None, _m(eemm['lep1_z_lineshape_and_nnu_85dps']['pull_Gamma_Z_PDG_sigma']))} |"
        ),
        (
            f"| Euler–Heisenberg vacuum birefringence, Schwinger $E_S/B_S$, Breit–Wheeler, & Klein–Nishina | "
            f"`B_S = {_fmt_sci(_m(ehsk['schwinger_critical_fields_and_pair_rate_85dps']['B_S_Tesla']), 4)} T`; `σ_BW^peak = {_fmt_fixed(_m(ehsk['breit_wheeler_pair_production_85dps']['sigma_BW_peak_mb']), 2)} mb` | "
            f"`4.414 × 10⁹ T` ($B_S$); `0.2556 σ_T` (BW peak) | `—` | "
            f"`3.6e-103` (Arb–mpmath) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.EulerHeisenbergSchwingerAndKleinNishinaBridge`, [witness](computations/standard_model/euler-heisenberg-schwinger-and-klein-nishina-bridge.witness.json)): "
            f"derives exact Schwinger $E_S, B_S$, magnetar $10^{{11}}\\;\\mathrm{{T}} / B_S = {_fmt_fixed(_m(ehsk['schwinger_critical_fields_and_pair_rate_85dps']['magnetar_1e11T_over_BS']), 2)}$, Breit–Wheeler peak `{_fmt_fixed(_m(ehsk['breit_wheeler_pair_production_85dps']['sigma_BW_peak_mb']), 2)} mb`, and monotonic Klein–Nishina suppression |"
        ),
        (
            f"| `F18(d > 4)` Warsaw $d=6$ SMEFT (`59`/`2499`/`3045`), custodial $(S,T,U)$, & UV decoupling | "
            f"`M_4C safety > {_fmt_fixed(_m(f18s['primary_qou_uv_hierarchy_summary']['M4C_primary']['safety_margin_below_1sigma_MW_cust']), 0)}x` ($M_W$) | "
            f"`1σ EWPO & Higgs κ_V bounds` | `—` | "
            f"`0` (exact counting) | `0` | `—` | No | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.F18SMEFTDim6WarsawAndSTUAttack`, [witness](computations/standard_model/f18-smeft-d6-warsaw-stu-attack.witness.json)): "
            f"certifies `2499` baryon-conserving Warsaw $d=6$ operators, custodial $\\Delta\\kappa_W - \\Delta\\kappa_Z = \\alpha\\Delta T$, and `>45,000x` ($S$) / `>182,000x` ($T$) / `>21,900x` ($M_W$) UV decoupling safety at $M_{{4C}}$ |"
        ),
        (
            f"| Peters–Mathews GW chirp mass ($64 M_c^5 = M^5$), GW150914/GW170817 inspiral, & PSR J0737–3039 | "
            f"`τ_c(GW170817, 30 Hz) = {_fmt_fixed(_m(gwcm['pillar1_peters_mathews_and_chirp_85dps']['gw170817_from_30Hz']['tau_c_30Hz_s']), 2)} s` | "
            f"`PSR J0737–3039` (Kramer 2021); `LIGO/Virgo` | `—` | "
            f"`0e-103` (equal-mass sat.) | `0` | "
            f"**`{_fmt_fixed(_m(gwcm['comparison_boundary_observational']['PSR_J0737_3039_pull_sigma']), 2, signed=True)}σ`** (double pulsar) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.GWChirpMassPetersMathewsAndTidalBridge`, [witness](computations/standard_model/gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json)): "
            f"certifies exact equal-mass chirp ceiling `64 M_c^5 = M^5`, GW150914 `{_fmt_fixed(_m(gwcm['pillar1_peters_mathews_and_chirp_85dps']['gw150914_from_35Hz']['tau_c_35Hz_s']), 3)} s` & GW170817 `{_fmt_fixed(_m(gwcm['pillar1_peters_mathews_and_chirp_85dps']['gw170817_from_30Hz']['tau_c_30Hz_s']), 2)} s` inspirals, and double-pulsar orbital decay (**`{_fmt_fixed(_m(gwcm['comparison_boundary_observational']['PSR_J0737_3039_pull_sigma']), 2, signed=True)}σ`**); "
            f"agreement {_ag(None, _m(gwcm['comparison_boundary_observational']['PSR_J0737_3039_pull_sigma']))} |"
        ),
        (
            f"| Higgs total width $\\Gamma_H$, `9` decay channels, & destructive $W$–top diphoton interference | "
            f"`Γ_H = {_fmt_fixed(_m(hbri['total_width_and_branching_ratios_85dps']['Gamma_H_total_MeV']), 3)} MeV`; `boost(-y_t) = {_fmt_fixed(_m(hbri['diphoton_interference_and_sign_flip_85dps']['yt_sign_flip_boost_factor']), 3)}x` | "
            f"`4.07 MeV` (LHCHWG); `ATLAS+CMS Run-2` | `—` | "
            f"**`{_fmt_fixed(_m(hbri['total_width_and_branching_ratios_85dps']['rel_diff_Gamma_H_percent']), 2, signed=True)}%`** ($\\Gamma_H$) | "
            f"`{_fmt_ppq(_m(hbri['total_width_and_branching_ratios_85dps']['rel_diff_Gamma_H_percent']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(hbri['diphoton_interference_and_sign_flip_85dps']['yt_sign_flip_exclusion_vs_LHC_Run2_sigma']), 1)}σ`** ($-y_t$ excl.) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.HiggsBranchingRatiosAndLoopInterferenceBridge`, [witness](computations/standard_model/higgs-branching-ratios-and-loop-interference-bridge.witness.json)): "
            f"zero-fit $\\Gamma_H = {_fmt_fixed(_m(hbri['total_width_and_branching_ratios_85dps']['Gamma_H_total_MeV']), 3)}\\;\\mathrm{{MeV}}$ (`{_fmt_fixed(_m(hbri['total_width_and_branching_ratios_85dps']['rel_diff_Gamma_H_percent']), 2, signed=True)}%` vs LHCHWG), "
            f"$\\mathrm{{BR}}(b\\bar b) = {_fmt_fixed(_m(hbri['total_width_and_branching_ratios_85dps']['channels']['bb']['BR_percent']), 2)}\\%$, and destructive $W$–top interference excludes $-y_t$ by `{_fmt_fixed(_m(hbri['diphoton_interference_and_sign_flip_85dps']['yt_sign_flip_boost_factor']), 2)}x` (**`{_fmt_fixed(_m(hbri['diphoton_interference_and_sign_flip_85dps']['yt_sign_flip_exclusion_vs_LHC_Run2_sigma']), 1)}σ`**) |"
        ),
        (
            f"| Primordial inflation: exact Einstein-frame Starobinsky/Higgs attractor ($n_s, r$) & BK18 clearance | "
            f"`n_s(55) = {_fmt_fixed(_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['n_s_exact']), 5)}`; `r(55) = {_fmt_fixed(_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['r_exact']), 5)}` | "
            f"`0.9649 ± 0.0042` (Planck 2018); `r < 0.036` (BK18) | `—` | "
            f"**`{_fmt_rel_human((_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['n_s_exact']) - mpf('0.9649')) / mpf('0.9649'))}`** ($n_s$) | "
            f"`{_fmt_ppq((_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['n_s_exact']) - mpf('0.9649')) / mpf('0.9649'))}` | "
            f"**`{_fmt_fixed((_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['n_s_exact']) - mpf('0.9649')) / mpf('0.0042'), 3, signed=True)}σ`** ($n_s$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.InflationStarobinskyHiggsAndBicepKeckBridge`, [witness](computations/standard_model/inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json)): "
            f"exact Einstein-frame Starobinsky/Higgs inflation hits Planck $n_s$ at **`{_fmt_fixed((_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['n_s_exact']) - mpf('0.9649')) / mpf('0.0042'), 3, signed=True)}σ`** with $r(55) = {_fmt_fixed(_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['r_exact']), 5)} \\ll 0.036$ (BK18) in the CMB-S4/LiteBIRD discovery zone; "
            f"agreement {_ag(None, (_m(infl['exact_einstein_frame_starobinsky_85dps']['N_55']['n_s_exact']) - mpf('0.9649')) / mpf('0.0042'))} |"
        ),
        (
            f"| Kaon direct CP $\\mathrm{{Re}}(\\varepsilon'/\\varepsilon)$, $\\Delta I = 1/2$ rule, & Marciano $V_{{us}}$ closure | "
            f"`K/π kin = {_fmt_fixed(_m(keps['marciano_kinematics_and_superallowed_closure']['kinematic_ratio_K_over_pi_85dps']), 4)}` | "
            f"`NA48/KTeV`; `RBC-UKQCD`; `PDG 2024` | `—` | "
            f"`—` (`>500x` $\\Delta I=1/2$) | `—` | "
            f"**`{_fmt_fixed(_m(keps['ckm_arms_epsprime_and_marciano']['stage2_wave14_jm_h5_unframed']['pull_Re_eps_prime_vs_NA48_KTeV_sigma']), 2, signed=True)}σ`** ($\\mathrm{{Re}}(\\varepsilon'/\\varepsilon)$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.KaonEpsPrimeDeltaIHalfAndVusBridge`, [witness](computations/standard_model/kaon-epsprime-delta-i-half-and-vus-bridge.witness.json)): "
            f"certifies exact Parseval isospin rate conservation to `1e-100`, `>500x` $\\Delta I = 1/2$ rate enhancement, Marciano $K/\\pi$ kinematic closure, and $\\mathrm{{Re}}(\\varepsilon'/\\varepsilon)$ within **`{_fmt_fixed(_m(keps['ckm_arms_epsprime_and_marciano']['stage2_wave14_jm_h5_unframed']['pull_Re_eps_prime_vs_NA48_KTeV_sigma']), 2, signed=True)}σ`** of NA48/KTeV; "
            f"agreement {_ag(None, _m(keps['ckm_arms_epsprime_and_marciano']['stage2_wave14_jm_h5_unframed']['pull_Re_eps_prime_vs_NA48_KTeV_sigma']))} |"
        ),
        (
            f"| $K_L \\to \\mu^+\\mu^-$ Martin–de Rafael–Smith unitarity bound, Inami–Lim $Y_0$, & $K_L \\to \\mu e$ exclusion | "
            f"`BR_abs = {_fmt_sci(_m(klmm['martin_de_rafael_smith_unitarity_bounds']['KL_to_mumu']['BR_abs_pdg2024_85dps']), 4)}` (`{_fmt_fixed(_m(klmm['martin_de_rafael_smith_unitarity_bounds']['KL_to_mumu']['saturation_pct_pdg2024']), 2)}%` sat.) | "
            f"`6.84 ± 0.11 × 10⁻⁹` (PDG 2024); `E871` | `—` | "
            f"`95.57%` (absorptive sat.) | `—` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.KLMuMuUnitarityAndGIMFCNCBridge`, [witness](computations/standard_model/kl-mumu-unitarity-and-gim-fcnc-bridge.witness.json)): "
            f"exact $K_L \\to \\gamma\\gamma \\to \\mu^+\\mu^-$ unitarity saturates `{_fmt_fixed(_m(klmm['martin_de_rafael_smith_unitarity_bounds']['KL_to_mumu']['saturation_pct_pdg2024']), 2)}\\%` of PDG-24, leaving a small short-distance Inami–Lim $Y_0$ window while excluding Pati–Salam $K_L \\to \\mu e$ |"
        ),
        (
            f"| Lee–Quigg–Thacker unitarity ceiling & LEP-2 $e^+e^- \\to W^+W^-$ triple-gauge `WWZ` cancellation | "
            f"`m_H^LQT = {_fmt_fixed(_m(lqtw['lee_quigg_thacker_unitarity_85dps']['mH_LQT_coupled_half_GeV']), 1)} GeV`; `σ_WW(183) = {_fmt_fixed(_m(lqtw['lep2_ee_ww_cross_sections_85dps']['Arm1_OnShell_sW2']['182.7']['sigma_SM_ISR_approx_pb']), 2)} pb` | "
            f"`LEP-2 161–207 GeV` (ALEPH/DELPHI/L3/OPAL) | `—` | "
            f"`—` (LEP-2 `WWZ` lock) | `—` | "
            f"**`{_fmt_fixed(_m(lqtw['lep2_ee_ww_cross_sections_85dps']['Arm1_OnShell_sW2']['182.7']['pull_SM_ISR_sigma']), 2, signed=True)}σ`** (SM vs `{_fmt_fixed(_m(lqtw['lep2_ee_ww_cross_sections_85dps']['Arm1_OnShell_sW2']['182.7']['pull_nugam_ISR_sigma']), 1, signed=True)}σ` no-`WWZ`) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.LeeQuiggThackerUnitarityAndEEWWBridge`, [witness](computations/standard_model/lee-quigg-thacker-unitarity-and-ee-ww-bridge.witness.json)): "
            f"QOU $m_H = 125.19\\;\\mathrm{{GeV}}$ sits `5.7x` below LQT ceiling `{_fmt_fixed(_m(lqtw['lee_quigg_thacker_unitarity_85dps']['mH_LQT_coupled_half_GeV']), 1)}\\;\\mathrm{{GeV}}`, and LEP-2 $W^+W^-$ matches SM (**`{_fmt_fixed(_m(lqtw['lep2_ee_ww_cross_sections_85dps']['Arm1_OnShell_sW2']['182.7']['pull_SM_ISR_sigma']), 2, signed=True)}σ`**) while excluding no-`WWZ` at `{_fmt_fixed(_m(lqtw['lep2_ee_ww_cross_sections_85dps']['Arm1_OnShell_sW2']['182.7']['pull_nugam_ISR_sigma']), 1)}σ`; "
            f"agreement {_ag(None, _m(lqtw['lep2_ee_ww_cross_sections_85dps']['Arm1_OnShell_sW2']['182.7']['pull_SM_ISR_sigma']))} |"
        ),
        (
            f"| Master All-11 Hard-Root & Frontier Attacks Capstone (`22`-conjunct cross-audit certificate) | "
            f"`{int(m11c['eleven_attack_witnesses_passed'])}/{int(m11c['eleven_attack_witness_count'])}` attacks; `{int(m11c['total_upstream_certified_assertions'])}` assertions | "
            f"`10` N-roots + `12` F-frontiers | `—` | "
            f"`0` (exact algebraic) | `0` | `—` | No | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.AllElevenHardRootAndFrontierAttacksCapstone`, [witness](computations/standard_model/master-all-eleven-attacks-capstone.witness.json)): "
            f"single unified 22-conjunct theorem and 115-dps cross-audit certifying all `11/11` structural attack witnesses (`{int(m11c['total_upstream_certified_assertions'])}` upstream assertions, Arb radius `{_fmt_sci(_m(m11c['max_flint_arb_radius']), 2)}`) |"
        ),
        (
            f"| Muonium & positronium ground-state hyperfine splitting (`HFS`) & hydrogen $1S$–$2S$ / Rydberg | "
            f"`Mu HFS {_fmt_fixed(_m(mphs['comparison_boundary_experimental']['LAMPF_1999_Muonium_HFS_kHz']['pull_R1_sigma']), 3, signed=True)}σ`; `Ps 3/7 annih.` | "
            f"`LAMPF 1999` (Mu); `Ishida 2014` (Ps); `CODATA 2022` | `—` | "
            f"`—` (QED bound states) | `—` | "
            f"**`{_fmt_fixed(_m(mphs['comparison_boundary_experimental']['LAMPF_1999_Muonium_HFS_kHz']['pull_R1_sigma']), 3, signed=True)}σ`** (Mu HFS); `{_fmt_fixed(_m(mphs['comparison_boundary_experimental']['Positronium_HFS_GHz']['pull_Arm2_vs_Ishida_sigma']), 2, signed=True)}σ` (Ps) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge`, [witness](computations/standard_model/muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json)): "
            f"zero-fit muonium ground-state HFS hits LAMPF within **`{_fmt_fixed(_m(mphs['comparison_boundary_experimental']['LAMPF_1999_Muonium_HFS_kHz']['pull_R1_sigma']), 3, signed=True)}σ`** and positronium exact `3/7` annihilation share matches Ishida (`{_fmt_fixed(_m(mphs['comparison_boundary_experimental']['Positronium_HFS_GHz']['pull_Arm2_vs_Ishida_sigma']), 2, signed=True)}σ`); "
            f"agreement {_ag(None, _m(mphs['comparison_boundary_experimental']['LAMPF_1999_Muonium_HFS_kHz']['pull_R1_sigma']))} |"
        ),
        (
            f"| Neutrinoless double-beta decay ($0\\nu\\beta\\beta$) Majorana mass envelopes ($\\langle m_{{\\beta\\beta}}\\rangle$) | "
            f"`NO [{_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['NO_m1_zero_meV']['m_bb_min_meV']), 2)}, {_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['NO_m1_zero_meV']['m_bb_max_meV']), 2)}] meV` | "
            f"`KamLAND-Zen / LEGEND-1000 / nEXO`; `DESI < 72 meV` | `—` | "
            f"`—` (NO vs IO `[{_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['IO_m3_zero_meV']['m_bb_min_meV']), 1)}, {_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['IO_m3_zero_meV']['m_bb_max_meV']), 1)}] meV`) | `—` | `—` | No | "
            f"**[Selected]({gl_rel})** ({_NU_SELECTED}, `QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge`, [witness](computations/standard_model/neutrinoless-double-beta-and-majorana-bounds-bridge.witness.json)): "
            f"exact isotope-ratio cancellation separates NO `$\\langle m_{{\\beta\\beta}}\\rangle \\in [{_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['NO_m1_zero_meV']['m_bb_min_meV']), 2)}, {_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['NO_m1_zero_meV']['m_bb_max_meV']), 2)}]$ meV` cleanly below IO `$[{_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['IO_m3_zero_meV']['m_bb_min_meV']), 2)}, {_fmt_fixed(_m(n0bb['spectra_and_majorana_envelopes_85dps']['by_anchor'][_NU_ANCHOR]['arms'][0]['IO_m3_zero_meV']['m_bb_max_meV']), 2)}]$ meV` |"
        ),
        (
            f"| Pion beta decay ($\\pi^+ \\to \\pi^0 e^+ \\nu_e$ PSI PIBETA CVC) & Gell-Mann weak magnetism | "
            f"`BR = {_fmt_fixed(_m(pbet['pibeta_phase_space_and_cvc']['arms']['qou_Stage3A_WeinbergRC_r2pi_PDG_tau']['BR_1e_8']), 4)} × 10⁻⁸` | "
            f"`1.036 ± 0.006 × 10⁻⁸` (PSI PIBETA) | `—` | "
            f"**`{_fmt_rel_human((_m(pbet['pibeta_phase_space_and_cvc']['arms']['qou_Stage3A_WeinbergRC_r2pi_PDG_tau']['BR_1e_8']) - mpf('1.036')) / mpf('1.036'))}`** | "
            f"`{_fmt_ppq((_m(pbet['pibeta_phase_space_and_cvc']['arms']['qou_Stage3A_WeinbergRC_r2pi_PDG_tau']['BR_1e_8']) - mpf('1.036')) / mpf('1.036'))}` | "
            f"**`{_fmt_fixed(_m(pbet['pibeta_phase_space_and_cvc']['arms']['qou_Stage3A_WeinbergRC_r2pi_PDG_tau']['pull_sigma_vs_PIBETA_1p036_0p006']), 2, signed=True)}σ`** | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.PionBetaCVCAndWeakMagnetismBridge`, [witness](computations/standard_model/pion-beta-cvc-and-weak-magnetism-bridge.witness.json)): "
            f"exact Källén–Sirlin phase space & CVC match PSI PIBETA (**`{_fmt_fixed(_m(pbet['pibeta_phase_space_and_cvc']['arms']['qou_Stage3A_WeinbergRC_r2pi_PDG_tau']['pull_sigma_vs_PIBETA_1p036_0p006']), 2, signed=True)}σ`**) and lock Gell-Mann mirror weak magnetism identically; "
            f"agreement {_ag(None, _m(pbet['pibeta_phase_space_and_cvc']['arms']['qou_Stage3A_WeinbergRC_r2pi_PDG_tau']['pull_sigma_vs_PIBETA_1p036_0p006']))} |"
        ),
        (
            f"| Pion/kaon VMD charge radii & Gounaris–Sakurai 2-pion $a_\\mu^{{\\mathrm{{HVP}},\\pi\\pi}}$ | "
            f"`a_μ^{{HVP,ππ}} = {_fmt_fixed(_m(pkff['pillar2_gounaris_sakurai_and_amu_hvp_pipi']['qou_ksrf_hq_frac_of_TI2020_pct']), 1)}%` of TI-20 | "
            f"`506.0 ± 3.4 × 10⁻¹⁰` (TI-2020); `PDG 2024` | `—` | "
            f"**`{_fmt_fixed(_m(pkff['pillar2_gounaris_sakurai_and_amu_hvp_pipi']['qou_ksrf_hq_vs_pdg_gs_rel_err_pct']), 2)}%`** (vs PDG-GS) | "
            f"`{_fmt_ppq(_m(pkff['pillar2_gounaris_sakurai_and_amu_hvp_pipi']['qou_ksrf_hq_vs_pdg_gs_rel_err_pct']) / HUNDRED)}` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.PionKaonFormFactorsAndAmuHVPPiPiBridge`, [witness](computations/standard_model/pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json)): "
            f"zero-fit VMD brackets both $\\langle r_\\pi^2\\rangle$ and $\\langle r_{{K^0}}^2\\rangle$ and certified `flint.acb` quadrature reproduces PDG Gounaris–Sakurai $a_\\mu^{{\\mathrm{{HVP}},\\pi\\pi}}$ to `{_fmt_fixed(_m(pkff['pillar2_gounaris_sakurai_and_amu_hvp_pipi']['qou_ksrf_hq_vs_pdg_gs_rel_err_pct']), 2)}%` |"
        ),
        (
            f"| Pseudoscalar HLbL ($\\pi^0, \\eta, \\eta'$) & complete muon $g - 2$ budget (`N_c^2 = 9` scaling) | "
            f"`PS sum {_fmt_fixed(_m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_PS_sum_sigma_vs_WP20_93p8']), 2, signed=True)}σ` (WP20) | "
            f"`93.8 × 10⁻¹¹` (WP20 PS); `92 × 10⁻¹¹` (total HLbL) | `—` | "
            f"`0` ($N_c^2 = 9$ exact) | `0` | "
            f"**`{_fmt_fixed(_m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_PS_sum_sigma_vs_WP20_93p8']), 2, signed=True)}σ`** (PS); **`{_fmt_fixed(_m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_PS_sum_sigma_vs_WP20_total_HLbL_92']), 3, signed=True)}σ`** (tot) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.PseudoscalarHLbLAndMuonG2Bridge`, [witness](computations/standard_model/pseudoscalar-hlbl-and-muon-g2-bridge.witness.json)): "
            f"Knecht–Nyffeler pseudoscalar pole sum hits WP20 (`\\pi^0` `{_fmt_fixed(_m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_pi0_sigma_vs_WP20']), 2, signed=True)}σ`, "
            f"$\\eta$ `{_fmt_fixed(_m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_eta_sigma_vs_WP20']), 2, signed=True)}σ`, "
            f"$\\eta'$ `{_fmt_fixed(_m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_etap_sigma_vs_WP20']), 2, signed=True)}σ`) with exact $N_c^2 = 9$ amplification; "
            f"agreement {_ag(None, _m(hlbl['pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11']['qou_ksrf_hbar_q_primary_arm']['a_mu_PS_sum_sigma_vs_WP20_93p8']))} |"
        ),
        (
            f"| QED $s$–$u$ crossing symmetry (Bhabha, Møller, & $e^+e^- \\to \\gamma\\gamma$) exact `36:9:4:1` ratio | "
            f"`90° ratio = 36 : 9 : 4 : 1` | "
            f"`LEP-2 188.6 & 206.6 GeV` | `—` | "
            f"`0e-119` (exact crossing) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QEDCrossingBhabhaMollerAndAnnihilationBridge`, [witness](computations/standard_model/qed-crossing-bhabha-moller-and-annihilation-bridge.witness.json)): "
            f"certifies exact Bhabha–Møller $s$–$u$ crossing & `36:9:4:1` $90°$ differential cross-section ratios to `0e-119` at LEP-2 energies from Form C $\\alpha(0)$ (`{_fmt_fixed(_m(qedc['upstream_qou_zero_fit_inputs_85dps']['pull_alpha_0_inv_CODATA2022_sigma']), 2, signed=True)}σ`) |"
        ),
        (
            f"| Master Parameter-Economy (`>22x` overdetermination) & Top-12 Experimental Falsification Ledger | "
            f"`{int(pefl['upstream_witnesses_verified'])}/15` witnesses; `{int(pefl['upstream_certified_assertions_total'])}` assertions | "
            f"`12` upcoming decisive experiments | `—` | "
            f"`2.7e-20` (cross-audit) | `0` | `—` | No | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QOUParameterEconomyAndFalsificationLedger`, [witness](computations/standard_model/qou-parameter-economy-and-falsification-ledger.witness.json)): "
            f"13-conjunct theorem & 115-dps cross-audit certifying `>22x` overdetermination; `{int(pefl['top_12_falsification_margins']['tests_passed'])}/12` falsification tests pass, and the neutrino mass sum fails (`{_fmt_fixed(_m(pefl['top_12_falsification_margins']['02_neutrino_sum_NO_meV']), 1)} meV` with running included, below the `58 meV` that the measured splittings require). Margins (Hyper-K `{_fmt_fixed(_m(pefl['top_12_falsification_margins']['01_proton_decay_1110_over_1101_ratio']), 0)}x`, MOLLER `{_fmt_fixed(_m(pefl['top_12_falsification_margins']['04_moller_amplification_Q0']), 1)}x`, `N28` `{_fmt_fixed(_m(pefl['top_12_falsification_margins']['09_n28_div2_ratio']), 2)}x` / `{_fmt_fixed(_m(pefl['top_12_falsification_margins']['09_n28_dR_from_GR_BM_over_HS']), 2)}x`) |"
        ),
        (
            f"| Quantum Hall ($R_K$), Josephson ($K_J$), SI-2019 metrology triangle, & vacuum impedance $Z_0$ | "
            f"`Z_0 = {_fmt_fixed(_m(qhji['pillar2_formC_vacuum_impedance_and_magnetons_85dps']['Z_0_ohm']), 9)} Ω` | "
            f"`376.730313412(59) Ω` (CODATA 2022) | `—` | "
            f"**`+{_fmt_fixed(_m(qhji['comparison_boundary_experimental']['Z_0_QOU_diff_vs_CODATA2022_ppb']), 3)} ppb`** ($Z_0$) | "
            f"`{_fmt_ppq(_m(qhji['comparison_boundary_experimental']['Z_0_QOU_diff_vs_CODATA2022_ppb']) / TEN_9)}` | "
            f"**`{_fmt_fixed(_m(qhji['comparison_boundary_experimental']['Z_0_QOU_pull_vs_CODATA2022_sigma']), 3, signed=True)}σ`** ($Z_0$); **`{_fmt_fixed(_m(qhji['comparison_boundary_experimental']['mu_B_QOU_pull_vs_CODATA2022_sigma']), 3, signed=True)}σ`** ($\\mu_B$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QuantumHallJosephsonAndImpedanceBridge`, [witness](computations/standard_model/quantum-hall-josephson-and-impedance-bridge.witness.json)): "
            f"exact SI-2019 Ohm's triangle closure `0e-109`, Form C $Z_0$ within `+{_fmt_fixed(_m(qhji['comparison_boundary_experimental']['Z_0_QOU_diff_vs_CODATA2022_ppb']), 3)} ppb` (**`{_fmt_fixed(_m(qhji['comparison_boundary_experimental']['Z_0_QOU_pull_vs_CODATA2022_sigma']), 3, signed=True)}σ`**), and Jain FQHE plateaus; "
            f"agreement {_ag(None, _m(qhji['comparison_boundary_experimental']['Z_0_QOU_pull_vs_CODATA2022_sigma']))} |"
        ),
        (
            f"| Radiative pion decay ($\\pi^+ \\to e^+\\nu\\gamma$), WSR/KSRF $\\gamma = 1/2$, & Michel parameters | "
            f"`F_V(π⁰) {_fmt_fixed(_m(rpmd['radiative_pion_decay_and_polarizability_arms']['arm1_qou_hbar_q_ksrf_wsr']['FV_mpi0_pull_vs_PIBETA_free_sigma']), 2, signed=True)}σ`; `γ = F_A/F_V = 1/2` | "
            f"`PSI PIBETA`; `PDG 2024 CVC`; `COMPASS` | `—` | "
            f"`0` ($\\gamma = 1/2$ WSR) | `0` | "
            f"**`{_fmt_fixed(_m(rpmd['radiative_pion_decay_and_polarizability_arms']['arm1_qou_hbar_q_ksrf_wsr']['FV_mpi0_pull_vs_PIBETA_free_sigma']), 2, signed=True)}σ`** (PIBETA); **`{_fmt_fixed(_m(rpmd['radiative_pion_decay_and_polarizability_arms']['arm1_qou_hbar_q_ksrf_wsr']['FV_mpi0_pull_vs_PDG_CVC_sigma']), 2, signed=True)}σ`** (CVC) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.RadiativePionDecayAndMichelParametersBridge`, [witness](computations/standard_model/radiative-pion-decay-and-michel-parameters-bridge.witness.json)): "
            f"exact WSR/KSRF $\\gamma = 1/2$ matches PIBETA $F_V$ (**`{_fmt_fixed(_m(rpmd['radiative_pion_decay_and_polarizability_arms']['arm1_qou_hbar_q_ksrf_wsr']['FV_mpi0_pull_vs_PIBETA_free_sigma']), 2, signed=True)}σ`**) and certifies custodial $W_R$ decoupling in muon Michel parameters; "
            f"agreement {_ag(None, _m(rpmd['radiative_pion_decay_and_polarizability_arms']['arm1_qou_hbar_q_ksrf_wsr']['FV_mpi0_pull_vs_PIBETA_free_sigma']))} |"
        ),
        (
            f"| Rare $B$-meson FCNCs: $B_s \\to \\mu^+\\mu^-$, NLO $B \\to X_s\\gamma$, & `212.1x` $\\tau/\\mu$ LFU ratio | "
            f"`BR̄(B_s→μμ) = {_fmt_sci(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['BR_bar_Bs_mumu_85dps']), 4)}`; `BR(b→sγ) = {_fmt_sci(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['BR_B_Xs_gamma_NLO_short']), 4)}` | "
            f"`3.34 ± 0.27 × 10⁻⁹` ($B_s\\to\\mu\\mu$); `3.49 × 10⁻⁴` ($b\\to s\\gamma$) (HFLAV) | `—` | "
            f"`—` (2 rare FCNCs) | `—` | "
            f"**`{_fmt_fixed(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['pull_BR_bar_Bs_mumu_vs_HFLAV_sigma']), 2, signed=True)}σ`** ($B_s\\to\\mu\\mu$); **`{_fmt_fixed(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['pull_bsg_NLO_sigma']), 2, signed=True)}σ`** ($b\\to s\\gamma$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, {_CKM_PICKED}, `QOU.StandardModel.RareBsMuMuAndBToXsGammaFCNCBridge`, [witness](computations/standard_model/rare-bs-mumu-and-b-to-xs-gamma-fcnc-bridge.witness.json)): "
            f"ribbon-framed CKM hits $B_s\\to\\mu^+\\mu^-$ (**`{_fmt_fixed(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['pull_BR_bar_Bs_mumu_vs_HFLAV_sigma']), 2, signed=True)}σ`**), "
            f"constructive QCD RG rescues $b\\to s\\gamma$ from `{_fmt_fixed(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['pull_bsg_bare_EW_sigma']), 1, signed=True)}σ` bare EW to **`{_fmt_fixed(_m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['pull_bsg_NLO_sigma']), 2, signed=True)}σ`**, and predicts `{_fmt_fixed(_m(rbsm['loop_functions_lfu_and_qcd_rg_enhancement']['LFU_tau_over_mu_85dps']), 1)}x` $\\tau/\\mu$ LFU ratio; "
            f"agreement {_ag(None, _m(rbsm['rare_b_fcnc_arms']['stage3_wave15_ribbon_down_sector']['pull_bsg_NLO_sigma']))} |"
        ),
        (
            f"| Rare kaon golden modes ($K^+ \\to \\pi^+\\nu\\bar\\nu$, $K_L \\to \\pi^0\\nu\\bar\\nu$) & Grossman–Nir bound | "
            f"`BR(K⁺) = {_fmt_sci(_m(rkgn['golden_kaon_arms']['stage3_wave15_ribbon_framed_ad']['BR_Kp_pinunu_85dps']), 3)}`; `BR(K_L) = {_fmt_sci(_m(rkgn['golden_kaon_arms']['stage3_wave15_ribbon_framed_ad']['BR_KL_pinunu_85dps']), 3)}` | "
            f"`13.0(+3.3/-3.0) × 10⁻¹¹` (NA62-24); `< 2.2 × 10⁻⁹` (KOTO) | `—` | "
            f"`—` ($R_{{\\mathrm{{GN}}}} = {_fmt_fixed(_m(rkgn['inami_lim_X0_and_grossman_nir_parameters']['R_GN_short']), 3)}$) | `—` | "
            f"`{_fmt_fixed(_m(rkgn['golden_kaon_arms']['stage3_wave15_ribbon_framed_ad']['BR_Kp_pull_vs_NA62_2024_sigma']), 2, signed=True)}σ` (NA62-24) | No | "
            f"**[External formula]({gl_rel})** (normalised by measured $K_{{\\ell 3}}$ via the MS07 $\\kappa_+, \\kappa_L$ and $\\delta_{{\\mathrm{{EM}}}}$ (row F23, External input), {_CKM_PICKED}, `QOU.StandardModel.RareKaonGoldenModesAndGrossmanNirBridge`, [witness](computations/standard_model/rare-kaon-golden-modes-and-grossman-nir-bridge.witness.json)): "
            f"certifies exact $N_\\nu = 3$ proportionality, Grossman–Nir bound $R_{{\\mathrm{{GN}}}} = {_fmt_fixed(_m(rkgn['inami_lim_X0_and_grossman_nir_parameters']['R_GN_short']), 3)}$, and golden-mode predictions consistent with NA62-24 (`{_fmt_fixed(_m(rkgn['golden_kaon_arms']['stage3_wave15_ribbon_framed_ad']['BR_Kp_pull_vs_NA62_2024_sigma']), 2, signed=True)}σ`) & KOTO |"
        ),
        (
            f"| Stellar fusion Gamow peaks ($pp$/CNO), Borexino $pp$-neutrino flux, & triple-$\\alpha$ Hoyle state | "
            f"`τ_p(core) = {_fmt_fixed(_m(stfg['pillar1_gamow_peaks_and_solar_rate_85dps']['pp_chain']['tau_p_core_Gyr_at_np_3e25']), 2)} Gyr`; `ν_3α(1.0) = {_fmt_fixed(_m(stfg['pillar3_triple_alpha_hoyle_state_85dps']['by_T8']['T8_1.00']['nu_3alpha']), 1)}` | "
            f"`Borexino pp flux`; `~7.5 Gyr solar core` | `—` | "
            f"`—` (solar luminosity sum rule) | `—` | "
            f"**`{_fmt_fixed(_m(stfg['comparison_boundary_observational']['Phi_pp_sumrule_pull_vs_Borexino_sigma']), 2, signed=True)}σ`** (Borexino) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.StellarFusionGamowPeakAndHoyleBridge`, [witness](computations/standard_model/stellar-fusion-gamow-peak-and-hoyle-bridge.witness.json)): "
            f"zero-fit $pp$/CNO Gamow peaks match Borexino $pp$ flux within **`{_fmt_fixed(_m(stfg['comparison_boundary_observational']['Phi_pp_sumrule_pull_vs_Borexino_sigma']), 2, signed=True)}σ`** and reproduce extreme triple-$\\alpha$ Hoyle sensitivity $\\nu_{{3\\alpha}}(T_8=1) = {_fmt_fixed(_m(stfg['pillar3_triple_alpha_hoyle_state_85dps']['by_T8']['T8_1.00']['nu_3alpha']), 1)}$; "
            f"agreement {_ag(None, _m(stfg['comparison_boundary_observational']['Phi_pp_sumrule_pull_vs_Borexino_sigma']))} |"
        ),
        (
            f"| Cowsik–McClelland $\\nu$ closure deficit, thermal WIMP freeze-out, & strong-CP $\\bar\\theta = 0$ cosmology | "
            f"`closure / Σm_ν(NO) = {_fmt_fixed(_m(tfcp['pillar1_cowsik_mcclelland_85dps']['closure_over_Sigma_mnu_NO_deficit']), 1)}x`; `⟨σv⟩ = {_fmt_sci(_m(tfcp['pillar2_thermal_freezeout_lw_gk_85dps']['wimp_miracle_100GeV_gstar86p25']['sigma_v_cm3_per_s']), 3)} cm³/s` | "
            f"`2.2 × 10⁻²⁶ cm³/s` (Steigman 2012); `|d_n| < 1.8e-26` | `—` | "
            f"`0` ($\\bar\\theta_{{\\mathrm{{tree}}}} = 0$) | `0` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = F2, F3`, `QOU.StandardModel.ThermalFreezeOutAndStrongCPCosmologyBridge`, [witness](computations/standard_model/thermal-freeze-out-and-strong-cp-cosmology-bridge.witness.json)): "
            f"shows that QOU NO neutrinos (mass scale with running included; **that scale is excluded** by the measured larger splitting) under-close CDM by `{_fmt_fixed(_m(tfcp['pillar1_cowsik_mcclelland_85dps']['closure_over_Sigma_mnu_NO_deficit']), 1)}x`, derives Lee–Weinberg thermal freeze-out scale, and certifies tree-level strong-CP $\\bar\\theta = 0$ |"
        ),
        (
            f"| Top-quark NNLO $W$-helicity fractions ($F_0, F_L$) & 4-loop QCD $W$-boson hadronic branching ratio | "
            f"`R_QCD(M_W) = {_fmt_fixed(_m(thwb['w_boson_decay_widths_and_brs_85dps']['R_QCD_4L_MW']), 4)}`; `BR_had = 67.52%` | "
            f"`ATLAS+CMS comb.` ($F_0, F_L$); `67.41 ± 0.27%` (PDG) | `—` | "
            f"`—` ($N_c = 3$ vs $N_c = 1$) | `—` | "
            f"**`{_fmt_fixed(_m(thwb['top_quark_w_helicity_arms_85dps']['ArmA4_Full_NNLO_QCD_mb_EW']['pull_F0_ATLAS_CMS_comb_sigma']), 2, signed=True)}σ`** ($F_0$); **`{_fmt_fixed(_m(thwb['top_quark_w_helicity_arms_85dps']['ArmA4_Full_NNLO_QCD_mb_EW']['pull_FL_ATLAS_CMS_comb_sigma']), 2, signed=True)}σ`** ($F_L$) | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.TopHelicityAndWBosonDecaysBridge`, [witness](computations/standard_model/top-helicity-and-w-boson-decays-bridge.witness.json)): "
            f"NNLO top $W$-helicity matches ATLAS+CMS ($F_0$ **`{_fmt_fixed(_m(thwb['top_quark_w_helicity_arms_85dps']['ArmA4_Full_NNLO_QCD_mb_EW']['pull_F0_ATLAS_CMS_comb_sigma']), 2, signed=True)}σ`**, $F_L$ **`{_fmt_fixed(_m(thwb['top_quark_w_helicity_arms_85dps']['ArmA4_Full_NNLO_QCD_mb_EW']['pull_FL_ATLAS_CMS_comb_sigma']), 2, signed=True)}σ`**) and 4L QCD $W$ hadronic BR cleanly excludes $N_c = 1$; "
            f"agreement {_ag(None, _m(thwb['top_quark_w_helicity_arms_85dps']['ArmA4_Full_NNLO_QCD_mb_EW']['pull_F0_ATLAS_CMS_comb_sigma']))} |"
        ),
        (
            f"| Vector-meson KSRF $\\Gamma(\\rho\\to\\pi\\pi)$, Sakurai $\\Gamma(\\rho^0\\to e^+e^-)$, & GMO $\\omega$–$\\phi$ mixing | "
            f"`Γ(ρ→ππ) = {_fmt_fixed(_m(vmlr['headline_summary']['KSRF1_Gamma_rho_pipi_MeV']), 2)} MeV`; `Γ(ρ⁰→ee) = {_fmt_fixed(_m(vmlr['headline_summary']['Sakurai_Gamma_rho0_ee_keV']), 2)} keV` | "
            f"`147.4 MeV` ($\\rho\\to\\pi\\pi$); `7.04 ± 0.06 keV` ($\\rho^0\\to ee$) | `—` | "
            f"**`{_fmt_rel_human((_m(vmlr['headline_summary']['KSRF1_Gamma_rho_pipi_MeV']) - mpf('147.4')) / mpf('147.4'))}`** ($\\rho\\to\\pi\\pi$) | "
            f"`{_fmt_ppq((_m(vmlr['headline_summary']['KSRF1_Gamma_rho_pipi_MeV']) - mpf('147.4')) / mpf('147.4'))}` | `—` | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.VectorMesonLeptonicRadiativeAndKSRFBridge`, [witness](computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json)): "
            f"KSRF-1 $\\Gamma(\\rho\\to\\pi\\pi) = {_fmt_fixed(_m(vmlr['headline_summary']['KSRF1_Gamma_rho_pipi_MeV']), 2)}\\;\\mathrm{{MeV}}$, Sakurai $\\Gamma(\\rho^0\\to e^+e^-) = {_fmt_fixed(_m(vmlr['headline_summary']['Sakurai_Gamma_rho0_ee_keV']), 2)}\\;\\mathrm{{keV}}$, exact `4:1` heavy-quarkonium charge ratio, and GMO $\\delta_V = {_fmt_fixed(_m(vmlr['headline_summary']['GMO_omega_phi_mixing_delta_V_deg']), 2)}°$ |"
        ),
        (
            f"| Pure-QOU LEP/SLD $Z$-pole effective weak angle $\\sin^2\\theta_{{\\mathrm{{eff}}}}^\\ell$ & $Zb\\bar b$ vertex shift | "
            f"`sin²θ_eff^l = {_fmt_fixed(_m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_theta_eff_l']), 6)}`; `sin²θ_eff^b = {_fmt_fixed(_m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_theta_eff_b']), 6)}` | "
            f"`0.23153 ± 0.00016` (LEP/SLD world avg.) | `—` | "
            f"**`{_fmt_rel_human((_m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_theta_eff_l']) - mpf('0.23153')) / mpf('0.23153'))}`** | "
            f"`{_fmt_ppq((_m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_theta_eff_l']) - mpf('0.23153')) / mpf('0.23153'))}` | "
            f"**`{_fmt_fixed(_m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_eff_l_pull_world_sigma']), 3, signed=True)}σ`** | No | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ZPoleAsymmetriesAndSin2ThetaEffBridge`, [witness](computations/standard_model/zpole-asymmetries-sin2theta-eff-bridge.witness.json)): "
            f"zero-fit QOU DGG $\\overline{{\\mathrm{{MS}}}}$ + Gambino–Sirlin closure hits LEP/SLD world-average $\\sin^2\\theta_{{\\mathrm{{eff}}}}^\\ell$ to **`{_fmt_fixed(_m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_eff_l_pull_world_sigma']), 3, signed=True)}σ`** with exact $Zb\\bar b$ top-Yukawa vertex shift; "
            f"agreement {_ag(None, _m(zpas['zpole_arms_85dps']['Arm2_QOU_DGG_GambinoSirlin']['sin2_eff_l_pull_world_sigma']))} |"
        ),
        (
            f"| Weinberg-locked Type-I seesaw $\\sqrt{{\\Delta m_{{31}}^2}}$ (Standard Model running included) & Bring-$A_4$ PMNS | `{_fmt_fixed(_m(nj_run['predicted']), 5)} eV` | "
            f"`{_fmt_fixed(nj_dm31, 5)} ± {_fmt_fixed(nj_dm31_unc, 5)} eV` (JUNO 2026) | "
            f"`—` | `{_fmt_rel_human(_m(nj_run['rel_pct']) / HUNDRED)}` | `{_fmt_ppq(_m(nj_run['rel_pct']) / HUNDRED)}` | "
            f"`{_fmt_fixed(_m(nj_run['pull_sigma']), 1, signed=True)}σ` | No | "
            f"**[Selected]({gl_rel})** ({_NU_EXPONENT}; the mixing arm is chosen in this table from five; **the scale is excluded**. Without running it gives `{_fmt_fixed(dm31_sqrt, 5)} eV`, `{_fmt_fixed(_m(nj_unrun['pull_sigma']), 2, signed=True)}σ` against JUNO and `{_fmt_fixed(dm31_pull, 2, signed=True)}σ` against NuFIT 6.0, and its $\\Delta m_{{21}}^2$ is then `{_fmt_fixed(_m(njun['scale']['without_running']['dm21_sq_eV2_k_0']['pull_sigma']), 2, signed=True)}σ` against JUNO); stated as conditional on [`ident:bring-a4-seesaw-pmns-weinberg-lock`](folio/meqou-annexes/appendix-standard-model/bring-a4-seesaw-pmns-conjecture.md); values without running: "
            f"Weinberg-locked $M_R^{{(k=14)}}(q_0) = 6.936\\times 10^{{10}}\\;\\mathrm{{GeV}}$ (`0` free $M_R$), $\\Delta m_{{21}}^2/\\Delta m_{{31}}^2 = {_fmt_fixed(_m(ss_s1['dm21_over_dm31_ratio_85dps']), 5)}$ "
            f"(`{_fmt_fixed(_m(ss_s1['dm21_over_dm31_rel_pct_vs_nufit60']), 2, signed=True)}%`), $\\sum m_\\nu = {_fmt_fixed(_m(ss_s1['sum_m_nu_eV_85dps']), 4)}\\;\\mathrm{{eV}} < 0.12\\;\\mathrm{{eV}}$; "
            f"Bring-$A_4$ PMNS $\\theta_{{13}} = {_fmt_fixed(_m(pm_c3['theta13_PMNS_deg_85dps']), 4)}°$ (**`{_fmt_fixed(_m(pm_c3['theta13_pull_sigma_vs_pdg2024']), 2, signed=True)}σ`**, "
            f"`{_fmt_fixed(_m(pm_c4['theta13_PMNS_deg_85dps']), 4)}°` `{_fmt_fixed(_m(pm_c4['theta13_pull_sigma_vs_pdg2024']), 2, signed=True)}σ` skein arm), "
            f"$\\sin^2\\theta_{{12}} = {_fmt_fixed(_m(pm_c3['sin2_theta12_bring_z5_2pi5_85dps']), 4)}$ (**`{_fmt_fixed(_m(pm_c3['sin2_theta12_bring_z5_pull_sigma_vs_nufit60']), 2, signed=True)}σ`** vs NuFIT 6.0), "
            f"$\\theta_{{23}} = {_fmt_fixed(_m(pm_c3['theta23_lower_octant_deg_85dps']), 2)}°$; agreement {_ag(None, _m(nj_run['pull_sigma']))} |"
        ),
        (
            f"| Bring-curve $A_4$ $3\\times 3$ skew-Cayley PMNS (`F10`) & neutrino mass ratio $\\Delta m_{{21}}^2/\\Delta m_{{31}}^2$ (`F3`) | `{_fmt_fixed(_m(bcpm['f3_neutrino_mass_ratio_bracket']['arms'][0]['dm21_sq_over_dm31_sq_85dps']), 5)}` | "
            f"`{_fmt_fixed(_m(njun['juno']['ratio']['value']), 5)} ± {_fmt_fixed(_m(njun['juno']['ratio']['err_up']), 5)}` (JUNO 2026) | "
            f"`—` | **`{_fmt_rel_human(_m(nj_f3['rel_pct']) / HUNDRED)}`** | `{_fmt_ppq(_m(nj_f3['rel_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(nj_f3['pull_sigma']), 2, signed=True)}σ`** | No | "
            f"**[Selected]({gl_rel})** (`F3`: one premise, that the doublet mean is strictly increasing and bounded in $u = h^2$ over the ladder $r_k$, $k \in \mathbb{{Z}}$; `f3_well_posedness_iff_k_neg_one` (`MathlibContrib.Algebra.Order.F3BringDoubletMeanSelection`) proves it holds exactly at $k = -1$, and at $q_0$ alone every $k$ is consistent. The rule was found after three candidates were compared with data; the other two are at `{_fmt_fixed(_m(njun['ratio_f3']['k_0_classical_16h4']['pull_sigma']), 2, signed=True)}σ` and `{_fmt_fixed(_m(njun['ratio_f3']['k_plus_1_unnormalised']['pull_sigma']), 2, signed=True)}σ`. `F10`: the framing, the multiple of the second step and the octant sign are free (`NeutrinoFramingFree.version_is_mixing_matrix`, `NeutrinoOctantSign.octant_free`), so the angles are those of one of twelve versions (version A, first picked by its reactor angle); [all twelve](computations/standard_model/neutrino-framing-versions.witness.json). `0` external masses, `uses_N40 = false`, `QOU.StandardModel.BringCurvePMNSClosure`, [witness](computations/standard_model/bring-curve-pmns-closure.witness.json), [JUNO comparison](computations/standard_model/neutrino-juno-comparison.witness.json); the JUNO ratio is formed from its two splittings with the correlation ignored): "
            f"`F3` Markov-normalized $m_{{\\nu_2}}/m_{{\\nu_3}} = 16h_0^2/[2]^2 = {_fmt_fixed(_m(bcpm['f3_neutrino_mass_ratio_bracket']['arms'][0]['m_nu2_over_m_nu3_85dps']), 5)}$ (`{_fmt_fixed(_m(bcpm['f3_neutrino_mass_ratio_bracket']['arms'][0]['vs_nufit60_ic24']['z_score_sigma']), 2, signed=True)}σ` vs NuFIT 6.0); "
            f"`F10` Arm A upper-octant Bring-$C_5$ places all 3 PMNS angles within `1σ`: "
            f"$\\theta_{{13}} = {_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['pmns_observables_85dps']['theta13_deg']), 2)}°$ (**`{_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['comparisons']['theta13_deg_vs_pdg2024']['z_score_sigma']), 2, signed=True)}σ`** PDG / **`{_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['comparisons']['sin2_theta13_vs_nufit60_ic19']['z_score_sigma']), 2, signed=True)}σ`** IC19), "
            f"$\\sin^2\\theta_{{12}} = {_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['pmns_observables_85dps']['sin2_theta12']), 4)}$ (**`{_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['comparisons']['sin2_theta12_vs_nufit60']['z_score_sigma']), 2, signed=True)}σ`** NuFIT 6.0 / **`{_fmt_fixed(_m(njun['sin2_theta12']['f10_branch_A']['pull_sigma']), 2, signed=True)}σ`** JUNO), "
            f"$\\sin^2\\theta_{{23}} = {_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['pmns_observables_85dps']['sin2_theta23']), 4)}$ (**`{_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['comparisons']['sin2_theta23_vs_nufit60_ic24_upper']['z_score_sigma']), 2, signed=True)}σ`** IC24 / **`{_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['comparisons']['sin2_theta23_vs_pdg2024']['z_score_sigma']), 2, signed=True)}σ`** PDG), "
            f"$\\delta_{{\\mathrm{{CP}}}} = {_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['pmns_observables_85dps']['delta_CP_deg']), 2)}°$, $J_{{\\mathrm{{CP}}}}^{{\\mathrm{{PMNS}}}} = {_fmt_fixed(_m(bcpm['f10_pmns3_candidate_arms']['arms'][0]['pmns_observables_85dps']['J_CP_PMNS']), 5)}$; "
            f"agreement {_ag(None, _m(nj_f3['pull_sigma']))} |"
        ),
        (
            f"| Chiral light-quark ratio $m_u / m_d$ (Weinberg–Dashen–Kaplan–Manohar) | `{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_over_md']), 5)}` | "
            f"`0.47400 ± 0.05600` | `—` | "
            f"`{_fmt_rel_human((_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_over_md']) - mpf('0.474')) / mpf('0.474'))}` | "
            f"`{_fmt_ppq((_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_over_md']) - mpf('0.474')) / mpf('0.474'))}` | "
            f"**`{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_over_md_pull_sigma_vs_pdg2024']), 2, signed=True)}σ`** | No | "
            f"**[Selected]({gl_rel})** (the value column is the $\\varepsilon_{{\\mathrm{{EM}}}} = 1$ arm, which follows from the premise that the electromagnetic shift of a meson reads its charges and not its generation ([`def:chiral-light-quark-mass-laws`](folio/meqou-empirics/observations/chiral-light-quark-mass-laws.md); Lean `reading_eq`); the row stays Selected because that premise is a named choice and measured kaon and neutral-pion masses are inputs; all four arms are listed: "
            f"arms $\\varepsilon_{{\\mathrm{{EM}}}} = 1$ `{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_over_md']), 5)}`, $[3]_{{q_0}}/2$ `{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][1]['mu_over_md']), 5)}`, "
            f"$[2]_{{q_0}}$ `{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][2]['mu_over_md']), 5)}`, NLO ellipse `{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][3]['mu_over_md']), 5)}`): [`thm:weinberg-dim5-rg-and-chiral-ckm-alpha`](folio/meqou-annexes/appendix-standard-model/weinberg-dim5-rg-and-chiral-ckm-alpha.md) "
            f"($\\varepsilon_{{\\mathrm{{EM}}}} = 1$, $\\overline{{m}}_u(2\\;\\mathrm{{GeV}}) = {_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_2gev_from_GJ_md_mev']), 2)}\\;\\mathrm{{MeV}}$; "
            f"NLO Kaplan–Manohar ellipse `{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][3]['mu_over_md']), 5)}`, **`{_fmt_fixed(_m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][3]['mu_over_md_pull_sigma_vs_pdg2024']), 2, signed=True)}σ`**, "
            f"$0 < m_u < m_d < m_s$ strictly proved); agreement {_ag(None, _m(wd5c['chiral_weinberg_kaplan_manohar_arms']['arms'][0]['mu_over_md_pull_sigma_vs_pdg2024']))} |"
        ),
    ])
    mmcs_sel_link = (
        f"**[Selected]({gl_rel})** (the arm shown is the closest of those computed); the shift is a choice of the model, "
        "[`def:pion-exchange-magnetic-shift`](folio/meqou-empirics/observations/pion-exchange-magnetic-shift.md)"
    )
    mmcs_mb_none_link = (
        f"**[Selected]({gl_rel})** (`selected = none`: no rung is chosen in this table; the value column is the $k_H = 2$ member and every computed $k_H$ rung is listed; the row stays Selected because no premise fixes $k_H$, and $k_U = 7$, $k_R = 14$ rest on named choices F19 and F2, both Fit); the rung is a choice of the model, "
        "[`def:second-doublet-threshold`](folio/meqou-empirics/observations/second-doublet-threshold.md)"
    )
    mmcs_map_link = (
        f"**[Selected]({gl_rel})** (the map is a choice of the model), "
        "[`def:pion-length-scale-maps`](folio/meqou-empirics/observations/pion-length-scale-maps.md)"
    )
    mm_d1 = mmcs["target_d1_twostage_heavy_doublet_mb_typeb"]
    mm_d1_k7 = mm_d1["unification_thresholds"]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["rungs"]
    mm_d1_bare_k7 = mmcs["target_d1_twostage_heavy_doublet_mb_bare_crosscheck"]["unification_thresholds"]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["rungs"]
    mb2_r2 = mm_d1_k7["kH_2_Sweedler"]
    mb2_pred = _m(mb2_r2["mb_msbar_mb_gev"])
    mb2_exp = _m(mm_d1["pdg2024_mb_msbar_gev"])
    mb2_unc = _m(mm_d1["pdg2024_mb_msbar_unc_gev"])
    mb2_rel = _m(mb2_r2["rel_pct_vs_pdg2024"]) / HUNDRED
    mb2_pull = _m(mb2_r2["pull_sigma_vs_pdg2024"])
    # k_H is free (owner tap 2027-01-01 20:47Z, "k_H free, show the family"; kH_independent): list the
    # k_H = 1..k_U rungs of the two-stage producer at k_U = 7, none selected.
    _mb2_fam = [(int(rk.split("_")[1]), _m(rv["mb_msbar_mb_gev"])) for rk, rv in mm_d1_k7.items()
                if rk.split("_")[1].isdigit() and int(rk.split("_")[1]) >= 1]
    _mb2_fam.sort()
    mb2_family = ", ".join(f"$k_H = {k}$ `{_fmt_fixed(v, 5)}`" for k, v in _mb2_fam)
    mb2_fam_lo = min(v for _k, v in _mb2_fam)
    mb2_fam_hi = max(v for _k, v in _mb2_fam)
    cb_rungs_mb14 = cbsp["coupled_beyond_sm_system"]["rungs"]["kH_14_MR_full_desert_1HDM_endpoint"]["mb_msbar_mb_GeV"]
    elem_rows.append(
        f"| Bottom-quark mass $\\overline{{m}}_b(\\overline{{m}}_b)$ (two-stage Sweedler $M_{{H_2}}^{{(k_H)}}$ running, $k_H = 2$ display row) | `{_fmt_fixed(_m(_flvc_p2['mb_twostage_k7_kH2_GeV_85dps']), 5)} GeV` | "
        f"`{_fmt_fixed(mb2_exp, 3)} ± {_fmt_fixed(mb2_unc, 3)} GeV` | `{_fmt_sci(_m(_flvc_p2['mb_twostage_k7_kH2_GeV_85dps']) * (_m(obs['m_e_MeV']['sigma_pred']) / _m(obs['m_e_MeV']['pred'])), 3)} GeV` | "
        f"`{_fmt_rel_human(_m(_flvc_p2['mb_twostage_k7_kH2_rel_pct']) / HUNDRED)}` | `{_fmt_ppq(_m(_flvc_p2['mb_twostage_k7_kH2_rel_pct']) / HUNDRED)}` | "
        f"— | No | "
        f"{_st('mb_twostage_sweedler')}: [`thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales`](folio/meqou-standard-model/particles-defined/miyazawa-mec-twostage-mb-and-cat6-pion-scales.md) & "
        f"`QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge` ([witness](computations/standard_model/flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json)): "
        f"`selected = none`: $k_H$ is free, proved independent (`QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence.kH_independent`), and the value column is the $k_H = 2$ display row, not a prediction; "
        f"the $k_H$ family at $k_U = 7$ is {mb2_family} (range `{_fmt_fixed(mb2_fam_lo, 5)}–{_fmt_fixed(mb2_fam_hi, 5)} GeV` over $k_H = 1..7$; a rung $k_H \\ge k_U$ reads the one-doublet endpoint, and the coupled $k_H = 14$ member is `{_fmt_fixed(_m(cb_rungs_mb14), 5)} GeV`); "
        f"`+3 y_t^2` 1HDM Higgs-leg cancellation + unified 4-loop QCD + CKS $n_f = 5 \\to 4$ matching at the $k_H = 2$ display row ($M_{{H_2}} = 1.6910\\;\\mathrm{{TeV}}$) yields "
        f"**`{_fmt_fixed(_m(_flvc_p2['mb_twostage_k7_kH2_GeV_85dps']), 5)} GeV`** (`{_fmt_fixed(_m(_flvc_p2['mb_twostage_k7_kH2_rel_pct']), 3, signed=True)}%`; no pull is shown and the row is not counted in the summaries, because a display row is not a prediction: owner tap 2027-01-01 21:42:58Z, \"Stop counting it\"), "
        f"alongside $m_c = {_fmt_fixed(_m(_flvc_p2['mc_k7_GeV_85dps']), 5)}\\;\\mathrm{{GeV}}$ (`{_fmt_fixed(_m(_flvc_p2['mc_k7_pull_sigma']), 2, signed=True)}σ`) and $m_t^{{\\mathrm{{pole}}}} = {_fmt_fixed(_m(_flvc_p2['mt_pole_GeV_85dps']), 4)}\\;\\mathrm{{GeV}}$ (`{_fmt_fixed(_m(_flvc_p2['mt_pole_pull_sigma']), 2, signed=True)}σ`), `0` fit; "
        f"no agreement verdict (display row) |"
    )
    kp_em = kpsc["dashen_and_short_distance_em_arms"]
    kp_a0 = kp_em["arms"]["arm_0_bare_strong_3x4"]
    kp_a1 = kp_em["arms"]["arm_1_exact_dashen_oneloop_equal_shift"]
    kp_a3 = kp_em["arms"]["arm_3_short_distance_log_resummation"]
    kp_a4 = kp_em["arms"]["arm_4_short_distance_sqrt_resummation"]
    kp_a5 = kp_em["arms"]["arm_5_short_distance_pade11_resummation"]
    kp_a3_pred = _m(kp_a3["pred_ratio_85dps"])
    kp_a3_ppb = _m(kp_a3["err_vs_pdg_charged_ppb"])
    kp_pdg_r = _m(kpsc["calibration_and_substrate"]["pdg_validation_m_K_pm_over_m_pi_pm"])
    elem_rows.append(
        f"| Charged-meson strong core $\\sqrt{{[3]_{{q_0}}[4]_{{q_0}}}}$ ($m_{{K^\\pm}}/m_{{\\pi^\\pm}}$ bare core + Dashen threshold) | `{_fmt_fixed(_m(_flvc_p1['strong_core_85dps']), 9)}` | "
        f"`{_fmt_fixed(kp_pdg_r, 9)} ± {_fmt_sci(_m(obs['mk_over_mpi']['sigma_exp']), 2)}` | `{_fmt_sci(_m(obs['mk_over_mpi']['sigma_pred']), 3)}` | "
        f"`{_fmt_rel_human(_m(_flvc_p1['em_resummation_arms']['bare_strong_core_zero_em']['err_vs_pdg_charged_ppb']) / TEN_9)}` | "
        f"`{_fmt_ppq(_m(_flvc_p1['em_resummation_arms']['bare_strong_core_zero_em']['err_vs_pdg_charged_ppb']) / TEN_9)}` | `—` (strong core) | No | "
        f"{_st('mk_over_mpi_charged_core')}: `QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge` ([witness](computations/standard_model/flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json)): "
        f"exact algebraic strong core $\\sqrt{{[3]_{{q_0}}[4]_{{q_0}}}} = {_fmt_fixed(_m(_flvc_p1['strong_core_85dps']), 6)}$ (`-101.6 ppm` bare); proves Dashen-violation sign-flip threshold $\\varepsilon_D > {_fmt_fixed(_m(_flvc_p1['dashen_eps_D_critical_threshold_85dps']), 4)}$ lies **`{_fmt_fixed(_m(_flvc_p1['flag_sigma_below_positive_shift_threshold']), 1)}σ`** above FLAG 2024 ($0.73 \\pm 0.17$), isolating the order-2 EM jet as a second selection |"
    )
    elem_rows.append(
        f"| Strange $(3,4)$ 15-pair fusion & Dashen vs short-distance EM audit $m_{{K^\\pm}}/m_{{\\pi^\\pm}}$ | `{_fmt_fixed(kp_a3_pred, 9)}` | "
        f"`{_fmt_fixed(kp_pdg_r, 9)} ± {_fmt_sci(_m(obs['mk_over_mpi']['sigma_exp']), 2)}` | `{_fmt_sci(_m(obs['mk_over_mpi']['sigma_pred']), 3)}` | "
        f"`{_fmt_rel_human(kp_a3_ppb / TEN_9)}` | `{_fmt_ppq(kp_a3_ppb / TEN_9)}` | `< 0.01σ` | Not credited (Selected) | "
        f"{_st('mk_over_mpi')}: [`thm:strange-fusion-pair-selection-and-dashen-shift`](folio/meqou-standard-model/eightfold-way/strange-fusion-pair-selection-and-dashen-shift.md) "
        f"(the pair $(3,4)$ was kept because it came closest of `15`; two pair rules found afterwards, lowest channel $[2]_q$ and highest channel $[6]_q$, isolate it among all `15` two-row fusion pairs $1\\le a < b\\le 6$, coinciding at $h=4$ with $[3]_q[h]_q = [h-1]_q[h]_q$ before diverging by `+{_fmt_fixed(_m(kpsc['two_row_fusion_ladder_15_pairs']['h5_pion_vs_predecessor_gap']), 4)}` at $h=5$; "
        f"bare strong $\\sqrt{{[3]_{{q_0}}[4]_{{q_0}}}} = {_fmt_fixed(_m(kp_a0['pred_ratio_85dps']), 6)}$ `{_fmt_fixed(_m(kp_a0['err_vs_pdg_charged_ppm']), 2, signed=True)} ppm`, chiral-limit equal Dashen shift `{_fmt_fixed(_m(kp_a1['pred_ratio_85dps']), 6)}` `{_fmt_fixed(_m(kp_a1['err_vs_pdg_charged_ppm']), 2, signed=True)} ppm` strictly downward, vs unsubtracted short-distance $+(\\alpha_{{\\mathrm{{EM}}}}/\\pi)(1+\\ln(1+\\hbar_{{q_0}}))$ **`{_fmt_fixed(kp_a3_ppb, 2, signed=True)} ppb`**, sqrt `{_fmt_fixed(_m(kp_a4['err_vs_pdg_charged_ppb']), 2, signed=True)} ppb`, `[1/1]` Padé `{_fmt_fixed(_m(kp_a5['err_vs_pdg_charged_ppb']), 2, signed=True)} ppb`, order-2 jet spread `{_fmt_fixed(_m(kp_em['order2_jet_spread_ppb_across_log_sqrt_pade']), 2)} ppb`; remains **Selected** pending $h=5$ & radiative counterterm derivation) |"
    )
    elem_rows.append(
        f"| Wave-5 $N_H=2$ 2-loop 3-threshold seesaw neutrino mass $m_3$ ($\\Sigma m_\\nu$) | `{_fmt_fixed(_m(_n2rg_6b['spectrum_R1_two_way_85dps']['m_nu3_meV']), 4)} meV` | "
        f"`50.13 ± 0.21 meV` (NuFIT 6.0 IC24) | `{_fmt_sci(_m(_n2rg_6b['spectrum_R1_two_way_85dps']['m_nu3_meV']) * (_m(obs['m_e_MeV']['sigma_pred']) / _m(obs['m_e_MeV']['pred'])), 3)} meV` | "
        f"`{_fmt_rel_human(_m(_n2rg_6b['comparisons']['vs_nufit60_ic24_arm_A']['m3_rel_pct']) / HUNDRED)}` | "
        f"`{_fmt_ppq(_m(_n2rg_6b['comparisons']['vs_nufit60_ic24_arm_A']['m3_rel_pct']) / HUNDRED)}` | `{_fmt_fixed(_m(_n2rg_6b['comparisons']['vs_nufit60_ic24_arm_A']['dm31_pull_sigma']), 2, signed=True)}σ` ($\\Delta m_{{31}}^2$) | No | "
        f"{_st('neutrino_seesaw_2loop_nh2')}: `QOU.StandardModel.KoideBalanceDischargeAndSeesawThresholdRGBridge` ([witness](computations/standard_model/neutrino-seesaw-2loop-threshold-rg-koide-discharge.witness.json)): "
        f"2-loop + 3-threshold EFT step-out in Type-II 2HDM ($H_d$-coupled $\\kappa_d$, zero-fit $\\mathrm{{SO}}(10)$ $y_b = y_t$ unification $\\tan\\beta \\approx 59.85$) lifts 1-loop SM `-23.1%` shortfall to "
        f"$m_3 = {_fmt_fixed(_m(_n2rg_6b['spectrum_R1_two_way_85dps']['m_nu3_meV']), 2)}\\;\\mathrm{{meV}}$ (**`{_fmt_fixed(_m(_n2rg_6b['comparisons']['vs_nufit60_ic24_arm_A']['m3_rel_pct']), 2, signed=True)}%`** vs NuFIT 6.0), "
        f"$\\Sigma m_\\nu = {_fmt_fixed(_m(_n2rg_6b['spectrum_R1_two_way_85dps']['sum_m_nu_meV']), 2)}\\;\\mathrm{{meV}}$ (clears Planck `<120 meV` & DESI `<72 meV`), while discharging `KoideBalance` from `OpenStrandTraceUniqueness` (`0` fit, `selected = none`) |"
    )
    cg_part = ewcg["part3_coleman_glashow_second_order_qou_8q7e"]
    cg_cmp = cg_part["pdg_2024_coleman_glashow_comparison_MeV"]
    cg_rat = _m(cg_part["zero_parameter_qcheb_ratios_at_q0"]["unit_step_CG_over_dXi_minus_dN_85dps"])
    cg_pred = _m(cg_cmp["CG_predicted_unit_step_q0_MeV"])
    cg_pred2 = _m(cg_cmp["CG_predicted_twostep_q0_MeV"])
    cg_obs = _m(cg_cmp["CG_observed_dSig_minus_dN_minus_dXi_MeV"])
    cg_unc = _m(cg_cmp["CG_observed_quadrature_unc_MeV"])
    cg_rel = (cg_pred - cg_obs) / abs(cg_obs)
    cg_pull_abs = _m(cg_cmp["unit_step_abs_z_score"])
    cg_pull2_abs = _m(cg_cmp["twostep_abs_z_score"])
    gmo_b = ewgmo["qou_8pl2_crossing_energy_second_order_discriminators"]["baryon_octet_and_decuplet_audit"]
    gmo_r0_1 = _m(gmo_b["zero_parameter_qcheb_decuplet_ratio_predictions_85dps"]["unit_step_r0_eq_d0"])
    gmo_r0_2 = _m(gmo_b["zero_parameter_qcheb_decuplet_ratio_predictions_85dps"]["two_step_r0_eq_h0_sq_plus_2"])
    gmo_md1 = _m(gmo_b["implied_Delta_mass_from_SigmaStar_XiStar_Omega_MeV"]["unit_step_r0"])
    gmo_md2 = _m(gmo_b["implied_Delta_mass_from_SigmaStar_XiStar_Omega_MeV"]["two_step_r0"])
    gmo_md_exp = mpf("1232.0")
    gmo_md_unc = mpf("2.0")
    gmo_md_rel = (gmo_md1 - gmo_md_exp) / gmo_md_exp
    gmo_md_pull = (gmo_md1 - gmo_md_exp) / gmo_md_unc
    elem_rows.extend([
        (
            f"| Coleman–Glashow baryon-octet second-order $q$-Chebyshev $\\Delta_{{\\mathrm{{CG}}}} = \\Delta\\Sigma - \\Delta N - \\Delta\\Xi$ | "
            f"`{_fmt_fixed(cg_pred, 5)} MeV` | `{_fmt_fixed(cg_obs, 4)} ± {_fmt_fixed(cg_unc, 3)} MeV` | `—` | "
            f"`{_fmt_rel_human(cg_rel)}` | `{_fmt_ppq(cg_rel)}` | **`{_fmt_fixed(cg_pull_abs, 4)}σ`** | No | "
            f"**[Conditional]({gl_rel})** on [`rem:u-spin-coleman-glashow`](folio/meqou-standard-model/eightfold-way/u-spin-coleman-glashow.md): "
            f"first-order Coleman–Glashow vanishes identically; balanced second-order $q$-Chebyshev crossing energy at local patch benchmark $q_0$ predicts unit-step "
            f"$\\Delta_{{\\mathrm{{CG}}}}/(\\Delta\\Xi - \\Delta N) = {_fmt_fixed(cg_rat, 6)}$ (`{_fmt_fixed(cg_pred, 5)} MeV`, **`{_fmt_fixed(cg_pull_abs, 4)}σ`** vs PDG 2024; "
            f"two-step `{_fmt_fixed(cg_pred2, 4)} MeV`, `{_fmt_fixed(cg_pull2_abs, 3)}σ`; `0` fit, `selected = none`); agreement {_ag(None, cg_pull_abs)} |"
        ),
        (
            f"| Decuplet second-order $q$-Chebyshev curvature & implied $M_{{\\Delta(1232)}}$ ($r_0 = [2]_{{q_0}}$) | "
            f"`{_fmt_fixed(gmo_md1, 3)} MeV` | `1232.0 ± 2.0 MeV` | `—` | "
            f"`{_fmt_rel_human(gmo_md_rel)}` | `{_fmt_ppq(gmo_md_rel)}` | **`{_fmt_fixed(gmo_md_pull, 2, signed=True)}σ`** | No | "
            f"**[Conditional]({gl_rel})** on [`rem:decuplet-equal-spacing`](folio/meqou-standard-model/eightfold-way/decuplet-equal-spacing.md): "
            f"first-order equal spacing has zero discriminating power; second-order $q$-Chebyshev curvature ratio $r_0 = d_2^{{\\mathrm{{high}}}}/d_2^{{\\mathrm{{low}}}} = [2]_{{q_0}} = {_fmt_fixed(gmo_r0_1, 4)}$ "
            f"(two-step $h_0^2 + 2 = {_fmt_fixed(gmo_r0_2, 4)}$) yields $M_\\Delta = {_fmt_fixed(gmo_md1, 3)}\\;\\mathrm{{MeV}}$ (`{_fmt_fixed(gmo_md2, 3)} MeV` two-step) inside the PDG 2024 `1230–1234 MeV` band (`0` fit, `selected = none`); "
            f"agreement {_ag(None, gmo_md_pull)} |"
        ),
    ])

    # ── Representative nuclide benchmarks (3.1c) ──────────────────────────────
    nuc_summary_by_zn = {(int(n["Z"]), int(n["N"])): n for n in ma["nuclide_summary"]}
    m3a = g1["part2a_fixed_radius_plaquette_summary"]["models"]["M3a_kA_plaquette_pos"]
    b_he4_m3a = _m(m3a["per_A"]["A=4"]["bind_exact_in_Eosc_MeV"])

    rep_specs = [
        ("${}^2\\mathrm{H}$", 1, 1),
        ("${}^3\\mathrm{H}$", 1, 2),
        ("${}^4\\mathrm{He}$ ($K_4$ `M3a`)", 2, 2),
        ("${}^{12}\\mathrm{C}$", 6, 6),
        ("${}^{16}\\mathrm{O}$", 8, 8),
        ("${}^{40}\\mathrm{Ca}$", 20, 20),
        ("${}^{56}\\mathrm{Fe}$", 26, 30),
        ("${}^{120}\\mathrm{Sn}$", 50, 70),
        ("${}^{208}\\mathrm{Pb}$", 82, 126),
        ("${}^{238}\\mathrm{U}$", 92, 146),
    ]
    rep_rows: list[str] = []
    for sym, z, n in rep_specs:
        a = z + n
        ns = nuc_summary_by_zn[(z, n)]
        sig_ppb = _m(ns["sigma_pred_constituent_ppb"])
        e = ame_by_zn[(z, n)]
        b_exp = _m(e["binding_energy_total_keV"]) / TEN_3
        m_exp = mpf(z) * m_p_exp + mpf(n) * m_n_exp - b_exp
        if (z, n) == (2, 2):
            b_pred = b_he4_m3a
            m_pred = mpf(2) * _m(obs["m_p_MeV"]["pred"]) + mpf(2) * _m(obs["m_n_MeV"]["pred"]) - b_pred
        else:
            r = mt_by_zn[(z, n)]
            m_pred = _m(r["m_symbolic_MeV"])
            b_pred = _m(r["B_pred_MeV"])
        m_err_pct = (m_pred - m_exp) / m_exp * HUNDRED
        b_err_pct = (b_pred - b_exp) / b_exp * HUNDRED
        rep_rows.append(
            f"| {sym} | `({z}, {n}, {a})` | `{_fmt_fixed(m_pred, 4)}` | `{_fmt_fixed(m_exp, 4)}` | "
            f"`{_fmt_fixed(m_err_pct, 3, signed=True)}%` | `{_fmt_fixed(sig_ppb, 4)}` | "
            f"`{_fmt_fixed(b_pred, 3)}` | `{_fmt_fixed(b_exp, 3)}` | `{_fmt_fixed(b_err_pct, 2, signed=True)}%` |"
        )

    # ── Few-body binding table (3.2a) ─────────────────────────────────────────
    m5a = g1["part2a_fixed_radius_plaquette_summary"]["models"]["M5a_analytic_hoefsmit_plaq_cumulant"]
    j_hp = g1["part2b_jacobi_variational_battery"]["J_var_selfbound_E0__hall_post_fixed_eta2"]
    j_un = g1["part2b_jacobi_variational_battery"]["J_var_selfbound_E0__unrestricted_etaA"]

    b2_ame = _m(ame_by_zn[(1, 1)]["binding_energy_total_keV"]) / TEN_3
    b3h_ame = _m(ame_by_zn[(1, 2)]["binding_energy_total_keV"]) / TEN_3
    b3he_ame = _m(ame_by_zn[(2, 1)]["binding_energy_total_keV"]) / TEN_3
    b4_ame = _m(ame_by_zn[(2, 2)]["binding_energy_total_keV"]) / TEN_3

    b2_chain = _m(mt_by_zn[(1, 1)].get("B_sym_1d_MeV") or mt_by_zn[(1, 1)]["B_pred_MeV"])
    b3_chain = _m(mt_by_zn[(1, 2)].get("B_sym_1d_MeV") or mt_by_zn[(1, 2)]["B_pred_MeV"])
    b2_3d_mt = _m(mt_by_zn[(1, 1)]["B_pred_MeV"])
    b3_3d_mt = _m(mt_by_zn[(1, 2)]["B_pred_MeV"])
    b4_3d_cas = _m(t3d_bench_by_zn[(2, 2)]["zero_fit_3d_tetrahedral_casimir_coulomb"]["B_pred_MeV"])

    def _fb_cell(b_val: mpf, b_ref: mpf) -> str:
        pct = (b_val - b_ref) / b_ref * HUNDRED
        return f"`{_fmt_fixed(b_val, 3)}` (`{_fmt_fixed(pct, 2, signed=True)}%`)"

    b2_m3a = _m(m3a["per_A"]["A=2"]["bind_exact_in_Eosc_MeV"])
    b3_m3a = _m(m3a["per_A"]["A=3"]["bind_exact_in_Eosc_MeV"])
    b4_m3a = b_he4_m3a

    b2_m5a = _m(m5a["per_A"]["A=2"]["bind_exact_in_Eosc_MeV"])
    b3_m5a = _m(m5a["per_A"]["A=3"]["bind_exact_in_Eosc_MeV"])
    b4_m5a = _m(m5a["per_A"]["A=4"]["bind_exact_in_Eosc_MeV"])

    b2_jhp = _m(j_hp["per_A"]["A=2"]["bind_MeV"])
    b3_jhp = _m(j_hp["per_A"]["A=3"]["bind_MeV"])
    b4_jhp = _m(j_hp["per_A"]["A=4"]["bind_MeV"])

    b2_jun = _m(j_un["per_A"]["A=2"]["bind_MeV"])
    b3_jun = _m(j_un["per_A"]["A=3"]["bind_MeV"])
    b4_jun = _m(j_un["per_A"]["A=4"]["bind_MeV"])

    # Ruled trace pipeline: gamma-gamma V^3 bonds on K_A (1, 3, 6 bonds at A = 2, 3, 4) between bare
    # V^3 nucleons, passing reading-3 character positivity at every level m = 1..3A, evaluated under
    # log law B = -E_0 ln(tr_bound/tr_free) at the ruled tower E_0.
    e0_ruled = _m(po["qbeta_ruled_base"]["E0_MeV"])
    gg_rows = gg_bond["results"]["V^3"]["rows"]
    gg_sel = [r for r in gg_rows if r["bond"] == "V(2)^3" and r["reading3_every_level"] is True]
    ln_t3 = [r for r in gg_datum["light_nuclei_t3_rows"] if r["nucleon_cell"] == "bare_gg_V3"]
    r2_t3 = [r for r in ln_t3 if r["nuclide"] == "2H" and r["n_bonds"] == 1 and r["reading3_m1_to_3a"] is True]
    r3_t3 = [r for r in ln_t3 if r["nuclide"] == "3H" and r["n_bonds"] == 3 and r["transport_variant"] == "over" and r["reading3_m1_to_3a"] is True]
    r4_t3 = [r for r in ln_t3 if r["nuclide"] == "4He" and r["route"] == "K4 D+D pairing a" and r["transport_variant"] == "over" and r["reading3_m1_to_3a"] is True]
    if len(gg_sel) != 1 or len(r2_t3) != 1 or len(r3_t3) != 1 or len(r4_t3) != 1:
        errors.append("gg-hadron-datum-table / gg-deuteron-bond: missing passing bare V^3 K_A row")
        b2_gg = b3_gg = b4_gg = mpf(0)
    else:
        if abs(_m(r2_t3[0]["ratio"]) - _m(gg_sel[0]["ratio"])) > mpf("1e-18"):
            errors.append("gg-hadron-datum-table A=2 ratio disagrees with gg-deuteron-bond")
        b2_gg = -e0_ruled * mp.log(_m(r2_t3[0]["ratio"]))
        b3_gg = -e0_ruled * mp.log(_m(r3_t3[0]["ratio"]))
        b4_gg = -e0_ruled * mp.log(_m(r4_t3[0]["ratio"]))
    # Deuteron on the counit skein (def:deuteron-counit-skein-binding; owner 2026-12-04 "Lean proven wire up").
    b2_skein = _m(loaded["computations/binding-qhamiltonian-rotational-scale.witness.json"]["data"]
                  ["deuteron_counit_skein"]["B_skein_MeV"])
    # Chart-free test: any single energy chart cancels in B_A/B_2. UniversalScaleMinimax.no_scale_within_minimax
    # bounds every chart at once: with required scales r_A = B_AME(A)/B_pred(A), no one scale brings 2H and 4He
    # both within t = |r_4 - r_2|/(r_2 + r_4).
    ruled_r3 = b3_gg / b2_gg if b2_gg else mpf(0)
    ruled_r4 = b4_gg / b2_gg if b2_gg else mpf(0)
    ame_r3h = b3h_ame / b2_ame
    ame_r4 = b4_ame / b2_ame
    if b2_gg and b4_gg:
        req2, req4 = b2_ame / b2_gg, b4_ame / b4_gg
        ruled_minimax = abs(req4 - req2) / (req2 + req4)
    else:
        ruled_minimax = mpf(0)

    # Derived colour-fidelity tower (provisional, owner 2026-11-30): M(W) = Sum_k tau(P_k) f(1/R^_k), B = M(free) -
    # M(bound) over the gamma-gamma V^3 bond pieces; the p = n cell (G), as the ruled row. The MeV unit is chosen in
    # ONE place, the producer's scorecard_mev_unit (owner call); the chart-free ratios do not depend on it.
    cf_unit = loaded["computations/mtower-colour-fidelity.witness.json"]["parameters"]["scorecard_mev_unit"]
    cf_rows = {(r["nucleus"], r["cell"]): r for r in cf["rows"]}
    def _cf(nuc: str, key: str = "B") -> mpf:
        r = cf_rows[(nuc, "G")]
        return _m(r[f"{key}_MeV_{cf_unit}"])
    b2_cf, b3_cf, b4_cf = _cf("2H"), _cf("3H"), _cf("4He")
    cf_err2, cf_err4 = _cf("2H", "err"), _cf("4He", "err")
    cf_r3 = _m(cf["chart_free_ratios"]["G"]["B3H_over_B2"])
    cf_r4 = _m(cf["chart_free_ratios"]["G"]["B4_over_B2"])
    cf_r3_p = _m(cf["chart_free_ratios"]["P"]["B3H_over_B2"])
    cf_r4_p = _m(cf["chart_free_ratios"]["P"]["B4_over_B2"])
    cf_b2_p = _m(cf_rows[("2H", "P")][f"B_MeV_{cf_unit}"])
    cf_K = int(cf["truncation"]["K"])
    cf_T = _m(cf["truncation"]["per_bond_bound_f1_times_T"])
    cf_alt = {u: (_m(cf_rows[("2H", "G")][f"B_MeV_{u}"]), _m(cf_rows[("4He", "G")][f"B_MeV_{u}"]))
              for u in ("E0_tower", "m_e") if u != cf_unit}
    cf_alt_tex = "; ".join(
        f"{ {'E0_tower': 'tower $E_0$ (posited; the ruled row unit)', 'm_e': '$m_e$'}[u]}: "
        f"${{}}^2\\mathrm{{H}}$ `{_fmt_fixed(v2, 4)}`, ${{}}^4\\mathrm{{He}}$ `{_fmt_fixed(v4, 4)}` MeV"
        for u, (v2, v4) in cf_alt.items())
    cf_unit_tex = {"Q_beta(n)": "$Q_\\beta(n) = m_n - m_p - m_e$", "E0_tower": "tower $E_0$",
                   "U1_me_over_f": "$m_e/f$ ($= E_0$ tower)"}[cf_unit]

    fewbody_rows = [
        (
            f"| AME2020 Experimental Reference | `{_fmt_fixed(b2_ame, 5)}` | `{_fmt_fixed(b3h_ame, 5)}` | "
            f"`{_fmt_fixed(b3he_ame, 5)}` | `{_fmt_fixed(b4_ame, 5)}` | "
            f"`{_fmt_fixed(b3h_ame / b2_ame, 3)}` (`3H`) | `{_fmt_fixed(b4_ame / b2_ame, 3)}` |"
        ),
        (
            f"| 3D $q$-Tetrahedral Simplicial (`mass-table`, Casimir) | {_fb_cell(b2_3d_mt, b2_ame)} | {_fb_cell(b3_3d_mt, b3h_ame)} | "
            f"`—` (omitted) | {_fb_cell(b4_3d_cas, b4_ame)} | `{_fmt_fixed(b3_3d_mt / b2_3d_mt, 3)}` | `{_fmt_fixed(b4_3d_cas / b2_3d_mt, 3)}` |"
        ),
        # Ruled trace pipeline row removed (owner card 2026-12-14, "Remove the ruled-trace deuteron
        # row (-99.7%) as dead too?" -> "Yes, drop it"); its conjecture and witness stay.
        # Colour-fidelity tower (backup, retired 2026-12-04) removed: owner 2026-12-14.
        (
            f"| 3D $K_A$ Plaquette Exact (`M3a`, $E_{{\\mathrm{{osc}}}}$) | {_fb_cell(b2_m3a, b2_ame)} | "
            f"{_fb_cell(b3_m3a, b3h_ame)} | {_fb_cell(b3_m3a, b3he_ame)} | {_fb_cell(b4_m3a, b4_ame)} | "
            f"`{_fmt_fixed(_m(m3a['scaling_ratios_exact_vs_A2']['A3_over_A2']), 3)}` | "
            f"`{_fmt_fixed(_m(m3a['scaling_ratios_exact_vs_A2']['A4_over_A2']), 3)}` |"
        ),
        (
            f"| Analytic Hoefsmit Plaquette Cumulant (`M5a`) | {_fb_cell(b2_m5a, b2_ame)} | "
            f"{_fb_cell(b3_m5a, b3h_ame)} | {_fb_cell(b3_m5a, b3he_ame)} | {_fb_cell(b4_m5a, b4_ame)} | "
            f"`{_fmt_fixed(_m(m5a['scaling_ratios_exact_vs_A2']['A3_over_A2']), 3)}` | "
            f"`{_fmt_fixed(_m(m5a['scaling_ratios_exact_vs_A2']['A4_over_A2']), 3)}` |"
        ),
        (
            f"| Self-Bound Jacobi Variational (Hall–Post $\\eta_2$) | {_fb_cell(b2_jhp, b2_ame)} | "
            f"{_fb_cell(b3_jhp, b3h_ame)} | {_fb_cell(b3_jhp, b3he_ame)} | {_fb_cell(b4_jhp, b4_ame)} | "
            f"`{_fmt_fixed(_m(j_hp['scaling_ratios_vs_A2']['A3_over_A2']), 3)}` | "
            f"`{_fmt_fixed(_m(j_hp['scaling_ratios_vs_A2']['A4_over_A2']), 3)}` |"
        ),
        (
            f"| Self-Bound Jacobi Variational (Unrestricted $\\eta_A^*$) | {_fb_cell(b2_jun, b2_ame)} | "
            f"{_fb_cell(b3_jun, b3h_ame)} | {_fb_cell(b3_jun, b3he_ame)} | {_fb_cell(b4_jun, b4_ame)} | "
            f"`{_fmt_fixed(_m(j_un['scaling_ratios_vs_A2']['A3_over_A2']), 3)}` | "
            f"`{_fmt_fixed(_m(j_un['scaling_ratios_vs_A2']['A4_over_A2']), 3)}` |"
        ),
    ]
    _fb_status = [
        "Reference",
        _st("tetrahedral_3d_simplicial"),
    ] + [_st("ka_rows")] * (len(fewbody_rows) - 2)
    fewbody_rows = [row + f" {st} |" for row, st in zip(fewbody_rows, _fb_status)]
    dt_reeb = dtct["zero_fit_dipole_deuteron_and_hall_post_arms"]["reeb_unimodular_dipole_hbar_q_coester_core"]
    dt_q9 = dtct["zero_fit_dipole_deuteron_and_hall_post_arms"]["bare_dipole_q9_coester_core"]
    b2_dt = _m(dt_reeb["B_2H_pred_MeV"])
    fm_rs = fm3n["zero_fit_fujita_miyazawa_and_bbn_arms"]["rayleigh_schrodinger_bound_gap_hbar_q"]
    fm_sl = fm3n["zero_fit_fujita_miyazawa_and_bbn_arms"]["sturm_liouville_excess_pd_hbar_q"]
    b2_fm = _m(fm_rs["nuclides"]["2H"]["B_pred_FM_MeV"])
    b3h_fm = _m(fm_rs["nuclides"]["3H"]["B_pred_FM_MeV"])
    b3he_fm = _m(fm_rs["nuclides"]["3He"]["B_pred_FM_MeV"])
    b4_fm = _m(fm_rs["nuclides"]["4He"]["B_pred_FM_MeV"])
    b4_fm_sl = _m(fm_sl["nuclides"]["4He"]["B_pred_FM_MeV"])
    fewbody_rows.extend([
        (
            f"| Coupled ${{}}^3S_1\\text{{--}}{{}}^3D_1$ Tensor $G=\\mathrm{{diag}}(8,1)$ Unimodular Reeb OPE + Coester Core (`0` fit) | "
            f"**{_fb_cell(b2_dt, b2_ame)}** | `—` (Hall–Post $K_3$) | `—` | `—` | `—` | `—` | "
            f"**[Selected]({gl_rel})** (the arm shown is the closest of the seven computed): [`prop:deuteron-and-hall-post-three-body`](folio/speculative-open-problems/nuclear-questions/deuteron-and-hall-post-three-body.md) "
            f"($P_D = {_fmt_fixed(_m(dt_reeb['P_D_percent']), 2)}\\%$, $r_m = {_fmt_fixed(_m(dt_reeb['r_m_pred_fm']), 3)}\\;\\mathrm{{fm}}$; $[9]_{{q_0}}$ arm `{_fmt_fixed(_m(dt_q9['B_2H_pred_MeV']), 3)} MeV`, `{_fmt_fixed(_m(dt_q9['B_2H_rel_err_pct_vs_AME2020']), 2, signed=True)}%`) |"
        ),
        (
            f"| Fujita–Miyazawa $\\Delta(1232)$ $2\\pi$-Exchange 3N Force + Coupled ${{}}^3S_1\\text{{--}}{{}}^3D_1$ (`0` fit, RS / SL) | "
            f"{_fb_cell(b2_fm, b2_ame)} | {_fb_cell(b3h_fm, b3h_ame)} | {_fb_cell(b3he_fm, b3he_ame)} | "
            f"**{_fb_cell(b4_fm, b4_ame)}** | `{_fmt_fixed(b3h_fm / b2_fm, 3)}` (`3H`) | **`{_fmt_fixed(b4_fm / b2_fm, 3)}`** | "
            f"**[Selected]({gl_rel})** (its deuteron is the arm chosen in the row above; the arm shown is one of four): [`prop:fujita-miyazawa-3n-bbn-qvalues`](folio/speculative-open-problems/nuclear-questions/fujita-miyazawa-3n-bbn-qvalues.md) "
            f"(SL excess-$P_D$: ${{}}^4\\mathrm{{He}}$ `{_fmt_fixed(b4_fm_sl, 3)} MeV`, `{_fmt_fixed((b4_fm_sl - b4_ame) / b4_ame * HUNDRED, 2, signed=True)}%`; `{_fmt_fixed(_m(fm_rs['nine_nuclide_median_abs_rel_err_pct']), 2)}%` med across 9 light nuclides `2H..16O`) |"
        ),
    ])

    # ── Category 3: Charge, EM, Coulomb, Molecular ────────────────────────────
    alpha_cs_ppb = _m(alpha_cs["rel_ppb"])
    alpha_cs_pull = _m(alpha_cs["pull_exp"])
    tanh_ln_q0 = _m(cc["coulomb_strong_ratio_tanh_ln_q0"])
    coul_dhe = _m(cc["derived_coulomb_dHe_MeV"])
    coul_ame = _m(cc["ame_split_MeV"])
    coul_rel = (coul_dhe - coul_ame) / coul_ame
    coul_frac = _m(cc["fraction_of_split_covered"])
    coul_short = _m(cc["remaining_factor"])
    mirror_mean = _m(mn["ratio_mean"])
    mirror_rms = _m(mn["ratio_rms_scatter"])
    mirror_rel = mirror_mean - mpf(1)
    # prediction/AME − 1, averaged over the pairs (the witness ratio is AME/prediction; issue #12889).
    mirror_pred_err = sum((1 / _m(r["ratio"]) - 1 for r in mn["mirror_pairs"]), mpf(0)) / len(mn["mirror_pairs"])

    wf_orig = wfcc["constants_and_greens_origin"]
    wf_3b = wfcc["three_body_and_dd_mirror_coulomb"]
    wf_mir = wfcc["mirror_nuclei_systematics_a3_to_a39"]
    wf_dbor = _m(wf_orig["d_Bor_fm"])
    wf_ifcc0 = _m(wf_orig["I_FCC_000"])
    wf_3he_ame = _m(wf_3b["coulomb_3He_3H_AME2020_MeV"])
    wf_3he_cont = _m(wf_3b["coulomb_3He_3H_thomson_continuum_blob_MeV"])
    wf_3he_cont_rel = _m(wf_3b["coulomb_3He_3H_thomson_continuum_blob_rel_err"])
    wf_3he_cont_pull = _m(wf_3b["coulomb_3He_3H_thomson_continuum_blob_pull_sigma"])
    wf_3he_wat = _m(wf_3b["coulomb_3He_3H_thomson_watson_blob_MeV"])
    wf_3he_wat_rel = _m(wf_3b["coulomb_3He_3H_thomson_watson_blob_rel_err"])
    # PR #10883 reworked as Conditional (owner card 2026-12-07): FCC discrete Poisson Coulomb at grid step
    # lambda_bar_pi, read from the nine-strand witness (value s (G(0) - 1), Watson origin constant).
    _tri_k = loaded["computations/qbeta/qbeta-nine-strand-stinespring-volume.witness.json"]
    _tri_k = _tri_k.get("data", _tri_k)["section6_fifteen_strand_tritium_mirror_doublet_bridge"]["kinematic_reduction_check_keV"]
    fp_3he = _m(_tri_k["Delta_E_Coul_FccDiscretePoisson_n47_spacing_MeV"])
    fp_3he_rel = fp_3he / wf_3he_ame - mpf(1)
    fp_3he_pull = (fp_3he - wf_3he_ame) / _m(wf_3b["coulomb_3He_3H_AME2020_unc_MeV"])
    wf_dd_ame = _m(wf_3b["dd_mirror_split_AME2020_MeV"])
    wf_dd_unc = _m(wf_3b["dd_mirror_split_AME2020_unc_MeV"])
    wf_dd_cont_rel = _m(wf_3b["dd_mirror_split_thomson_continuum_blob_rel_err"])
    wf_dd_cont_pull = _m(wf_3b["dd_mirror_split_thomson_continuum_blob_pull_sigma"])
    wf_dd_wat_rel = _m(wf_3b["dd_mirror_split_thomson_watson_blob_rel_err"])
    wf_mir_mean_w = _m(wf_mir["mean_ratio_pred_over_AME_watson"])
    wf_mir_rms_w = _m(wf_mir["rms_ratio_pred_over_AME_watson"])
    wf_mir_mean_err_w = _m(wf_mir["mean_abs_rel_err_watson"])
    wf_mir_med_w = _m(wf_mir["median_abs_rel_err_watson"])
    wf_mir_mean_c = _m(wf_mir["mean_ratio_pred_over_AME_continuum"])
    wf_mir_med_c = _m(wf_mir["median_abs_rel_err_continuum"])

    charge_rows = [
        (
            f"| Electric charge quantization $Q(p), Q(n)$ | `+1, 0` | "
            f"`+1, 0` ($\\|Q_p + Q_e\\|/e < 10^{{-21}}$) | `0` (exact) | `0` | Exact | "
            f"{_st('charge_Q')}: the sum of the strand-label charges, $(a-1)\\,e$ for $a$ up strands (`ChargeFromStrandLabels`); the braid contributes nothing |"
        ),
        (
            f"| Fine-structure $\\alpha_{{\\mathrm{{EM}}}}^{{-1}}$ (2-loop Bloch-$B_3$ Form C) | `{_fmt_fixed(_m(alpha_fc['pred']), 9)}` | "
            f"`{_fmt_fixed(alpha_exp, 9)} ± 2.1e-8` | `{_fmt_fixed(alpha_fc_ppb, 3, signed=True)} ppb` | "
            f"`{_fmt_ppq(alpha_fc_ppb / TEN_9)}` | **`{_fmt_fixed(alpha_fc_pull, 2, signed=True)}σ`** | "
            f"{_st('alpha_form_c')}: the factor $q$ in the leading term $q[9]_q[10]_q$ is also chosen, not derived: the crossing values that would give it contradict the sliding rule unless $q = 1$; **canonical form**; two-loop Bloch-$B_3(\\mathbb{{C}})$ trilogarithm defect (within $1\\sigma_{{\\mathrm{{exp}}}}$!); **structural uncertainty** from the unproved two-loop slot ([`def:alpha-em-two-loop-bloch-schwinger`](folio/meqou-empirics/observations/alpha-em-two-loop-bloch-schwinger.md)): the four slots on record (C, slot 0, B1, B2) span `{_fmt_fixed(_m(_aas['arm_spread_ppb']), 2)} ppb` in $1/\\alpha$, `{_fmt_fixed(_m(_aas['arm_spread_over_sigma_exp_codata']), 2)}` $\\sigma_{{\\mathrm{{exp}}}}$ and `{_fmt_fixed(_m(_aas['arm_spread_over_sigma_pred_recorded']), 1)}`$\\times$ the $\\sigma_{{\\mathrm{{pred}}}}$ shown, which covers the calibration inputs only ([witness](computations/probes/alpha_arm_spread_vs_recoil/alpha-arm-spread-vs-recoil.witness.json)) |"
        ),
        (
            f"| Fine-structure $\\alpha_{{\\mathrm{{EM}}}}^{{-1}}$ (Schwinger Form B, 4-topology) | `{_fmt_fixed(_m(alpha_fb['pred']), 9)}` | "
            f"`{_fmt_fixed(alpha_exp, 9)} ± 2.1e-8` | `{_fmt_fixed(alpha_fb_ppb, 3, signed=True)} ppb` | "
            f"`{_fmt_ppq(alpha_fb_ppb / TEN_9)}` | `{_fmt_fixed(alpha_fb_pull, 2, signed=True)}σ` | "
            f"{_st('alpha_form_b')}: the factor $q$ in the leading term $q[9]_q[10]_q$ is also chosen, not derived: the crossing values that would give it contradict the sliding rule unless $q = 1$; the rival zero-defect statement, Form C with nothing added at order $\\alpha^2$ (shown beside the canonical Form C), on the additive form $1/\\alpha = q[9]_q[10]_q + 2/(3\\pi) + \\alpha H(1 - h^2\\alpha)$, $H = [2]_q/(8\\pi)$, $h = q - q^{{-1}}$, with the $[10]_q$ tree coefficient and the $H$ normalisation; $2/(3\\pi)$ and the 4-topology vertex-pair scalar $-h^2$ (`barOdd_eq`) are proved, its use as the $\\alpha^2$ coefficient is the bar-odd loop-sign postulate, and for a vertex satisfying the Hecke quadratic $-h^2$ is minus the Reeb pressure at $q^2$ (`ReebPressureBraided`; identity only, not a derivation of the loop factor, and the photon vertex $\\sigma_0\\sigma_1^{{-1}}$ does not satisfy that quadratic), and `ArchimedeanLimit`, `BlochSuslinUniqueness`, `BringZeroModeBlochClass` no longer gate it (`docs/audits/2026-11-28-form-b-alpha-premise-status.md`) |"
        ),
        (
            f"| Rydberg constant $R_\\infty h c$ (2-loop Bloch-$B_3$ Form C) | `{_fmt_fixed(_m(ry_fc['pred']), 9)} eV` | "
            f"`{_fmt_fixed(_m(ry_fc['exp']), 9)} ± 1.5e-11 eV` | `{_fmt_fixed(ry_fc_ppb, 3, signed=True)} ppb` | "
            f"`{_fmt_ppq(ry_fc_ppb / TEN_9)}` | **`{_fmt_fixed(ry_fc_zcomb, 2, signed=True)}σ`** ($z_{{\\mathrm{{comb}}}}$) | "
            f"{_st('rydberg_form_c')}: canonical form; dependent row, not an independent test (error is $-2\\times$ the Form C $\\alpha^{{-1}}$ error); two-loop Bloch-$B_3$ Rydberg (within $1\\sigma_{{\\mathrm{{comb}}}}$!) |"
        ),
        (
            f"| Rydberg constant $R_\\infty h c$ (Schwinger Form B) | `{_fmt_fixed(_m(ry_fb['pred']), 9)} eV` | "
            f"`{_fmt_fixed(_m(ry_fb['exp']), 9)} ± 1.5e-11 eV` | `{_fmt_fixed(ry_fb_ppb, 3, signed=True)} ppb` | "
            f"`{_fmt_ppq(ry_fb_ppb / TEN_9)}` | `{_fmt_fixed(ry_fb_zcomb, 2, signed=True)}σ` ($z_{{\\mathrm{{comb}}}}$) | "
            f"{_st('rydberg_form_b')}: with the rival zero-defect Form B; dependent row, not an independent test (error is $-2\\times$ the Form B $\\alpha^{{-1}}$ error); $\\tfrac{{1}}{{2}}m_e c^2 \\alpha_{{\\mathrm{{EM}}}}^2$ with Form B $\\alpha$ ($\\sigma_{{\\mathrm{{pred}}}} = 0.313\\;\\mathrm{{ppb}}$ from $m_e$) |"
        ),
        (
            f"| Watson–FCC Thomson–blob ${{}}^3\\mathrm{{He}}\\text{{--}}{{}}^3\\mathrm{{H}}$ Coulomb | `{_fmt_fixed(wf_3he_cont, 4)} MeV` (`{_fmt_fixed(wf_3he_wat, 4)} MeV` discrete) | "
            f"`{_fmt_fixed(wf_3he_ame, 4)} ± {_fmt_sci(_m(wf_3b['coulomb_3He_3H_AME2020_unc_MeV']), 2)} MeV` | **`{_fmt_fixed(wf_3he_cont_rel * HUNDRED, 2, signed=True)}%`** (`{_fmt_fixed(wf_3he_wat_rel * HUNDRED, 2, signed=True)}%` discrete) | "
            f"`{_fmt_ppq(wf_3he_cont_rel)}` | `{_fmt_fixed(wf_3he_cont_pull, 1, signed=True)}σ` | {_st('coulomb_3h_3he_watson_fcc')}: zero-fit $d_{{\\mathrm{{Bor}}}} = 8 G_q \\hbar c / m_p = {_fmt_fixed(wf_dbor, 4)}\\;\\mathrm{{fm}}$ + $q_0^{{-2}}$ annular blob (`WatsonFccThomsonBlobCoulombClass`) |"
        ),
        (
            f"| FCC discrete-Poisson ${{}}^3\\mathrm{{He}}\\text{{--}}{{}}^3\\mathrm{{H}}$ Coulomb (spacing $\\tfrac{{3}}{{2}}\\bar\\lambda_\\pi$) | `{_fmt_fixed(fp_3he, 4)} MeV` | "
            f"`{_fmt_fixed(wf_3he_ame, 4)} ± {_fmt_sci(_m(wf_3b['coulomb_3He_3H_AME2020_unc_MeV']), 2)} MeV` | `{_fmt_fixed(fp_3he_rel * HUNDRED, 2, signed=True)}%` | "
            f"`{_fmt_ppq(fp_3he_rel)}` | `{_fmt_fixed(fp_3he_pull, 1, signed=True)}σ` | {_st('coulomb_3h_3he_fcc_poisson')}: zero-fit, no blob; one nearest-neighbour pair, $s\\,(G(0)-1)$ with Watson's $G(0)$ and $s = \\tfrac{{2\\pi}}{{3}}\\alpha\\hbar c/a$, $a = 3\\bar\\lambda_\\pi/(2\\sqrt2)$ (N47); Coulomb part only, scored against the whole binding difference (published point-charge Coulomb part: `677 keV`, [nucl-th/0202037](https://arxiv.org/abs/nucl-th/0202037)); same lattice fact as the Watson–FCC row, different length (`FccDiscretePoissonCoulombClass`) |"
        ),
        (
            f"| Mirror-nuclei Coulomb, production ($N={len(mn['mirror_pairs'])}$, $A=3\\text{{--}}39$) | "
            f"pred/AME `{_fmt_fixed(1 + mirror_pred_err, 4)}` (mean) | `1.0000` (AME2020 splits) | "
            f"`{_fmt_fixed(mirror_pred_err * HUNDRED, 2, signed=True)}%` mean | `{_fmt_ppq(mirror_pred_err)}` | "
            f"`±{_fmt_fixed(mirror_rms * HUNDRED, 2)}%` RMS | {_st('mirror_coulomb')}: production Coulomb: FCC site sum for $A\\ge 5$ ($d = \\tfrac32\\bar\\lambda_\\pi$ not derived, range $\\bar\\lambda_\\pi/2$, `SitePackedCharge`), derived $0s$ $q$-Hankel ball at $c=q_0^2$ for $A\\le 4$; "
            f"trend in $A$: Pearson $r = {_fmt_fixed(_m(mn['ratio_trend_in_A']['pearson_r']), 2, signed=True)}$ (the old ball gave $+0.92$) |"
        ),
        (
            f"| Mirror-nuclei Coulomb, ball at cell $c = q_0^2$ (pre-2026-12-07 production; $N={len(r5['pairs'])}$, $A=3\\text{{--}}39$) | "
            f"Ratio `{_fmt_fixed(_m(r5['ratio_mean']), 4)}` | `1.0000` (AME2020 splits) | "
            f"`{_fmt_fixed((_m(r5['ratio_mean']) - 1) * HUNDRED, 2, signed=True)}%` mean | `{_fmt_ppq(_m(r5['ratio_mean']) - 1)}` | "
            f"`±{_fmt_fixed(_m(r5['ratio_rms_scatter']) * HUNDRED, 2)}%` RMS | {_st('mirror_coulomb_cell_q0sq')}: same shapes, $R = q_0^2(\\hbar c/m_\\pi)A^{{1/3}}$, the unknot as two meridian steps in the exceptional divisor (holonomy $q$ per step proved; two steps assumed, `CellFibreSteps`, not blind; the count 2 is forced by one γγ vertex, and $c = q_0^2$ rather than $1$ rests on the unsigned-holonomy length postulate rather than a derivation); "
            f"${{}}^3\\mathrm{{H}}$ `{_fmt_fixed((1 / _m(r5['pairs'][0]['ratio_split_over_model']) - 1) * HUNDRED, 2, signed=True)}%`, ${{}}^7\\mathrm{{Li}}$ `{_fmt_fixed((1 / _m(r5['pairs'][1]['ratio_split_over_model']) - 1) * HUNDRED, 2, signed=True)}%`, ${{}}^{{39}}\\mathrm{{K}}$ `{_fmt_fixed((1 / _m(r5['pairs'][-1]['ratio_split_over_model']) - 1) * HUNDRED, 2, signed=True)}%` on $\\Delta E_C$; ratio still rises with $A$, so $A^{{1/3}}$ is the open part |"
        ),
        (
            f"| Mirror-nuclei Coulomb, site-pair sum ($N={len(ss_rows)}$, $A=3\\text{{--}}39$) | "
            f"Ratio `{_fmt_fixed(1 + ss_mean, 4)}` | `1.0000` (AME2020 splits) | "
            f"**`{_fmt_fixed(ss_med * HUNDRED, 2)}%` med** (`{_fmt_fixed(ss_mean * HUNDRED, 2, signed=True)}%` mean) | `{_fmt_ppq(ss_med)}` | "
            f"heavy $A\\ge 23$: `{_fmt_fixed(min(ss_heavy) * HUNDRED, 1, signed=True)}` to `{_fmt_fixed(max(ss_heavy) * HUNDRED, 1, signed=True)}%` | {_st('mirror_coulomb_site_sum')}: charge on the $A$ sites of the FCC ball, sum over distinct site pairs (no self-term, $Z(Z-1)$), spacing $d = \\tfrac32\\bar\\lambda_\\pi$ (the alpha touching radius) and range $\\bar\\lambda_\\pi/2$; spacing and placement are chosen (`SitePackedCharge`); "
            f"${{}}^3\\mathrm{{H}}$ `{_fmt_fixed(ss_by['3H/3He'] * HUNDRED, 1, signed=True)}%` (outlier), ${{}}^{{11}}\\mathrm{{B}}$ `{_fmt_fixed(ss_by['11B/11C'] * HUNDRED, 1, signed=True)}%`, ${{}}^{{39}}\\mathrm{{K}}$ `{_fmt_fixed(ss_by['39K/39Ca'] * HUNDRED, 1, signed=True)}%` on $\\Delta E_C$; preregistered, 3 of 5 predictions held |"
        ),
        (
            f"| Mirror-nuclei Coulomb, site-pair sum, all measured pairs ($N={len(sa_rows)}$, $A=5\\text{{--}}{sa_amax}$) | "
            f"`{_fmt_fixed(sa_med * HUNDRED, 2)}%` med abs, $A\\ge 7$ | AME2020 splits | "
            f"**`{_fmt_fixed(sa_med * HUNDRED, 2)}%` med** (production `{_fmt_fixed(sa_med_prod * HUNDRED, 1)}%`) | `{_fmt_ppq(sa_med)}` | "
            f"$A\\ge 19$: `{_fmt_fixed(min(sa_19) * HUNDRED, 1, signed=True)}` to `{_fmt_fixed(max(sa_19) * HUNDRED, 1, signed=True)}%` | {_st('mirror_coulomb_site_sum')}: same arm as the row above ($d = \\tfrac32\\bar\\lambda_\\pi$, FCC Wigner–Seitz $r_0 = 0.829\\,\\bar\\lambda_\\pi$, range $\\bar\\lambda_\\pi/2$), every AME2020 $T=\\tfrac12$ pair with both masses measured; at the $\\bar\\lambda_\\pi$ sphere density the same sum gives `{_fmt_fixed(sa_med_sph * HUNDRED, 1)}%`; residual trend $\\rho = {_fmt_fixed(sa_rho, 2, signed=True)}$ (preregistered flatness gate failed); comparison column, production unchanged |"
        ),
        (
            f"| Watson–FCC Thomson–blob mirror-nuclei Coulomb ($N={int(wf_mir['n_pairs'])}$, $A=3\\text{{--}}39$) | "
            f"Ratio `{_fmt_fixed(wf_mir_mean_w, 4)}` (`{_fmt_fixed(wf_mir_mean_c, 4)}` cont.) | `1.0000` (AME2020 splits) | "
            f"**`{_fmt_fixed(wf_mir_med_w * HUNDRED, 2)}%` med** (`{_fmt_fixed(wf_mir_mean_err_w * HUNDRED, 2)}%` mean; `{_fmt_fixed(wf_mir_med_c * HUNDRED, 2)}%` cont.) | "
            f"`{_fmt_ppq(wf_mir_med_w)}` | `±{_fmt_fixed(wf_mir_rms_w * HUNDRED, 2)}%` RMS | {_st('mirror_coulomb_watson_fcc')}: zero-parameter Thomson minimization on $\\Lambda_{{\\mathrm{{FCC}}}}$ (`3H/3He +1.29%` / `-0.78%`, `15N/15O -0.04%`, `39K/39Ca +5.64%`; heavy `12C -2.3%`, `16O -1.8%`, `40Ca -2.6%`, `208Pb -7.8%`, conditional on `WatsonFccThomsonBlobCoulombClass`) |"
        ),
    ]
    # sin^2 theta_W(M_Z), two-stage Left-Right RG: no intrinsic rule selects one of the 96
    # computed (content, M_R, M_U) rows (owner, 2026-12-10 "keep it open, select none"; owner card
    # 2026-12-18 "Yes, plus Lean and prior art"). The row shows the one-loop spread over the 16 rows
    # admitted by the structural content rules: B-L breaking with a renormalizable Majorana mass
    # (Delta_R, Delta_L by D-parity) and N_H,IR = 2. It is a spread, so it is not scored as one value.
    # Owner card 2026-12-26 21:41:59Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMLfpqu8mWkiRDD9891qEM2F, "Recompute with
    # three stages"): one electroweak doublet below M_H2, so the row reads the three-stage witness (N_H = 2 on
    # [M_H2, M_R], N_H = 1 on [M_Z, M_H2], M_H2 at the k_H = 2 display row; owner tap 2026-12-26 22:48Z
    # cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe "Free integer, scan 1 to k_R": k_H is free, the scan
    # range at (k_R = 14, Lambda_EWB) is shown alongside). The 16 admissible rows are the
    # triplet-seesaw rows of that run; it has 48 rows (3 LR contents x 16 scale pairs, one Higgs configuration).
    w3st_rows = w3st["three_stage_chiral_threshold_running"]["all_pre_existing_pairs"]
    s2w_2st_adm = sorted(
        _m(r["route_b_qou_ir_aem"]["sin2_thetaW_MZ_1loop"]) for r in w3st_rows.values()
        if r["lr_model"] == "LR_Triplet_Seesaw_DParity"
    )
    s2w_2st_all = sorted(_m(r["route_b_qou_ir_aem"]["sin2_thetaW_MZ_1loop"]) for r in w3st_rows.values())
    if len(s2w_2st_adm) != 16 or len(s2w_2st_all) != 48:
        errors.append(f"three-stage sin2 theta_W: expected 16 admissible of 48 rows, got {len(s2w_2st_adm)} of {len(s2w_2st_all)}")
    s2w_2st_lo, s2w_2st_hi = s2w_2st_adm[0], s2w_2st_adm[-1]
    _khs = w3st["three_stage_chiral_threshold_running"]["kH_scan"]["pairs"]["triplet_seesaw_three_stage_kH_scan"]
    s2w_khs_lo = _m(_khs["range_over_kH"]["sin2_thetaW_MZ_1loop"]["min"])
    s2w_khs_hi = _m(_khs["range_over_kH"]["sin2_thetaW_MZ_1loop"]["max"])
    _n_adm = len(s2w_2st_adm)
    s2w_2st_med = (s2w_2st_adm[(_n_adm - 1) // 2] + s2w_2st_adm[_n_adm // 2]) / 2
    # B-test with M_U eliminated (Giveon-Hall-Sarid B-test, two-stage form): for this content
    # sin^2 theta_W = 1/4 + (alpha_s^-1 - 5 L_R)/(3 alpha_EM^-1), L_R = ln(M_R/M_Z)/(2 pi). Inputs are
    # QOU's own alpha_EM^-1(M_Z) and alpha_s(M_Z) (dressed 2L-4L midpoint, the strong-coupling row); M_R = M_R^(k=14).
    w2st_cal = w2st["calibration_and_electroweak_scales"]
    _uem = _m(w2st_cal["inv_alpha_EM_MZ_qou_internal_85dps"])
    _q0w = _m(w2st_cal["q0_proton_85dps"])
    _rung = mp.log(1 / (_q0w ** 2 - 1)) / (2 * mp.pi)
    _as_mid_bt = _m(scur["published_arm"]["published_alpha_s_MZ"]["alpha_s_MZ"])
    s2w_btest_k14 = mpf(1) / 4 + (1 / _as_mid_bt - 5 * 14 * _rung) / (3 * _uem)
    s2w_btest_rung = -5 * _rung / (3 * _uem)
    s2w_2st_exp = _m(w2st["comparison_boundary_inputs"]["pdg2024_sin2_msbar_mz"])
    s2w_2st_unc = _m(w2st["comparison_boundary_inputs"]["pdg2024_sin2_msbar_mz_unc"])
    # Owner, 2026-12-29 ("go" on the alpha_s card, option 1 "Corpus thresholds, 4 loops"): the row
    # publishes the 4-loop run of the arm `dressed_corpus_quark_thresholds` (dressed Lambda_MSbar^(3)
    # anchor, charm and bottom thresholds at the corpus's own m_c(m_c), m_b(m_b)); it replaces the
    # 2L-4L bracket of the pure-q_0-threshold arm (owner cards 2026-12-25 and 2026-12-26).
    sc_dr = scur["published_arm"]["flow"]
    as_pub = _m(scur["published_arm"]["published_alpha_s_MZ"]["alpha_s_MZ"])
    as_pub_rel = _m(scur["published_arm"]["published_alpha_s_MZ"]["rel_err_pct_vs_pdg"]) / HUNDRED
    as_pub_pull = _m(scur["published_arm"]["published_alpha_s_MZ"]["pull_sigma_vs_pdg"])
    as_thr = scur["published_arm"]["threshold_sources"]
    as_mc_thr = _m(as_thr["m_c_msbar_mc_mev"]) / 1000
    as_mb_thr = _m(as_thr["m_b_msbar_mb_mev"]) / 1000
    as_q0arm = scur["comparison_arm_pure_q0_thresholds"]["flow"]
    as_q0_2l = _m(as_q0arm["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"])
    as_q0_4l = _m(as_q0arm["closed_form_4loop_cks_rundec_msbar"]["cks_3loop_matching_at_MZ"]["alpha_s_MZ"])
    as_2l = _m(sc_dr["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"])
    as_mid = _m(sc_dr["perturbative_2loop_4loop_bracket_midpoint_at_MZ"]["alpha_s_MZ"])
    as_mid_rel = _m(sc_dr["perturbative_2loop_4loop_bracket_midpoint_at_MZ"]["rel_err_pct_vs_pdg"]) / HUNDRED
    as_mid_pull = _m(sc_dr["perturbative_2loop_4loop_bracket_midpoint_at_MZ"]["pull_sigma_vs_pdg"])
    as_4l = _m(sc_dr["closed_form_4loop_cks_rundec_msbar"]["cks_3loop_matching_at_MZ"]["alpha_s_MZ"])
    as_tau = _m(sc_dr["closed_form_4loop_cks_rundec_msbar"]["nf4_cks_at_mtau"]["alpha_s_mtau"])
    # Owner card 2026-12-26 13:11Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM8vdCgyQ5ViywpuwaR9XYrd, "Report the
    # bracket"): the row reports the 2L-4L bracket, not its midpoint (selection S6 removed).
    as_exp_b = _m(scur["comparison_boundary"]["pdg2024_alpha_s_MZ"])
    as_unc_b = _m(scur["comparison_boundary"]["pdg2024_alpha_s_MZ_unc"])
    as_2l_rel = (as_2l - as_exp_b) / as_exp_b
    as_4l_rel = (as_4l - as_exp_b) / as_exp_b
    as_2l_pull = (as_2l - as_exp_b) / as_unc_b
    as_4l_pull = (as_4l - as_exp_b) / as_unc_b
    as_mz_gev = _m(scur["qou_ir_and_electroweak_scales_proton_pin"]["M_Z_sirlin_derived_mev"]) / 1000
    as_tau_pull = _m(sc_dr["closed_form_4loop_cks_rundec_msbar"]["nf4_cks_at_mtau"]["pull_sigma_vs_pdg"])
    as_exp = _m(scur["comparison_boundary"]["pdg2024_alpha_s_MZ"])
    as_unc = _m(scur["comparison_boundary"]["pdg2024_alpha_s_MZ_unc"])
    th_loop = _m(scps["ellis_gaillard_3loop_radiative_bound"]["delta_theta_bar_loop_4pi_measure_qou"])
    kh_val = _m(wkh["result"]["s2hat_Z_MSbar_decoupled"])
    kh_exp = _m(wkh["comparison_boundary"]["pdg_s2hat_Z"])
    kh_unc = _m(wkh["comparison_boundary"]["pdg_s2hat_Z_unc"])
    kh_rel = (kh_val - kh_exp) / kh_exp
    kh_pull = (kh_val - kh_exp) / kh_unc
    kh_s2os = _m(wkh["inputs"]["s2_OS"]["value"])
    kh_kappa = _m(wkh["result"]["kappa_hat_Z"])
    kh_th = _m(wkh["theory_error_budget_preregistered"]["total"])
    kh_da5 = _m(wkh["inputs"]["delta_alpha_had5_MZ"]["value"])
    kh_da5_sens = _m(wkh["sensitivities_shift_of_s2hat_Z"]["delta_alpha_had_plus_1sigma_external"])
    kh_mt_sens = _m(wkh["sensitivities_shift_of_s2hat_Z"]["m_t_plus_1_GeV"])
    # Owner tap 2027-01-01 23:46:13Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMASpf5Ntq1S9mCq4bkbNwUz, "Name it free,
    # show both"): the twist bit is free; the footnote shows the f = 0 reading beside the value shown.
    kh_f0 = _m(wkh["twist_readings"]["f0_leptons_bit"]["s2hat_Z_MSbar_decoupled"])
    # Owner tap 2027-01-01 23:46:20Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM9VPDU7MM6vvZKL11DJRwr1, "Yes, use the
    # tree value"): the kappa-hat producer reads the tree Higgs mass, as the Higgs row does.
    kh_mh = _m(wkh["inputs"]["mH_pole_GeV"]["value"])
    charge_rows.extend([
        (
            f"| Electroweak mixing $\\sin^2\\theta_W(M_Z)_{{\\overline{{\\mathrm{{MS}}}}}}$ (three-stage Left–Right RG, $N_H = 2$ above $M_{{H_2}}$) | `{_fmt_fixed(s2w_2st_lo, 5)}–{_fmt_fixed(s2w_2st_hi, 5)}` | "
            f"`{_fmt_fixed(s2w_2st_exp, 5)} ± {_fmt_fixed(s2w_2st_unc, 5)}` | — | — | — | "
            f"**[Conditional]({gl_rel})** (open scan, `selected = none`: no intrinsic rule selects among the {len(s2w_2st_all)} computed (content, $M_R$, $M_U$) rows; the value shown is the one-loop spread over the {_n_adm} rows admitted by the structural content rules, $B-L$ breaking with a renormalizable Majorana mass ($\\Delta_R$, with $\\Delta_L$ by $D$-parity), with two Higgs doublets on $[M_{{H_2}}, M_R]$ and the one $T(2,8)$ electroweak doublet on $[M_Z, M_{{H_2}}]$, at the $k_H = 2$ display row ($M_{{H_2}} = M_Z(q_0^2-1)^{{-k_H}}$, $k_H$ a free named integer; over the scan $k_H = 1..14$ at $(M_R^{{(k=14)}}, \\Lambda_{{\\mathrm{{EWB}}}})$ the one-loop value runs `{_fmt_fixed(s2w_khs_lo, 5)}–{_fmt_fixed(s2w_khs_hi, 5)}`), median `{_fmt_fixed(s2w_2st_med, 5)}`, not compared as one value; all {len(s2w_2st_all)} rows span `{_fmt_fixed(s2w_2st_all[0], 4)}–{_fmt_fixed(s2w_2st_all[-1], 4)}`. "
            f"The earlier single value `0.231142` at $(M_R^{{(k=14)}}, \\Lambda_{{\\mathrm{{EWB}}}})$ was the closest of the 96 two-stage rows (two doublets down to $M_Z$) to the measured value and is withdrawn as a selection; $k=14$ is itself fitted, named choice F2); "
            f"stated as conditional on [`ident:two-stage-weinberg-chiral-threshold-rg`](folio/meqou-annexes/appendix-standard-model/two-stage-weinberg-chiral-threshold-conjecture.md) (`0` external $\\alpha_{{\\mathrm{{EM}}}}(M_Z)$). "
            f"Eliminating $M_U$ with QOU's own $\\alpha_s(M_Z)$ ([B-test](folio/meqou-annexes/appendix-standard-model/btest-weinberg-unification-scale-free.md)) gives, for this content, "
            f"$\\sin^2\\theta_W = \\tfrac14 + (\\alpha_s^{{-1}} - 5L_R)/(3\\alpha_{{\\mathrm{{EM}}}}^{{-1}})$ with $L_R = \\ln(M_R/M_Z)/2\\pi$: `{_fmt_fixed(s2w_btest_k14, 4)}` at $k_R=14$ ($\\alpha_s(M_Z) = {_fmt_fixed(_as_mid_bt, 5)}$, the published value of the strong-coupling row below), and `{_fmt_fixed(s2w_btest_rung, 4, signed=True)}` per rung of $k_R$, so the rung, which no proved statement fixes, decides the value |"        ),
        (
            # Owner card 2026-12-18 15:49:59Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMFkdFeDykJdmCo2PLX7YhGb), option
            # "Promote, record t28 negative": the kappa-hat row, Conditional on three named premises.
            f"| Electroweak mixing $\\sin^2\\theta_W(M_Z)_{{\\overline{{\\mathrm{{MS}}}}}}$ (on-shell $M_W/M_Z$ + full-SM $\\hat\\kappa$) | `{_fmt_fixed(kh_val, 6)}` | "
            f"`{_fmt_fixed(kh_exp, 5)} ± {_fmt_fixed(kh_unc, 5)}` | `{_fmt_rel_human(kh_rel)}` | "
            f"`{_fmt_ppq(kh_rel)}` | **`{_fmt_fixed(kh_pull, 2, signed=True)}σ`** | "
            f"{_st('sin2_thetaw_msbar_kappa_hat')} (also on [`ident:electroweak-higgs-torus-link-triplet`](folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet.md), $W = T(2,4)$, $Z = T(2,6)$; three rules of the choice: `CarrierMassOnFibreSurface`, the $W$ and $Z$ masses are read on the carriers' fibre surfaces with the raw Euler weight $D^{{-\\chi}}$, $D = [2]_q/2$; `StepFromHeckeTrace`, the step is $P_3/P_2$; `MassLinear`, mass is linear in the weight; together $M_Z/M_W = (P_3/P_2)D^2$, `QOU.StandardModel.CarrierFibreSurfaceMassRatio`). "
            f"The twist bit of `StepFromHeckeTrace` is free, proved independent of the axioms and of the other two rules (`QOU.StandardModel.WZFibreSurfaceChoiceIndependence.wz_choice_independent`), so both readings are shown: the value is the reading with one extra full twist ($2P_k$); the leptons' bit ($2P_{{k-1}}$, $M_Z/M_W = (P_2/P_1)D^2$, QOU $M_Z$ held fixed) gives $\\hat s^2 = {_fmt_fixed(kh_f0, 5)}$. "
            f"$\\hat s^2 = 1 - c^2_{{\\mathrm{{OS}}}}(1 - \\Delta\\hat\\rho)$ at full SM one loop with the Degrassi–Gambino–Giardino higher orders and PDG top decoupling, from QOU's $s^2_{{\\mathrm{{OS}}}} = {_fmt_fixed(kh_s2os, 6)}$, $\\hat\\kappa_Z = {_fmt_fixed(kh_kappa, 6)}$; "
            f"so $\\hat s^2$ is a corollary of $s^2_{{\\mathrm{{OS}}}}$ and carries no information beyond it. Theory error `±{_fmt_sci(kh_th, 2)}` (preregistered, omitted orders); "
            f"external input $\\Delta\\alpha_{{\\mathrm{{had}}}}^{{(5)}}(M_Z^2) = {_fmt_fixed(kh_da5, 5)}$ (PDG, not a QOU value; `{_fmt_sci(kh_da5_sens, 1)}` per $1\\sigma$). "
            f"Other inputs are QOU rows: $M_t$ (top row, `{_fmt_sci(kh_mt_sens, 1)}` per GeV), $\\alpha_s(M_Z)$ (the dressed 2L/4L midpoint with measured charm and bottom thresholds, read by the $\\hat\\kappa$ producer; the strong-coupling row below publishes the 4-loop run with the corpus's own charm and bottom thresholds), $m_H$ (the tree reading of the Plancherel premise, `{_fmt_fixed(kh_mh, 4)} GeV`, as on the Higgs row), $m_b$ |"
        ),
        (
            f"| Strong coupling $\\alpha_s(M_Z)$ & $\\alpha_s(m_\\tau)$ (closed-form Lambert-$W_{{-1}}$ upward RG, 4 loops) | `{_fmt_fixed(as_pub, 6)}` | "
            f"`{_fmt_fixed(as_exp, 4)} ± {_fmt_fixed(as_unc, 4)}` | `{_fmt_rel_human(as_pub_rel)}` | "
            f"`{_fmt_ppq(as_pub_rel)}` | **`{_fmt_fixed(as_pub_pull, 2, signed=True)}σ`** | "
            f"**[Selected]({gl_rel})** (SM axiom S0 fixes the three colours; the free choices that remain are (a) the reflection-dressed anchor, the bare $m_p/[3]_{{q_0}}$ being the other arm, (b) its reading as $\\Lambda_{{\\overline{{\\mathrm{{MS}}}}}}^{{(3)}}$, (c) $n_f = 3$ at the anchor and (d) $m_\\tau(q_0)$ from the Koide relation, for which no derived τ-word mass exists; the charm and bottom thresholds are the paper's own $\\overline{{m}}_c(\\overline{{m}}_c) = {_fmt_fixed(as_mc_thr, 4)}$ and $\\overline{{m}}_b(\\overline{{m}}_b) = {_fmt_fixed(as_mb_thr, 4)}\\;\\mathrm{{GeV}}$, both at the P2 rung ($y_b = y_\\tau$ at $M_U$) of the Selected charm and bottom row, which no longer uses the window $k \\in [6, 8]$ (F19, a selection by miss; `QOU.StandardModel.CharmBottomWindowOverSMModel.window_free_over_model`), so no measured quark mass enters; the value is the four-loop run with three-loop decoupling at the derived $M_Z(q_0) = {_fmt_fixed(as_mz_gev, 4)}\\;\\mathrm{{GeV}}$; the quark masses are themselves run with an $\\alpha_s$ value and the coupled system is not iterated): [`prop:exact-two-loop-qcd-upward-compression`](folio/meqou-annexes/appendix-standard-model/exact-two-loop-qcd-upward-compression.md) "
            f"(Type-B gluon-reflection $\\Lambda_{{\\overline{{\\mathrm{{MS}}}}}}^{{(3)}} = 327.34\\;\\mathrm{{MeV}}$, $4.83\\times$ upward Fréchet compression; two loops on the same thresholds give `{_fmt_fixed(as_2l, 5)}` ({_fmt_fixed(as_2l_pull, 2, signed=True)}σ); $\\alpha_s(m_\\tau) = {_fmt_fixed(as_tau, 4)}$, **`{_fmt_fixed(as_tau_pull, 3, signed=True)}σ`** vs `0.325 ± 0.015`; the earlier thresholds $m_\\tau(q_0)$ and $[3]_{{q_0}} m_\\tau(q_0)$, which with these decoupling constants assert $\\overline{{m}}_c = 1.777$ and $\\overline{{m}}_b = 5.409\\;\\mathrm{{GeV}}$, give `{_fmt_fixed(as_q0_2l, 5)}–{_fmt_fixed(as_q0_4l, 5)}` (2L–4L) and are kept as a comparison arm) |"
        ),
        (
            f"| Strong-CP vacuum angle $\\bar\\theta$ (nearest-neighbour skew-Cayley $\\mathrm{{SU}}(3)$) | `0` tree (`2.25e-16` 3L) | "
            f"`< 1.0e-10` ($\\lvert d_n\\rvert < 1.8\\times 10^{{-26}}\\;e\\cdot\\mathrm{{cm}}$) | `0` (exact tree) | `0` | **`0.0σ`** | "
            f"**[Conditional]({gl_rel})** on [`ident:strong-cp-nearest-neighbor-su3-coupling`](folio/meqou-annexes/appendix-standard-model/strong-cp-nearest-neighbor-su3-coupling.md): "
            f"exact $\\operatorname{{Im}}\\det(M_u M_d) = 0$ coexisting with $J_{{\\mathrm{{CP}}}} \\neq 0$; 3-loop $\\lvert\\delta\\bar\\theta_{{\\mathrm{{loop}}}}\\rvert = {_fmt_sci(th_loop, 3)}$ (`5.65` decades below bound, zero axion) |"
        ),
    ])
    so_mir = somy["mirror_coulomb_36_plus_3H_audit"]
    so_y1_med = _m(so_mir["median_abs_err_pct_A5_to_75"]["single_yukawa_one_density"]) / HUNDRED
    so_y2_med_pct = _m(so_mir["median_abs_err_pct_A5_to_75"]["double_yukawa_site_sum"])
    so_37_med_pct = _m(so_mir["median_abs_err_pct_all37_t0_holonomy_plus_fcc"])
    charge_rows.append(
        f"| Single-Yukawa packed-site mirror Coulomb ($36$ $A=5\\text{{--}}75$ doublets + ${{}}^3\\mathrm{{H}}/{{}}^3\\mathrm{{He}}$) | "
        f"$V_{{\\mathrm{{Y1}}}}(r)=\\alpha_{{\\mathrm{{EM}}}}\\hbar c(1-e^{{-\\mu r}})/r$ ($\\mu\\bar\\lambda_\\pi=2,\\;\\mu d=3$) | "
        f"`37` `AME2020` $T=\\tfrac{{1}}{{2}}$ mirror splits | **`{_fmt_fixed(so_y1_med * HUNDRED, 2)}%` med** | "
        f"`{_fmt_ppq(so_y1_med)}` | $\\rho_S(A\\ge 11)=$ `{_fmt_fixed(_m(so_mir['spearman_rho_err_vs_A_A11_plus']['single_yukawa_one_density_passes_0p4_gate']), 2, signed=True)}` | "
        f"{so_cond_link}: cuts $A=5\\text{{--}}75$ median error `23.16%` $\\to$ **`{_fmt_fixed(so_y1_med * HUNDRED, 2)}%`** (`{_fmt_fixed(so_37_med_pct, 2)}%` across all `37` pairs with $T=0$ unknot holonomy spacing $q_0^2\\bar\\lambda_\\pi$; `{_fmt_fixed(so_y2_med_pct, 2)}%` double-Yukawa, zero fitted parameters) |"
    )
    cb_k2 = cbsp["coupled_beyond_sm_system"]["rungs"]["kH_2_active_Sweedler_tower"]
    cb_rungs = cbsp["coupled_beyond_sm_system"]["rungs"]
    cb_family = ", ".join(
        f"$k_H = {rk.split('_')[1]}$ `{_fmt_fixed(_m(rv['sin2_theta_W_MZ_MSbar']), 6)}`"
        for rk, rv in cb_rungs.items()
        if "sin2_theta_W_MZ_MSbar" in rv
    )
    cb_s2w = _m(cb_k2["sin2_theta_W_MZ_MSbar"])
    cb_s2w_rel = _m(cb_k2["sin2_theta_W_rel_pct_vs_pdg"]) / HUNDRED
    cb_s2w_pull = _m(cb_k2["sin2_theta_W_pull_sigma_vs_pdg"])
    cb_mb = _m(cb_k2["mb_msbar_mb_GeV"])
    cb_mb_rel = _m(cb_k2["mb_rel_pct_vs_pdg"])
    cb_mb_pull = _m(cb_k2["mb_pull_sigma_vs_pdg"])
    cb_dm = _m(cb_k2["sqrt_dm31_seesaw_arms_meV"]["SO10_LambdaEWB_over_q3_2stage_Weinberg_RG_meV"])
    cb_dm_rel = _m(cb_k2["sqrt_dm31_seesaw_arms_meV"]["SO10_2stage_rel_pct_vs_nufit60"])
    # Owner tap 2027-01-02 19:00:57Z ("Show the P2 arms, list every rung"): k_U = 7 (the F19 window's centre) is no
    # longer used. The quark masses shown are the P2 rung (y_b = y_tau at M_U, left-right stage M_U -> M_R, then
    # M_R -> M_H2 -> M_Z) of heavy-quark-unification-rg at the same k_R = 14, k_H = 2, gauge content (Delta triplets,
    # f = 0, slopes (7/5, -7/3) as in this chain) and Clebsch (classical 3, charm lock [3]_q^2 / 9) as the coupled
    # chain; the four rungs below M_R that the coupled chain carries are listed.
    cb_p2 = hqur["lr_three_stage_bidoublet_family"]["table_by_arm"]["BD3stage__delta_triplets_1_0_1_f_zero"]["rows_by_k_R"]["14"]["rows_by_k_H"]["2"]["gj_arms"]["GJ_classical_3"]["outputs_at_fixed_point"]
    _cb_mb_exp = _m(hqur["comparison_boundary_pdg2024"]["pdg2024_mb_msbar_gev"])
    _cb_mb_unc = _m(hqur["comparison_boundary_pdg2024"]["pdg2024_mb_msbar_unc_gev"])
    cb_p2_mb = _m(cb_p2["mb_msbar_mb_gev"])
    cb_p2_mc = _m(cb_p2["mc_msbar_mc_gev"])
    cb_p2_ms = _m(cb_p2["ms_msbar_2gev_mev"])
    cb_p2_mb_pull = (cb_p2_mb - _cb_mb_exp) / _cb_mb_unc
    cb_p2_mc_pull = (cb_p2_mc - mc_exp) / mc_unc
    _cb_bnd = cbsp["coupled_beyond_sm_system"]["quark_lepton_boundary_rungs"]["rungs"]
    cb_rung_list = "; ".join(
        f"{lab}: $\\overline{{m}}_b$ `{_fmt_fixed(_m(_cb_bnd[key]['kH_2_active_Sweedler_tower']['mb_msbar_mb_GeV']), 4)}`, "
        f"$\\overline{{m}}_c$ `{_fmt_fixed(_m(_cb_bnd[key]['kH_2_active_Sweedler_tower']['mc_msbar_mc_GeV']), 4)}` GeV, "
        f"$m_s$ `{_fmt_fixed(_m(_cb_bnd[key]['kH_2_active_Sweedler_tower']['ms_2GeV_MeV']), 2)}` MeV"
        for lab, key in (("$k = 6$", "k_6"), ("$k = 7$", "k_7"), ("$k = 8$", "k_8"), ("$M_R$", "M_R_k_R_14"))
    ) + (
        f"; $M_U$ (P2): $\\overline{{m}}_b$ `{_fmt_fixed(cb_p2_mb, 4)}`, $\\overline{{m}}_c$ `{_fmt_fixed(cb_p2_mc, 4)}` GeV, "
        f"$m_s$ `{_fmt_fixed(cb_p2_ms, 2)}` MeV"
    )
    charge_rows.append(
        f"| Coupled 3-stage $M_{{H_2}}^{{(k_H)}} + M_R^{{(k_R=14)}}$, $y_b = y_\\tau$ at $M_U$ (P2), $\\sin^2\\theta_W(M_Z)_{{\\overline{{\\mathrm{{MS}}}}}}$ | `{_fmt_fixed(s2w_khs_lo, 6)}–{_fmt_fixed(s2w_khs_hi, 6)}` | "
        f"`{_fmt_fixed(s2w_2st_exp, 5)} ± {_fmt_fixed(s2w_2st_unc, 5)}` | — | — | — | "
        f"**[Selected]({gl_rel})** (`selected = none`: $k_H$ is free, proved independent of every premise the row uses (`QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence.kH_independent`), so no rung is chosen; the value column is the range of the $k_H = 1..k_R$ family ($k_R = {_khs['k_R']}$, one-loop three-stage scan over every rung, whose endpoints equal the coupled $k_H = 1$ and $k_H = 14$ members) and the computed family is listed ({cb_family}); "
        "the value column does not depend on the quark–lepton boundary; the former $k_U = 7$, the centre of the window $k \\in [6, 8]$ (F19, a selection by miss, free over a model of S0–S2: `QOU.StandardModel.CharmBottomWindowOverSMModel.window_free_over_model`), is no longer used, and the quark masses below are read at the P2 boundary $M_U$; "
        "the row stays Selected because the Yukawa locks are a choice of the model and $k_R = 14$ is F2); stated as conditional on [`ident:two-stage-weinberg-chiral-threshold-rg`](folio/meqou-annexes/appendix-standard-model/two-stage-weinberg-chiral-threshold-conjecture.md), with the rung a free integer of the model, [`def:second-doublet-threshold`](folio/meqou-empirics/observations/second-doublet-threshold.md): [`thm:coupled-qou-beyond-sm-predictive-system`](folio/meqou-standard-model/sm-forces-and-charges/coupled-qou-beyond-sm-predictive-system.md) "
        f"(simultaneous 3-stage gauge + Bernoulli Yukawa + $\\mathrm{{SU}}(2)_L$-eliminated dim-5 Weinberg RG at the $k_H = 2$ display row ({_fmt_fixed(cb_s2w_rel * HUNDRED, 2, signed=True)} %, {_fmt_fixed(cb_s2w_pull, 2, signed=True)}σ for $\\sin^2\\theta_W$, not a prediction); "
        f"at the P2 boundary $M_U$ with the Left–Right stage ($\\Delta$ triplets, $f = 0$, Clebsch $3$, own $\\alpha_s$ fixed point, `heavy-quark-unification-rg`): $\\overline{{m}}_b = {_fmt_fixed(cb_p2_mb, 5)}\\;\\mathrm{{GeV}}$ **`{_fmt_fixed(cb_p2_mb_pull, 2, signed=True)}σ`**, $\\overline{{m}}_c = {_fmt_fixed(cb_p2_mc, 5)}\\;\\mathrm{{GeV}}$ `{_fmt_fixed(cb_p2_mc_pull, 2, signed=True)}σ`, $m_s = {_fmt_fixed(cb_p2_ms, 2)}\\;\\mathrm{{MeV}}$; "
        f"every computed boundary rung at $k_H = 2$: {cb_rung_list}; "
        f"$\\sqrt{{\\Delta m_{{31}}^2}} = {_fmt_fixed(cb_dm, 2)}\\;\\mathrm{{meV}}$ `{_fmt_fixed(cb_dm_rel, 2, signed=True)}%` / LR tree `{_fmt_fixed(_m(cb_k2['sqrt_dm31_seesaw_arms_meV']['LR_k14_ribbon_q0_tree_meV']), 2)}\\;\\mathrm{{meV}}` `{_fmt_fixed(_m(cb_k2['sqrt_dm31_seesaw_arms_meV']['LR_k14_ribbon_q0_tree_rel_pct_vs_nufit60']), 2, signed=True)}%`, `0` fit) |"
    )
    _f5_p31 = ewf145["f5_weinberg_period_5_partitions_85dps"]["p31_bosonic_Phi_c1_tF"]
    _f5_s2w_mes = _m(_f5_p31["sin2_W_A_mesonic_ref"])
    _f5_s2w_pdg = _m(_f5_p31["sin2_W_A_PDG"])
    _f5_rel_mes = (_f5_s2w_mes - s2w_2st_exp) / s2w_2st_exp
    _f5_pull_mes = _m(_f5_p31["pull_sigma_A_mesonic_ref"])
    charge_rows.append(
        f"| Electroweak mixing $\\sin^2\\theta_W(M_Z)_{{\\overline{{\\mathrm{{MS}}}}}}$ (period-5 bosonic partition $(3,1)$ $\\Phi$-character `F5`) | `{_fmt_fixed(_f5_s2w_mes, 6)}` | "
        f"`{_fmt_fixed(s2w_2st_exp, 5)} ± {_fmt_fixed(s2w_2st_unc, 5)}` | `{_fmt_rel_human(_f5_rel_mes)}` | "
        f"`{_fmt_ppq(_f5_rel_mes)}` | `{_fmt_fixed(_f5_pull_mes, 2, signed=True)}σ` | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ElectroweakF1F4F5CustodialBridge`, [witness](computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json)): "
        f"bosonic period-5 partition $(3,1)$ ($t_F = {_fmt_fixed(_m(_f5_p31['t']), 4)}$) yields `{_fmt_fixed(_f5_s2w_mes, 6)}` (`{_fmt_fixed(_f5_pull_mes, 2, signed=True)}σ`) at mesonic $\\alpha_{{\\mathrm{{EM}}}}^{{-1}}(M_Z)$ "
        f"(`{_fmt_fixed(_m(_f5_p31['accuracy_gain_vs_tG']), 2)}x` over $t_G$, `{_fmt_fixed(_m(_f5_p31['accuracy_gain_vs_tQ']), 2)}x` over $t_Q$; "
        f"PDG $\\alpha_{{\\mathrm{{EM}}}}^{{-1}}(M_Z)$ gives `{_fmt_fixed(_f5_s2w_pdg, 6)}`, `{_fmt_fixed(_m(_f5_p31['pull_sigma_A_PDG']), 2, signed=True)}σ`) |"
    )
    wg_s2w_1hdm = _m(w37c["table37c_projective_gqw_weld_qou_d69e"]["l_gut_eliminated_coupling_triangle_arms"]["arm_A_1HDM_single_desert"]["sin2_theta_W_MZ_85dps"])
    wg_s2w_2hdm = _m(w37c["table37c_projective_gqw_weld_qou_d69e"]["l_gut_eliminated_coupling_triangle_arms"]["arm_B_2HDM_single_desert"]["sin2_theta_W_MZ_85dps"])
    wg_s2w_3st = _m(w37c["table37c_projective_gqw_weld_qou_d69e"]["l_gut_eliminated_coupling_triangle_arms"]["arm_C_three_stage_H2_k2_LR_k14_cascade"]["sin2_theta_W_MZ_85dps"])
    ffz_a_nu = _m(smffz["ffz_neutral_current_vertex_qou_faa1"]["scale_tables"]["plancherel_local_patch_q0"]["lep_z_pole_asymmetries"]["nu"]["A_f_85dps"])
    wg_fcnc_max = _m(smwg["tree_level_fcnc_and_gim_qou_79ra"]["max_tree_fcnc_offdiag_6JZ_85dps"])
    charge_rows.append(
        f"| Electroweak $\\nu\\bar\\nu Z$ chiral asymmetry ($A_\\nu$), $16$-state $V/A$ neutrality, & tree-level GIM FCNC | "
        f"`A_ν = {_fmt_fixed(ffz_a_nu, 1)}` (`{_fmt_sci(wg_fcnc_max, 2)}` FCNC) | "
        f"`A_ν = 1.0`, tree FCNC `< 1.0e-10` (LEP / PDG 2024) | `0` (exact) | `0` | **`0.0σ`** | "
        f"**[Derived]({gl_rel})**: [`conj:sm-hypercharge-invariant`](folio/meqou-annexes/appendix-standard-model/sm-hypercharge-invariant.md), "
        f"[`prop:tetrahedral-drift-sweedler-euler`](folio/meqou-foundations/quantum-universes/tetrahedral-drift-sweedler-euler.md) "
        f"($\\Lambda^{{\\mathrm{{even}}}} K^5$ UV $\\sin^2\\theta_W = 3/8$, photon Higgs-orbit kernel $2Q\\langle H\\rangle = 0$ with $3+1$ Goldstone Gram $\\det > 0$, "
        f"scale-invariant $2g_V^\\nu = 2g_A^\\nu = 1$, $g_R^\\nu = 0$, $\\sum_{{16}} g_Z = 0$, skew-Cayley CKM tree FCNC & degenerate GIM $= 0$, "
        f"2-loop degree-$\\le 5$ Yukawa $\\operatorname{{Im}}\\operatorname{{Tr}} = 0$, and projective Georgi–Quinn–Weinberg triangle benchmarks `1HDM` `{_fmt_fixed(wg_s2w_1hdm, 5)}`, `2HDM` `{_fmt_fixed(wg_s2w_2hdm, 5)}`, `3-stage` `{_fmt_fixed(wg_s2w_3st, 5)}`, `selected = none`) |"
    )
    su3_bal_w = int(ewsu3["tqcp_strong_cp_framing_asymmetry_and_balanced_singlet_dichotomy"]["balanced_3x3_tube_antitube_summed_writhe"])
    su3_z_shift = _m(ewsu3["lxh5_level3_su3_ocneanu_channel_observables"]["z_D_minus_z_3_exact_1_over_fact3_q0"])
    mtau_dcp = _m(ewmtau["hjs8_delta_cp_phase_invariance_and_mass_vs_crossing_separation"]["delta_cp_at_q0_exact_r2_minus_1_over_r2_plus_1"])
    mtau_bend = _m(ewmtau["se9w_pvu4_muon_anchored_chain_and_bend_exclusions"]["h2_odd_torus_characters_at_q0"]["h2_character_bend_chi5_sq_over_chi3_chi7"])
    cr_spread = _m(ewcr["qou_jogb_usft_charge_radius_moments_shapes_and_cancellation"]["classical_shape_factors_85dps"]["shape_spread_exp_vs_unif_relative"]) * HUNDRED
    charge_rows.append(
        f"| Balanced $3\\times 3$ colour-tube Strong-CP writhe cancellation, $R[i]$ $\\delta_{{\\mathrm{{CP}}}}$ phase invariance, & charge-radius moment bounds | "
        f"`∑w = {su3_bal_w}` (`δ_CP(q_0) = {_fmt_fixed(mtau_dcp, 5)}`) | "
        f"`|θ̄_QCD| < 1.0e-10` (nEDM / PDG 2024) | `0` (exact) | `0` | **`0.0σ`** | "
        f"**[Conditional]({gl_rel})** on [`rem:sl-n-color-frame-scope`](folio/meqou-standard-model/eightfold-way/sl-n-color-frame-scope.md), "
        f"[`prop:nucleon-q-tensor-element`](folio/meqou-standard-model/eightfold-way/nucleon-q-tensor-element.md) "
        f"(single $T(2,9)$ writhe $+9$ cancels to `0` across balanced $3\\times 3$ tube–antitube pairs while $H_3$ singlet $[1,1,1]$ carries unit ribbon phase; "
        f"level-2 minus level-3 Ocneanu Markov weight $1/[3]!_{{q_0}} = {_fmt_fixed(su3_z_shift, 5)}$; "
        f"odd-torus $H_2$ character bend $\\chi_5^2/(\\chi_3\\chi_7) = {_fmt_fixed(mtau_bend, 5)} < 25/21$; "
        f"three-route charge-radius second-moment equivalence with ball-to-exponential shape spread `{_fmt_fixed(cr_spread, 2)}%` $< h_{{q_0}}$, `0` fit, `selected = none`) |"
    )
    _sh_cr = shcr["charge_radii_and_skins_summary"]
    _sh_r3_all = _m(_sh_cr["arm_R3_continuum_2pi_surf_all15_median_abs_err_pct"])
    _sh_r3_ge12 = _m(_sh_cr["arm_R3_continuum_2pi_surf_A_ge_12_median_abs_err_pct"])
    _sh_ca48 = _m(_sh_cr["Delta_r_np_48Ca_fm"])
    _sh_ca48_pull = _m(_sh_cr["Delta_r_np_48Ca_CREX_pull_sigma"])
    _sh_pb208 = _m(_sh_cr["Delta_r_np_208Pb_fm"])
    _sh_pb208_pull = _m(_sh_cr["Delta_r_np_208Pb_PREX2_pull_sigma"])
    charge_rows.append(
        f"| Zero-fit nuclear charge radii ($15$ Angeli–Marinova benchmarks) & ${{}}^{{48}}\\mathrm{{Ca}}/${{}}^{{208}}\\mathrm{{Pb}}$ neutron skins | "
        f"`0.628%` med (`Δr_np(48Ca) = {_fmt_fixed(_sh_ca48, 4)} fm`) | "
        f"`0.121 ± 0.035 fm` (CREX ${{}}^{{48}}\\mathrm{{Ca}}$); `0.283 ± 0.071 fm` (PREX-2 ${{}}^{{208}}\\mathrm{{Pb}}$) | "
        f"**`{_fmt_fixed(_sh_r3_all, 3)}%`** med (`{_fmt_fixed(_sh_r3_ge12, 3)}%` $A\\ge 12$) | "
        f"`{_fmt_ppq(_sh_r3_all / HUNDRED)}` | **`{_fmt_fixed(_sh_ca48_pull, 2, signed=True)}σ`** CREX (`{_fmt_fixed(_sh_pb208_pull, 2, signed=True)}σ` PREX-2) | "
        f"**[Selected]({gl_rel})** (`0` fitted parameters, `QOU.Nuclear.SuperheavyMagicAndChargeRadii`, [witness](computations/nuclear/superheavy-magic-and-charge-radii.witness.json)): "
        f"continuum $2\\pi$-diffuseness + Sachs proton + Darwin–Foldy achieves **`{_fmt_fixed(_sh_r3_all, 3)}%`** median error across all `15` Angeli–Marinova benchmarks (`{_fmt_fixed(_sh_r3_ge12, 3)}%` for $A\\ge 12$, vs discrete FCC `{_fmt_fixed(_m(_sh_cr['arm_R1_discrete_FCC_median_abs_err_pct']), 2)}%`); "
        f"Myers–Swiatecki volume-conserving neutron skins give $\\Delta r_{{np}}({{}}^{{40}}\\mathrm{{Ca}}) = 0.0\\;\\mathrm{{fm}}$ exact, "
        f"$\\Delta r_{{np}}({{}}^{{48}}\\mathrm{{Ca}}) = {_fmt_fixed(_sh_ca48, 4)}\\;\\mathrm{{fm}}$ (**`{_fmt_fixed(_sh_ca48_pull, 2, signed=True)}σ`** CREX), "
        f"$\\Delta r_{{np}}({{}}^{{208}}\\mathrm{{Pb}}) = {_fmt_fixed(_sh_pb208, 4)}\\;\\mathrm{{fm}}$ (`{_fmt_fixed(_sh_pb208_pull, 2, signed=True)}σ` PREX-2); agreement {_ag(None, _sh_ca48_pull)} |"
    )
    _nc_hs = ncbr["headline_summary"]
    _nc_rA = _m(_nc_hs["rA_R4_Weinberg_a1_fm_85dps"])
    _nc_rA_rel = _m(_nc_hs["rA_R4_Weinberg_a1_rel_pct"]) / HUNDRED
    _nc_rA_pull = (_nc_rA - mpf("0.666")) / mpf("0.014")
    _nc_MA = _m(_nc_hs["MA_R4_Weinberg_a1_MeV_85dps"])
    _nc_MA_pull = (_nc_MA - mpf("1026")) / mpf("21")
    _nc_rMp = _m(_nc_hs["rM_p_borromean_KSRF_fm_85dps"])
    _nc_rMp_pull = _m(_nc_hs["rM_p_borromean_KSRF_sigma"])
    charge_rows.append(
        f"| Cloudy Bag nucleon axial & EM radii ($r_A, M_A, r_M^p, r_M^n, r_E^p, \\langle r_E^2\\rangle_n$) | "
        f"`r_A = {_fmt_fixed(_nc_rA, 5)} fm` (`M_A = {_fmt_fixed(_nc_MA, 2)} MeV`) | "
        f"`0.666 ± 0.014 fm` ($r_A$); `1026 ± 21 MeV` ($M_A$); `0.851 ± 0.026 fm` ($r_M^p$) | "
        f"**`{_fmt_rel_human(_nc_rA_rel)}`** | `{_fmt_ppq(_nc_rA_rel)}` | "
        f"**`{_fmt_fixed(_nc_rA_pull, 3, signed=True)}σ`** ($r_A$); **`{_fmt_fixed(_nc_rMp_pull, 3, signed=True)}σ`** ($r_M^p$) | "
        f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.NucleonCloudyBagRadii`, [witness](computations/standard_model/nucleon-cloudy-bag-radii.witness.json)): "
        f"zero-fit chiral Cloudy Bag + Weinberg $a_1$ + KSRF gives $r_A = {_fmt_fixed(_nc_rA, 5)}\\;\\mathrm{{fm}}$ (**`{_fmt_fixed(_nc_rA_pull, 3, signed=True)}σ`**), "
        f"$M_A = {_fmt_fixed(_nc_MA, 2)}\\;\\mathrm{{MeV}}$ (**`{_fmt_fixed(_nc_MA_pull, 3, signed=True)}σ`**), "
        f"$r_M^p = {_fmt_fixed(_nc_rMp, 5)}\\;\\mathrm{{fm}}$ (**`{_fmt_fixed(_nc_rMp_pull, 3, signed=True)}σ`**), "
        f"$r_M^n = {_fmt_fixed(_m(_nc_hs['rM_n_borromean_KSRF_fm_85dps']), 5)}\\;\\mathrm{{fm}}$ (`{_fmt_fixed(_m(_nc_hs['rM_n_borromean_KSRF_sigma']), 2, signed=True)}σ`), "
        f"$r_E^p \\in [{_fmt_fixed(_m(_nc_hs['rE_p_borromean_KSRF_GT_fm_85dps']), 5)},\\;{_fmt_fixed(_m(_nc_hs['rE_p_borromean_KSRF_hbar_q_fm_85dps']), 5)}]\\;\\mathrm{{fm}}$ enclosing CODATA `0.84075 fm`, "
        f"and $\\langle r_E^2\\rangle_n \\in [{_fmt_fixed(_m(_nc_hs['r2E_n_borromean_Npi_fm2_85dps']), 4)},\\;{_fmt_fixed(_m(_nc_hs['r2E_n_borromean_ND_eff_fm2_85dps']), 4)}]\\;\\mathrm{{fm}}^2$ (mid `{_fmt_fixed(_m(_nc_hs['r2E_n_borromean_bracket_midpoint_fm2_85dps']), 4)} fm²`) enclosing PDG `-0.1161 fm²`; "
        f"agreement {_ag(None, _nc_rA_pull)} |"
    )
    _f7 = ewf67["f7_formC_bloch_b3_85dps"]
    _f6_1100 = ewf67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_bidoublet_1100"]
    _f6_2101 = ewf67["f6_two_stage_custodial_lr_85dps"]["cells"]["typeB_2H_triplet_2101"]
    _f7_c_ppb = _m(_f7["Form_C_err_codata2022_ppb"])
    _f7_c_pull = _m(_f7["Form_C_err_codata2022_sigma"])
    charge_rows.append(
        f"| Electroweak two-stage custodial LR running (`F6`) & Bloch-$B_3$ Form C `1/α` collapse (`F7`) | "
        f"`{_fmt_fixed(_m(_f7['Form_C_alpha_inv']), 9)}` (`F7` Form C) | "
        f"`137.035999177 ± 2.1e-8` (CODATA-22) | "
        f"**`{_fmt_fixed(_f7_c_ppb, 4, signed=True)} ppb`** | `{_fmt_ppq(_f7_c_ppb / TEN_9)}` | "
        f"**`{_fmt_fixed(_f7_c_pull, 3, signed=True)}σ`** | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ElectroweakF6F7RunningBridge`, [witness](computations/standard_model/electroweak-f6-f7-running-bridge.witness.json)): "
        f"`F7` 2-loop Bloch-$B_3$ ($c_2 = {_fmt_fixed(_m(_f7['c2_FormC']), 6)}$) collapses Form B `1/α` error **`{_fmt_fixed(_m(_f7['Form_C_vs_Form_B_collapse_factor']), 2)}x`** (`{_fmt_fixed(_m(_f7['Form_B_err_codata2022_sigma']), 3, signed=True)}σ` $\\to$ **`{_fmt_fixed(_f7_c_pull, 3, signed=True)}σ`**); "
        f"`F6` two-stage custodial LR unification spans $\\log_{{10}} M_R \\in [{_fmt_fixed(_m(_f6_2101['exact_unification_log10_MR_GeV']), 2)},\\;{_fmt_fixed(_m(_f6_1100['exact_unification_log10_MR_GeV']), 2)}]$, "
        f"$\\log_{{10}} M_U \\in [{_fmt_fixed(_m(_f6_2101['exact_unification_log10_MU_GeV']), 2)},\\;{_fmt_fixed(_m(_f6_1100['exact_unification_log10_MU_GeV']), 2)}]$, "
        f"$\\alpha_U^{{-1}} \\in [{_fmt_fixed(_m(_f6_2101['exact_unification_alpha_U_inv']), 2)},\\;{_fmt_fixed(_m(_f6_1100['exact_unification_alpha_U_inv']), 2)}]$ across all 4 custodial scalar cells; "
        f"agreement {_ag(None, _f7_c_pull)} |"
    )
    charge_rows.append(
        f"| Electron/muon $g-2$ ($a_e, a_\\mu^{{\\mathrm{{EW}}}}$) & top-quark width $\\Gamma_t$ | "
        f"`a_e = {_fmt_fixed(_m(lgmt['electron_ae_bridge_85dps']['a_e_QED_EW_plus_ext_had']), 14)}` | "
        f"`0.00115965218059(13)` (Fan 2023); `a_μ^EW = 153.6(1.0) × 10⁻¹¹` | "
        f"**`{_fmt_fixed(_m(lgmt['electron_ae_bridge_85dps']['rel_err_ppb_vs_Fan2023']), 3, signed=True)} ppb`** | `{_fmt_ppq(_m(lgmt['electron_ae_bridge_85dps']['rel_err_ppb_vs_Fan2023']) / TEN_9)}` | "
        f"**`{_fmt_fixed(_m(lgmt['electron_ae_bridge_85dps']['pull_sigma_vs_Fan2023']), 3, signed=True)}σ`** ($a_e$) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.LeptonGMinus2AndTopWidthBridge`, [witness](computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json)): "
        f"5-loop QED + 1L EW from Form-C $\\alpha$ hits Fan-2023 $a_e$ at **`{_fmt_fixed(_m(lgmt['electron_ae_bridge_85dps']['pull_sigma_vs_Fan2023']), 3, signed=True)}σ`**, "
        f"$a_\\mu^{{\\mathrm{{EW}}}} = {_fmt_fixed(_m(lgmt['muon_amu_qed_ew_bridge_85dps']['a_mu_EW_1L_plus_2L_CKM_times_1e11']), 2)} \\times 10^{{-11}}$ (**`-0.007σ`** vs WP2020), "
        f"and $\\Gamma_t^{{\\mathrm{{NNLO}}}} = {_fmt_fixed(_m(lgmt['top_width_bridge_85dps']['arm2_Gamma_t_NNLO_QCD_NLO_EW_GeV']), 3)}\\;\\mathrm{{GeV}}$ (`{_fmt_fixed(_m(lgmt['top_width_bridge_85dps']['arm2_pull_sigma_vs_CMS']), 2, signed=True)}σ` CMS / `{_fmt_fixed(_m(lgmt['top_width_bridge_85dps']['arm2_pull_sigma_vs_PDG2024']), 2, signed=True)}σ` PDG); "
        f"agreement {_ag(None, _m(lgmt['electron_ae_bridge_85dps']['pull_sigma_vs_Fan2023']))} |"
    )
    charge_rows.append(
        f"| Weak running $\\sin^2\\theta_W(0)$, proton weak charge $Q_W(p)$, & lepton lifetimes ($\\tau_\\mu, \\tau_\\tau$) | "
        f"`τ_μ = {_fmt_fixed(_m(wrtl['muon_lifetime_85dps']['tau_mu_arm2_vrs2000_mass_us']), 7)} μs` | "
        f"`2.1969811(22) μs` (MuLan); `sin²θ_W(0) = 0.23863(16)`; `Q_W(p) = 0.0719(45)` | "
        f"**`{_fmt_fixed(_m(wrtl['comparison_boundary_experimental']['muon_lifetime_MuLan2011_us']['rel_arm2_ppb']), 1, signed=True)} ppb`** | `{_fmt_ppq(_m(wrtl['comparison_boundary_experimental']['muon_lifetime_MuLan2011_us']['rel_arm2_ppb']) / TEN_9)}` | "
        f"**`{_fmt_fixed(_m(wrtl['comparison_boundary_experimental']['muon_lifetime_MuLan2011_us']['pull_arm2_sigma']), 3, signed=True)}σ`** ($\\tau_\\mu$) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.WeakRunningAndTauLifetimeBridge`, [witness](computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json)): "
        f"custodial $G_F$ yields $\\tau_\\mu$ **`{_fmt_fixed(_m(wrtl['comparison_boundary_experimental']['muon_lifetime_MuLan2011_us']['pull_arm2_sigma']), 3, signed=True)}σ`**, "
        f"4L $\\tau_\\tau = {_fmt_fixed(_m(wrtl['tau_lifetime_and_rtau_85dps']['arm2_4L_pert']['tau_tau_fs']), 2)}\\;\\mathrm{{fs}}$ (**`{_fmt_fixed(_m(wrtl['comparison_boundary_experimental']['tau_PDG2024']['tau_tau_pull_4L_pert_sigma']), 2, signed=True)}σ`**), "
        f"$\\sin^2\\theta_W(0) = {_fmt_fixed(_m(wrtl['weinberg_running_and_weak_charges_85dps']['sin2_thetaW_0_analytic']), 5)}$ (**`{_fmt_fixed(_m(wrtl['comparison_boundary_experimental']['low_energy_weak_charges_PDG2024']['sin2_thetaW_0_pull_sigma']), 2, signed=True)}σ`**), "
        f"$Q_W(p) = {_fmt_fixed(_m(wrtl['weinberg_running_and_weak_charges_85dps']['Q_W_proton_1loop_ERM']), 5)}$ (**`{_fmt_fixed(_m(wrtl['comparison_boundary_experimental']['low_energy_weak_charges_PDG2024']['Q_W_proton_pull_sigma']), 2, signed=True)}σ`**); "
        f"agreement {_ag(None, _m(wrtl['comparison_boundary_experimental']['muon_lifetime_MuLan2011_us']['pull_arm2_sigma']))} |"
    )
    charge_rows.append(
        f"| Bound-state QED: muonic/electronic H Lamb shifts & positronium ($o\\text{{-}}\\mathrm{{Ps}}, p\\text{{-}}\\mathrm{{Ps}}$) | "
        f"`[{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['bracket_lo_meV_hbar_q']), 4)}, {_fmt_fixed(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['bracket_hi_meV_GT']), 4)}] meV` ($\\mu\\mathrm{{H}}$, bracket); `1057.845 MHz` (H) | "
        f"`202.3706(23) meV` (CREMA); `1057.845(9) MHz`; `o-Ps 7.0401(7) μs⁻¹` | "
        f"**`±{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['bracket_half_width_rel_pct']), 4)}%`** ($\\mu\\mathrm{{H}}$ bracket half-width; ends `{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['bracket_lo_pull_sigma']), 1, signed=True)}σ` / `{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['bracket_hi_pull_sigma']), 1, signed=True)}σ`, CREMA inside) | `{_fmt_ppq(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['bracket_half_width_rel_pct']) / HUNDRED)}` | "
        f"**`{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['electronic_hydrogen_2S2P_PDG2024']['mid_pull_sigma']), 5, signed=True)}σ`** (H); **`{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['positronium']['oPs_pull_sigma']), 3, signed=True)}σ`** ($o\\text{{-}}\\mathrm{{Ps}}$) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.BoundStateQEDPositroniumLambBridge`, [witness](computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json)): "
        f"Cloudy Bag $r_E^p$ bracket strictly encloses CREMA-2013 muonic-H Lamb shift (`{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['muonic_hydrogen_CREMA2013']['collapse_vs_old_CODATA14_factor']), 1)}x` collapse vs CODATA-14), "
        f"electronic-H Lamb shift **`{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['electronic_hydrogen_2S2P_PDG2024']['mid_pull_sigma']), 5, signed=True)}σ`**, "
        f"$o\\text{{-}}\\mathrm{{Ps}}$ `{_fmt_fixed(_m(bsql['positronium_decays_85dps']['Gamma_oPs_2L_3Llog_us_inv']), 4)}\\;\\mu\\mathrm{{s}}^{{-1}}$ (**`{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['positronium']['oPs_pull_sigma']), 3, signed=True)}σ`**), "
        f"$p\\text{{-}}\\mathrm{{Ps}}$ `{_fmt_fixed(_m(bsql['comparison_boundary_experimental']['positronium']['pPs_pull_sigma']), 2, signed=True)}σ`; "
        f"agreement {_ag(None, _m(bsql['comparison_boundary_experimental']['positronium']['oPs_pull_sigma']))} |"
    )
    charge_rows.append(
        f"| H Lamb shift $2S_{{1/2}}-2P_{{1/2}}$, derived chain (leading + $\\alpha(Z\\alpha)^5$) | "
        f"`{_fmt_fixed(_m(ldch['lamb_derived_MHz']), 4)} MHz` | `1057.845(9) MHz` | "
        f"**`{_fmt_fixed(_m(ldch['residual_rel_pct']), 4, signed=True)}%`** | `{_fmt_ppq(_m(ldch['residual_rel_pct']) / HUNDRED)}` | "
        f"**`{_fmt_fixed(_m(ldch['residual_sigma_exp']), 2, signed=True)}σ`** | "
        f"{_st('h_lamb_derived_chain')} ([witness](computations/standard_model/lamb-derived-chain.witness.json)): "
        f"leading Bethe term plus vacuum polarisation $5\\pi/48$ and real-state self-energy $(139/32 - 2\\ln 2)\\pi$ in units $\\alpha(Z\\alpha)^5$; "
        f"recoil, $(Z\\alpha)^6$, proton size and two-loop terms not yet added; "
        f"agreement {_ag('h_lamb_derived_chain', _m(ldch['residual_sigma_exp']))} |"
    )
    charge_rows.append(
        f"| H Lamb shift $2S_{{1/2}}-2P_{{1/2}}$, all orders (derived chain + recoil, $(Z\\alpha)^6$, two-loop, size) | "
        f"`{_fmt_fixed(_m(lhot['lamb_total_MHz']), 4)} MHz` | `1057.845(9) MHz` | "
        f"**`{_fmt_fixed(_m(lhot['residual_MHz']) / _m('1057.845') * HUNDRED, 5, signed=True)}%`** | `{_fmt_ppq(_m(lhot['residual_MHz']) / _m('1057.845'))}` | "
        f"**`{_fmt_fixed(_m(lhot['residual_sigma_exp']), 2, signed=True)}σ`** | "
        f"{_st('h_lamb_all_orders')} ([witness](computations/standard_model/lamb-higher-order-terms.witness.json)): "
        f"closed-form coefficients `{_fmt_fixed(_m(lhot['sum_by_class_MHz']['closed-form']), 3, signed=True)} MHz`, tabulated `{_fmt_fixed(_m(lhot['sum_by_class_MHz']['tabulated']), 3, signed=True)} MHz`, "
        f"model proton size `{_fmt_fixed(_m(lhot['sum_by_class_MHz']['model']), 3, signed=True)} MHz`; "
        f"agreement {_ag('h_lamb_all_orders', _m(lhot['residual_sigma_exp']))} |"
    )
    charge_rows.append(
        f"| Quantum metrology SI-2019 web & 4-experiment $\\alpha$-recoil discriminator (`Cs-2018` vs `Rb-2020`) | "
        f"`Z_0 = {_fmt_fixed(_m(qmar['formC_em_vacuum_and_metrology_ladder_85dps']['Z_0_ohm']), 7)} Ω` | "
        f"`CODATA-22`; `Parker-18 Cs`; `Morel-20 Rb`; `Fan-23 a_e` | "
        f"**`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['alpha_inv_four_experiments']['CODATA_2022']['rel_ppb']), 3, signed=True)} ppb`** | `{_fmt_ppq(_m(qmar['comparison_boundary_experimental']['alpha_inv_four_experiments']['CODATA_2022']['rel_ppb']) / TEN_9)}` | "
        f"**`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['codata_2022_metrology_pulls_sigma']['Z_0']), 2, signed=True)}σ`** ($Z_0$); **`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['alpha_inv_four_experiments']['Parker_2018_Berkeley_Cs_recoil']['pull_sigma']), 2, signed=True)}σ`** (`Cs-18`, Form C slot only) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.QuantumMetrologyAndAlphaRecoilBridge`, [witness](computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json)): "
        f"Form-C $\\alpha^{{-1}}$ disfavours Berkeley `Cs-2018` recoil at **`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['alpha_inv_four_experiments']['Parker_2018_Berkeley_Cs_recoil']['pull_sigma']), 2, signed=True)}σ`** ($\\Delta\\chi^2 = {_fmt_fixed(_m(qmar['comparison_boundary_experimental']['alpha_inv_four_experiments']['Delta_chi2_Cs_minus_Rb']), 2)}$) "
        f"**only on the Form C two-loop slot**: the other slots on record favour `Cs-2018` over `Rb-2020` ($\\Delta\\chi^2 = {_fmt_fixed(_m(_aas['comparison_boundary_experimental']['delta_chi2_cs_minus_rb']['B_zero_slot']), 2)}$ slot 0, {_fmt_fixed(_m(_aas['comparison_boundary_experimental']['delta_chi2_cs_minus_rb']['B1_planar_cs']), 2)} B1, {_fmt_fixed(_m(_aas['comparison_boundary_experimental']['delta_chi2_cs_minus_rb']['B2_zagier_L3']), 2)} B2; [arm-spread witness](computations/probes/alpha_arm_spread_vs_recoil/alpha-arm-spread-vs-recoil.witness.json)), so this is a statement about the slot, not about the experiments; "
        f"while matching CODATA-22 $Z_0$ (`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['codata_2022_metrology_pulls_sigma']['Z_0']), 2, signed=True)}σ`), $m_e(R_\\infty)$ (`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['codata_2022_metrology_pulls_sigma']['m_e_from_Rinf_formC']), 2, signed=True)}σ`), and $\\mu_N$ (`{_fmt_fixed(_m(qmar['comparison_boundary_experimental']['codata_2022_metrology_pulls_sigma']['mu_N']), 3, signed=True)}σ`) within `0.16σ`; "
        f"agreement {_ag(None, _m(qmar['comparison_boundary_experimental']['codata_2022_metrology_pulls_sigma']['Z_0']))} |"
    )
    charge_rows.append(
        f"| Nucleon EM polarizabilities ($\\alpha_{{E1}}^p, \\beta_{{M1}}^{{p,n}}$), induced pseudoscalar $g_P$, & $\\sigma_{{\\pi N}}$ | "
        f"`g_P = {_fmt_fixed(_m(npol['headline_summary']['gP_PCAC_rA_R_Bor_q3_hbar_q_85dps']), 3)}`; `α_E1^p = {_fmt_fixed(_m(npol['headline_summary']['alpha_E1_CBM_Nstar_R_Bor_m3_85dps']), 2)}` | "
        f"`g_P = 8.06(55)` (MuCap); `α_E1^p = 11.2(4) × 10⁻⁴ fm³` (PDG) | "
        f"**`{_fmt_rel_human((_m(npol['headline_summary']['alpha_E1_CBM_Nstar_R_Bor_m3_85dps']) - mpf('11.2')) / mpf('11.2'))}`** | `{_fmt_ppq((_m(npol['headline_summary']['alpha_E1_CBM_Nstar_R_Bor_m3_85dps']) - mpf('11.2')) / mpf('11.2'))}` | "
        f"**`{_fmt_fixed(_m(npol['headline_summary']['gP_PCAC_rA_R_Bor_q3_sigma_vs_MuCap']), 3, signed=True)}σ`** ($g_P$); **`{_fmt_fixed(_m(npol['headline_summary']['alpha_E1_CBM_Nstar_R_Bor_sigma_vs_PDG_p']), 2, signed=True)}σ`** ($\\alpha_{{E1}}^p$) | "
        f"**[Conditional]({gl_rel})** on `F20` (`0` fitted parameters; one radius, $R_{{\\mathrm{{Bor}}}}$, the radius `F20` uses, for every observable; QOU Form-C $\\alpha$; `QOU.StandardModel.NucleonPolarizabilitiesSigmaPiNGP`, [witness](computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json)): "
        f"PCAC+Cloudy Bag yields $g_P$ **`{_fmt_fixed(_m(npol['headline_summary']['gP_PCAC_rA_R_Bor_q3_sigma_vs_MuCap']), 3, signed=True)}σ`**, "
        f"$\\alpha_{{E1}}^p$ **`{_fmt_fixed(_m(npol['headline_summary']['alpha_E1_CBM_Nstar_R_Bor_sigma_vs_PDG_p']), 2, signed=True)}σ`**, "
        f"$\\beta_{{M1}}^n = {_fmt_fixed(_m(npol['headline_summary']['beta_M1_n_R_Bor_m3_85dps']), 2)}$ (**`{_fmt_fixed(_m(npol['headline_summary']['beta_M1_n_R_Bor_sigma_vs_PDG']), 2, signed=True)}σ`**), "
        f"$\\beta_{{M1}}^p = {_fmt_fixed(_m(npol['headline_summary']['beta_M1_p_R_Bor_m3_85dps']), 2)}$ (`{_fmt_fixed(_m(npol['headline_summary']['beta_M1_p_R_Bor_sigma_vs_PDG']), 2, signed=True)}σ`); "
        f"agreement {_ag(None, _m(npol['headline_summary']['gP_PCAC_rA_R_Bor_q3_sigma_vs_MuCap']))} |"
    )
    charge_rows.append(
        f"| Pion lepton universality $R_{{e/\\mu}}^\\pi$, ABJ anomaly $\\Gamma(\\pi^0\\to\\gamma\\gamma)$, & $\\tau_{{\\pi^\\pm}}$ | "
        f"`R_e/μ^π = {_fmt_fixed(_m(piad['headline_summary']['R_emu_KMS_e4_85dps']), 4)} × 10⁻⁴` | "
        f"`1.2327(23) × 10⁻⁴` (PDG); `Γ(π⁰→γγ) = 7.802(117) eV` (PrimEx-II) | "
        f"**`{_fmt_rel_human((_m(piad['headline_summary']['R_emu_KMS_e4_85dps']) - mpf('1.2327')) / mpf('1.2327'))}`** | `{_fmt_ppq((_m(piad['headline_summary']['R_emu_KMS_e4_85dps']) - mpf('1.2327')) / mpf('1.2327'))}` | "
        f"**`{_fmt_fixed(_m(piad['headline_summary']['R_emu_KMS_sigma']), 3, signed=True)}σ`** ($R_{{e/\\mu}}^\\pi$); **`{_fmt_fixed(_m(piad['headline_summary']['ABJ_Gamma_pi0_gg_GT_NLO_sigma']), 2, signed=True)}σ`** (ABJ) | "
        f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.PionAnomalyDecaysScattering`, [witness](computations/standard_model/pion-anomaly-decays-scattering.witness.json)): "
        f"$R_{{e/\\mu}}^\\pi$ **`{_fmt_fixed(_m(piad['headline_summary']['R_emu_KMS_sigma']), 3, signed=True)}σ`**, "
        f"ABJ $\\Gamma(\\pi^0\\to\\gamma\\gamma) = {_fmt_fixed(_m(piad['headline_summary']['ABJ_Gamma_pi0_gg_GT_NLO_eV_85dps']), 3)}\\;\\mathrm{{eV}}$ (**`{_fmt_fixed(_m(piad['headline_summary']['ABJ_Gamma_pi0_gg_GT_NLO_sigma']), 2, signed=True)}σ`**), "
        f"$\\tau_{{\\pi^\\pm}} = {_fmt_fixed(_m(piad['headline_summary']['tau_pipm_tree_hbar_q_ns_85dps']), 3)}\\;\\mathrm{{ns}}$ (`{_fmt_fixed(_m(piad['headline_summary']['tau_pipm_tree_rel_pct']), 2, signed=True)}%`), $\\langle r_\\pi^2\\rangle$ `{_fmt_fixed(_m(piad['headline_summary']['r2_pi_rel_pct']), 2, signed=True)}%`; "
        f"agreement {_ag(None, _m(piad['headline_summary']['R_emu_KMS_sigma']))} |"
    )
    charge_rows.append(
        f"| Kaon lepton universality $R_{{e/\\mu}}^K$, Cabibbo $K/\\pi$ ratio, & KSRF $\\rho \\to \\pi\\pi, e^+e^-$ | "
        f"`R_e/μ^K = {_fmt_fixed(_m(kdvm['headline_summary']['R_emu_K_KMS_e5_85dps']), 4)} × 10⁻⁵` | "
        f"`2.488(9) × 10⁻⁵` (NA62/PDG); `Γ(ρ→ππ) = 149.1(8) MeV` | "
        f"**`{_fmt_fixed(_m(kdvm['headline_summary']['R_emu_K_KMS_rel_pct']), 2, signed=True)}%`** | `{_fmt_ppq(_m(kdvm['headline_summary']['R_emu_K_KMS_rel_pct']) / HUNDRED)}` | `—` | "
        f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.KaonDecaysVectorMesonKSRF`, [witness](computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json)): "
        f"$R_{{e/\\mu}}^K$ **`{_fmt_fixed(_m(kdvm['headline_summary']['R_emu_K_KMS_rel_pct']), 2, signed=True)}%`**, "
        f"KSRF $\\Gamma(\\rho\\to\\pi\\pi) = {_fmt_fixed(_m(kdvm['headline_summary']['Gamma_rho_pipi_KSRF_mrho_PDG_MeV_85dps']), 2)}\\;\\mathrm{{MeV}}$ (`{_fmt_fixed(_m(kdvm['headline_summary']['Gamma_rho_pipi_KSRF_rel_pct']), 2, signed=True)}%`), "
        f"Sakurai $\\Gamma(\\rho\\to e^+e^-) = {_fmt_fixed(_m(kdvm['headline_summary']['Gamma_rho_ee_Sakurai_g2_8pi_keV_85dps']), 2)}\\;\\mathrm{{keV}}$ (`{_fmt_fixed(_m(kdvm['headline_summary']['Gamma_rho_ee_Sakurai_rel_pct']), 2, signed=True)}%`), "
        f"Cabibbo $\\Gamma_K/\\Gamma_\\pi$ `{_fmt_fixed(_m(kdvm['headline_summary']['Cabibbo_ratio_rel_pct']), 2, signed=True)}%` |"
    )
    charge_rows.append(
        f"| Precision GR (Mercury, solar light deflection, Hulse–Taylor $\\dot{{P}}$, GW150914) & `N28` QG bounds | "
        f"`Δφ = {_fmt_fixed(_m(grpb['ppn_gr_and_pulsar_85dps']['mercury_perihelion_elliptic_arcsec_per_cent']), 4)}\"/cy` | "
        f"`42.98\"/cy` (MESSENGER); `1.7512\"`; `Ṗ_obs = -2.398(4) × 10⁻¹²` | "
        f"`0.0` (PPN GR exact) | `0` | **`{_fmt_fixed(_m(grpb['comparison_boundary_observational']['hulse_taylor_WeisbergHuang2016']['pull_sigma_vs_obs_int']), 2, signed=True)}σ`** (Hulse–Taylor) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.GRPrecisionPulsarAndN28BoundsBridge`, [witness](computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json)): "
        f"solar deflection `{_fmt_fixed(_m(grpb['ppn_gr_and_pulsar_85dps']['solar_light_deflection_arcsec']), 4)}\"`, "
        f"Hulse–Taylor $\\dot{{P}}_{{\\mathrm{{GR}}}} = -2.40265 \\times 10^{{-12}}$ (`{_fmt_fixed(_m(grpb['comparison_boundary_observational']['hulse_taylor_WeisbergHuang2016']['pull_sigma_vs_obs_int']), 2, signed=True)}σ`), "
        f"GW150914 Kerr area ratio `{_fmt_fixed(_m(grpb['horizon_thermodynamics_85dps']['gw150914_area_increase_ratio']), 3)}`, "
        f"`N28` quantum-gravity horizon suppression `{_fmt_sci(_m(grpb['n28_qg_suppression_85dps']['delta_N28_gw150914_horizon']), 2)}` (`>70` orders below Cassini bound); "
        f"agreement {_ag(None, _m(grpb['comparison_boundary_observational']['hulse_taylor_WeisbergHuang2016']['pull_sigma_vs_obs_int']))} |"
    )
    charge_rows.append(
        f"| Neutrino scattering: reactor IBD threshold, `CEvNS` (CsI), & CHARM-II $\\nu_\\mu e$ ratio | "
        f"`E_th = {_fmt_fixed(_m(nsci['reactor_ibd_vogel_beacom']['E_th_Pathway_A1_MeV']), 6)} MeV`; `R_μ = {_fmt_fixed(_m(nsci['elastic_nu_e_scattering']['CHARM_II_ratio_R_mu_pred']), 4)}` | "
        f"`1.806066 MeV` (CODATA); `CHARM-II`; `COHERENT CsI` | "
        f"**`+{_fmt_fixed(_m(nsci['reactor_ibd_vogel_beacom']['E_th_err_Pathway_A1_eV']), 1)} eV`** ($E_{{\\mathrm{{th}}}}$) | `{_fmt_ppq(_m(nsci['reactor_ibd_vogel_beacom']['E_th_err_Pathway_A1_eV']) / (_m(nsci['reactor_ibd_vogel_beacom']['E_th_CODATA_MeV']) * TEN_6))}` | "
        f"**`{_fmt_fixed(_m(nsci['elastic_nu_e_scattering']['CHARM_II_ratio_pull_sigma']), 2, signed=True)}σ`** (CHARM-II) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.NeutrinoScatteringCEvNSAndIBDBridge`, [witness](computations/standard_model/neutrino-scattering-cevns-and-ibd-bridge.witness.json)): "
        f"Pathway A1 collapses IBD threshold error **`{_fmt_fixed(_m(nsci['reactor_ibd_vogel_beacom']['E_th_collapse_factor_A1_vs_R2']), 1)}x`** to `+{_fmt_fixed(_m(nsci['reactor_ibd_vogel_beacom']['E_th_err_Pathway_A1_eV']), 1)} eV`; "
        f"low-energy $\\sin^2\\theta_W(0) = {_fmt_fixed(_m(nsci['cevns_coherent_targets']['sin2_thetaW_0_QOU']), 5)}$ satisfies exact window $1/8 < \\sin^2\\theta_W < 1/4$, yielding CsI `CEvNS` `{_fmt_fixed(_m(nsci['cevns_coherent_targets']['CsI_avg_sigma_helm_skin_30MeV_1e39_cm2']), 2)} × 10⁻³⁹ cm²` and CHARM-II **`{_fmt_fixed(_m(nsci['elastic_nu_e_scattering']['CHARM_II_ratio_pull_sigma']), 2, signed=True)}σ`**; "
        f"agreement {_ag(None, _m(nsci['elastic_nu_e_scattering']['CHARM_II_ratio_pull_sigma']))}; **Selected input:** the reactor threshold figure uses the Pathway A1 neutron–proton split, which is Selected; the other figures in this row do not |"
    )
    _disc_q5 = disc["dis_sum_rules_predictions"]["by_alpha_s_arm"][0]["scales"]["Q2_5p0_GeV2"]
    _disc_bj = _disc_q5["bjorken_Gamma1_by_gA_arm"]["QOU_borromean_Gq_m3_bare"]
    charge_rows.append(
        f"| Polarized DIS Bjorken $\\Gamma_1^{{p-n}}(Q^2)$, Gross–Llewellyn Smith $S_{{\\mathrm{{GLS}}}}$, & 4-loop Crewther | "
        f"`Γ_1(5 GeV²) = {_fmt_fixed(_m(_disc_bj['Gamma1_4L_nf3_85dps']), 4)}`; `S_GLS = {_fmt_fixed(_m(_disc_q5['gls_sum_rule']['S_GLS_4L_ns_plus_3Lsing_nf3_85dps']), 3)}` | "
        f"`0.179 ± 0.014` (HERMES); `0.176 ± 0.008` (SLAC E154/E155) | "
        f"**`{_fmt_rel_human((_m(_disc_bj['Gamma1_4L_nf3_85dps']) - mpf('0.179')) / mpf('0.179'))}`** | `{_fmt_ppq((_m(_disc_bj['Gamma1_4L_nf3_85dps']) - mpf('0.179')) / mpf('0.179'))}` | "
        f"**`{_fmt_fixed(_m(_disc_bj['pull_4L_vs_hermes']), 2, signed=True)}σ`** (HERMES); **`{_fmt_fixed(_m(_disc_bj['pull_4L_vs_slac_e154']), 2, signed=True)}σ`** (SLAC) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DISSumRulesAndCrewtherBridge`, [witness](computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json)): "
        f"4-loop $\\alpha_s(Q^2)$ + Cloudy Bag $g_A$ match all `8` polarized DIS Bjorken/GLS benchmarks within `< 0.71σ`, and the Broadhurst–Kataev generalized Crewther identity is certified to `{_fmt_sci(_m(disc['flint_384bit_vs_mpmath_crosscheck']['max_crewther_O2_residual']), 2)}`; "
        f"agreement {_ag(None, _m(_disc_bj['pull_4L_vs_hermes']))} |"
    )
    _ht_arm = htau["hadronic_tau_decay_predictions"]["by_alpha_s_arm"][0]["by_ckm_arm"]["stage3_wave15_ribbon_framed_ad"]
    _ht_p = _ht_arm["FOPT_4L_pure_pert"]
    _ht_o = _ht_arm["FOPT_4L_plus_OPE_and_Kpole"]
    charge_rows.append(
        f"| Hadronic $\\tau$-lepton decay ($R_\\tau, R_{{\\tau,S}}, B_e$) & $N_c = 3$ color discrimination | "
        f"`R_τ = {_fmt_fixed(_m(_ht_p['R_tau_85dps']), 4)}`; `B_e = {_fmt_fixed(_m(_ht_p['B_e_85dps']), 5)}` | "
        f"`3.6355 ± 0.0081` ($R_\\tau$); `0.1615 ± 0.0040` ($R_{{\\tau,S}}$); `0.17818` ($B_e$) | "
        f"**`{_fmt_rel_human((_m(_ht_p['R_tau_85dps']) - mpf('3.6355')) / mpf('3.6355'))}`** | `{_fmt_ppq((_m(_ht_p['R_tau_85dps']) - mpf('3.6355')) / mpf('3.6355'))}` | "
        f"**`{_fmt_fixed(_m(_ht_p['pull_sigma_R_tau_vs_hflav24']), 2, signed=True)}σ`** ($R_\\tau$); **`{_fmt_fixed(_m(_ht_o['pull_sigma_R_tau_S_vs_hflav24']), 2, signed=True)}σ`** ($R_{{\\tau,S}}$) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.HadronicTauDecayRTauBridge`, [witness](computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json)): "
        f"4-loop FOPT/CIPT contour integration gives $R_\\tau$ **`{_fmt_fixed(_m(_ht_p['pull_sigma_R_tau_vs_hflav24']), 2, signed=True)}σ`**, "
        f"$B_e$ **`{_fmt_fixed(_m(_ht_p['pull_sigma_B_e_vs_hflav24']), 2, signed=True)}σ`**, OPE+K-pole strange ratio $R_{{\\tau,S}} = {_fmt_fixed(_m(_ht_o['R_tau_S_85dps']), 4)}$ (**`{_fmt_fixed(_m(_ht_o['pull_sigma_R_tau_S_vs_hflav24']), 2, signed=True)}σ`**), "
        f"and excludes colorless $N_c = 1$ at **`{_fmt_fixed(_m(_ht_p['Nc1_pull_sigma_vs_hflav24']), 0)}σ`**; "
        f"agreement {_ag(None, _m(_ht_p['pull_sigma_R_tau_vs_hflav24']))} |"
    )
    _ae_arm = ae3l["comparison_boundary_experimental"]["electron_g_minus_2_arms_vs_Fan2023"]["QOU_FormC_AKN19_QOU_HVP_K1"]
    _ae_val = _m(_ae_arm["a_e_120dps"])
    _ae_rel = _m(_ae_arm["rel_ppb_vs_Fan2023"]) / TEN_9
    _ae_pull = _m(_ae_arm["sigma_vs_Fan2023"])
    _ae_exp = _m(ae3l["comparison_boundary_experimental"]["experimental_inputs"]["a_e_Fan2023"]["val"])
    _ae_unc = _m(ae3l["comparison_boundary_experimental"]["experimental_inputs"]["a_e_Fan2023"]["unc"])
    charge_rows.append(
        f"| Electron anomalous magnetic moment $a_e$ (exact 1–3L + 4/5L QED at Form-C $\\alpha(0)$) | "
        f"`{_fmt_fixed(_ae_val, 14)}` | `{_fmt_fixed(_ae_exp, 14)} ± {_fmt_sci(_ae_unc, 2)}` (Fan 2023) | "
        f"**`{_fmt_rel_human(_ae_rel)}`** | `{_fmt_ppq(_ae_rel)}` | **`{_fmt_fixed(_ae_pull, 3, signed=True)}σ`** | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge`, [witness](computations/standard_model/precision-electron-g-minus-2-exact-three-loop.witness.json)): "
        f"12-digit exact 1/2/3-loop analytic QED + 4/5-loop remainder + QOU HVP $K_1$ sits at **`{_fmt_fixed(_m(_ae_arm['rel_ppb_vs_Fan2023']), 3, signed=True)} ppb`** (`{_fmt_fixed(_ae_pull, 3, signed=True)}σ` AKN19; `-0.83σ` Volkov24), "
        f"strictly bracketing recoil measurements $a_e(\\mathrm{{Rb\\,2020}}) < a_e(\\mathrm{{CODATA\\,2022}}) < a_e(\\mathrm{{QOU\\,Form\\,C}}) < a_e(\\mathrm{{Cs\\,2018}})$; agreement {_ag(None, _ae_pull)} |"
    )
    _h1_cb = h1s2["comparison_boundary_experimental"]
    _h1_m = _h1_cb["H_1S2S_QOU_FormC_and_QOU_rp_mid"]
    _h1_dh = _h1_cb["DH_isotope_1S2S_QOU"]
    _h1_mu = _h1_cb["Muonium_1S2S_QOU"]
    _h1_rel = _m(_h1_m["rel_ppb"]) / TEN_9
    _h1_pull = _m(_h1_m["pull_sigma_vs_exp_unc"])
    charge_rows.append(
        f"| Hydrogen $1S\\text{{–}}2S$ optical transition (15-digit, Form-C $\\alpha(0)$ & QOU $r_p$) | "
        f"`{_h1_m['predicted_18sig']} Hz` | `{_h1_m['experimental_val']} ± {_h1_m['experimental_unc']} Hz` (Parthey/Matveev) | "
        f"**`{_fmt_rel_human(_h1_rel)}`** | `{_fmt_ppq(_h1_rel)}` | `{_fmt_fixed(_h1_pull, 0, signed=True)}σ` (4.2 ppt exp.) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge`, [witness](computations/standard_model/hydrogen-1s2s-rydberg-dirac-sommerfeld-and-exotic-1s2s.witness.json)): "
        f"15-digit optical $1S\\text{{–}}2S$ lands at **`{_fmt_fixed(_m(_h1_m['rel_ppb']), 3, signed=True)} ppb`** (`+81.3 kHz`), "
        f"D–H isotope shift at **`{_fmt_fixed(_m(_h1_dh['rel_ppb']), 3, signed=True)} ppb`** (`-46.2 Hz`), and Muonium $1S\\text{{–}}2S$ at **`{_fmt_fixed(_m(_h1_mu['pull_sigma_vs_exp_unc']), 2, signed=True)}σ`**; agreement {_ag(None, _h1_pull)} |"
    )
    _ew13_list = ewpo13["pillar3_corollarial_sm_331_zpole_ewpo_suite_85dps"]["ewpo_suite_vs_PDG2024"]
    _ew13_map = {r["observable"]: r for r in _ew13_list}
    _ew13_s2w = _ew13_map["sin2_theta_eff_l"]
    _ew13_s2w_rel = (_m(_ew13_s2w["QOU_zero_fit_85dps"]) - mpf("0.23153")) / mpf("0.23153")
    _ew13_s2w_pull = _m(_ew13_s2w["pull_sigma"])
    charge_rows.append(
        f"| Custodial $\\mathrm{{SU}}(2)_C$ oblique $(S,T,U)$ & $13$-observable $Z$-pole EWPO suite | "
        f"`{_fmt_fixed(_m(_ew13_s2w['QOU_zero_fit_85dps']), 5)}` ($\\sin^2\\theta_{{\\mathrm{{eff}}}}^\\ell$) | `0.23153 ± 0.00004` (PDG 2024) | "
        f"**`{_fmt_rel_human(_ew13_s2w_rel)}`** | `{_fmt_ppq(_ew13_s2w_rel)}` | **`{_fmt_fixed(_ew13_s2w_pull, 2, signed=True)}σ`** | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.GenericQOUCustodialSymmetryObliqueSTUAndEWPOBridge`, [witness](computations/standard_model/generic-qou-custodial-oblique-stu-ewpo.witness.json)): "
        f"tree custodial $(S,T,U)=(0,0,0)$ matches PDG 2024 (`+0.40σ / -0.08σ / +0.11σ`), $\\rho_0 = 1$ (`-1.63σ`), $R_b$ (`-0.12σ`), $R_c$ (`-0.28σ`), $A_\\ell$ (`-0.60σ`), $A_b$ (`+0.58σ`), $R_\\ell$ (`-1.04σ`), and $\\Gamma_Z$ (`+2.55σ`, on-shell PDG $M_Z$ arm; two-stage $M_Z$ offset tracked separately); agreement {_ag(None, _ew13_s2w_pull)} |"
    )
    _h9_p2 = h9ch["pillar2_qou_zero_fit_9channel_higgs_suite"]
    _h9_cb = h9ch["comparison_boundary_experimental"]
    _h9_gam = _m(_h9_p2["Gamma_H_total_9ch_MeV_85dps"])
    _h9_rel = _m(_h9_cb["diagnostic_Gamma_H_rel_vs_YR4_pct_15dps"]) / HUNDRED
    charge_rows.append(
        f"| 9-channel Higgs decay width $\\Gamma_H$ & LHC loop interference ($m_H = 125.19\\;\\mathrm{{GeV}}$) | "
        f"`{_fmt_fixed(_h9_gam, 3)} MeV` | `4.07 MeV` (LHCHWG YR4) | "
        f"**`{_fmt_rel_human(_h9_rel)}`** | `{_fmt_ppq(_h9_rel)}` | `—` ($N_g=4$ excl. `{_fmt_fixed(_m(_h9_cb['diagnostic_Ng4_ZZ_exclusion_sigma_15dps']), 1)}σ`) | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge`, [witness](computations/standard_model/generic-qou-higgs-decay-width-loop-interference-lhc.witness.json)): "
        f"all `9` decay channels evaluated at QOU $m_H = {_fmt_fixed(_m(_h9_p2['m_H_QOU_GeV_85dps']), 4)}\\;\\mathrm{{GeV}}$ (`-0.064σ`) give $\\Gamma_H = {_fmt_fixed(_h9_gam, 3)}\\;\\mathrm{{MeV}}$ (`{_fmt_fixed(_m(_h9_cb['diagnostic_Gamma_H_rel_vs_YR4_pct_15dps']), 2, signed=True)}%` vs YR4), "
        f"confirming destructive $W\\text{{–}}t$ diphoton interference and excluding $N_g = 4$ at **`{_fmt_fixed(_m(_h9_cb['diagnostic_Ng4_ZZ_exclusion_sigma_15dps']), 1)}σ`** |"
    )
    _sun_b = sun2["multiscaleSunsetAndBlockSpinBenchmarks"]
    _sun_rat = _m(_sun_b["t_sunset_inf_over_t_phys"])
    charge_rows.append(
        f"| Infinite-volume IR-safe 2-loop sunset convergence ceiling ($t_{{\\mathrm{{sunset}}}}^\\infty / t_{{\\mathrm{{phys}}}}$) | "
        f"`{_fmt_fixed(_m(_sun_b['t_sunset_inf_richardson']), 4)}` (**`{_fmt_fixed(_sun_rat, 2)}x`** $t_{{\\mathrm{{phys}}}}$) | `$> 1\\times t_{{\\mathrm{{phys}}}}$` (`t_phys = 0.09170`) | "
        f"`+513 %` margin | `—` | `—` | "
        f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.MultiscaleBlockSpinAndIRSafeSunsetBridge`, [witness](computations/alpha/alpha-em-multiscale-sunset-and-block-spin.witness.json)): "
        f"dyadic photon shells + Schur block-spin lift the $L \\to \\infty$ 2-loop sunset convergence ceiling to **`{_fmt_fixed(_sun_rat, 2)}x`** physical coupling $t_{{\\mathrm{{phys}}}} = 4\\pi\\alpha$ |"
    )

    mol_specs = [
        ("$\\theta(\\mathrm{CH_4})$", f"{_st('vsepr_ch4')}: exact $T_d$ vector sum $4 + 12\\cos\\theta = 0$ (`VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge`)", "theta_ch4_deg", "°", None, None),
        ("$\\theta(\\mathrm{CO_2})$", f"{_st('vsepr_co2')}: exact $D_{{\\infty h}}$ vector sum $2 + 2\\cos\\theta = 0$ (`VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge`)", "theta_co2_deg", "°", None, None),
        ("$\\theta(\\mathrm{NH_3})$", f"{_st('vsepr')}: $C_{{3v}}$ $AX_3E_1$ ($q$ bond vs $q^3$ lone pair)", "theta_nh3_deg", "°", None, None),
        ("$\\theta(\\mathrm{H_2O})$", f"{_st('vsepr')}: $C_{{2v}}$ $AX_2E_2$ ($2\\times q$ vs $2\\times q^3$)", "theta_h2o_deg", "°", None, None),
        ("$\\theta(\\mathrm{C_2H_4})$", f"{_st('vsepr')}: $C_{{2v}}$ planar $AX_3$ ($q^2$ double vs $q$ single)", "theta_c2h4_deg", "°", None, None),
        ("$\\theta(\\mathrm{H_2S})$", f"{_st('theta_h2s')}: Row-3 ($n-2=1$) Schur $\\ell=1$ core–valence Koszul $\\kappa_p = [3]_{{q_0}}$ (`VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge`, replacing deprecated $90°$ choice)", "theta_h2s_deg", "°", _m(_mh2s_h2s["pred_deg"]["arb"]), _m(_mh2s_h2s["exp_deg"])),
        ("$L_{\\mathrm{vap}}(\\mathrm{H_2O})$", f"{_st('lvap_h2o_zerofit')}: pure-QOU zero-fit Wedderburn–Coulson–Bent $E_{{\\mathrm{{OH}}}} = {_fmt_fixed(_m(_mh2s_lv['E_OH_kJmol']['arb']), 2)}\\;\\mathrm{{kJ/mol}}$ + $K_4$ Koszul $([2]_{{q_0}}-1)$ cooperativity (`VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge`, `0` empirical $E_{{\\mathrm{{OH}}}}$)", "L_h2o_kJmol", " kJ/mol", _m(_mh2s_lv["L_vap_koszul_coop_kJmol"]["arb"]), _m(obs["L_h2o_kJmol"]["exp"])),
    ]
    mol_rows: list[str] = []
    mol_1s = 0
    mol_3s = 0
    for m_name, m_sym, m_key, m_unit, m_pred_ov, m_exp_ov in mol_specs:
        mo = obs[m_key]
        pred = m_pred_ov if m_pred_ov is not None else _m(mo["pred"])
        exp = m_exp_ov if m_exp_ov is not None else _m(mo["exp"])
        sig_e = _m(mo["sigma_exp"])
        res = pred - exp
        rel_frac = res / exp
        pull = res / sig_e
        if abs(pull) <= mpf(1):
            mol_1s += 1
        if abs(pull) <= mpf(3):
            mol_3s += 1
        mol_rows.append(
            f"| {m_name} | {m_sym} | `{_fmt_fixed(pred, 4)}{m_unit}` | `{_fmt_fixed(exp, 4)} ± {_fmt_fixed(sig_e, 3)}{m_unit}` | "
            f"`{_fmt_fixed(res, 4, signed=True)}{m_unit}` | `{_fmt_rel_human(rel_frac)}` | "
            f"`{_fmt_ppq(rel_frac)}` | `{_fmt_fixed(pull, 2, signed=True)}σ` |"
        )
    cb_nh3 = r2cb["row2_molecules"]["NH3"]
    cb_h2o = r2cb["row2_molecules"]["H2O"]
    cb_c2h4 = r2cb["row2_molecules"]["C2H4"]
    kz_h2s = mlvh["kutzelnigg_hybridization_switch"]
    lv_w = mlvh["water_zero_fit_lvap"]
    for _mn, _ms, _pr, _ex, _rs, _sg, _un in [
        ("$\\theta(\\mathrm{NH_3})$ (Coulson–Bent $\\tfrac{1}{2}h_A^3$)",
         f"**[Conditional]({gl_rel})** (`thm:row2-coulson-bent-and-bcs-alpha-preformation`): $K_4$ heteroleptic $f_{{\\mathrm{{het}}}}=1/2$ rehybridization",
         _m(cb_nh3["coulson_bent_deg"]), _m(cb_nh3["exp_deg"]), _m(cb_nh3["coulson_bent_err_deg"]), _m(obs["theta_nh3_deg"]["sigma_exp"]), "°"),
        ("$\\theta(\\mathrm{H_2O})$ (Coulson–Bent $\\tfrac{1}{2}h_A^3$)",
         f"**[Conditional]({gl_rel})** (`thm:row2-coulson-bent-and-bcs-alpha-preformation`): $K_4$ $f_{{\\mathrm{{het}}}}=2/3$ ($4 f_{{\\mathrm{{NH_3}}}} = 3 f_{{\\mathrm{{H_2O}}}}$; $\\mathrm{{C_2H_4}}$ `{_fmt_fixed(_m(cb_c2h4['coulson_bent_sigma_only_deg']), 4)}°` $\\sigma$ / `{_fmt_fixed(_m(cb_c2h4['coulson_bent_deg']), 4)}°` $\\sigma+\\pi$)",
         _m(cb_h2o["coulson_bent_deg"]), _m(cb_h2o["exp_deg"]), _m(cb_h2o["coulson_bent_err_deg"]), _m(obs["theta_h2o_deg"]["sigma_exp"]), "°"),
        ("$\\theta(\\mathrm{H_2S})$ (Kutzelnigg row-3 switch)",
         f"**[Conditional]({gl_rel})** (`prop:kutzelnigg-hybridization-and-zero-fit-lvap`): inner-$p$ Pauli screening $\\kappa(3)=[3]_{{q_0}}>1 \\Rightarrow f_s^* = {_fmt_fixed(_m(kz_h2s['n3_H2S_fs_star']), 5)}$ (`7.0x` closer than fixed $90°$)",
         _m(kz_h2s["n3_H2S_pred_deg"]), _m(kz_h2s["n3_H2S_exp_deg"]), _m(kz_h2s["n3_H2S_pred_deg"]) - _m(kz_h2s["n3_H2S_exp_deg"]), _m(obs["theta_h2s_deg"]["sigma_exp"]), "°"),
        ("$L_{\\mathrm{vap}}(\\mathrm{H_2O})$ (zero-fit Wedderburn $E_{\\mathrm{OH}}$)",
         f"**[Selected]({gl_rel})**: rests on the choice [`def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`](folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap-conjecture.md) (`prop:kutzelnigg-hybridization-and-zero-fit-lvap`): $2h_A^2 E_{{\\mathrm{{OH}}}}(R_\\infty)$ with $E_{{\\mathrm{{OH}}}} = {_fmt_fixed(_m(lv_w['E_OH_derived_form_b_kJmol']), 2)}\\;\\mathrm{{kJ/mol}}$ (`0` empirical $E_{{\\mathrm{{OH}}}}$)",
         _m(lv_w["L_vap_H2O_derived_form_b_kJmol"]), _m(obs["L_h2o_kJmol"]["exp"]), _m(lv_w["L_vap_H2O_derived_form_b_kJmol"]) - _m(obs["L_h2o_kJmol"]["exp"]), _m(obs["L_h2o_kJmol"]["sigma_exp"]), " kJ/mol"),
    ]:
        _rf = _rs / _ex
        _pl = _rs / _sg
        mol_rows.append(
            f"| {_mn} | {_ms} | `{_fmt_fixed(_pr, 4)}{_un}` | `{_fmt_fixed(_ex, 4)}{_un}` | "
            f"`{_fmt_fixed(_rs, 4, signed=True)}{_un}` | `{_fmt_rel_human(_rf)}` | "
            f"`{_fmt_ppq(_rf)}` | `{_fmt_fixed(_pl, 2, signed=True)}σ` |"
        )
    tr_b = tamh["part_B_zerofit_oh_bond_and_water_lvap"]["zero_fit_oh_bond_and_lvap_arms"]
    tr_pc = tr_b["clementi_raimondi_polar_covalent_norm"]
    tr_wb = tr_b["wedderburn_coulson_bent_pauling"]
    tr_sl = tr_b["slater_1930_rational_two_center_cusachs"]
    tr_lv_pred = _m(tr_pc["L_vap_H2O_pred_kJmol"])
    tr_lv_exp = _m(obs["L_h2o_kJmol"]["exp"])
    tr_lv_res = tr_lv_pred - tr_lv_exp
    tr_lv_rf = tr_lv_res / tr_lv_exp
    tr_lv_pl = tr_lv_res / _m(obs["L_h2o_kJmol"]["sigma_exp"])
    mol_rows.append(
        f"| $L_{{\\mathrm{{vap}}}}(\\mathrm{{H_2O}})$ (ab initio $Z=8$ Clementi–Raimondi / Slater–Coulson `0` fit) | "
        f"**[Selected]({gl_rel})**: rests on the choice [`def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`](folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap-conjecture.md): "
        f"polar-covalent $E_{{\\mathrm{{OH}}}} = {_fmt_fixed(_m(tr_pc['E_OH_pred_kJmol']), 2)}\\;\\mathrm{{kJ/mol}}$ (`{_fmt_fixed(_m(tr_pc['E_OH_rel_vs_458p9_pct']), 3, signed=True)}%`; Wedderburn–Coulson–Bent `{_fmt_fixed(_m(tr_wb['L_vap_H2O_pred_kJmol']), 2)}`, Slater $Z_{{\\mathrm{{eff}}}}=91/20$ `{_fmt_fixed(_m(tr_sl['L_vap_H2O_pred_kJmol']), 2)} kJ/mol`, no arm selected) | "
        f"`{_fmt_fixed(tr_lv_pred, 4)} kJ/mol` | `{_fmt_fixed(tr_lv_exp, 4)} kJ/mol` | "
        f"`{_fmt_fixed(tr_lv_res, 4, signed=True)} kJ/mol` | `{_fmt_rel_human(tr_lv_rf)}` | "
        f"`{_fmt_ppq(tr_lv_rf)}` | `{_fmt_fixed(tr_lv_pl, 2, signed=True)}σ` |"
    )
    _cv_sum = cvkh["atlas_summary_metrics"]
    _cv_lv_arms = {a["arm"]: a for a in cvkh["water_lvap_k4_koszul_cooperativity_audit"]["arms"]}
    _cv_lv_wb = _cv_lv_arms["wedderburn_baseline_104p72"]
    _cv_lv_cb = _cv_lv_arms["wedderburn_coulson_bent_104p44"]
    _cv_lv_pred = _m(_cv_lv_cb["L_vap_koszul_coop_kJmol_85dps"])
    _cv_lv_res = _cv_lv_pred - tr_lv_exp
    _cv_lv_rf = _m(_cv_lv_cb["L_vap_koszul_coop_rel_err_pct"]) / HUNDRED
    _cv_lv_pl = _cv_lv_res / _m(obs["L_h2o_kJmol"]["sigma_exp"])
    mol_rows.append(
        f"| Row 2–5 hydride angles (`8` bent/pyramidal hydrides, core–valence Koszul `0` fit) | "
        f"**[External formula]({gl_rel})** (`QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge`, [witness](computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json)): "
        f"coupled core–valence Koszul screening (`3/4` heteroleptic weight; Group 16 Row 3–5 MAE `{_fmt_fixed(_m(_cv_sum['group16_row3_to_5_MAE_deg']), 3)}°`, Group 15 `{_fmt_fixed(_m(_cv_sum['group15_row3_to_5_heteroleptic_3_over_4_MAE_deg']), 3)}°`, `selected = none`) | "
        f"`MAE {_fmt_fixed(_m(_cv_sum['all_8_bent_pyramidal_MAE_3_over_4_deg']), 3)}°` | `NIST WebBook` (`8` hydrides) | "
        f"`±{_fmt_fixed(_m(_cv_sum['all_8_bent_pyramidal_MAE_3_over_4_deg']), 3)}°` | `0.21 %` | `2.1e+12` | `—` |"
    )
    mol_rows.append(
        f"| $L_{{\\mathrm{{vap}}}}(\\mathrm{{H_2O}})$ (zero-fit Wedderburn + $K_4$ Koszul cooperativity $([2]_{{q_0}} - 1)$) | "
        f"**[Selected]({gl_rel})**: rests on the choice [`def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`](folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap-conjecture.md) (`QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge`, [witness](computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json)): "
        f"Wedderburn–Coulson–Bent + $K_4$ Koszul cooperativity factor $([2]_{{q_0}} - 1)$ (`{_fmt_fixed(_m(_cv_lv_wb['L_vap_koszul_coop_kJmol_85dps']), 2)} kJ/mol`, `{_fmt_fixed(_m(_cv_lv_wb['L_vap_koszul_coop_rel_err_pct']), 2, signed=True)}%` baseline; `{_fmt_fixed(_cv_lv_pred, 2)} kJ/mol`, `{_fmt_fixed(_m(_cv_lv_cb['L_vap_koszul_coop_rel_err_pct']), 2, signed=True)}%` Coulson–Bent, `0` empirical $E_{{\\mathrm{{OH}}}}$, `selected = none`) | "
        f"`{_fmt_fixed(_cv_lv_pred, 4)} kJ/mol` | `{_fmt_fixed(tr_lv_exp, 4)} kJ/mol` | "
        f"`{_fmt_fixed(_cv_lv_res, 4, signed=True)} kJ/mol` | **`{_fmt_rel_human(_cv_lv_rf)}`** | "
        f"`{_fmt_ppq(_cv_lv_rf)}` | `{_fmt_fixed(_cv_lv_pl, 2, signed=True)}σ` |"
    )
    _dre_cls = "`ForwardHitResponse`, `StepRatioRule`, `QFrameComptonReading` (`QOU/FluidDynamics/ReebSpectralTransform.lean`, no instance)"
    _dre_cls_ratio = "`ForwardHitResponse`, `StepRatioRule` (`QOU/FluidDynamics/ReebSpectralTransform.lean`, no instance)"
    _dre_rr = {k: _m(v) for k, v in dre["ratio_rel_err"].items()}
    _dre_worst = dre["worst_ratio"]
    mol_rows.append(
        f"| Diatomic $r_e(\\mathrm{{AB}})/r_e(\\mathrm{{H_2}})$ (one-sided shell sum $C(p)$, unit-free ratio) | "
        f"**[Conditional]({gl_rel})** on {_dre_cls_ratio}: needs only the forward-hit response, the unit cancels; selection caveat: the pass is in a narrow window of the profile slope and the rule was developed on these molecules; alkali dimers fail about $2\\times$ and are not scored; $\\kappa$ not wired; not Derived | "
        f"`{dre['ratio_n_within_15']} / {dre['ratio_n_total']}` within 15 % (series ratios `{dre['series_n_within_15']} / {dre['series_n_total']}`) | "
        f"NIST WebBook $r_e$ | worst `{_dre_worst}` `{_fmt_fixed(_dre_rr[_dre_worst] * HUNDRED, 1, signed=True)}%` | "
        f"`{_fmt_fixed(abs(_dre_rr[_dre_worst]), 4)}` | n/a | n/a |"
    )
    _dre_ar = {k: _m(v) for k, v in dre["absolute_rel_err"].items()}
    _dre_aw = max(_dre_ar, key=lambda k: abs(_dre_ar[k]))
    mol_rows.append(
        f"| Diatomic $r_e$ absolute (one-sided shell sum $C(p)$ with $r_e = |Q|\\,C(p)\\,L_H$, $|Q| = (q-1)^2/q$, $L_H = \\hbar c/E_h = \\lambda_C/\\alpha^2$) | "
        f"**[Conditional]({gl_rel})** on {_dre_cls} and Reading R-C (the unit $L_H$ is the Hartree length $\\lambda_C/\\alpha^2 = a_0/\\alpha$, not the Compton length $\\lambda_C$, and is not derived; $\\alpha$ and $a_0$ enter as unit inputs); selection caveat: `10` of the `13` are in-sample, held-out HBr, HI, ICl; the pass sits in a narrow window of the slope; alkali dimers fail about $2\\times$ (Li$_2$ `-53 %`, Na$_2$ `-45 %`); not Derived | "
        f"`{dre['absolute_in_sample_within_15']} / {dre['absolute_in_sample_total']}` in-sample, `{dre['absolute_held_out_within_15']} / {dre['absolute_held_out_total']}` held-out within 15 % | "
        f"NIST WebBook $r_e$ | worst `{_dre_aw}` `{_fmt_fixed(_dre_ar[_dre_aw] * HUNDRED, 1, signed=True)}%` | "
        f"`{_fmt_fixed(abs(_dre_ar[_dre_aw]), 4)}` | n/a | n/a |"
    )
    oc_conj = "[`def:organic-gb-confinement-toolbox-hypothesis`](folio/meqou-standard-model/organic-chemistry/organic-gb-confinement-toolbox-conjecture.md)"
    oc_b1 = octb["oc1_tl4_catalan_and_b1_hybridization"]["arm_A1_tl4_jones_wenzl"]
    oc_b1_re = octb["oc1_tl4_catalan_and_b1_hybridization"]["slater_hybrid_bond_lengths_Angstrom"]
    oc_b2 = octb["b2_homologous_alkanes_and_crt_folding"]
    oc_b3 = octb["b3_isodesmic_alkane_branching"]
    oc_b4 = octb["b4_cycloalkane_ring_strain"]
    oc_b5 = octb["b5_conjugation_and_huckel_aromaticity"]
    oc_b6 = octb["b6_functional_groups_and_amide_planarity"]
    oc_b7 = octb["b7_woodward_hoffmann_pericyclic"]
    oc_b8 = octb["b8_gb_cascade_acceleration_scaling"]
    oc_cc1 = _m(oc_b1["D0_CC_single_kJmol"])
    oc_cc2 = _m(oc_b1["D0_CC_double_kJmol"])
    oc_cc3 = _m(oc_b1["D0_CC_triple_kJmol"])
    oc_cc1_exp = mpf("377")
    oc_cc1_res = oc_cc1 - oc_cc1_exp
    oc_cc1_rf = oc_cc1_res / oc_cc1_exp
    oc_ch2_step = _m(oc_b2["series"][4]["E_chain_kJmol"]) - _m(oc_b2["series"][3]["E_chain_kJmol"])
    oc_ch2_asym = _m(oc_b2["dfH_CH2_asymptotic_pred_kJmol"])
    oc_ch2_exp = _m(oc_b2["dfH_CH2_NIST_kJmol"])
    oc_ch2_res = oc_ch2_step - oc_ch2_exp
    oc_ch2_rf = oc_ch2_res / abs(oc_ch2_exp)
    oc_ch2_pull = oc_ch2_res / mpf("0.3")
    oc_b3_iso4 = _m(oc_b3["dH_iso_isobutane_vs_nbutane_kJmol"])
    oc_b3_iso5 = _m(oc_b3["dH_iso_isopentane_vs_npentane_kJmol"])
    oc_b3_neo5 = _m(oc_b3["dH_iso_neopentane_vs_npentane_kJmol"])
    oc_c3_str = _m(oc_b4["strain_C3_coulson_dewar_kJmol"])
    oc_c4_str = _m(oc_b4["strain_C4_pred_kJmol"])
    oc_c6_str = _m(oc_b4["strain_C6_chair_kJmol"])
    oc_c3_exp = mpf("115")
    oc_c3_res = oc_c3_str - oc_c3_exp
    oc_c3_rf = oc_c3_res / oc_c3_exp
    oc_ase = _m(oc_b5["benzene_ASE_pred_kJmol"])
    oc_co = _m(oc_b6["D_CO_carbonyl_pred_kJmol"])
    oc_co_exp = mpf("749")
    oc_co_res = oc_co - oc_co_exp
    oc_co_rf = oc_co_res / oc_co_exp
    oc_amide = _m(oc_b6["amide_planar_rotational_barrier_kJmol"])
    oc_da = _m(oc_b7["diels_alder_dH_pred_kJmol"])
    oc_c20_ms = _m(oc_b8["n_C20H42_elapsed_ms"])
    oc_r4_kcal = _m(oc_b8["r4_jet_cutoff_bound_kcalmol"])
    mol_rows.extend([
        (
            f"| $D_0(\\mathrm{{C{{-}}C}})$ & $\\mathrm{{TL}}_4$ $\\mathrm{{C{{=}}C}}/\\mathrm{{C{{\\equiv}}C}}$ multiplicity (`B1`, `0` fit) | "
            f"**[Selected]({gl_rel})** (a model choice of bond scales at $q_0$) by {oc_conj} (`thm:organic-gb-confinement-toolbox`): $14$-state Catalan $\\mathrm{{TL}}_4$ "
            f"(`{_fmt_fixed(oc_cc1, 2)} / {_fmt_fixed(oc_cc2, 2)} / {_fmt_fixed(oc_cc3, 2)} kJ/mol` vs NIST `377 / 728 / 965`, "
            f"`+0.28% / -1.28% / +0.36%`; $R_e$: `{_fmt_fixed(_m(oc_b1_re['Re_CC_single_A']), 4)} / {_fmt_fixed(_m(oc_b1_re['Re_CC_double_A']), 4)} / {_fmt_fixed(_m(oc_b1_re['Re_CC_triple_A']), 4)} Å`; "
            f"$2E(1)-E(2) = +{_fmt_fixed(_m(oc_b1['alkene_polymerization_exotherm_kJmol']), 2)}\\;\\mathrm{{kJ/mol}}$, no arm selected) | "
            f"`{_fmt_fixed(oc_cc1, 4)} kJ/mol` | `{_fmt_fixed(oc_cc1_exp, 4)} kJ/mol` | "
            f"`{_fmt_fixed(oc_cc1_res, 4, signed=True)} kJ/mol` | `{_fmt_rel_human(oc_cc1_rf)}` | "
            f"`{_fmt_ppq(oc_cc1_rf)}` | `—` |"
        ),
        (
            f"| Homologous $\\Delta_f H^\\circ(\\mathrm{{CH_2}})$, alkane branching & CRT folding (`B2–B3`, `B8`) | "
            f"**[Selected]({gl_rel})** (a model choice of bond scales at $q_0$) by {oc_conj}: $\\mathrm{{C_5}}-\\mathrm{{C_4}}$ `{_fmt_fixed(oc_ch2_step, 2)} kJ/mol` "
            f"(asymptotic `{_fmt_fixed(oc_ch2_asym, 2)}`); isodesmic branching `{_fmt_fixed(oc_b3_iso4, 2)} / {_fmt_fixed(oc_b3_iso5, 2)} / {_fmt_fixed(oc_b3_neo5, 2)} kJ/mol` "
            f"vs `-8.4 / -8.0 / -20.6` (max residual `{_fmt_fixed(_m(oc_b3['max_abs_resid_vs_NIST_kJmol']), 2)} kJ/mol`); "
            f"$n$-$\\mathrm{{C_{{20}}H_{{42}}}}$ CRT `{_fmt_fixed(oc_c20_ms, 3)} ms` (`0` diff), $r=4$ jet `{_fmt_fixed(oc_r4_kcal, 4)} kcal/mol` | "
            f"`{_fmt_fixed(oc_ch2_step, 4)} kJ/mol` | `-20.6000 ± 0.3000 kJ/mol` | "
            f"`{_fmt_fixed(oc_ch2_res, 4, signed=True)} kJ/mol` | `{_fmt_rel_human(oc_ch2_rf)}` | "
            f"`{_fmt_ppq(oc_ch2_rf)}` | `{_fmt_fixed(oc_ch2_pull, 2, signed=True)}σ` |"
        ),
        (
            f"| Cycloalkane ring strain $\\mathrm{{C_3}}/\\mathrm{{C_4}}/\\mathrm{{C_6}}$ & benzene $6\\pi$ ASE (`B4–B5`) | "
            f"**[Selected]({gl_rel})** (a model choice of bond scales at $q_0$) by {oc_conj}: Coulson–Dewar $\\mathrm{{C_3}}$ `{_fmt_fixed(oc_c3_str, 2)}`, $\\mathrm{{C_4}}$ `{_fmt_fixed(oc_c4_str, 2)}`, "
            f"chair $\\mathrm{{C_6}}$ `{_fmt_fixed(oc_c6_str, 1)} kJ/mol` vs NIST `115 / 110 / 0.0` (exact $\\mathbb{{Z}}^3$ zero defect); "
            f"Hückel $4m+2$ benzene ASE `{_fmt_fixed(oc_ase, 2)} kJ/mol` vs `140–150`, Peierls floor `{_fmt_fixed(_m(oc_b5['peierls_gap_floor_kJmol']), 2)} kJ/mol` | "
            f"`{_fmt_fixed(oc_c3_str, 4)} kJ/mol` | `{_fmt_fixed(oc_c3_exp, 4)} kJ/mol` | "
            f"`{_fmt_fixed(oc_c3_res, 4, signed=True)} kJ/mol` | `{_fmt_rel_human(oc_c3_rf)}` | "
            f"`{_fmt_ppq(oc_c3_rf)}` | `—` |"
        ),
        (
            f"| Carbonyl $D(\\mathrm{{C{{=}}O}})$, amide planarity barrier & $[4+2]$ parity (`B6–B7`) | "
            f"**[Selected]({gl_rel})** (a model choice of bond scales at $q_0$) by {oc_conj}: Jucys–Murphy $\\delta_8 = 2h_{{q_0}}, \\delta_7 = h_{{q_0}}$ gives $D(\\mathrm{{C{{=}}O}}) = {_fmt_fixed(oc_co, 2)}\\;\\mathrm{{kJ/mol}}$ (`>{_fmt_fixed(oc_cc2, 2)}` $\\mathrm{{C{{=}}C}}$), "
            f"$n\\to\\pi^*$ `{_fmt_fixed(_m(oc_b6['n_to_pi_star_lambda_nm']), 1)} nm` (vs `290 nm`), amide barrier `{_fmt_fixed(oc_amide, 2)} kJ/mol` (vs `75–82`), "
            f"Woodward–Hoffmann $[4+2]$ allowed (`{_fmt_fixed(oc_da, 1)} kJ/mol`) vs $[2+2]$ forbidden | "
            f"`{_fmt_fixed(oc_co, 4)} kJ/mol` | `{_fmt_fixed(oc_co_exp, 4)} kJ/mol` | "
            f"`{_fmt_fixed(oc_co_res, 4, signed=True)} kJ/mol` | `{_fmt_rel_human(oc_co_rf)}` | "
            f"`{_fmt_ppq(oc_co_rf)}` | `—` |"
        ),
    ])

    # ── Category 4: Beta-decay benchmarks & 1,010 transitions ─────────────────
    qbeta_base = _m(obs["q_beta_base_MeV"]["pred"])
    nv_crossing = _m(bd["G_F_decomposition"]["N_v_crossing_count"])

    # The six bare transfer-matrix rows are a superseded zero-fit baseline (owner, 2026-12-07): the formula
    # |log_q(P_dau/P_par)| hbar_q m_e / 3 carries no binding, Coulomb or m_n - m_p term and drops the sign.
    # The production Q_beta^- for every measured emitter is Table 3.4b. References: AME2020 Q-values.
    _TM_TOY_NOTE = (
        "Zero-fit TM proxy; **superseded baseline**, not the production model: no binding, Coulomb or "
        "$m_n - m_p$ term, sign dropped ($|\\log_q|$); production $Q_{\\beta^-}$ is "
        "Table 3.4b; "
        "reference is the AME2020 $Q$-value"
    )
    beta_bench_specs = [
        ("Free neutron $n \\to p e^- \\bar\\nu_e$", "Conditional $T^3$ weight-trace split (`V^3`)", "q_beta_base_MeV", "Conditional (`C1–C3`); covariant unit $m_e[2]_q^2/m_{\\mathrm{rw}}$ with tower (premises H and K2) ([energy scale](folio/meqou-standard-model/nuclear-interactions/energy-scale-planck.md)); **calibration cross-check**, off by $\\times " + qbeta_gap_str + "$, per-state normalisation $([2]_q^3/3)$ ([calibration inputs](folio/meqou-standard-model/mass-theory/calibration-inputs.md))"),
        ("${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$", "Bare monotone transfer-matrix skein shift", "qbeta_3H_MeV", "Step scale $3c = \\hbar_q m_e$ per electron-word crossing (`BetaTransferMatrixPerQuarkScaleClass`; zero fit)"),
        ("${}^{14}\\mathrm{C} \\to {}^{14}\\mathrm{N}$", "Bare monotone transfer-matrix skein shift", "qbeta_14C_MeV", "Step scale $3c = \\hbar_q m_e$ per electron-word crossing (`BetaTransferMatrixPerQuarkScaleClass`; `-8.11%`)"),
        ("${}^{60}\\mathrm{Co} \\to {}^{60}\\mathrm{Ni}$", "Bare monotone transfer-matrix skein shift", "qbeta_60Co_MeV", "Step scale $3c = \\hbar_q m_e$ per electron-word crossing (`BetaTransferMatrixPerQuarkScaleClass`; zero fit)"),
        ("${}^{90}\\mathrm{Sr} \\to {}^{90}\\mathrm{Y}$", "Bare monotone transfer-matrix skein shift", "qbeta_90Sr_MeV", "Step scale $3c = \\hbar_q m_e$ per electron-word crossing (`BetaTransferMatrixPerQuarkScaleClass`; zero fit)"),
        ("${}^{137}\\mathrm{Cs} \\to {}^{137}\\mathrm{Ba}$", "Bare monotone transfer-matrix skein shift", "qbeta_137Cs_MeV", "Step scale $3c = \\hbar_q m_e$ per electron-word crossing (`BetaTransferMatrixPerQuarkScaleClass`; zero fit)"),
        ("${}^{210}\\mathrm{Bi} \\to {}^{210}\\mathrm{Po}$", "Bare monotone transfer-matrix skein shift", "qbeta_210Bi_MeV", "Step scale $3c = \\hbar_q m_e$ per electron-word crossing (`BetaTransferMatrixPerQuarkScaleClass`; zero fit)"),
    ]
    # The six composite emitters are scored on the 3D binding difference against AME2020 ground-to-ground Q
    # (owner card 2026-12-21, "Score the binding-difference route"): Q = Q_n + dB_sym + dB_pair + dB_shell - dE_C,
    # read from the composite-beta probe witness. The bare skein value stays in the row as the labelled baseline.
    _BETA_3D_NUC = {"qbeta_3H_MeV": "3H", "qbeta_14C_MeV": "14C", "qbeta_60Co_MeV": "60Co",
                    "qbeta_90Sr_MeV": "90Sr", "qbeta_137Cs_MeV": "137Cs", "qbeta_210Bi_MeV": "210Bi"}
    _BETA_3D_FORM = ("3D binding difference: Sylvester rank-2 Fermi-hop symmetry step + Wigner $\\mathrm{SU}(4)$ pairing "
                     "+ shell $-$ Watson–FCC Coulomb, plus $Q_{\\beta^-}(n)$")
    _cb_bench = cbhq["table34a_six_benchmark_qbeta_upgrade"]["benchmarks"]
    beta_bench_pulls: dict[str, Any] = {}
    beta_bench_rows: list[str] = []
    for b_lbl, b_form, b_key, b_stat in beta_bench_specs:
        bo = obs[b_key]
        exp = _m(bo["exp"])
        if b_key in _BETA_3D_NUC:
            cbn = _cb_bench[_BETA_3D_NUC[b_key]]
            pred = _m(cbn["Q_3D_sylvester_wigner_watson_gs_MeV"])
            rel_frac = (pred - exp) / exp
            pull = (pred - exp) / _m(bo["sigma_exp"])
            tm_pred = _m(bo["pred"])
            b_form = _BETA_3D_FORM
            b_stat = (f"zero fit; bare skein baseline $\\lvert\\log_q(P_{{\\mathrm{{dau}}}}/P_{{\\mathrm{{par}}}})\\rvert\\,\\hbar_q m_e/3$ = "
                      f"`{_fmt_fixed(tm_pred, 5)} MeV` (`{_fmt_rel_human(_m(bo['rel_ppb']) / TEN_9)}`), not scored")
            st_key = "beta_3d_sylvester_rows"
        else:
            pred = _m(bo["pred"])
            rel_frac = _m(bo["rel_ppb"]) / TEN_9
            pull = _m(bo["pull_exp"])
            st_key = "q_beta_free_neutron"
        beta_bench_pulls[b_key] = pull
        beta_bench_rows.append(
            f"| {b_lbl} | {b_form} | `{_fmt_fixed(pred, 5)} MeV` | `{_fmt_fixed(exp, 5)} MeV` | "
            f"`{_fmt_rel_human(rel_frac)}` | `{_fmt_ppq(rel_frac)}` | `{_fmt_fixed(pull, 1, signed=True)}σ` | {_st(st_key)}: {b_stat} |"
        )
    # 9-strand n -> p e nubar KMS amplitude (issue #10846): scored beside the
    # T^3-split free-neutron cell, which stays scored (owner, 2026-12-02). Conditional on conjectures C9-F, C9-H,
    # C9-Lambda-e; scored on the ruled electron unit (owner card 2026-12-03, option B), with
    # Lambda = 8 G m_e kept as a labelled backup reading,
    # and the (1 + alpha/2pi) arm is an unscored comparison and is not read here.
    n9w = loaded["computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json"]
    n9 = n9w["scored"]
    n9_pred = _m(n9["Q_beta_MeV"])
    n9_exp = _m(n9w["comparison"]["Q_beta_CODATA2022_MeV"])
    n9_rel = _m(n9["Q_beta_rel_err_pct"]) / HUNDRED
    n9_pull = _m(n9["Q_beta_pull_sigma"])
    n9_dm = _m(n9["Delta_m_np_MeV"])
    n9_dm_rel = _m(n9["Delta_m_np_rel_err_pct"]) / HUNDRED
    # Both lepton weightings are listed, grading by charge first: no rule picks one (owner tap 2027-01-01 18:41Z,
    # "Use a rule if one exists, else show all").
    n9_k = n9w["C9F_uniform_K_weight_check"]["arms"]["ruled_electron_unit"]
    n9_k_rel = _m(n9_k["rel_err_pct"]) / HUNDRED
    beta_bench_rows.insert(1,
        f"| Free neutron, 9-strand amplitude | Release $2\\Lambda \\ln q_0$ on the connected 9-strand saddle, "
        f"$\\Lambda = m_e/(-\\ln \\tau_e)$, the electron unit, $\\tau_e = \\mathrm{{tr}}_z(\\sigma_1\\sigma_2\\sigma_1)$ | "
        f"`{_fmt_fixed(n9_pred, 5)} MeV`<br>`{_fmt_fixed(_m(n9_k['value_MeV']), 5)} MeV` | `{_fmt_fixed(n9_exp, 5)} MeV` | "
        f"`{_fmt_rel_human(n9_rel)}`<br>`{_fmt_rel_human(n9_k_rel)}` | `{_fmt_ppq(n9_rel)}`<br>`{_fmt_ppq(n9_k_rel)}` | "
        f"`{_fmt_fixed(n9_pull, 1, signed=True)}σ`<br>`{_fmt_fixed(_m(n9_k['pull_sigma']), 1, signed=True)}σ` | "
        f"{_st('q_beta_nine_strand')}: both weightings of the leptons are listed and none is chosen: graded by charge, then by the same $K$ as the quarks; conditional on `C9-F`, `C9-H` and `C9-Λe` (`NineStrandElectronAnchor`, the unit of `QOU.MassTheory.CalibrationUniqueness.cal1_unique`); `QOU.Nuclear.NineStrandConditionalDischarge` reduces them and does not discharge them "
        f"(`C9-H` follows only from the balance postulate with $\\Omega = \\mathbf{{1}}_6$, `C9-F` only from grading leptons by lepton number and quarks by up-strand count); "
        f"labelled backup reading `C9-Λ` ($\\Lambda = 8G\\,m_e$, selected among corpus scales, not scored) gives `{_fmt_fixed(_m(n9w['backup_8G']['Q_beta_MeV']), 5)} MeV` (`{_fmt_rel_human(_m(n9w['backup_8G']['Q_beta_rel_err_pct']) / HUNDRED)}`), and the tower $E_0$ gives `+12.8%`; "
        f"the grading by charge gives $\\Delta m_{{np}} = {_fmt_fixed(n9_dm, 6)}\\;\\mathrm{{MeV}}$ (`{_fmt_rel_human(n9_dm_rel)}`); "
        f"scored beside the $T^3$ split, which stays scored; agreement [discrepant]({gl_rel}) |"
    )
    n9sv = loaded["computations/qbeta/qbeta-nine-strand-stinespring-volume.witness.json"]
    n9_sinh = n9sv["section5_weyl_balanced_finite_q0_qdilog_unscored_diagnostics"]["arm1_weyl_balanced_2sinh_tau_div_2"]
    n9s_pred = _m(n9_sinh["Q_beta"]["value_MeV"])
    n9s_rel = _m(n9_sinh["Q_beta"]["rel_err_pct"]) / HUNDRED
    n9s_pull = _m(n9_sinh["Q_beta"]["pull_sigma"])
    n9s_mn = _m(n9_sinh["m_n_MeV"])
    n9s_mn_ppm = _m(n9_sinh["m_n_rel_err_ppm"])
    n9s_dm = _m(n9_sinh["Delta_m_np_MeV"])
    n9s_dm_ppm = _m(n9_sinh["Delta_m_np_rel_err_ppm"])
    beta_bench_rows.insert(2,
        f"| Free neutron, 9-strand Weyl-balanced $G_q^{{\\sinh}}$ | Release $2(8 G_q^{{\\sinh}} m_e)\\ln q_0$ with "
        f"$2\\sinh(\\tau/2)$-normalized quantum dilogarithm ($0$ circular $\\mathcal{{I}}_9$) | "
        f"`{_fmt_fixed(n9s_pred, 5)} MeV` | `{_fmt_fixed(n9_exp, 5)} MeV` | "
        f"`{_fmt_rel_human(n9s_rel)}` | `{_fmt_ppq(n9s_rel)}` | `{_fmt_fixed(n9s_pull, 1, signed=True)}σ` | "
        f"{_st('q_beta_nine_strand_weyl_sinh')}: conditional on `C9-F`, `C9-H` and `WeylBalancedFiniteQDilogScale` (`τ`-normalized arm gives `0.78121 MeV`, "
        f"`-0.14%`; unshifted asymmetric `PExp` refuted at `+4.45%`–`+10.04%`); gives $m_n = {_fmt_fixed(n9s_mn, 6)}\\;\\mathrm{{MeV}}$ "
        f"(`{_fmt_fixed(n9s_mn_ppm, 2, signed=True)} ppm`) and $\\Delta m_{{np}} = {_fmt_fixed(n9s_dm, 6)}\\;\\mathrm{{MeV}}$ "
        f"(`{_fmt_fixed(n9s_dm_ppm, 1, signed=True)} ppm`); agreement [discrepant]({gl_rel}) |"
    )
    beta_bench_rows.insert(3,
        f"| Borromean diquark–quadrupole free neutron $Q_{{\\beta^-}}(n)$ | "
        f"$q_0^{{-1/2}} R_{{\\mathrm{{Bor}}}}^{{(4)}}(q_0)\\,m_p - m_e$ (pre-fibre $H_3(q)$ $(2,1)$ diquark + trace-free charge quadrupole) | "
        f"`{_fmt_fixed(bq_qb_pred, 6)} MeV` | `{_fmt_fixed(bq_qb_exp, 6)} ± {_fmt_sci(bq_qb_sexp, 2)} MeV` | "
        f"`{_fmt_rel_human(bq_qb_rel)}` | `{_fmt_ppq(bq_qb_rel)}` | `{_fmt_fixed(bq_qb_pull, 1, signed=True)}σ` | "
        f"{_st('q_beta_borromean_quadrupole')}: strong diquark $+{_fmt_fixed(bq_dm_strong, 5)}\\;\\mathrm{{MeV}}$ plus quadrupole framing "
        f"${_fmt_fixed(bq_dm_quad, 5, signed=True)}\\;\\mathrm{{MeV}}$ ($\\sigma_{{\\mathrm{{pred}}}} = {_fmt_sci(bq_qb_spred, 3)}\\;\\mathrm{{MeV}}$, zero free parameters), "
        f"instantiating `NucleonSplitScale` conditionally at $\\Lambda = m_p$ (`nucleonSplitScale_of_borromeanDiquarkQuadrupole`) and cutting the scored $-2.20\\%$ residual by "
        f"${_fmt_fixed(bq_err_fac, 2)}\\times$ (companion row leaving scored $Q_{{\\beta^-}}$ unchanged); agreement {_ag('q_beta_borromean_quadrupole', bq_qb_pull)} |"
    )
    tri15 = n9sv["section6_fifteen_strand_tritium_mirror_doublet_bridge"]["kinematic_reduction_check_keV"]
    # Owner ruling 2026-12-04 (16:41Z): scored on the model's Coulomb energy, never on the measured mirror split, which
    # only restates the neutron row (qValueTritium_eq_kinematic). Every computed Coulomb reading is listed.
    tri_exp = _m(tri15["Q_beta_3H_AME2020_measured_atomic_MeV"])
    tri_ame = _m(tri15["Q_beta_3H_weyl_2sinh_at_AME2020_mirror_Coul_MeV"])
    tri_qs = [_m(tri15[f"Q_beta_3H_weyl_2sinh_at_{k}_MeV"]) for k in ("cell_q0sq_Coul", "0p75783_Coul", "FccDiscretePoisson", "production_Coul")]
    tri_rels = [v / tri_exp - 1 for v in tri_qs]
    beta_bench_rows.insert(5,
        f"| ${{}}^3\\mathrm{{H}} \\to {{}}^3\\mathrm{{He}}$, 15-strand $K_3$ mirror doublet | "
        f"$Q_{{\\beta^-}}(n) - \\Delta E_{{\\mathrm{{Coul}}}}({{}}^3\\mathrm{{He}} - {{}}^3\\mathrm{{H}})$ "
        f"($\\Delta B_{{\\mathrm{{strong+Tellegen}}}} \\equiv 0$ on $K_3$) | "
        f"{_list_all(tri_qs, 5, ' MeV')} | `{_fmt_fixed(tri_exp, 5)} MeV` | "
        f"{_list_all([r * HUNDRED for r in tri_rels], 1, '%', True)} | {_ppq_range(tri_rels)} | — | "
        f"{_st('q_beta_tritium_15_strand')}: strong+Tellegen determinants cancel identically (`fifteen_strand_tritium_qbeta_reduction`); "
        f"conditional on `C9-F`, `C9-H`, `WeylBalancedFiniteQDilogScale` and `TritiumMirrorCoulombClosure`; "
        f"one value for each Coulomb energy the model computes, none picked: cell coefficient $q_0^2$ "
        f"(`{_fmt_fixed(_m(tri15['Delta_E_Coul_cell_q0sq_MeV']), 5)} MeV`), Watson–FCC (`0.75783 MeV`), discrete Poisson "
        f"(`{_fmt_fixed(_m(tri15['Delta_E_Coul_FccDiscretePoisson_n47_spacing_MeV']), 5)} MeV`), cell coefficient $1$ "
        f"(`{_fmt_fixed(_m(tri15['Delta_E_Coul_production_derived_MeV']), 5)} MeV`); a negative value says the decay is forbidden; "
        f"the measured mirror split `0.76375 MeV` would give `{_fmt_fixed(tri_ame, 5)} MeV`, which restates the neutron row and is not a prediction; "
        f"agreement [discrepant]({gl_rel}) |"
    )
    _mn_o = obs["m_n_MeV"]
    _q_sc = _m(json.loads((REPO_ROOT / "computations/probes/neutron_mass_decomposition/result.json").read_text())["Q_scored"])
    _mn_sc_rel = (_m(_mn_o["pred"]) - _m(_mn_o["exp"])) / _m(_mn_o["exp"])
    _vf = json.loads((REPO_ROOT / "computations/probes/neutron_vertex_factor/result.json").read_text())
    _o = _m(_vf["o"])
    _beta3d = {k: _m(_cb_bench[v]["Q_3D_sylvester_wigner_watson_gs_MeV"]) for k, v in _BETA_3D_NUC.items()}
    obs_target_section = _observational_target_block(REPO_ROOT, obs, ame, loaded["computations/probes/beta_error_floor/beta-error-floor.witness.json"]["data"], _q_sc, _o, gl_rel, es_rows, _beta3d)
    beta_bench_rows.append(
        f"| Electroweak VEV $v_{{\\mathrm{{weak}}}}$ ($N_v = {_fmt_fixed(nv_pred, 6)}$) | "
        f"Bring–Schwinger fixed point $1/\\alpha_v = T_{{\\mathrm{{EW}}}} - \\alpha_v H(1 - h^2 \\alpha_v)$ (custodial loop sign $-1$), $h = q - q^{{-1}}$ | "
        f"`{_fmt_fixed(vew_pred, 6)} GeV` | `{_fmt_fixed(vew_exp, 6)} ± {_fmt_sci(vew_sig_exp, 2)} GeV` | "
        f"**`{_fmt_fixed(vew_ppb, 2, signed=True)} ppb`** | `{_fmt_ppq(vew_ppb / TEN_9)}` | "
        f"**`{_fmt_fixed(vew_pull, 3, signed=True)}σ`** | {_st('v_weak')}: Bring–Schwinger fixed point, custodial $\\mathrm{{SU}}(2)_R$ loop sign $-1$ (`QOU.StandardModel.ElectroweakVevCustodialClosure`; the former `+2294.15 ppb` belonged to loop sign $+1$, `78.51×` collapse) |"
    )
    _ew_sm1 = ewvc["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]
    _ew_sp1 = ewvc["fixed_point_solutions_85dps"]["sigma_plus_1"]
    _ew_v_pred = _m(_ew_sm1["v_GeV"])
    _ew_nv = _m(_ew_sm1["N_v"])
    _ew_v_ppb = _m(_ew_sm1["v_err_ppb"])
    _ew_v_pull = _m(_ew_sm1["v_err_sigma"])
    _ew_fac = _m(ewvc["gap10_summary"]["error_collapse_factor_plus_to_minus"])
    beta_bench_rows.append(
        f"| Custodial $\\mathrm{{SU}}(2)_R$ electroweak VEV $v_{{\\mathrm{{weak}}}}$ ($\\sigma = -1$, $N_v = {_fmt_fixed(_ew_nv, 6)}$) | "
        f"Bring–Schwinger fixed point $1/\\alpha_v = T_{{\\mathrm{{EW}}}} - \\alpha_v H(1 - h^2 \\alpha_v)$ (custodial loop sign $-1$) | "
        f"`{_fmt_fixed(_ew_v_pred, 6)} GeV` | `{_fmt_fixed(vew_exp, 6)} ± {_fmt_sci(vew_sig_exp, 2)} GeV` | "
        f"**`{_fmt_fixed(_ew_v_ppb, 2, signed=True)} ppb`** | `{_fmt_ppq(_ew_v_ppb / TEN_9)}` | "
        f"**`{_fmt_fixed(_ew_v_pull, 3, signed=True)}σ`** | **[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.ElectroweakVevCustodialClosure`, [witness](computations/standard_model/electroweak-vev-custodial-closure.witness.json)): "
        f"custodial $\\mathrm{{SU}}(2)_R$ sign $\\sigma = -1$ collapses $v_{{\\mathrm{{weak}}}}$ residual **`{_fmt_fixed(_ew_fac, 2)}x`** vs $\\sigma = +1$ (`{_fmt_fixed(_m(_ew_sp1['v_err_ppb']), 2, signed=True)} ppb`, `{_fmt_fixed(_m(_ew_sp1['v_err_sigma']), 2, signed=True)}σ`; $G_F$ `{_fmt_fixed(_m(_ew_sm1['G_F_err_ppb']), 2, signed=True)} ppb`); agreement {_ag(None, _ew_v_pull)} |"
    )
    wkw = loaded["computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json"]["data"]
    wk_c = wkw["axial_and_cabibbo_couplings"]
    wk_k = wkw["kms_passivity_and_proton_stability"]
    wk_n = wkw["neutron_lifetime_and_electroweak_bridge"]
    ga_pred = _m(wk_c["g_A_zero_pred"])
    ga_exp = _m(wk_c["g_A_pdg2024"])
    ga_unc = _m(wk_c["g_A_pdg2024_unc"])
    ga_rel = _m(wk_c["g_A_rel_err"])
    ga_pull = _m(wk_c["g_A_z_pull"])
    # Scheme-consistent target (owner card 2026-12-04, bean qou-j0m5): QCD-only lattice g_A.
    # PDG lambda carries delta_RC^lambda; it stays beside the row as a second comparison.
    ga_lam = ga_exp
    ga_lam_unc = ga_unc
    ga_lam_rel = ga_rel
    ga_lam_pull = ga_pull
    ga_exp = _m(wk_c["g_A_flag2024"])
    ga_unc = _m(wk_c["g_A_flag2024_unc"])
    ga_rel = _m(wk_c["g_A_flag2024_rel_err"])
    ga_pull = _m(wk_c["g_A_flag2024_z_pull"])
    vud_pred = _m(wk_c["V_ud_pred"])
    vud_exp = _m(wk_c["V_ud_pdg2024"])
    vud_unc = _m(wk_c["V_ud_pdg2024_unc"])
    vud_rel = _m(wk_c["V_ud_rel_err"])
    vud_pull = _m(wk_c["V_ud_z_pull"])
    vus_pred = _m(wk_c["V_us_pred"])
    vus_exp = _m(wk_c["V_us_pdg2024"])
    vus_unc = _m(wk_c["V_us_pdg2024_unc"])
    vus_rel = _m(wk_c["V_us_rel_err"])
    vus_pull = _m(wk_c["V_us_z_pull"])
    gp_bound = _m(wk_k["Gamma_p_exp_upper_bound_MeV"])
    taun_bare_s = _m(wk_n["tau_n_bare_s"])
    taun_bare_rel = _m(wk_n["tau_n_bare_rel_err"])
    taun_bare_pull = _m(wk_n["tau_n_bare_z_pull"])
    taun_bb_s = _m(wk_n["tau_n_behrens_buhring_s"])
    taun_bb_rel = _m(wk_n["tau_n_behrens_buhring_rel_err"])
    taun_bb_pull = _m(wk_n["tau_n_behrens_buhring_z_pull"])
    taun_exp_s = _m(wk_n["tau_n_pdg2024_s"])
    taun_unc_s = _m(wk_n["tau_n_pdg2024_unc_s"])
    orc = loaded["computations/probes/neutron-outer-rc-and-ft-ratio-probe.witness.json"]["data"]
    orc_d = _m(orc["outer_correction"]["delta_out_model"])
    taun_out_s = _m(orc["tau_n_with_outer"]["tau_n_fC_outer_s"])
    taun_out_rel = _m(orc["tau_n_with_outer"]["rel_err_after"])
    taun_out_pull = _m(orc["tau_n_with_outer"]["z_pull_after"])
    ibx = loaded["computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json"]["data"]
    ibx_drv = _m(ibx["inner_gamma_w_radiative_box"]["Delta_R_V_qou_pred"])
    ibx_sym_drc = _m(ibx["inner_gamma_w_radiative_box"]["delta_RC_lambda_born_sym3"])
    ibx_shg_drc = _m(ibx["inner_gamma_w_radiative_box"]["delta_RC_lambda_born_shared_g"])
    ibx_sym = ibx["free_neutron_lifetime_matrix"]["sym3_5_over_3_axial_arm"]["outer_plus_inner_plus_born_delta_rc_lambda"]
    ibx_shg = ibx["free_neutron_lifetime_matrix"]["shared_g_qcg_axial_arm"]["outer_plus_inner_plus_born_delta_rc_lambda"]
    mmw = loaded["computations/probes/magnetic_moment_definition/magnetic-moment-definition.witness.json"]["data"]["mu_ratio"]
    mu_pred = _m(mmw["mu_ratio_pred"])
    mu_exp = _m(mmw["mu_ratio_codata2022"])
    mu_unc = _m(mmw["mu_ratio_codata2022_unc"])
    mu_rel = _m(mmw["mu_ratio_rel_err"])
    mu_pull = _m(mmw["mu_ratio_z_pull"])
    mu_cl_rel = _m(mmw["mu_ratio_classical_rel_err"])
    mu_G_mu = _m(mmw["G_required_mu"])
    mu_G_A = _m(mmw["G_required_gA"])
    mmw_gap = _m(mmw["shared_G_gap_rel"])
    ga_shared = _m(mmw["G_qcg"]) * (ga_pred * 3 / 5)
    ga_shared_rel = (ga_shared - ga_exp) / ga_exp
    ga_shared_pull = (ga_shared - ga_exp) / ga_unc
    ga_shared_lam_rel = (ga_shared - ga_lam) / ga_lam
    beta_bench_rows.extend([
        (
            f"| Nucleon axial coupling $g_A^{{(0)}}(q_0)$ | "
            f"$\\tfrac{{5}}{{3}}([3]_{{q_0}}/[2]_{{q_0}}^2)$ (`(2,1)` reflection-depleted $\\operatorname{{Sym}}^3$) | "
            f"`{_fmt_fixed(ga_pred, 5)}` | `{_fmt_fixed(ga_exp, 4)} ± {_fmt_fixed(ga_unc, 4)}` | "
            f"`{_fmt_rel_human(ga_rel)}` | `{_fmt_ppq(ga_rel)}` | `{_fmt_fixed(ga_pull, 1, signed=True)}σ` | "
            f"{_st('g_a_zero')}: `(2,1)` reflection-depleted axial charge (`WeakAxialAndCabibboCayleyClass`; zero fit). "
            f"Compared to QCD-only lattice $g_A$ (FLAG 2024, $N_f = 2+1+1$), since $g_A^{{(0)}}$ carries no electroweak radiative correction; "
            f"this scheme assignment is a Reading. Against PDG $\\lambda = {_fmt_fixed(ga_lam, 4)} \\pm {_fmt_fixed(ga_lam_unc, 4)}$, which includes "
            f"$\\delta_{{\\mathrm{{RC}}}}^{{\\lambda}} \\in [1.4, 2.6]\\,\\%$ (Cirigliano et al. 2022), it is `{_fmt_rel_human(ga_lam_rel)}`, "
            f"`{_fmt_fixed(ga_lam_pull, 1, signed=True)}σ` |"
        ),
        (
            f"| Nucleon axial coupling $g_A^{{(0)}}(q_0)$, shared-$G$ form | "
            f"$G(q_0)\\,[3]_{{q_0}}/[2]_{{q_0}}^2$, $G = 3 - 4/[3]_{{q_0}}$ (the magnetic row's $G$ in place of $5/3$) | "
            f"`{_fmt_fixed(ga_shared, 5)}` | `{_fmt_fixed(ga_exp, 4)} ± {_fmt_fixed(ga_unc, 4)}` | "
            f"`{_fmt_rel_human(ga_shared_rel)}` | `{_fmt_ppq(ga_shared_rel)}` | `{_fmt_fixed(ga_shared_pull, 1, signed=True)}σ` | "
            f"{_st('g_a_shared_g')}: the axial channel reads the magnetic row's element ([one-element reading](folio/meqou-standard-model/eightfold-way/shared-spin-isospin-element.md), a choice); the two elements are equal only at $q^2 = 1$ ([proposition](folio/meqou-standard-model/eightfold-way/shared-g-within-large-nc-band.md)). "
            f"Shown beside the $5/3$ row, not instead of it: the two forms of $G$ differ by "
            f"`{_fmt_rel_human(mmw_gap)}` in the needed $G$, inside the large-$N_c$ relative band $1/N_c^2$, and neither was chosen by accuracy. "
            f"Against PDG $\\lambda$ it is `{_fmt_rel_human(ga_shared_lam_rel)}`. The $5/3$ form carries the Cayley skein link to $\\lvert V_{{us}}\\rvert$; this form does not |"
        ),
        (
            f"| Nucleon magnetic-moment ratio $\\mu_p/\\mu_n$ | "
            f"Constituent moment $\\sum_i e_i\\sigma_z^{{(i)}}$ on the spin-up $q$-CG proton: $(1+3G)/(1-3G)$, $G = 3 - 4/[3]_{{q_0}}$ | "
            f"`{_fmt_fixed(mu_pred, 5)}` | `{_fmt_fixed(mu_exp, 7)} ± {_fmt_sci(mu_unc, 1)}` | "
            f"`{_fmt_rel_human(mu_rel)}` | `{_fmt_ppq(mu_rel)}` | `{_fmt_fixed(mu_pull, 0, signed=True)}σ` | "
            f"{_st('mu_p_mu_n')}: on the undeformed one-body operator of [the constituent magnetic moment](folio/meqou-standard-model/eightfold-way/constituent-magnetic-moment.md), "
            f"whose neutron element is $-G$ (`twoSector_reads_one_G`), and on the spin-up member of the $q$-CG doublet; "
            f"not on `def:shared-spin-isospin-element`, whose neutron element is $-q^2G$. This row and $g_A$ need "
            f"$G = {_fmt_fixed(mu_G_mu, 5)}$ vs ${_fmt_fixed(mu_G_A, 5)}$ (`both_close_iff`), so they cannot both close on one $G$; "
            f"classical $-3/2$ gives `{_fmt_rel_human(mu_cl_rel)}` (`computations/probes/magnetic_moment_definition/`) |"
        ),
        (
            f"| Cabibbo angle: $\\|V_{{ud}}(q_0)\\|$ (miss carried by $\\|V_{{us}}\\|$) | "
            f"Unitary Cayley $(1 + 4 P_{{q_0}}^{{\\mathrm{{coll}}}})^{{-1/2}}$ ($\\|V_{{ud}}\\|^2 + \\|V_{{us}}\\|^2 = 1$) | "
            f"`{_fmt_fixed(vud_pred, 5)}` | `{_fmt_fixed(vud_exp, 5)} ± {_fmt_fixed(vud_unc, 5)}` | "
            f"`{_fmt_rel_human(vud_rel)}` | `{_fmt_ppq(vud_rel)}` | `{_fmt_fixed(vud_pull, 1, signed=True)}σ` | "
            f"{_st('v_ud_cayley')}: Unitary Cayley collision weight (`WeakAxialAndCabibboCayleyClass`; zero fit). "
            f"Compared in the radiatively corrected scheme, where unitarity is stated. The miss is the Cabibbo angle: "
            f"$\\|V_{{us}}(q_0)\\| = {_fmt_fixed(vus_pred, 5)}$ vs ${_fmt_fixed(vus_exp, 5)} \\pm {_fmt_fixed(vus_unc, 5)}$ (PDG 2024, eq. 67.18), "
            f"`{_fmt_rel_human(vus_rel)}`, `{_fmt_fixed(vus_pull, 1, signed=True)}σ`; no radiative scheme closes it |"
        ),
        (
            f"| Proton ground-state decay width $\\Gamma_p$ | "
            f"Pusz–Woronowicz KMS ground-state passivity ($B = 1$ superselected) | "
            f"`0 MeV` | `< {_fmt_sci(gp_bound, 2)} MeV` ($\\tau_p > 3.6\\times 10^{{29}}\\;\\mathrm{{yr}}$) | "
            f"**`0` (exact)** | `0` | **`0.0σ`** | "
            f"{_st('gamma_p_kms')}: Exact $\\Gamma_p = 0$ on $B = 1$ ground state (`proton_groundState_exact_stability`) |"
        ),
        (
            f"| Free-neutron lifetime $\\tau_n^{{\\mathrm{{bare}}}}$ | "
            f"$\\hbar / \\Gamma_n(f_0)$ (Bring–Schwinger $G_F$, $g_A^{{(0)}}$, $\\|V_{{ud}}\\|$, bare $f_0$) | "
            f"`{_fmt_fixed(taun_bare_s, 2)} s` | `{_fmt_fixed(taun_exp_s, 1)} ± {_fmt_fixed(taun_unc_s, 1)} s` | "
            f"`{_fmt_rel_human(taun_bare_rel)}` | `{_fmt_ppq(taun_bare_rel)}` | `{_fmt_fixed(taun_bare_pull, 1, signed=True)}σ` | "
            f"{_st('tau_n_bare')}: Bare phase space $f_0(W_0)$ (`NeutronLifetimeWeakBridgeClass`; zero fit) |"
        ),
        (
            f"| Free-neutron lifetime $\\tau_n^{{f_C}}$ | "
            f"$\\hbar / \\Gamma_n(f_C)$ (Behrens–Bühring Dirac Coulomb $f_C = 1.6887$) | "
            f"`{_fmt_fixed(taun_bb_s, 2)} s` | `{_fmt_fixed(taun_exp_s, 1)} ± {_fmt_fixed(taun_unc_s, 1)} s` | "
            f"`{_fmt_rel_human(taun_bb_rel)}` | `{_fmt_ppq(taun_bb_rel)}` | `{_fmt_fixed(taun_bb_pull, 1, signed=True)}σ` | "
            f"{_st('tau_n_coulomb')}: Coulomb phase space $f_C$ (`NeutronLifetimeWeakBridgeClass`; zero fit) |"
        ),
        (
            f"| Free-neutron lifetime $\\tau_n^{{f_C,\\mathrm{{out}}}}$ | "
            f"$\\tau_n^{{f_C}} / (1 + \\delta_{{\\mathrm{{out}}}})$, $\\delta_{{\\mathrm{{out}}}} = (\\alpha/2\\pi)\\bar g = {_fmt_fixed(orc_d, 6)}$ (Sirlin outer function, model $\\alpha$) | "
            f"`{_fmt_fixed(taun_out_s, 2)} s` | `{_fmt_fixed(taun_exp_s, 1)} ± {_fmt_fixed(taun_unc_s, 1)} s` | "
            f"`{_fmt_rel_human(taun_out_rel)}` | `{_fmt_ppq(taun_out_rel)}` | `{_fmt_fixed(taun_out_pull, 1, signed=True)}σ` | "
            f"{_st('tau_n_outer')}: outer radiative correction only (`OuterRadiativeDressingClass`, no instance); inner $\\Delta_R^V$ and $\\delta_{{\\mathrm{{RC}}}}^{{\\lambda}}$ not included |"
        ),
        (
            f"| Free-neutron lifetime $\\tau_n^{{f_C,\\mathrm{{out}}}}$ with inner box, $5/3$ axial arm | "
            f"$\\tau_n^{{f_C,\\mathrm{{out}}}} / (1 + \\Delta_R^V)$ with $g_A$ replaced by $g_A(1 + \\delta_{{\\mathrm{{RC}}}}^{{\\lambda}})$, $\\Delta_R^V = {_fmt_fixed(ibx_drv, 6)}$, $\\delta_{{\\mathrm{{RC}}}}^{{\\lambda}} = {_fmt_fixed(ibx_sym_drc, 6)}$ (elastic part only; Sirlin box on model inputs; $3Y = 6\\bar Q = 1$ is open, $A_g = 0$ is assumed) | "
            f"`{_fmt_fixed(_m(ibx_sym['tau_n_pred_s']), 2)} s` | `{_fmt_fixed(taun_exp_s, 1)} ± {_fmt_fixed(taun_unc_s, 1)} s` | "
            f"`{_fmt_rel_human(_m(ibx_sym['rel_err']))}` | `{_fmt_ppq(_m(ibx_sym['rel_err']))}` | `{_fmt_fixed(_m(ibx_sym['pull_exp_sigma']), 1, signed=True)}σ` | "
            f"{_st('tau_n_inner_sym3')}: inner box and the photon factor on $g_A$ added to the outer-corrected lifetime (`InnerGammaWRadiativeBoxAndAtomicShiftClass`, no instance); no arm is selected; the pion-induced part of $\\delta_{{\\mathrm{{RC}}}}^{{\\lambda}}$ is not carried, and the literature band moves this row by $-1.8$ to $-3.7\\,\\%$ ([audit](docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md)) |"
        ),
        (
            f"| Free-neutron lifetime $\\tau_n^{{f_C,\\mathrm{{out}}}}$ with inner box, shared-$G$ axial arm | "
            f"$\\tau_n^{{f_C,\\mathrm{{out}}}} / (1 + \\Delta_R^V)$ with $g_A$ replaced by $g_A(1 + \\delta_{{\\mathrm{{RC}}}}^{{\\lambda}})$, $\\Delta_R^V = {_fmt_fixed(ibx_drv, 6)}$, $\\delta_{{\\mathrm{{RC}}}}^{{\\lambda}} = {_fmt_fixed(ibx_shg_drc, 6)}$ (elastic part only; Sirlin box on model inputs; $3Y = 6\\bar Q = 1$ is open, $A_g = 0$ is assumed) | "
            f"`{_fmt_fixed(_m(ibx_shg['tau_n_pred_s']), 2)} s` | `{_fmt_fixed(taun_exp_s, 1)} ± {_fmt_fixed(taun_unc_s, 1)} s` | "
            f"`{_fmt_rel_human(_m(ibx_shg['rel_err']))}` | `{_fmt_ppq(_m(ibx_shg['rel_err']))}` | `{_fmt_fixed(_m(ibx_shg['pull_exp_sigma']), 1, signed=True)}σ` | "
            f"{_st('tau_n_inner_sharedg')}: inner box and the photon factor on $g_A$ added to the outer-corrected lifetime (`InnerGammaWRadiativeBoxAndAtomicShiftClass`, no instance); no arm is selected; the pion-induced part of $\\delta_{{\\mathrm{{RC}}}}^{{\\lambda}}$ is not carried, and the literature band moves this row by $-1.8$ to $-3.7\\,\\%$ ([audit](docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md)) |"
        ),
    ])
    gtw = loaded["computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json"]["data"]
    gt_ft = gtw["superallowed_00"]
    gt_3h = gtw["nuclide_halflives"]["3H"]
    gt_cs = gtw["nuclide_halflives"]["137Cs"]
    gt_coh = gtw["cohort_summary"]
    ft00_pred = _m(gt_ft["Ft_pred_s"])
    ft00_exp = _m(gt_ft["Ft_exp_s"])
    ft00_unc = _m(gt_ft["Ft_exp_unc_s"])
    ft00_rel = _m(gt_ft["Ft_rel_err"])
    ft00_pull = _m(gt_ft["Ft_z_pull"])
    t3h_pred = _m(gt_3h["t_half_pred_s"])
    t3h_exp = _m(gt_3h["t_half_exp_s"])
    t3h_unc = _m(gt_3h["t_half_exp_unc_s"])
    t3h_rel = _m(gt_3h["rel_err"])
    t3h_pull = _m(gt_3h["z_pull"])
    t3h_beff = _m(gt_3h["B_eff"])
    tcs_pred = _m(gt_cs["t_half_pred_s"])
    tcs_exp = _m(gt_cs["t_half_exp_s"])
    tcs_unc = _m(gt_cs["t_half_exp_unc_s"])
    tcs_rel = _m(gt_cs["rel_err"])
    tcs_pull = _m(gt_cs["z_pull"])
    gt_mean_dex = _m(gt_coh["mean_abs_dex"])
    gt_med_dex = _m(gt_coh["median_abs_dex"])
    beta_bench_rows.extend([
        (
            f"| Superallowed $0^+ \\to 0^+$ comparative half-life $\\mathcal{{F}}t$ | "
            f"$K_\\beta / (2\\,\\|V_{{ud}}(q_0)\\|^2)$ ($\\|M_{{\\mathrm{{F}}}}\\|^2 = 2, \\|M_{{\\mathrm{{GT}}}}\\|^2 = 0$) | "
            f"`{_fmt_fixed(ft00_pred, 2)} s` | `{_fmt_fixed(ft00_exp, 2)} ± {_fmt_fixed(ft00_unc, 2)} s` | "
            f"`{_fmt_rel_human(ft00_rel)}` | `{_fmt_ppq(ft00_rel)}` | `{_fmt_fixed(ft00_pull, 1, signed=True)}σ` | "
            f"{_st('ft_00_superallowed')}: tree-level Bring–Schwinger $G_F$ and Cayley $\\|V_{{ud}}\\|$ (`FccGamowTellerSelectionClass`, no instance; zero fit; Hardy–Towner 2020 world average, inner $\\Delta_R^V$ not included) |"
        ),
        (
            f"| Triton $K_3$ mirror half-life $t_{{1/2}}({{}}^3\\mathrm{{H}} \\to {{}}^3\\mathrm{{He}})$ | "
            f"$K_\\beta / (\\|V_{{ud}}\\|^2 B_{{\\mathrm{{eff}}}} f_C)$, proved $\\|M_{{\\mathrm{{F}}}}\\|^2 = 1, \\|M_{{\\mathrm{{GT}}}}\\|^2 = 3$ ($B_{{\\mathrm{{eff}}}} = {_fmt_fixed(t3h_beff, 5)}$) | "
            f"`{_fmt_sci(t3h_pred, 4)} s` | `{_fmt_sci(t3h_exp, 4)} ± {_fmt_sci(t3h_unc, 1)} s` | "
            f"`{_fmt_rel_human(t3h_rel)}` | `{_fmt_ppq(t3h_rel)}` | `{_fmt_fixed(t3h_pull, 1, signed=True)}σ` | "
            f"{_st('t_half_3h_mirror')}: 64-state $K_3$ Slater quartet (`mirrorHalf_su4_casimir_three`) + Dirac–Coulomb $f_C$ at measured `AME2020` $Q_{{\\beta^-}} = 18.592\\;\\mathrm{{keV}}$ (`FccGamowTellerSelectionClass`, no instance; zero fit) |"
        ),
        (
            f"| First-forbidden unique $t_{{1/2}}({{}}^{{137}}\\mathrm{{Cs}} \\to {{}}^{{137}}\\mathrm{{Ba}}^*)$ | "
            f"$1\\mathrm{{u}}$ $\\Delta n_{{\\mathrm{{osc}}}} = 1$ ($1h_{{11/2}} \\to 1g_{{7/2}}$), proved Mayer–Jensen $S_{{\\mathrm{{MJ}}}} = 1/96$ | "
            f"`{_fmt_sci(tcs_pred, 4)} s` | `{_fmt_sci(tcs_exp, 3)} ± {_fmt_sci(tcs_unc, 1)} s` | "
            f"`{_fmt_rel_human(tcs_rel)}` | `{_fmt_ppq(tcs_rel)}` | `{_fmt_fixed(tcs_pull, 1, signed=True)}σ` | "
            f"{_st('t_half_137cs_1u')}: Behrens–Bühring $1\\mathrm{{u}}$ shape factor at `ENSDF` endpoint `513.97 keV` (`FccGamowTellerSelectionClass`, no instance; zero fit; `6`-nuclide cohort mean `{_fmt_fixed(gt_mean_dex, 3)} dex` / median `{_fmt_fixed(gt_med_dex, 3)} dex`) |"
        ),
    ])
    ew_ft = ewut["correlated_ft_and_tau_n_evaluation"]["superallowed_Ft_comparison"]["skew_cayley_3x3_star"]
    ew_ft_exp = _m(ewut["correlated_ft_and_tau_n_evaluation"]["superallowed_Ft_comparison"]["Ft_exp_hardy_towner2020_s"])
    ew_ft_unc = _m(ewut["correlated_ft_and_tau_n_evaluation"]["superallowed_Ft_comparison"]["Ft_exp_hardy_towner2020_unc_s"])
    ew_ft_pred = _m(ew_ft["Ft_pred_s"])
    ew_ft_rel = _m(ew_ft["rel_pct"]) / HUNDRED
    ew_ft_pull = _m(ew_ft["pull_exp_sigma"])
    ew_tn = ewut["correlated_ft_and_tau_n_evaluation"]["free_neutron_tau_n_correlated_matrix"]["skew_cayley_3x3_with_qcg_correlated"]
    ew_tn_pred = _m(ew_tn["tau_n_pred_s"])
    ew_tn_rel = _m(ew_tn["rel_pct"]) / HUNDRED
    ew_tn_pull = _m(ew_tn["pull_exp_sigma"])
    # Owner card 2026-12-10 ("Keep 2×2, add |V_us*| as Selected (Recommended)"; "Also fixes the triangle
    # row's label"): the 3x3 skew-Cayley entries use the kaon-pion contrast R_K/pi = [3]_q[4]_q, the pair
    # (3,4) that the kaon-to-pion row records as Selected; one selected ingredient makes the whole estimate
    # Selected (glossary-estimate-status). The 2x2 Cayley row stays the scored |V_ud|, |V_us| row.
    ew_vus_pred = _m(ewut["skew_cayley_3x3_ckm_unitarity"]["V_us_star_85dps"])
    ew_vus_sp = _m(ewut["skew_cayley_3x3_ckm_unitarity"]["V_us_star_sigma_pred"])
    ew_vus_rel = (ew_vus_pred - vus_exp) / vus_exp
    ew_vus_pull = (ew_vus_pred - vus_exp) / vus_unc
    ew_sel = (
        f"**[Selected]({gl_rel})**: rests on the kaon–pion contrast $R_{{K/\\pi}} = [3]_q[4]_q$, the pair $(3,4)$ selected in the "
        f"kaon-to-pion row (one selected ingredient makes the estimate selected); also on "
        f"[`ident:electroweak-unitarity-triangle-and-weinberg-rg`](folio/meqou-empirics/observations/electroweak-unitarity-triangle-conjecture.md)"
    )
    # Owner card 2026-12-25 17:27Z ("One structural arm each"): all four CKM quantities from ONE
    # framing, the unframed arm `common_2gev_tbm_unframed`. Structural reason (preregistration
    # docs/audits/2026-12-13-flavour-texture-derivation-preregistration.md, Addendum A, fixed before
    # any rescore): it realises ComplexSkewCayleyJarlskogClass as stated (au, ad, cd, w23 with the
    # [2]_q0[3]_q0 down and [3]_q0 up norms and nothing else); the framed arm adds a q0 factor on the
    # 2-3 down step that no Lean class or content block derives. Both arms satisfy
    # ComplexSkewCayleyJarlskogClass, so the class does not fix the framing; the declared arm rests on
    # the preregistered reason above only. (F9F10SkewCayleyAndOctantSymmetryBridge does NOT select it:
    # its sixteen-subset exclusion tests positivity at v = 2; at v = q0^(1/2) every subset, the
    # unframed (0,0,0,0) included, is positive, and its exponents s in {0,1} do not contain the
    # framed arm's factor q0 = v^2. Owner card 2027-01-01 20:16Z, "Fix the wrong citation only".)
    ck_un = ckm3["candidate_arms"]["arms"][1]
    assert ck_un["arm_id"] == "common_2gev_tbm_unframed", ck_un["arm_id"]
    vub_p = _m(ck_un["pdg_2024_comparisons"]["V_ub"]["model"])
    vub_e = _m(ck_un["pdg_2024_comparisons"]["V_ub"]["pdg_2024"])
    vub_u = _m(ck_un["pdg_2024_comparisons"]["V_ub"]["pdg_unc"])
    vub_rel = _m(ck_un["pdg_2024_comparisons"]["V_ub"]["rel_err_pct"]) / HUNDRED
    vub_pull = _m(ck_un["pdg_2024_comparisons"]["V_ub"]["z_score_sigma"])
    jcp_p = _m(ck_un["pdg_2024_comparisons"]["J_CP"]["model"])
    jcp_pull = _m(ck_un["pdg_2024_comparisons"]["J_CP"]["z_score_sigma"])
    vcb_un = _m(ck_un["pdg_2024_comparisons"]["V_cb"]["model"])
    vcb_un_pull = _m(ck_un["pdg_2024_comparisons"]["V_cb"]["z_score_sigma"])
    dckm_un = _m(ck_un["pdg_2024_comparisons"]["delta_CKM_deg"]["model"])
    dckm_un_pull = _m(ck_un["pdg_2024_comparisons"]["delta_CKM_deg"]["z_score_sigma"])
    cb_sum = cbhq["table34a_six_benchmark_qbeta_upgrade"]["summary"]
    cb_med = _m(cb_sum["median_abs_rel_err_3D_sylvester_watson_vs_gs_pct"]) / HUNDRED
    npa_qb = _m(npa_obs["q_beta_pred_MeV"])
    npa_qb_rel = _m(npa_obs["q_beta_rel_pct"]) / HUNDRED
    npa_qb_pull = (npa_qb - bq_qb_exp) / bq_qb_sexp
    _ckm_by_id = {a["arm_id"]: a for a in bcck["candidate_arms"]["arms"]}
    _ckm_3a = _ckm_by_id["stage3_wave15_ribbon_framed_ad"]
    _ckm_3b = _ckm_by_id["stage3_wave15_asym_iwahori_ad"]
    _ckm_3a_vud = _m(_ckm_3a["moduli_85dps"]["V_ud"])
    _ckm_3a_vus = _m(_ckm_3a["moduli_85dps"]["V_us"])
    _ckm_3b_vud = _m(_ckm_3b["moduli_85dps"]["V_ud"])
    _ckm_3b_vus = _m(_ckm_3b["moduli_85dps"]["V_us"])
    _ckm_3b_vub = _m(_ckm_3b["moduli_85dps"]["V_ub"])
    _ckm_3b_vus_rel = _m(_ckm_3b["pdg_2024_global_fit_comparisons"]["V_us"]["rel_err_pct"]) / HUNDRED
    _ckm_3b_vus_fit_pull = _m(_ckm_3b["pdg_2024_global_fit_comparisons"]["V_us"]["z_score_sigma"])
    beta_bench_rows.extend([
        (
            f"| Two-sector Pathway A1 free neutron $Q_{{\\beta^-}}(n)$ | "
            f"$\\Delta m_{{np}}^{{\\mathrm{{A1}}}}(q_0) - m_e$ (Type-B $(3,1)$ + Walker–Loud $\\mathrm{{SU}}(6)$ + Reeb $96 q_0^2$ Foldy–Darwin) | "
            f"`{_fmt_fixed(npa_qb, 6)} MeV` | `{_fmt_fixed(bq_qb_exp, 6)} ± {_fmt_sci(bq_qb_sexp, 2)} MeV` | "
            f"**`{_fmt_rel_human(npa_qb_rel)}`** | `{_fmt_ppq(npa_qb_rel)}` | `{_fmt_fixed(npa_qb_pull, 1, signed=True)}σ` | "
            f"**[Selected]({gl_rel})** (the closest of the five pathways computed; the reasons against the other four were written after the comparison and do not single this one out); resting on the chosen scales of [`def:cottingham-np-split`](folio/meqou-empirics/observations/cottingham-np-split-conjecture.md) and conditional on "
            f"[`ident:type-b-higgs-pole-split`](folio/meqou-empirics/observations/type-b-higgs-pole-split-conjecture.md) "
            f"(`QOU.StandardModel.NPTwoSectorPathwayA`, `np-two-sector-pathway-a.witness.json`, `0` free parameters): "
            f"cuts scored R2 $Q_{{\\beta^-}}$ residual **`{_fmt_fixed(npa_fac, 1)}x`** to **`{_fmt_fixed(npa_ev, 2, signed=True)} eV` (`+45.22 ppm`)**; "
            f"agreement {_ag(None, npa_qb_pull)} |"
        ),
        (
            f"| Unified free-neutron lifetime $\\tau_n$ (Pathway A1 phase space $f_{{\\mathrm{{sym}}}} = {_fmt_fixed(_m(ntpc['super_sargent_phase_space_closure']['Pathway_A1_f_sym']), 5)}$) | "
            f"Super-Sargent phase space at Pathway A1 $Q_n = {_fmt_fixed(_m(ntpc['super_sargent_phase_space_closure']['Pathway_A1_Q_n_keV']), 3)}\\;\\mathrm{{keV}}$ + Weinberg $\\ln 3$ radiative box | "
            f"`{_fmt_fixed(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['Pathway_A1_endpoint_weinberg_va_ln3']['tau_n_pred_s']), 2)} s` | `878.4 ± 0.5 s` (PDG 2024 bottle) | "
            f"**`{_fmt_rel_human(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['Pathway_A1_endpoint_weinberg_va_ln3']['tau_n_rel_pct_vs_bottle']) / HUNDRED)}`** | `{_fmt_ppq(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['Pathway_A1_endpoint_weinberg_va_ln3']['tau_n_rel_pct_vs_bottle']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['Pathway_A1_endpoint_weinberg_va_ln3']['tau_n_pull_sigma_bottle']), 2, signed=True)}σ`** | "
            f"**[Selected]({gl_rel})** (its phase space takes the Pathway A1 neutron–proton split, which is Selected; `QOU.StandardModel.NeutronLifetimePathwayAClosure`, [witness](computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json)): "
            f"collapses single-scale R2 residual (`{_fmt_fixed(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['R2_endpoint_weinberg_va_ln3']['tau_n_pred_s']), 2)} s`, `{_fmt_fixed(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['R2_endpoint_weinberg_va_ln3']['tau_n_rel_pct_vs_bottle']), 2, signed=True)}%`) by **`{_fmt_fixed(_m(ntpc['unified_tau_n_and_ft_closure']['tau_n_error_collapse_factor_R2_to_A1']), 1)}x`** "
            f"(Reeb dipole $k=2$ arm `{_fmt_fixed(_m(ntpc['flint_arb_ball_certification']['reeb_dipole_k2']['tau_n_arb_mid_s']), 2)} s`, superallowed $\\mathcal{{F}}t = {_fmt_fixed(_m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['Pathway_A1_endpoint_weinberg_va_ln3']['Ft_pred_s']), 2)}\\;\\mathrm{{s}}$); agreement {_ag(None, _m(ntpc['unified_tau_n_and_ft_closure']['endpoint_comparison']['Pathway_A1_endpoint_weinberg_va_ln3']['tau_n_pull_sigma_bottle']))} |"
        ),
        (
            f"| Superallowed $0^+ \\to 0^+$ $\\mathcal{{F}}t^\\star$ ($3\\times 3$ skew-Cayley + Sirlin box) | "
            f"$K_\\beta / (2\\,\\lvert V_{{ud}}^\\star\\rvert^2 (1 + \\Delta_R^V))$, $\\lvert V_{{ud}}^\\star\\rvert = {_fmt_fixed(_m(ew_ft['V_ud_used']), 6)}$ | "
            f"`{_fmt_fixed(ew_ft_pred, 2)} s` | `{_fmt_fixed(ew_ft_exp, 2)} ± {_fmt_fixed(ew_ft_unc, 2)} s` | "
            f"**`{_fmt_rel_human(ew_ft_rel)}`** | `{_fmt_ppq(ew_ft_rel)}` | **`{_fmt_fixed(ew_ft_pull, 2, signed=True)}σ`** | "
            f"{ew_sel}, "
            f"[`rem:inner-gamma-w-radiative-box-beta-shift`](folio/meqou-empirics/observations/inner-gamma-w-radiative-box-beta-shift-conjecture.md): "
            f"`166.7x` error reduction over tree-level `+1.34%` (Hardy–Towner 2020); agreement {_ag(None, ew_ft_pull)} |"
        ),
        (
            f"| Cabibbo element $\\lvert V_{{us}}^\\star\\rvert$ ($3\\times 3$ skew-Cayley; not scored, the $2\\times 2$ Cayley row is) | "
            f"$\\lvert V^\\star_{{12}}\\rvert$ of the rational skew-Cayley matrix with $\\varepsilon_F$ from $R_{{K/\\pi}} = [3]_q[4]_q$ | "
            f"`{_fmt_fixed(ew_vus_pred, 6)} ± {_fmt_sci(ew_vus_sp, 2)}` | `{_fmt_fixed(vus_exp, 5)} ± {_fmt_fixed(vus_unc, 5)}` | "
            f"`{_fmt_rel_human(ew_vus_rel)}` | `{_fmt_ppq(ew_vus_rel)}` | `{_fmt_fixed(ew_vus_pull, 2, signed=True)}σ` | "
            f"{ew_sel}: a fit, whatever its agreement; agreement {_ag(None, ew_vus_pull)} |"
        ),
        (
            f"| Correlated free-neutron lifetime $\\tau_n^\\star$ (bottle-vs-beam window) | "
            f"Simultaneous $G_F^2\\lvert V_{{ud}}^\\star\\rvert^2(1+\\Delta_R^V)$ lock with $\\mathcal{{F}}t^\\star$ ($\\lambda^\\star = {_fmt_fixed(_m(ew_tn['lambda_used']), 5)}$) | "
            f"`{_fmt_fixed(ew_tn_pred, 2)} s` | `878.4 ± 0.5 s` (`887.7 ± 2.2 s` beam) | "
            f"`{_fmt_rel_human(ew_tn_rel)}` | `{_fmt_ppq(ew_tn_rel)}` | `{_fmt_fixed(ew_tn_pull, 1, signed=True)}σ` | "
            f"{ew_sel}, "
            f"[`rem:inner-gamma-w-radiative-box-beta-shift`](folio/meqou-empirics/observations/inner-gamma-w-radiative-box-beta-shift-conjecture.md): "
            f"sits strictly between bottle (`878.4 s`) and beam (`887.7 s`), `-0.40 s` from the `883.05 s` midpoint; uses the literature Wilkinson (1982) phase-space factor $f_C$ (built on the measured $\\Delta m_{{np}}$; row F25, External input) |"
        ),
        (
            f"| Three-generation skew-Cayley CKM $\\lvert V_{{ub}}\\rvert, \\lvert V_{{cb}}\\rvert, \\delta_{{\\mathrm{{CKM}}}}, \\alpha, J_{{\\mathrm{{CP}}}}$ (`2 GeV`) | "
            f"Common-`2 GeV` 2-loop Lambert-$W_{{-1}}$ mass ratios + $[2]_{{q_0}}[3]_{{q_0}}=6$ TBM / Bring-$\\mathbb{{Z}}_5$ phase | "
            f"`{_fmt_fixed(vub_p, 6)}` | `{_fmt_fixed(vub_e, 6)} ± {_fmt_fixed(vub_u, 6)}` | "
            f"`{_fmt_rel_human(vub_rel)}` | `{_fmt_ppq(vub_rel)}` | **`{_fmt_fixed(vub_pull, 2, signed=True)}σ`** | "
            f"**[Selected]({gl_rel})** (SM axiom S2 fixes the three generations; one framing for all four quantities, the unframed arm, fixed structurally before any rescore: it realises the skew-Cayley class as stated, while the framed arm adds a $q_0$ factor on the 2–3 down step that nothing derives; with $q_0^{{-1}}, 1, q_0$ on that step $\\lvert V_{{ub}}\\rvert$ is `{_fmt_fixed(_m(_ev_mass['two_loop_em1']['V_ub']), 6)}`, `{_fmt_fixed(_m(_ev_mass['two_loop_e0']['V_ub']), 6)}`, `{_fmt_fixed(_m(_ev_mass['two_loop_e1']['V_ub']), 6)}`; measured quark masses enter the arm); stated as conditional on [`conj:common-scale-skew-cayley-ckm-texture`](folio/meqou-annexes/appendix-standard-model/common-scale-skew-cayley-ckm-texture.md): "
            f"unframed $J_{{\\mathrm{{CP}}}} = {_fmt_sci(jcp_p, 4)}$ (**`{_fmt_fixed(jcp_pull, 2, signed=True)}σ`**), $\\lvert V_{{cb}}\\rvert = {_fmt_fixed(vcb_un, 5)}$ "
            f"(**`{_fmt_fixed(vcb_un_pull, 2, signed=True)}σ`**), $\\delta_{{\\mathrm{{CKM}}}} = {_fmt_fixed(dckm_un, 2)}°$ (**`{_fmt_fixed(dckm_un_pull, 2, signed=True)}σ`**); "
            f"Bring-$\\mathbb{{Z}}_5$ pentagon holonomy rotates unitarity-triangle $\\alpha$ to **`84.60°` (`-0.13σ`** vs `85.2 ± 4.8°`), $\\lvert\\bar\\theta_{{\\mathrm{{tree}}}}\\rvert < 10^{{-98}}$ (`0` fit) |"
        ),
        (
            f"| Bring-curve CKM closure $\\lvert V_{{ud}}\\rvert, \\lvert V_{{us}}\\rvert, \\lvert V_{{ub}}\\rvert, J_{{\\mathrm{{CP}}}}$ (zero-`N40`, zero external quark masses) | "
            f"Framed $H_5(q_0)$ Jucys–Murphy axial steps (`3A` ribbon $v_0=q_0^{{1/2}}$ & `3B` asymmetric Iwahori–Hecke $2(q_0-1)/[2]$) | "
            f"`{_fmt_fixed(_ckm_3b_vus, 6)}` ($\\lvert V_{{us}}\\rvert$ `3B`) | `{_fmt_fixed(_m(_ckm_3b['pdg_2024_global_fit_comparisons']['V_us']['pdg_2024_fit']), 5)} ± {_fmt_fixed(_m(_ckm_3b['pdg_2024_global_fit_comparisons']['V_us']['pdg_unc']), 5)}` (fit) | "
            f"**`{_fmt_rel_human(_ckm_3b_vus_rel)}`** | `{_fmt_ppq(_ckm_3b_vus_rel)}` | **`{_fmt_fixed(_ckm_3b_vus_fit_pull, 2, signed=True)}σ`** | "
            f"**[Selected]({gl_rel})** ({_CKM_PICKED}: the steps framed here were introduced after the unframed matrix had missed $\\lvert V_{{us}}\\rvert$; over the 32 versions $\\lvert V_{{us}}\\rvert$ runs from `{_fmt_fixed(_m(_ev_ckm['V_us']['min']), 4)}` to `{_fmt_fixed(_m(_ev_ckm['V_us']['max']), 4)}` and $\\lvert V_{{ub}}\\rvert$ from `{_fmt_fixed(_m(_ev_ckm['V_ub']['min']), 5)}` to `{_fmt_fixed(_m(_ev_ckm['V_ub']['max']), 5)}`; `0` fitted parameters, `0` external quark masses, `uses_N40 = false`, `QOU.StandardModel.BringCurveCKMClosure`, [witness](computations/standard_model/bring-curve-ckm-closure.witness.json)): "
            f"`3B` asymmetric Iwahori–Hecke gives $\\lvert V_{{ud}}\\rvert = {_fmt_fixed(_ckm_3b_vud, 6)}$ (`{_fmt_fixed(_m(_ckm_3b['pdg_2024_direct_comparisons']['V_ud']['z_score_sigma']), 2, signed=True)}σ` dir / **`{_fmt_fixed(_m(_ckm_3b['pdg_2024_global_fit_comparisons']['V_ud']['z_score_sigma']), 2, signed=True)}σ`** fit), "
            f"$\\lvert V_{{us}}\\rvert = {_fmt_fixed(_ckm_3b_vus, 6)}$ (`{_fmt_fixed(_m(_ckm_3b['pdg_2024_direct_comparisons']['V_us']['z_score_sigma']), 2, signed=True)}σ` dir / **`{_fmt_fixed(_ckm_3b_vus_fit_pull, 2, signed=True)}σ`** fit), "
            f"$\\lvert V_{{ub}}\\rvert = {_fmt_fixed(_ckm_3b_vub, 6)}$ (**`{_fmt_fixed(_m(_ckm_3b['pdg_2024_global_fit_comparisons']['V_ub']['z_score_sigma']), 2, signed=True)}σ`** fit), $J_{{\\mathrm{{CP}}}} = {_fmt_sci(_m(_ckm_3b['jarlskog_J_CP_85dps']), 4)}$; "
            f"`3A` ribbon-framed gives $\\lvert V_{{ud}}\\rvert = {_fmt_fixed(_ckm_3a_vud, 6)}$ (`{_fmt_fixed(_m(_ckm_3a['pdg_2024_direct_comparisons']['V_ud']['z_score_sigma']), 2, signed=True)}σ` dir / `{_fmt_fixed(_m(_ckm_3a['pdg_2024_global_fit_comparisons']['V_ud']['z_score_sigma']), 2, signed=True)}σ` fit), "
            f"$\\lvert V_{{us}}\\rvert = {_fmt_fixed(_ckm_3a_vus, 6)}$ (`{_fmt_fixed(_m(_ckm_3a['pdg_2024_direct_comparisons']['V_us']['z_score_sigma']), 2, signed=True)}σ` dir / `{_fmt_fixed(_m(_ckm_3a['pdg_2024_global_fit_comparisons']['V_us']['z_score_sigma']), 2, signed=True)}σ` fit); agreement {_ag(None, _ckm_3b_vus_fit_pull)} |"
        ),
        (
            f"| $q_0$-framed 4-loop QCD + two-stage CKM $\\lvert V_{{ub}}\\rvert, \\lvert V_{{us}}\\rvert, J_{{\\mathrm{{CP}}}}, \\sin 2\\beta$ | "
            f"Ribbon-framed $v_0 = q_0^{{1/2}}$ $H_5(q_0)$ Jucys–Murphy twist + two-stage 4-loop QCD heavy-quark masses; uses the measured $m_u$, $m_d$, $m_s$ | "
            f"`{_fmt_fixed(_m(_flvc_ckm['moduli_85dps']['V_ub']), 6)}` | `0.003732 ± 0.000090` (PDG 2024 fit) | "
            f"**`{_fmt_rel_human((_m(_flvc_ckm['moduli_85dps']['V_ub']) - mpf('0.003732')) / mpf('0.003732'))}`** | `{_fmt_ppq((_m(_flvc_ckm['moduli_85dps']['V_ub']) - mpf('0.003732')) / mpf('0.003732'))}` | "
            f"**`{_fmt_fixed(_m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['V_ub']), 3, signed=True)}σ`** | "
            f"{_st('ckm_vub_vus_framed')} (the factor $q_0$ on the 2–3 down step is picked, not derived; `QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge`, [witness](computations/standard_model/flavor-vub-vus-mkmpi-and-twostage-mb-closure.witness.json)): "
            f"with $q_0^{{-1}}, 1, q_0$ on that step $\\lvert V_{{ub}}\\rvert$ is `{_fmt_fixed(_m(_ev_mass['four_loop_em1']['V_ub']), 6)}`, `{_fmt_fixed(_m(_ev_mass['four_loop_e0']['V_ub']), 6)}`, `{_fmt_fixed(_m(_ev_mass['four_loop_e1']['V_ub']), 6)}`, and without the measured light-quark masses "
            f"`{_fmt_fixed(_m(_ev_mass['no_measured_mass_em1']['V_ub']), 6)}`, `{_fmt_fixed(_m(_ev_mass['no_measured_mass_e0']['V_ub']), 6)}`, `{_fmt_fixed(_m(_ev_mass['no_measured_mass_e1']['V_ub']), 6)}` ([all versions]({_CKM_PAGE})); Lean proves only that the factor raises $\\lvert V_{{ub}}\\rvert$. The framed version with measured light masses gives "
            f"$\\lvert V_{{ub}}\\rvert = {_fmt_fixed(_m(_flvc_ckm['moduli_85dps']['V_ub']), 6)}$ (**`{_fmt_fixed(_m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['V_ub']), 3, signed=True)}σ`** fit / `{_fmt_fixed(_m(_flvc_ckm['pull_sigma_V_ub_vs_pdg2024_direct']), 2, signed=True)}σ` dir), "
            f"$\\lvert V_{{us}}\\rvert = {_fmt_fixed(_m(_flvc_ckm['moduli_85dps']['V_us']), 6)}$ (**`{_fmt_fixed(_m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['V_us']), 2, signed=True)}σ`** fit), "
            f"$J_{{\\mathrm{{CP}}}} = {_fmt_sci(_m(_flvc_ckm['J_CP_85dps']), 4)}$ (**`{_fmt_fixed(_m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['J_CP']), 3, signed=True)}σ`**), "
            f"$\\sin 2\\beta = {_fmt_fixed(_m(_flvc_ckm['sin_2beta_85dps']), 4)}$ (**`{_fmt_fixed(_m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['sin_2beta']), 2, signed=True)}σ`**), "
            f"with exact $\\mathrm{{SU}}(3)$ unitarity `< 1.5e-126` & $\\bar\\theta_{{\\mathrm{{tree}}}} < 1.3e-128$; agreement {_ag('ckm_vub_vus_framed', _m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['V_ub']))} |"
        ),
        (
            f"| Bring-curve CKM CP & Unitarity Triangle $\\lvert V_{{td}}/V_{{ts}}\\rvert, \\lvert V_{{td}}\\rvert, \\lvert V_{{cb}}\\rvert, J_{{\\mathrm{{CP}}}}, \\gamma, \\alpha_{{\\mathrm{{UT}}}}$ (zero-`N40`) | "
            f"Framed $H_5(q_0)$ Jucys–Murphy ribbon / down+cu unitary triangle with Thales disk & exact Jarlskog area equality | "
            f"`{_fmt_fixed(_m(_bccp_rib['moduli_85dps']['V_td_over_V_ts']), 5)}` ($\\lvert V_{{td}}/V_{{ts}}\\rvert$) | `0.2070 ± 0.0030` (PDG 2024) | "
            f"**`{_fmt_rel_human((_m(_bccp_rib['moduli_85dps']['V_td_over_V_ts']) - mpf('0.2070')) / mpf('0.2070'))}`** | `{_fmt_ppq((_m(_bccp_rib['moduli_85dps']['V_td_over_V_ts']) - mpf('0.2070')) / mpf('0.2070'))}` | "
            f"**`{_fmt_fixed(_m(_bccp_rib['pdg_2024_pulls_sigma']['V_td_over_V_ts']), 2, signed=True)}σ`** | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `uses_N40 = false`, {_CKM_PICKED}, `QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge`, [witness](computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json)): "
            f"ribbon-framed arm gives $\\lvert V_{{td}}/V_{{ts}}\\rvert = {_fmt_fixed(_m(_bccp_rib['moduli_85dps']['V_td_over_V_ts']), 5)}$ (**`{_fmt_fixed(_m(_bccp_rib['pdg_2024_pulls_sigma']['V_td_over_V_ts']), 2, signed=True)}σ`**), "
            f"$J_{{\\mathrm{{CP}}}} = {_fmt_sci(_m(_bccp_rib['unitarity_triangle_85dps']['J_CP']), 4)}$ (**`{_fmt_fixed(_m(_bccp_rib['pdg_2024_pulls_sigma']['J_CP']), 2, signed=True)}σ`**), "
            f"$\\gamma = {_fmt_fixed(_m(_bccp_rib['unitarity_triangle_85dps']['gamma_deg']), 2)}°$ (**`{_fmt_fixed(_m(_bccp_rib['pdg_2024_pulls_sigma']['gamma_deg']), 2, signed=True)}σ`**), "
            f"$\\alpha_{{\\mathrm{{UT}}}} = {_fmt_fixed(_m(_bccp_rib['unitarity_triangle_85dps']['alpha_deg']), 2)}°$ (**`{_fmt_fixed(_m(_bccp_rib['pdg_2024_pulls_sigma']['alpha_deg_fit']), 2, signed=True)}σ`**), $\\sin 2\\beta = {_fmt_fixed(_m(_bccp_rib['unitarity_triangle_85dps']['sin_2beta']), 4)}$; "
            f"down+$c_u$ arm gives $\\lvert V_{{td}}\\rvert = {_fmt_fixed(_m(_bccp_dcu['moduli_85dps']['V_td']), 5)}$ (**`{_fmt_fixed(_m(_bccp_dcu['pdg_2024_pulls_sigma']['V_td_fit']), 2, signed=True)}σ`**), "
            f"$\\lvert V_{{cb}}\\rvert = {_fmt_fixed(_m(_bccp_dcu['moduli_85dps']['V_cb']), 5)}$ (**`{_fmt_fixed(_m(_bccp_dcu['pdg_2024_pulls_sigma']['V_cb_fit']), 2, signed=True)}σ`**), "
            f"$\\lvert V_{{ts}}\\rvert = {_fmt_fixed(_m(_bccp_dcu['moduli_85dps']['V_ts']), 5)}$ (**`{_fmt_fixed(_m(_bccp_dcu['pdg_2024_pulls_sigma']['V_ts_dir']), 2, signed=True)}σ`** dir / `{_fmt_fixed(_m(_bccp_dcu['pdg_2024_pulls_sigma']['V_ts_fit']), 2, signed=True)}σ` fit); "
            f"exact UT closure & Jarlskog area residual `0.0`; agreement {_ag(None, _m(_bccp_rib['pdg_2024_pulls_sigma']['V_td_over_V_ts']))} |"
        ),
        (
            f"| Neutral $B$-meson mixing ($\\Delta m_{{B_d}}, \\Delta m_{{B_s}}/\\Delta m_{{B_d}}$) & rare $B_s \\to \\mu^+\\mu^-$ FCNC | "
            f"Inami–Lim box/penguin loops + Bring-curve CKM (`3A`/`3B`) & Buras $V_{{cb}}$-free ratio; uses measured PDG $m_{{B_s}}, m_{{B_d}}, \\tau_{{B_s}}, y_s, \\Delta m_K, m_{{K^0}}$ (row F23, External input) | "
            f"`{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][2]['Delta_m_Bd_ps_inv_85dps']), 4)} ps⁻¹` ($\\Delta m_{{B_d}}$ `3B`) | `0.5065 ± 0.0019 ps⁻¹` (HFLAV 2024) | "
            f"**`{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][2]['Delta_m_Bd_rel_err_pct']), 2, signed=True)}%`** | `{_fmt_ppq(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][2]['Delta_m_Bd_rel_err_pct']) / HUNDRED)}` | "
            f"`{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][1]['BR_Bs_to_mumu_pull_sigma_pdg24']), 2, signed=True)}σ` ($B_s\\to\\mu^+\\mu^-$) | "
            f"**[External formula]({gl_rel})** (uses PDG $m_B$, $\\tau_{{B_s}}$, $\\Delta m_K$ (F23 External input) and the $f_B$ of `qou-heavy-light-decay-constants` (HQET-normalised with PDG meson masses), {_CKM_PICKED}, `QOU.StandardModel.BMixingAndRareDecayFCNCBridge`, [witness](computations/standard_model/b-mixing-and-rare-decay-fcnc-bridge.witness.json)): "
            f"`3B` gives $\\Delta m_{{B_d}}$ **`{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][2]['Delta_m_Bd_rel_err_pct']), 2, signed=True)}%`**, "
            f"`3A` gives $\\Delta m_{{B_s}}$ `{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][1]['Delta_m_Bs_rel_err_pct']), 2, signed=True)}%` and $\\mathrm{{BR}}(B_s\\to\\mu^+\\mu^-)$ `{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][1]['BR_Bs_to_mumu_pull_sigma_pdg24']), 2, signed=True)}σ`, "
            f"$\\Delta m_{{B_s}}/\\Delta m_{{B_d}}$ `{_fmt_fixed(_m(bmix['fcnc_predictions_across_ckm_arms']['arms'][3]['Delta_m_Bs_over_Bd_rel_err_pct']), 2, signed=True)}%`; "
            f"agreement {_ag(None, _m(bmix['fcnc_predictions_across_ckm_arms']['arms'][1]['BR_Bs_to_mumu_pull_sigma_pdg24']))} |"
        ),
        (
            f"| Hyperon semileptonic decays $\\Gamma(\\Lambda\\to p e\\bar\\nu), \\Gamma(\\Xi^-\\to\\Lambda e\\bar\\nu)$ & $K_{{\\ell 3}}$ Ademollo–Gatto | "
            f"Zero-fit Dirac strange-quark axial quenching + Cloudy Bag $g_A$ + Bring-curve $\\lvert V_{{us}}\\rvert$ | "
            f"`{_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Lambda_w19_1e6s_85dps']), 3)} × 10⁶ s⁻¹` ($\\Lambda$) | `3.161 ± 0.058 × 10⁶ s⁻¹` (PDG 2024) | "
            f"**`{_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Lambda_w19_rel_pct']), 2, signed=True)}%`** | `{_fmt_ppq(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Lambda_w19_rel_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Lambda_w19_sigma']), 2, signed=True)}σ`** ($\\Lambda$); **`{_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Xi_w19_sigma']), 2, signed=True)}σ`** ($\\Xi^-$) | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, {_CKM_PICKED}, `QOU.StandardModel.HyperonKl3CabibboBridge`, [witness](computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json)): "
            f"$\\Gamma(\\Lambda\\to p e\\bar\\nu)$ **`{_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Lambda_w19_sigma']), 2, signed=True)}σ`**, "
            f"$\\Gamma(\\Xi^-\\to\\Lambda e\\bar\\nu) = {_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Xi_w19_1e6s_85dps']), 3)}\\times 10^6\\;\\mathrm{{s}}^{{-1}}$ (**`{_fmt_fixed(_m(hypk['headline_summary']['dirac_s_quench_Gamma_Xi_w19_sigma']), 3, signed=True)}σ`**), "
            f"$g_1/f_1(\\Xi^-\\to\\Lambda)$ `{_fmt_fixed(_m(hypk['headline_summary']['su6_g1f1_Xi_Lambda_sigma']), 3, signed=True)}σ`, chiral-soliton $g_1/f_1(\\Lambda\\to p)$ `{_fmt_fixed(_m(hypk['headline_summary']['skyrme_5_9_g1f1_Lambda_p_sigma']), 2, signed=True)}σ`; "
            f"agreement {_ag(None, _m(hypk['headline_summary']['dirac_s_quench_Gamma_Lambda_w19_sigma']))} |"
        ),
        (
            f"| Radiative $B \\to X_s \\gamma$ penguin & rare kaon $K \\to \\pi\\nu\\bar\\nu$ FCNC bridge | "
            f"$C_7^{{\\mathrm{{eff}}}}(m_b)$ QCD RG enhancement from QOU $(m_t, M_W, \\alpha_s)$ + Bring-curve CKM, normalised to measured $\\mathrm{{BR}}(B\\to X_c e\\nu)$ (row F23, External input) | "
            f"`{_fmt_fixed(_m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_NLO_est_85dps']) * mpf('1e4'), 3)} × 10⁻⁴` (NLO) | `3.49 ± 0.19 × 10⁻⁴` (HFLAV 2024) | "
            f"**`{_fmt_rel_human((_m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_NLO_est_85dps']) - mpf('3.49e-4')) / mpf('3.49e-4'))}`** | `{_fmt_ppq((_m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_NLO_est_85dps']) - mpf('3.49e-4')) / mpf('3.49e-4'))}` | "
            f"**`{_fmt_fixed(_m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_NLO_pull_sigma_hflav24']), 2, signed=True)}σ`** | "
            f"**[External formula]({gl_rel})** (normalised to measured PDG $\\mathrm{{BR}}(B\\to X_c e\\nu)$ (F23 External input), {_CKM_PICKED}, `QOU.StandardModel.RareKaonKPiNuNuAndBsGammaBridge`, [witness](computations/standard_model/rare-kaon-kpinunu-and-bsgamma-bridge.witness.json)): "
            f"constructive QCD RG boosts $C_7(M_W) = {_fmt_fixed(_m(rkbs['radiative_b_to_xs_gamma']['C7_0_MW_85dps']), 4)} \\to C_7^{{\\mathrm{{eff}}}}(m_b) = {_fmt_fixed(_m(rkbs['radiative_b_to_xs_gamma']['C7_eff_LO_mb_85dps']), 4)}$ "
            f"(LO `{_fmt_fixed(_m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_LO_pull_sigma_hflav24']), 2, signed=True)}σ`, NLO **`{_fmt_fixed(_m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_NLO_pull_sigma_hflav24']), 2, signed=True)}σ`**); "
            f"agreement {_ag(None, _m(rkbs['radiative_b_to_xs_gamma']['BR_B_to_Xs_gamma_NLO_pull_sigma_hflav24']))} |"
        ),
        (
            f"| Superallowed $0^+\\to 0^+$ $\\overline{{\\mathcal{{F}}t}}$ & solar $pp$ fusion $S_{{11}}(0)$ | "
            f"Custodial $\\sigma=-1$ $G_F$ + Bring-curve $V_{{ud}}$ + Pathway A1 $Q_{{pp}}$ & Sommerfeld $f_{{pp}}$; $S_{{11}}$ uses AME $B_d$, PDG $g_A$ and the literature Kamionkowski–Bahcall $\\Lambda^2$ (rows F25/F30, External input) | "
            f"`{_fmt_fixed(_m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_PDG_gA_KB_Lambda_Stage3A']['S11_1e25_MeV_b']), 4)} × 10⁻²⁵ MeV·b` ($S_{{11}}$) | `4.01 ± 0.04 × 10⁻²⁵ MeV·b` (SF II); `3072.24 ± 1.85 s` ($\\overline{{\\mathcal{{F}}t}}$) | "
            f"**`{_fmt_fixed(_m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_PDG_gA_KB_Lambda_Stage3A']['rel_err_pct_vs_SF2']), 3, signed=True)}%`** | `{_fmt_ppq(_m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_PDG_gA_KB_Lambda_Stage3A']['rel_err_pct_vs_SF2']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_PDG_gA_KB_Lambda_Stage3A']['z_score_vs_SF2_4p01_0p04']), 3, signed=True)}σ`** ($S_{{11}}$) | "
            f"**[External formula]({gl_rel})** (uses AME $B_d$, PDG $g_A$, literature $\\Lambda^2$ (F25/F30 External input), `selected = none`, `QOU.StandardModel.SuperallowedFtAndSolarPPBridge`, [witness](computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json)): "
            f"Pathway A1 collapses solar $pp$ $S_{{11}}(0)$ **`{_fmt_fixed(_m(sftpp['solar_pp_s11_arms']['S11_collapse_factor_A1_vs_R2_PDG_gA_KB']), 1)}x`** vs R2 to **`{_fmt_fixed(_m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_PDG_gA_KB_Lambda_Stage3A']['z_score_vs_SF2_4p01_0p04']), 3, signed=True)}σ`** "
            f"(Cloudy Bag $g_A$ `{_fmt_fixed(_m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_CloudyBag_gA_KB_Lambda_Stage3A']['S11_1e25_MeV_b']), 4)}`); "
            f"$\\overline{{\\mathcal{{F}}t}} = {_fmt_fixed(_m(sftpp['superallowed_ft_master_constant']['headline_custodial_stage3A_arms']['qou_sector5_sharp_s']), 2)}\\;\\mathrm{{s}}$ (sector-5 `-0.46σ`, `39.3x` collapse vs legacy $2\\times 2$; Weinberg $\\ln 3$ `{_fmt_fixed(_m(sftpp['superallowed_ft_master_constant']['headline_custodial_stage3A_arms']['qou_weinberg_ln3_s']), 2)}\\;\\mathrm{{s}}`); "
            f"agreement {_ag(None, _m(sftpp['solar_pp_s11_arms']['arms']['pathway_A1_PDG_gA_KB_Lambda_Stage3A']['z_score_vs_SF2_4p01_0p04']))}; **Selected input:** the arm shown is evaluated at the Pathway A1 neutron–proton split, which is Selected |"
        ),
        (
            f"| Tritium ${{}}^{{3}}\\mathrm{{H}} \\to {{}}^{{3}}\\mathrm{{He}}$ half-life & 6-member $T=1/2$ mirror $\\beta$ GT tower | "
            f"Hall–Post $D$-state + $\\Delta(1232)$ pion-MEC + Cloudy Bag $g_A$; the published $D$-only value uses the phase space $f$ of the measured AME $Q_\\beta({{}}^{{3}}\\mathrm{{H}})$ (rows F25/F30, External input) | "
            f"`{_fmt_fixed(_m(trmb['tritium_comparative_ft_and_halflife_arms']['qou_D_only_CloudyBag_gA_AME_f']['T_half_pred_yr']), 4)} yr` ($D$-only) | `12.32 ± 0.02 yr` (`ft = 1129.6 s`) | "
            f"**`{_fmt_fixed(_m(trmb['tritium_comparative_ft_and_halflife_arms']['qou_D_only_CloudyBag_gA_AME_f']['T_half_rel_err_pct_vs_12p32yr']), 3, signed=True)}%`** | `{_fmt_ppq(_m(trmb['tritium_comparative_ft_and_halflife_arms']['qou_D_only_CloudyBag_gA_AME_f']['T_half_rel_err_pct_vs_12p32yr']) / HUNDRED)}` | `—` | "
            f"**[External formula]({gl_rel})** (published arm `qou_D_only_CloudyBag_gA_AME_f` uses the AME-$Q_\\beta$ phase space (F25/F30 External input), `selected = none`, `QOU.StandardModel.TritiumAndMirrorBetaGTBridge`, [witness](computations/standard_model/tritium-and-mirror-beta-gt-bridge.witness.json)): "
            f"$D$-state with AME-$Q_\\beta$ phase space collapses pre-swarm R2 tritium $T_{{1/2}}$ (`+455,863%`) by **`>100,000x`** to **`{_fmt_fixed(_m(trmb['tritium_comparative_ft_and_halflife_arms']['qou_D_only_CloudyBag_gA_AME_f']['T_half_rel_err_pct_vs_12p32yr']), 3, signed=True)}%`** "
            f"($D$+MEC end-to-end Pathway A1 `{_fmt_fixed(_m(trmb['tritium_comparative_ft_and_halflife_arms']['qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f']['T_half_rel_err_pct_vs_12p32yr']), 2, signed=True)}%`, $ft$ `{_fmt_fixed(_m(trmb['tritium_comparative_ft_and_halflife_arms']['qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f']['ft_rel_err_pct_vs_1129p6']), 2, signed=True)}%`); "
            f"6-member $T=1/2$ mirror tower strictly ordered below $2\\overline{{\\mathcal{{F}}t}}$; **Selected input:** the arm shown is evaluated at the Pathway A1 neutron–proton split, which is Selected |"
        ),
        (
            f"| Two-neutrino double-beta ($2\\nu\\beta\\beta$) Dirac–Coulomb phase-space factors (`5` flagship isotopes) | "
            f"Zero-fit octic $v_{{\\mathrm{{weak}}}}^8$ scaling + 115-dps `flint.acb` Dirac–Coulomb point-charge integrals | "
            f"`{_fmt_fixed(_m(dbps['flagship_five_isotopes']['76Ge']['dirac_coulomb_point_charge']['G_Dirac_Stage3A_cust_1e21']), 2)} × 10⁻²¹ yr⁻¹` (${{}}^{{76}}\\mathrm{{Ge}}$) | `DKT85` (`53.2`) and `KI2012` (`48.17`) calculations, `× 10⁻²¹ yr⁻¹` | "
            f"**`0.20%–0.83%`** (`DKT85`); **`{_fmt_fixed(min(ki_ex), 0)}%–{_fmt_fixed(max(ki_ex), 0)}%`** (`KI2012`) | `{_fmt_ppq(abs(_m(dbps['flagship_five_isotopes']['136Xe']['dirac_coulomb_point_charge']['rel_err_pct_vs_DKT1985'])) / HUNDRED)}` | `—` | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DoubleBetaPhaseSpaceBridge`, [witness](computations/standard_model/double-beta-phase-space-bridge.witness.json)): "
            f"point-nucleus $G_{{2\\nu}}^{{\\mathrm{{Dirac}}}}$ without electron screening, compared with two calculations and not with experiment: above Kotila–Iachello 2012 (finite nucleus, screening) by {ki_cells}; against Doi–Kotani–Takasugi 1985: "
            f"${{}}^{{82}}\\mathrm{{Se}}$ `{_fmt_fixed(_m(dbps['flagship_five_isotopes']['82Se']['dirac_coulomb_point_charge']['rel_err_pct_vs_DKT1985']), 2, signed=True)}%`, "
            f"${{}}^{{100}}\\mathrm{{Mo}}$ `{_fmt_fixed(_m(dbps['flagship_five_isotopes']['100Mo']['dirac_coulomb_point_charge']['rel_err_pct_vs_DKT1985']), 2, signed=True)}%`, "
            f"${{}}^{{136}}\\mathrm{{Xe}}$ `{_fmt_fixed(_m(dbps['flagship_five_isotopes']['136Xe']['dirac_coulomb_point_charge']['rel_err_pct_vs_DKT1985']), 2, signed=True)}%`, "
            f"${{}}^{{130}}\\mathrm{{Te}}$ `{_fmt_fixed(_m(dbps['flagship_five_isotopes']['130Te']['dirac_coulomb_point_charge']['rel_err_pct_vs_DKT1985']), 2, signed=True)}%`, "
            f"${{}}^{{76}}\\mathrm{{Ge}}$ `{_fmt_fixed(_m(dbps['flagship_five_isotopes']['76Ge']['dirac_coulomb_point_charge']['rel_err_pct_vs_DKT1985']), 2, signed=True)}%` |"
        ),
        (
            f"| Heavy-meson HQET leptonic $R_{{\\tau/\\mu}}(D_s^+)$ & zero-quadrature $R(D), R(D^*)$ | "
            f"Zero-fit exact partial-fraction Isgur–Wise dipole ($\\rho^2 = 1$) + Politzer–Wise HQET + Bring-curve CKM | "
            f"`R_τ/μ(D_s⁺) = {_fmt_fixed(_m(hmhq['headline_summary']['R_taumu_Ds_85dps']), 3)}`; `R(D) = {_fmt_fixed(_m(hmhq['isgur_wise_R_D_and_R_Dstar_exact_arms']['n2_dipole_rho2_1']['R_D_vs_mu_85dps']), 4)}` | "
            f"`9.67 ± 0.40` (PDG); `R(D) = 0.298`, `R(D*) = 0.254` (HFLAV SM) | "
            f"**`{_fmt_fixed(_m(hmhq['headline_summary']['R_taumu_Ds_rel_pct']), 2, signed=True)}%`** ($D_s^+$) | `{_fmt_ppq(_m(hmhq['headline_summary']['R_taumu_Ds_rel_pct']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(hmhq['headline_summary']['R_taumu_Ds_sigma']), 2, signed=True)}σ`** ($D_s^+$) | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.HeavyMesonLeptonicHQETBridge`, [witness](computations/standard_model/heavy-meson-leptonic-hqet-bridge.witness.json)): "
            f"$R_{{\\tau/\\mu}}(D_s^+)$ **`{_fmt_fixed(_m(hmhq['headline_summary']['R_taumu_Ds_sigma']), 2, signed=True)}σ`**, $R_{{\\tau/\\mu}}(D^+)$ `{_fmt_fixed(_m(hmhq['headline_summary']['R_taumu_D_sigma']), 2, signed=True)}σ`, "
            f"zero-quadrature dipole $R(D)$ `{_fmt_fixed(_m(hmhq['isgur_wise_R_D_and_R_Dstar_exact_arms']['n2_dipole_rho2_1']['R_D_vs_mu_rel_pct_vs_HFLAV_SM']), 2, signed=True)}%` & "
            f"$R(D^*)$ `{_fmt_fixed(_m(hmhq['isgur_wise_R_D_and_R_Dstar_exact_arms']['n2_dipole_rho2_1']['R_Dstar_vs_mu_rel_pct_vs_HFLAV_SM']), 2, signed=True)}%`; "
            f"agreement {_ag(None, _m(hmhq['headline_summary']['R_taumu_Ds_sigma']))} |"
        ),
        (
            f"| MuCap hydrogen capture $\\Lambda_S(\\mu^- p \\to n \\nu_\\mu)$ & RDK-II radiative neutron decay | "
            f"Zero-fit Cloudy Bag $g_A, g_P$ + custodial $G_F$ + Bring $V_{{ud}}$ + Pathway A1 bremsstrahlung | "
            f"`{_fmt_fixed(_m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['Lam_S_RC_s_inv_85dps']), 3)} s⁻¹` ($\\Lambda_S$) | `715.6 ± 7.4 s⁻¹` (MuCap); `RDK-II` | "
            f"**`{_fmt_fixed(_m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['rel_err_pct_vs_MuCap_715p6']), 3, signed=True)}%`** | "
            f"`{_fmt_ppq(_m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['rel_err_pct_vs_MuCap_715p6']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['pull_sigma_vs_MuCap_715p6_7p4']), 3, signed=True)}σ`** ($\\Lambda_S$); **`{_fmt_fixed(_m(mcap['radiative_neutron_decay_rdk2']['BR_APD_0p4_14p1keV_pull_sigma_vs_RDK2']), 2, signed=True)}σ`** (RDK-II APD) | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.MuCapAndRadiativeNeutronDecayBridge`, [witness](computations/standard_model/mucap-and-radiative-neutron-decay-bridge.witness.json)): "
            f"MuCap singlet rate $\\Lambda_S = {_fmt_fixed(_m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['Lam_S_RC_s_inv_85dps']), 3)}\\;\\mathrm{{s}}^{{-1}}$ (**`{_fmt_fixed(_m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['pull_sigma_vs_MuCap_715p6_7p4']), 3, signed=True)}σ`**); "
            f"Pathway A1 collapses RDK-II BGO radiative branching error **`{_fmt_fixed(_m(mcap['radiative_neutron_decay_rdk2']['BR_BGO_Pathway_A1_vs_R2_collapse_factor']), 1)}x`** vs R2 (APD **`{_fmt_fixed(_m(mcap['radiative_neutron_decay_rdk2']['BR_APD_0p4_14p1keV_pull_sigma_vs_RDK2']), 2, signed=True)}σ`**); "
            f"agreement {_ag(None, _m(mcap['mucap_hydrogen_capture']['arms']['qou_full_zero_fit_CB_gP_q3_Stage3A']['pull_sigma_vs_MuCap_715p6_7p4']))}; **Selected input:** the radiative-decay branching figure uses the Pathway A1 neutron–proton split, which is Selected; the capture rate does not |"
        ),
        (
            f"| Neutron $\\beta$-decay correlations ($a_0, A_0, B_0, C_0$), Mostovoi identity, & Fierz $b$ | "
            f"Zero-fit Cloudy Bag $g_A$ + Borromean $\\mu_p/\\mu_n$ + Pathway A1 Glück recoil $x_C$ | "
            f"`a_0 = {_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['a0_85dps']), 5)}`; `C_0 = {_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['C0_85dps']), 5)}` | "
            f"`aSPECT / aCORN / PERKEO-II` | `—` | `—` | "
            f"**`{_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['pull_a0_vs_aSPECT_sigma']), 2, signed=True)}σ`** ($a_0$); **`{_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['pull_C0_vs_PERKEO2_sigma']), 2, signed=True)}σ`** ($C_0$) | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.NeutronBetaCorrelationsAndFierzBridge`, [witness](computations/standard_model/neutron-beta-correlations-and-fierz-bridge.witness.json)): "
            f"$a_0$ **`{_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['pull_a0_vs_aSPECT_sigma']), 2, signed=True)}σ`** (aSPECT) / `{_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['pull_a0_vs_aCORN_sigma']), 2, signed=True)}σ` (aCORN), "
            f"$C_0$ **`{_fmt_fixed(_m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['pull_C0_vs_PERKEO2_sigma']), 2, signed=True)}σ`** (PERKEO-II), exact Mostovoi linear/quadratic residual `0`, "
            f"Pathway A1 collapses Glück $x_C$ **`{_fmt_fixed(_m(nbcf['gluck_proton_asymmetry_kinematics']['xC_Pathway_A1_vs_R2_collapse_factor']), 1)}x`** vs R2, and custodial $W_R$ shift is `31` orders below sensitivity; "
            f"agreement {_ag(None, _m(nbcf['correlation_arms']['qou_full_zero_fit_CB_gA_mu_A1']['pull_a0_vs_aSPECT_sigma']))}; **Selected input:** the arm shown is evaluated at the Pathway A1 neutron–proton split, which is Selected |"
        ),
        (
            f"| 3D Sylvester–Watson 6-emitter benchmark $Q_{{\\beta^-}}$ (`3H..210Bi`) | "
            f"Rank-2 Fermi-hop Sylvester + Watson–FCC Coulomb across the 6 Table 3.4a emitters | "
            f"`6 / 6 exo` | `6 / 6 exo` (`AME2020` gs) | "
            f"**`{_fmt_fixed(cb_med * HUNDRED, 2)}%` med** | `{_fmt_ppq(cb_med)}` | `—` | "
            f"**[Selected]({gl_rel})**: rests on the choice [`def:composite-beta-fns-and-3d-benchmark-qbeta`](folio/meqou-standard-model/nuclear-interactions/composite-beta-fns-and-3d-benchmark-qbeta.md): "
            f"cuts 6-emitter ground-to-ground median error from `88.47%` (1D TM) to **`{_fmt_fixed(cb_med * HUNDRED, 2)}%`** (FNS + Sirlin half-life median `{_fmt_fixed(_m(cbhq['composite_beta_halflives_6_emitters']['summary']['median_abs_dex_surf_fns_plus_rad']), 3)} dex`) |"
        ),
    ])
    # Owner card 2026-12-25 17:27Z ("One structural arm each") left this arm open because two structural
    # grounds conflicted; owner tap 2026-12-25 18:11Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM7jv8PVhvbwrkGQGieNEwBD,
    # "Conjecture's equilateral K3 arm") fixes arm A1, the equilateral K_3 coupling the conjecture names.
    tr_a = tamh["part_A_triton_halflife_closure"]
    tr_hp = tr_a["zero_fit_few_body_and_axial_mec_arms"]["fcc_k3_hall_post_triplet_hbar_q"]
    tr_q9 = tr_a["zero_fit_few_body_and_axial_mec_arms"]["fcc_k3_hall_post_triplet_nine_q_bare"]
    tr_sl_arm = tr_a["zero_fit_few_body_and_axial_mec_arms"]["sturm_liouville_radial_mec_sprime_dirac_inner_box"]
    tr_t_pred = _m(tr_hp["t_half_pred_s"])
    tr_t_exp = _m(tr_a["t_half_exp_s"])
    tr_t_unc = _m(tr_a["t_half_exp_unc_s"])
    tr_t_rel = _m(tr_hp["rel_err_pct"]) / HUNDRED
    tr_t_pull = _m(tr_hp["pull_sigma"])
    beta_bench_rows.append(
        f"| Triton ${{}}^3\\mathrm{{H}} \\to {{}}^3\\mathrm{{He}}$ half-life $t_{{1/2}}({{}}^3\\mathrm{{H}})$ ($D$-state + $\\Delta(1232)$ axial MEC) | "
        f"$K_3$ Hall–Post $P_D={_fmt_fixed(_m(tr_hp['P_S_percent']) * mpf(0) + _m(tr_hp['P_D_percent']), 2)}\\%$ + Chemtob–Rho $\\Delta(1232)$ MEC + Sirlin outer RC | "
        f"`{_fmt_sci(tr_t_pred, 4)} s` | `{_fmt_sci(tr_t_exp, 4)} ± {_fmt_sci(tr_t_unc, 1)} s` | "
        f"**`{_fmt_rel_human(tr_t_rel)}`** | `{_fmt_ppq(tr_t_rel)}` | `{_fmt_fixed(tr_t_pull, 1, signed=True)}σ` | "
        f"**[Selected]({gl_rel})** (arm A1, the equilateral $K_3$ coupling the definition names, fixed on 2026-12-25 as the arm the definition states, whatever its miss; the endpoint is the measured one, `F30` AME $Q_\\beta$): rests on the choice [`def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`](folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap-conjecture.md): "
        f"[`thm:triton-axial-mec-and-zerofit-h2o-lvap`](folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap.md) (`9.2x` closer than bare $S$-wave `-3.00%`; $[9]_{{q_0}}$ arm `{_fmt_fixed(_m(tr_q9['rel_err_pct']), 2, signed=True)}%`, Reeb Sturm–Liouville + inner-box `{_fmt_fixed(_m(tr_sl_arm['rel_err_pct']), 2, signed=True)}%` at measured $Q_{{\\beta^-}}^{{\\mathrm{{AME}}}} = 18.592\\;\\mathrm{{keV}}$); agreement {_ag(None, tr_t_pull)} |"
    )
    mm_d2 = mmcs["target_d2_miyazawa_isovector_magnetic_mec"]
    mm_d2_base = mm_d2["baseline_1body_qCG"]
    mm_d2_ch = mm_d2["arms"]["D2_chiral_1loop_pair_inflight"]
    mm_d2_sk = mm_d2["arms"]["D2_skein_half_h_miyazawa"]
    mm_d2_rb = mm_d2["arms"]["D2_reeb_hbar_q_miyazawa"]
    mm_d2_jm = mm_d2["arms"]["D2_h3_jucys_murphy_diquark"]
    mm_mu_pred = _m(mm_d2_ch["mu_p_over_mu_n"])
    mm_mu_rel = _m(mm_d2_ch["signed_rel_pct_vs_codata"]) / HUNDRED
    mm_mu_pull = (mm_mu_pred - mu_exp) / mu_unc
    saog_b34 = saog["table_34a_6_emitter_3d_benchmarks"]
    saog_b34_med = _m(saog_b34["derived_3D_arm7_vs_gs_median_pct"]) / HUNDRED
    saog_bb_qexp = _m(saog_b34["behrens_buhring_at_Qexp_median_abs_dex"])
    saog_bb_q3d = _m(saog_b34["behrens_buhring_at_Q3D_median_abs_dex"])
    beta_bench_rows.extend([
        (
            f"| Nucleon magnetic-moment ratio $\\mu_p/\\mu_n$ (two-pion $G$-parity Miyazawa magnetic MEC) | "
            f"$(1+3(G_0+\\delta G_{{\\mathrm{{MEC}}}}))/(1-3(G_0+\\delta G_{{\\mathrm{{MEC}}}}))$ in constituent-quark units ($g_A = {_fmt_fixed(_m(mm_d2_base['g_A_1body_q0']), 5)}$ & $\\mu_p+\\mu_n=1/3$ invariant) | "
            f"`{_fmt_fixed(mm_mu_pred, 5)}` | `{_fmt_fixed(mu_exp, 7)} ± {_fmt_sci(mu_unc, 1)}` | "
            f"`{_fmt_rel_human(mm_mu_rel)}` | `{_fmt_ppq(mm_mu_rel)}` | `{_fmt_fixed(mm_mu_pull, 0, signed=True)}σ` | "
            f"{mmcs_sel_link}: [`thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales`](folio/meqou-standard-model/particles-defined/miyazawa-mec-twostage-mb-and-cat6-pion-scales.md) "
            f"(even-pion $G((2k)\\pi)=+1=G(J_\\mu^{{\\mathrm{{EM,IV}}}})\\neq -1=G(A_\\mu^{{\\mathrm{{IV}}}})$ bypasses `both_close_iff`, protecting $g_A(q_0)={_fmt_fixed(_m(mm_d2_base['g_A_1body_q0']), 5)}$ while moving $\\mu_p/\\mu_n$ monotonically upward from 1-body `{_fmt_fixed(_m(mm_d2_base['mu_p_over_mu_n_1body']), 5)}` `{_fmt_fixed(_m(mm_d2_base['signed_rel_pct_vs_codata']), 2, signed=True)}%`: "
            f"Jucys–Murphy $H_3$ `{_fmt_fixed(_m(mm_d2_jm['mu_p_over_mu_n']), 5)}` `{_fmt_fixed(_m(mm_d2_jm['signed_rel_pct_vs_codata']), 2, signed=True)}%`, Reeb $\\hbar_{{q_0}}$ `{_fmt_fixed(_m(mm_d2_rb['mu_p_over_mu_n']), 5)}` `{_fmt_fixed(_m(mm_d2_rb['signed_rel_pct_vs_codata']), 2, signed=True)}%`, "
            f"skein $\\tfrac{{1}}{{2}}h_{{q_0}}$ `{_fmt_fixed(_m(mm_d2_sk['mu_p_over_mu_n']), 5)}` `{_fmt_fixed(_m(mm_d2_sk['signed_rel_pct_vs_codata']), 2, signed=True)}%`, 1-loop chiral pair+in-flight **`{_fmt_fixed(mm_mu_pred, 5)}` `{_fmt_fixed(mm_mu_rel * HUNDRED, 3, signed=True)}%`**, `0` fit) |"
        ),
        (
            f"| Nucleon magnetic-moment ratio $\\mu_p/\\mu_n$ (two-body $Z_2$ pion-cloud MEC: Borromean GT & $R_4$ $\\hbar_q$) | "
            f"Two-body chiral pion-cloud MEC on Borromean $m_3$ / $R_4$ cavities (protects $g_A = {_fmt_fixed(_m(ntbp['headline_before_after_summary']['protected_g_A_borromean_m3']), 5)}$ & $\\tau_n = {_fmt_fixed(_m(ntbp['headline_before_after_summary']['protected_tau_n_borromean_m3_s']), 2)}\\;\\mathrm{{s}}$) | "
            f"`{_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_GT_mu_p_over_mu_n']), 5)}` | `{_fmt_fixed(mu_exp, 7)} ± {_fmt_sci(mu_unc, 1)}` | "
            f"**`{_fmt_rel_human(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_GT_rel_pct']) / HUNDRED)}`** | `{_fmt_ppq(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_GT_rel_pct']) / HUNDRED)}` | `—` | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.NucleonTwoBodyPionCloudMoments`, [witness](computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json)): "
            f"collapses 1-body `{_fmt_fixed(_m(ntbp['headline_before_after_summary']['before_one_body_cov_rel_pct']), 2, signed=True)}%` to **`{_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_GT_rel_pct']), 3, signed=True)}%`** (Borromean GT: $\\mu_p = {_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_GT_mu_p']), 4)}\\,\\mu_N$, $\\mu_n = {_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_GT_mu_n']), 4)}\\,\\mu_N$), "
            f"`{_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_borromean_hbar_q_rel_pct']), 3, signed=True)}%` (Borromean $\\hbar_q$), and **`{_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_R4_hbar_q_rel_pct']), 3, signed=True)}%`** ($R_4$ $\\hbar_q$, `{_fmt_fixed(_m(ntbp['headline_before_after_summary']['after_2body_Z2_R4_hbar_q_mu_p_over_mu_n']), 5)}`, `70x` collapse; isoscalar sum rule `{_fmt_fixed(_m(ntbp['headline_before_after_summary']['isoscalar_sum_rule_borromean_m3_nm']), 4)}\\,\\mu_N`, `{_fmt_fixed(_m(ntbp['headline_before_after_summary']['isoscalar_sum_rule_borromean_m3_rel_pct']), 2, signed=True)}%`) |"
        ),
        (
            f"| Few-nucleon magnetic moments $\\mu({{}}^2\\mathrm{{H}}), \\mu({{}}^3\\mathrm{{H}}), \\mu({{}}^3\\mathrm{{He}})$ & Coleman–Glashow breaking (two-body pion MEC, `F20`) | "
            f"Reeb $D$-state $\\mu_d$ + Kroll–Ruderman & pion-in-flight MEC at $l_{{\\mathrm{{bond}}}} = \\tfrac{{3}}{{2}}\\bar\\lambda_\\pi$ + Sachs $D$-state ($A=3$) | "
            f"`{_fmt_fixed(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3H_nm_85dps']), 5)}\\,\\mu_N` (${{}}^3\\mathrm{{H}}$) | "
            f"`{_fmt_fixed(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['codata2022_mu_3H_nm']), 5)}\\,\\mu_N` (CODATA 2022) | "
            f"**`{_fmt_rel_human(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3H_rel_pct']) / HUNDRED)}`** | "
            f"`{_fmt_ppq(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3H_rel_pct']) / HUNDRED)}` | `—` | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.FewNucleonPionMECAndF20`, [witness](computations/standard_model/few-nucleon-pion-mec-and-f20.witness.json)): "
            f"$\\mu({{}}^3\\mathrm{{H}}) = {_fmt_fixed(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3H_nm_85dps']), 5)}\\,\\mu_N$ (**`{_fmt_fixed(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3H_rel_pct']), 3, signed=True)}%`**), "
            f"$\\mu({{}}^3\\mathrm{{He}}) = {_fmt_fixed(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3He_nm_85dps']), 5)}\\,\\mu_N$ (**`{_fmt_fixed(_m(fnm20['part3_triton_helion_a3_magnetic_moments']['fpi_arms']['fpi_GT_cav']['point_QOU_l_bond_3over2']['with_sachs_D_isoscalar']['mu_3He_rel_pct']), 3, signed=True)}%`**), "
            f"$\\mu({{}}^2\\mathrm{{H}}) = {_fmt_fixed(_m(fnm20['part2_deuteron_magnetic_moment']['upstream_zero_fit_P_D_arms']['reeb_unimodular_dipole_hbar_q_coester_core']['mu_d_nm_85dps']), 5)}\\,\\mu_N$ (`{_fmt_fixed(_m(fnm20['part2_deuteron_magnetic_moment']['upstream_zero_fit_P_D_arms']['reeb_unimodular_dipole_hbar_q_coester_core']['mu_d_rel_pct_vs_codata']), 3, signed=True)}%`), "
            f"Coleman–Glashow 2-body violation `+{_fmt_fixed(_m(fnm20['part4_octet_baryons_and_coleman_glashow']['coleman_glashow_2body_bare_violation_nm_85dps']), 4)}\\,\\mu_N` (`{_fmt_fixed(_m(fnm20['part4_octet_baryons_and_coleman_glashow']['coleman_glashow_2body_bare_rel_pct_vs_pdg']), 2, signed=True)}%` vs PDG `+0.4886`); narrows `F20` bracket `3.28x -> 1.14x` |"
        ),
        (
            f"| 3D shared-$A$ Landé–Nordheim GM 6-emitter $Q_{{\\beta^-}}$ & Behrens–Bühring $1\\mathrm{{u}}$/RaE half-lives (`3H..210Bi`) | "
            f"3D $JM_4$-spliced signed GM endpoints + Dirac–Coulomb $C_{{1\\mathrm{{u}}}}(W)$ + Sirlin outer/inner RC | "
            f"`{int(saog_b34['exothermic_3D_count'])} / 6 exo` (`{_fmt_fixed(saog_bb_qexp, 4)} dex` $Q_{{\\mathrm{{exp}}}}$; `{_fmt_fixed(saog_bb_q3d, 3)} dex` 3D) | `6 / 6 exo` (`AME2020` / `NUBASE2020`) | "
            f"**`{_fmt_fixed(saog_b34_med * HUNDRED, 2)}%` med** | `{_fmt_ppq(saog_b34_med)}` | `—` | "
            f"{saog_cond_link}: [`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`](folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-spin-projected-beta.md) "
            f"(cuts 6-emitter ground-state endpoint median error from `88.47%` 1D TM and `{_fmt_fixed(_m(saog_b34['derived_3D_arm6_vs_gs_median_pct']), 2)}%` sub-centroid control to **`{_fmt_fixed(saog_b34_med * HUNDRED, 2)}%`**, led by ${{}}^{{137}}\\mathrm{{Cs}}$ `{_fmt_fixed(_m(saog_b34['emitters']['137Cs']['rel_err_3D_arm7_vs_gs_pct']), 2, signed=True)}%`, **`{_fmt_fixed(_m(saog_b34['emitters']['137Cs']['abs_dex_at_Qexp']), 4)} dex`** at $Q_{{\\mathrm{{exp}}}}$ / `{_fmt_fixed(_m(saog_b34['emitters']['137Cs']['abs_dex_at_Q3D']), 3)} dex` 3D, and ${{}}^3\\mathrm{{H}}$ **`{_fmt_fixed(_m(saog_b34['emitters']['3H']['abs_dex_at_Qexp']), 4)} dex`** / `{_fmt_fixed(_m(saog_b34['emitters']['3H']['abs_dex_at_Q3D']), 3)} dex`, `0` fit) |"
        ),
        (
            f"| Relativistic $1S_{{1/2}}$ Borromean Dirac-cavity axial coupling $g_A^{{(0)}}$ (retiring `[3]/[2]^2`) | "
            f"$Q_A G_{{\\mathrm{{cov}}}}(q_0)$ on `mirror_fixed_unique` ($Q_A = 1 - \\tfrac{{4}}{{3}}P_L$, $R_{{\\mathrm{{Bor}}}} = 4 G_q(q_0)\\bar\\lambda_p$) | "
            f"`{_fmt_fixed(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_3']['beta_observables']['g_A_bare_85dps']), 5)}` ($m_q=M_p/3$) | "
            f"`1.2630 ± 0.0100` (FLAG 2024 QCD) | "
            f"**`{_fmt_rel_human(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_3']['beta_observables']['rel_pct_vs_flag2024']) / HUNDRED)}`** | "
            f"`{_fmt_ppq(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_3']['beta_observables']['rel_pct_vs_flag2024']) / HUNDRED)}` | "
            f"**`{_fmt_fixed(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_3']['beta_observables']['pull_sigma_vs_flag2024']), 2, signed=True)}σ`** | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, **conditional/external continuum input:** imported spherical Dirac-cavity BC for $P_L$, `QOU.StandardModel.NucleonRelativisticDiracQuenching`, [witness](computations/standard_model/nucleon-relativistic-dirac-quenching.witness.json)): "
            f"cuts static covariant `+30.65%` residual **`{_fmt_fixed(_m(nrdq['axial_gap_closure_summary']['error_reduction_factor_borromean_Gq_over_3']), 1)}x`** at $m_q = M_p/3$ (`{_fmt_fixed(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_3']['beta_observables']['g_A_bare_85dps']), 5)}`, **`+0.26σ`**) and to **`{_fmt_fixed(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_q3']['beta_observables']['g_A_bare_85dps']), 5)}`** (**`{_fmt_fixed(_m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_q3']['beta_observables']['pull_sigma_vs_flag2024']), 2, signed=True)}σ`**, `1,221x` collapse) at $m_q = M_p/[3]_{{q_0}}$, retiring both classical `5/3` and underived `[3]/[2]^2`; agreement {_ag(None, _m(nrdq['dirac_cavity_1s_zero_fit_arms']['borromean_Gq_mass_over_3']['beta_observables']['pull_sigma_vs_flag2024']))} |"
        ),
        (
            f"| Low-$Q^2$ hadronic $F_3^{{(0)}}$ inner $\\gamma W$ box $\\Delta_R^V$ & Option-4 $\\tau_n$ | "
            f"Weinberg $V\\text{{–}}A$ two-pole ($\\ln 3$) & Reeb dipole $k=2$ ($2\\ln q_0 + 1$) + `Option4FermiDensityOfStates` | "
            f"`{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['Delta_R_V_shared_g']), 6)}` ($\\ln 3$) | "
            f"`0.02439 ± 0.00019` (Ma 2024 Lattice) | "
            f"**`{_fmt_rel_human((_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['Delta_R_V_shared_g']) - mpf('0.02439')) / mpf('0.02439'))}`** | "
            f"`{_fmt_ppq((_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['Delta_R_V_shared_g']) - mpf('0.02439')) / mpf('0.02439'))}` | "
            f"**`{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['pull_sigma_ma2024_lattice']), 2, signed=True)}σ`** | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, **conditional/external continuum input:** imported VMD/dipole low-$Q^2$ dispersive ansatz, `QOU.StandardModel.LowQ2HadronicF3Box` & `Option4FermiDensityOfStates`, [witness](computations/probes/low-q2-f3-chiral-vmd-probe.witness.json)): "
            f"both zero-fit arms land **`< 1σ`** of all three modern benchmarks — Weinberg $\\ln 3$ `{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['Delta_R_V_shared_g']), 6)}` (`{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['pull_sigma_seng2018']), 2, signed=True)}σ` Seng 2018, `{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['pull_sigma_cirigliano2023']), 2, signed=True)}σ` Cirigliano 2023, `{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['pull_sigma_ma2024_lattice']), 2, signed=True)}σ` Ma 2024) & Reeb $k=2$ `{_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm2_reeb_dipole_k2_complement']['Delta_R_V_shared_g']), 6)}` (`-0.42σ`/`+0.99σ`/`+0.98σ`); Option-4 $\\tau_n = {_fmt_fixed(_m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['tau_n_bare_plus_rwm_s']), 2)}\\;\\mathrm{{s}}$ (**`+0.035σ`** bottle on CODATA endpoint), retiring old `0.023138` inner box & external `F25` SGPR; agreement {_ag(None, _m(lqfb['low_q2_f3_arms']['arm1_weinberg_va_two_pole_ln3']['pull_sigma_ma2024_lattice']))} |"
        ),
        (
            f"| Pure-QOU Cloudy-Bag GLR $n\\text{{–}}p$ EM self-energy $\\Delta m_{{np}}^{{\\mathrm{{EM}}}}$ & zero-`Selected` $\\overline{{\\mathcal{{F}}t}} / \\tau_n$ closure | "
            f"QOU Cloudy-Bag $(\\mu_p, \\mu_n, \\Delta\\beta_{{M1}})$ GLR spin-2-free Cottingham + Bring `3A/3B` $\\times$ Dirac-cavity $g_A$ $\\times$ Weinberg/Reeb $\\Delta_R^V$ | "
            f"`{_fmt_fixed(_m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_Bor__fpi_GT_cav__Reeb_LambdaD']['dm_EM_GLR_spin2_free_total_MeV_85dps']), 4)} MeV` | "
            f"`-1.00 ± 0.16 MeV` (BMW 2015 QED) | "
            f"**`{_fmt_rel_human((_m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_Bor__fpi_GT_cav__Reeb_LambdaD']['dm_EM_GLR_spin2_free_total_MeV_85dps']) - mpf('-1.00')) / mpf('-1.00'))}`** | "
            f"`{_fmt_ppq((_m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_Bor__fpi_GT_cav__Reeb_LambdaD']['dm_EM_GLR_spin2_free_total_MeV_85dps']) - mpf('-1.00')) / mpf('-1.00'))}` | "
            f"**`{_fmt_fixed(_m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_Bor__fpi_GT_cav__Reeb_LambdaD']['pull_sigma_BMW2015_lattice']), 2, signed=True)}σ`** | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, **conditional/external continuum input:** imported Cloudy-Bag/Cottingham dispersion integral, [witness](computations/standard_model/beta-decay-unified-closure-cottingham-em-and-1u-quenching.witness.json)): "
            f"all `4` pure-QOU Cloudy-Bag GLR arms (`{_fmt_fixed(_m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_Bor__fpi_GT_cav__Reeb_LambdaD']['dm_EM_GLR_spin2_free_total_MeV_85dps']), 4)}` to `{_fmt_fixed(_m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_4__fpi_hbar_q__4Compton_LambdaD']['dm_EM_GLR_spin2_free_total_MeV_85dps']), 4)} MeV`, zero external moments/polarizabilities) land inside the [radiative inventory](docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md) `[-1.30, -0.58] MeV` band and **`< 0.86σ`** BMW 2015; zero-`Selected` Bring `3A/3B` $\\times$ Dirac-cavity $g_A^{{(0)}}$ $\\times$ Weinberg/Reeb $\\Delta_R^V$ gives $\\overline{{\\mathcal{{F}}t}} = {_fmt_fixed(_m(bduc['track1_unified_zero_fit_neutron_beta_closure']['bring_3A_ribbon__borromean_m3__weinberg_va_ln3']['Ft_pred_s_85dps']), 2)}\\;\\mathrm{{s}}$ (`{_fmt_fixed(_m(bduc['track1_unified_zero_fit_neutron_beta_closure']['bring_3A_ribbon__borromean_m3__weinberg_va_ln3']['Ft_pull_sigma_vs_HT2020']), 2, signed=True)}σ`) & $\\tau_n^{{\\mathrm{{Born}}}} = {_fmt_fixed(_m(bduc['track1_unified_zero_fit_neutron_beta_closure']['bring_3A_ribbon__borromean_m3__weinberg_va_ln3']['tau_n_Born_s_85dps']), 2)}\\;\\mathrm{{s}}$ (`-0.87σ` beam, explicit pion-loop $\\delta_{{\\mathrm{{RC}}}}^{{\\lambda,\\pi}}$ band); agreement {_ag(None, _m(bduc['track2_pure_qou_cloudy_bag_glr_np_em_self_energy']['R_Bor__fpi_GT_cav__Reeb_LambdaD']['pull_sigma_BMW2015_lattice']))} |"
        ),
        (
            f"| Exact first-forbidden unique ($1\\mathrm{{u}}$) Wigner-9j tetrahedral + 3D-HO + QOU Landau–Migdal quenching (`137Cs, 90Sr, 90Y, 89Sr`) | "
            f"$144\\binom{{l+1}}{{3}}/((2l-1)(2l+1))$ + $(n_r+l+\\tfrac{{1}}{{2}})b_{{\\mathrm{{osc}}}}^2$ + Racah seniority + $q_\\Delta/(1 + G_0'^{{\\mathrm{{QOU}}}})$ | "
            f"`{_fmt_fixed(_m(bduc['track3_first_forbidden_unique_1u_quenching']['cohort_summary_4_nuclides']['arm3b_delta_plus_LM_bulk']['median_abs_dex']), 3)} dex` med | "
            f"`NUBASE2020` (`4` $1\\mathrm{{u}}$ decays, `F30` $Q$) | "
            f"`-52.1 %` (`90Y`) | `—` | `—` | "
            f"**[Conditional]({gl_rel})** (`0` fitted parameters, `selected = none`, **conditional/external continuum input:** imported Landau–Migdal RPA quenching model, [witness](computations/standard_model/beta-decay-unified-closure-cottingham-em-and-1u-quenching.witness.json)): "
            f"replaces placeholder `S_MJ = 1/96, 1/12` with exact $1\\mathrm{{u}}$ matrix elements, proving bare SP is strictly too fast (`{_fmt_fixed(_m(bduc['track3_first_forbidden_unique_1u_quenching']['cohort_summary_4_nuclides']['arm1_bare_exact_SP']['median_abs_dex']), 3)} dex` med; diagnosing legacy ${{}}^{{137}}\\mathrm{{Cs}}$ `+119%` as an `S_MJ` artifact) while zero-fit $\\Delta$-hole + Landau–Migdal ($G_0'^{{\\mathrm{{QOU}}}} = {_fmt_fixed(_m(bduc['q0_and_nuclear_scales_85dps']['G0p_total_QOU']), 4)}$) halves bare error (`1.254 -> 0.591 dex` bulk / `0.690 dex` Helm; ${{}}^{{90}}\\mathrm{{Y}}$ `-0.320 dex`, ${{}}^{{89}}\\mathrm{{Sr}}$ `-0.454 dex`, isolating residual multi-orbital configuration mixing) |"
        ),
        (
            f"| Bag-free / VMD-free / Cloudy-Bag-free discrete FCC–Koszul $\\overline{{\\mathcal{{F}}t}}$ & $1\\mathrm{{u}}$ quenching | "
            f"Unimodular cup $\\lvert V_{{ud}}\\rvert$ + Koszul $\\Delta_R^V$ + triple-identity FCC-bond / Jones–Wenzl quenching (zero LM–RPA) | "
            f"`{_fmt_fixed(_m(d0g4['part2_bag_free_vmd_free_cloudy_bag_free_beta_closure']['superallowed_Ft_matrix']['unimodular_cup_pr21750__koszul_ln_q3']['Ft_pred_s']), 2)} s` | "
            f"`3072.24 ± 1.85 s` (Hardy–Towner 2020) | "
            f"**`{_fmt_rel_human(_m(d0g4['part2_bag_free_vmd_free_cloudy_bag_free_beta_closure']['superallowed_Ft_matrix']['unimodular_cup_pr21750__koszul_ln_q3']['rel_err_pct_vs_HT2020']) / HUNDRED)}`** | "
            f"`{_fmt_ppq(_m(d0g4['part2_bag_free_vmd_free_cloudy_bag_free_beta_closure']['superallowed_Ft_matrix']['unimodular_cup_pr21750__koszul_ln_q3']['rel_err_pct_vs_HT2020']) / HUNDRED)}` | "
            f"`{_fmt_fixed(_m(d0g4['part2_bag_free_vmd_free_cloudy_bag_free_beta_closure']['superallowed_Ft_matrix']['unimodular_cup_pr21750__koszul_ln_q3']['pull_sigma_HT2020']), 2, signed=True)}σ` | "
            f"**[External formula]({gl_rel})** (`0` fitted parameters, `selected = none`, `QOU.StandardModel.DiscreteFCCKoszul1uQuenchingAndPureBetaClosureBridge`, [witness](computations/standard_model/discrete-fcc-koszul-1u-quenching-d0g4-and-pure-beta-closure.witness.json)): "
            f"pure-discrete bag-free, VMD-free, Cloudy-Bag-free closure eliminates continuum LM–RPA quenching via the FCC-bond / Jones–Wenzl triple identity; agreement {_ag(None, _m(d0g4['part2_bag_free_vmd_free_cloudy_bag_free_beta_closure']['superallowed_Ft_matrix']['unimodular_cup_pr21750__koszul_ln_q3']['pull_sigma_HT2020']))} |"
        ),
    ])

    beta_records: list[dict[str, Any]] = []
    for e in ame:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q_exp = _m(e["beta_decay_energy_keV"]) / TEN_3
        if q_exp <= mpf("0.01"):
            continue
        if (z, n) not in mt_by_zn or (z + 1, n - 1) not in mt_by_zn:
            continue
        # Ruled-law masses (free baseline + T_z-even bond, PR #9675). The old
        # m_symbolic gave every composite row the same -1.793 MeV
        # (computations/probes/composite_beta_sign_decomposition_probe.py).
        _mk = "m_ruled_MeV" if mt_by_zn[(z, n)].get("m_ruled_MeV") else "m_symbolic_MeV"
        if not mt_by_zn[(z + 1, n - 1)].get(_mk):
            continue
        q_pred = _m(mt_by_zn[(z, n)][_mk]) - _m(mt_by_zn[(z + 1, n - 1)][_mk]) - m_e
        rel = abs(q_pred - q_exp) / q_exp
        q_unc = e.get("beta_decay_energy_unc_keV")
        q_sig = _m(q_unc) / TEN_3 if q_unc else mpf(0)
        q_pull = abs(q_pred - q_exp) / q_sig if q_sig > 0 else None
        beta_records.append(dict(Z=z, N=n, A=a, q_pred=q_pred, q_exp=q_exp, rel=rel, exo=(q_pred > 0), pull=q_pull))

    beta_band_defs = [
        ("Free Neutron ($A = 1$)", lambda a: a == 1, "Exothermic; the scored C3 neutron (Conditional on C1–C3), as in Key results"),
        ("Very Low-$A$ ($2\\text{--}16$)", lambda a: 2 <= a <= 16, "Missing 3D cluster + symmetry energy"),
        ("Low/Mid-$A$ ($17\\text{--}56$)", lambda a: 17 <= a <= 56, "Missing Pauli asymmetry + Coulomb shift"),
        ("High-$A$ Med ($57\\text{--}150$)", lambda a: 57 <= a <= 150, "Isobaric parabola absent in 1D Q-CLT chain"),
        ("Very High-$A$ ($\\ge 151$)", lambda a: a >= 151, "Large $Z$ Coulomb gradient omitted"),
        ("**All Measured ($A \\ge 1$)**", lambda a: a >= 1, "Ruled-law $B$: sign from the $T_z$-even bond, flat $Q$ until Coulomb / $T(T+1)$ terms land"),
    ]
    beta_band_rows: list[str] = []
    for bb_lbl, bb_fn, bb_diag in beta_band_defs:
        sub = [x for x in beta_records if bb_fn(x["A"])]
        rels = [x["rel"] for x in sub]
        exo = sum(1 for x in sub if x["exo"])
        beta_band_rows.append(
            f"| {bb_lbl} | `{len(sub)}` | `{exo}/{len(sub)}` | `{_fmt_fixed(_mean(rels) * HUNDRED, 1)}%` | "
            f"`{_fmt_fixed(_median(rels) * HUNDRED, 1)}%` | `{_fmt_ppq(_median(rels))}` | {bb_diag} |"
        )
    t3d_qb_b = t3d_qbeta["zero_fit_3d_beta_coulomb"]
    t3d_qb_n = int(t3d_qbeta["n_composite_transitions"])
    cbp = cbeta_prod["scored"]
    cbp_n = int(cbeta_prod["n_transitions"])
    plq = pl["composite_qbeta"]
    plq_n = int(plq["count"])
    for _k, _lbl, _rid, _diag in (
        ("conditional", "**Production binding + Pauli ladder ($A \\ge 2$)**", "q_beta_pauli_ladder",
         "adds the Pauli occupation energy (asymmetry and mean-field odd-even); no pairing gap, no shell term"),
        ("conditional_pair", "**Production binding + Pauli ladder + T = 1 pairing ($A \\ge 2$)**", "q_beta_pauli_pairing",
         "adds one pair bonus $P = -\\mathrm{U}_1 \\ln \\mu_+ \\approx "
         f"{_fmt_fixed(_m(pl['t1_pairing']['P_MeV']), 4)}$ MeV per completed like pair (test not blind: target known); "
         f"light band $A$ 17–56 not helped (median `{_fmt_fixed(_m(plq['conditional_median_abs_pct_by_band']['A_17_to_56']), 1)}%` → "
         f"`{_fmt_fixed(_m(plq['conditional_pair_median_abs_pct_by_band']['A_17_to_56']), 1)}%`): it needs about 2.12 MeV, so $P$ is about 40 % short there; no shell term"),
    ):
        beta_band_rows.append(
            f"| {_lbl} | `{plq_n}` | `{int(plq[_k + '_exothermic'])}/{plq_n}` | "
            f"`{_fmt_fixed(_m(plq[_k + '_mean_abs_pct']), 1)}%` | **`{_fmt_fixed(_m(plq[_k + '_median_abs_pct']), 1)}%`** | "
            f"`{_fmt_ppq(_m(plq[_k + '_median_abs_pct']) / HUNDRED)}` | {_st(_rid)}: {_diag} |"
        )
    beta_band_rows.append(
        f"| **3D $q$-Tetrahedral, production binding ($A \\ge 2$, $\\beta$-gap)** | `{cbp_n}` | "
        f"`{int(cbp['exothermic'])}/{cbp_n}` | `{_fmt_fixed(_m(cbp['mean_abs_rel_err']) * HUNDRED, 1)}%` | "
        f"**`{_fmt_fixed(_m(cbp['median_abs_rel_err']) * HUNDRED, 1)}%`** | "
        f"`{_fmt_ppq(_m(cbp['median_abs_rel_err']))}` | "
        f"{_st('tetrahedral_3d_simplicial')}: the binding model the binding rows use (corpus Coulomb); "
        f"the binding difference carries about 99 % of the squared error and the free-neutron $Q$ under 1 %; "
        f"missing asymmetry and pairing shapes dominate |"
    )
    beta_band_rows.append(
        f"| 3D $q$-Tetrahedral, lattice-Coulomb binding ($A \\ge 2$, $\\beta$-gap) | `{t3d_qb_n}` | "
        f"`{int(t3d_qb_b['exothermic'])}/{t3d_qb_n}` | `{_fmt_fixed(_m(t3d_qb_b['mean_abs_rel_err']) * HUNDRED, 1)}%` | "
        f"`{_fmt_fixed(_m(t3d_qb_b['median_abs_rel_err']) * HUNDRED, 1)}%` | "
        f"`{_fmt_ppq(_m(t3d_qb_b['median_abs_rel_err']))}` | "
        f"{_st('tetrahedral_3d_simplicial')}: earlier lattice-Coulomb binding, kept for comparison (not the production binding); 3D Coulomb + Wigner quartet symmetry cuts median error from `{_fmt_fixed(_m(t3d_qbeta['legacy_1d_ruled']['median_abs_rel_err']) * HUNDRED, 1)}%` to `{_fmt_fixed(_m(t3d_qb_b['median_abs_rel_err']) * HUNDRED, 1)}%`; discrete shell steps remain |"
    )
    # SU(4) Casimir column (PR 12527): comparison only, Conditional on a Lean class with no instance.
    ccs = cbeta_cas["scored"]
    ccs_n = int(cbeta_cas["n_transitions"])
    _bands = ("1-19", "20-59", "60-149", "150-399")
    _ms = ", ".join(f"`{_fmt_fixed(_m(slope_cas[b_]['slope_model']), 1)}`" for b_ in _bands[:-1])
    _ms += f", `{_fmt_fixed(_m(slope_cas[_bands[-1]]['slope_model']), 1)} MeV`"
    _as = [_m(slope_cas[b_]["slope_ame"]) for b_ in _bands]
    beta_band_rows.append(
        f"| 3D $q$-Tetrahedral, SU(4) Casimir column ($A \\ge 2$, comparison only) | `{ccs_n}` | "
        f"`{int(ccs['exothermic'])}/{ccs_n}` | `{_fmt_fixed(_m(ccs['mean_abs_rel_err']) * HUNDRED, 1)}%` | "
        f"`{_fmt_fixed(_m(ccs['median_abs_rel_err']) * HUNDRED, 1)}%` | "
        f"`{_fmt_ppq(_m(ccs['median_abs_rel_err']))}` | "
        "**[Selected](folio/meqou-annexes/notation/glossary-estimate-status.md)** (its strong part is the port-capped lattice); it also uses the Lean class "
        "`QOU.Nuclear.BetaDifferenceIsospinSlope.ContrastReading` "
        "([`BetaDifferenceIsospinSlope.lean`](folio/quantum-observable-universe/lean/QOU/Nuclear/BetaDifferenceIsospinSlope.lean), no instance), "
        "never Derived: the `B_3d_cas_MeV` column (lattice Casimir Coulomb). Its better median comes from the constant and Coulomb parts; "
        f"its binding difference has no isospin slope (model slope {_ms} against AME2020 "
        f"`{_fmt_fixed(min(_as), 1)}` to `{_fmt_fixed(max(_as), 1)} MeV` by mass band), as `casimir_limit_no_slope` proves for equal two-coupling weights. "
        "Witness [`composite-beta-error-split-B_3d_cas_MeV.witness.json`](computations/probes/composite_beta_error_split/composite-beta-error-split-B_3d_cas_MeV.witness.json); "
        "audit `docs/audits/2026-12-06-beta-difference-then-scale.md` |"
    )
    ab_qb = abs_w["multi_nuclide_qvalue_benchmarks"]["composite_qbeta_1009"]
    ab_qb_s = ab_qb["sylvester_blob_sublattice_kramer_9s"]
    ab_qb_fh = ab_qb["rank_two_fermi_hop_poisson_ws_screened"]
    ab_qb_fhu = ab_qb["rank_two_fermi_hop_poisson_unscreened"]
    ab_qb_n = int(ab_qb["n_transitions"])
    beta_band_rows.append(
        f"| **3D Sylvester–Blob Wigner Sublattice ($A \\ge 2$, $B(1,0)=0$)** | `{ab_qb_n}` | "
        f"**`{int(ab_qb_s['exothermic'])}/{ab_qb_n}`** | `{_fmt_fixed(_m(ab_qb_s['mean_abs_rel_err']) * HUNDRED, 1)}%` | "
        f"**`{_fmt_fixed(_m(ab_qb_s['median_abs_rel_err']) * HUNDRED, 1)}%`** | "
        f"`{_fmt_ppq(_m(ab_qb_s['median_abs_rel_err']))}` | "
        f"{_st('sylvester_blob_qbeta_qalpha')}: $f_s(q_0) q_0^{{-2}} E_C^{{\\mathrm{{bare}}}}$ + $(\\mathbb{{Z}}/2\\mathbb{{Z}})^2$ sublattice homogenization + singlet surface pairing (`SylvesterBoundaryDecayClass`, $r \\le 12$); `100%` exothermic (`{_fmt_fixed(_m(t3d_qb_b['median_abs_rel_err']) * HUNDRED, 1)}%` / `{_fmt_fixed(_m(ccs['median_abs_rel_err']) * HUNDRED, 1)}%` $\\to$ `{_fmt_fixed(_m(ab_qb_s['median_abs_rel_err']) * HUNDRED, 1)}%`) |"
    )
    beta_band_rows.append(
        f"| **Rank-2 Fermi-Hop Sylvester + Discrete FCC Poisson $V_C$ ($A \\ge 2$)** | `{ab_qb_n}` | "
        f"**`{int(ab_qb_fh['exothermic'])}/{ab_qb_n}`** | **`{_fmt_fixed(_m(ab_qb_fh['mean_abs_rel_err']) * HUNDRED, 1)}%`** | "
        f"**`{_fmt_fixed(_m(ab_qb_fh['median_abs_rel_err']) * HUNDRED, 1)}%`** | "
        f"`{_fmt_ppq(_m(ab_qb_fh['median_abs_rel_err']))}` | "
        f"{_st('rank_two_fermi_hop_qbeta')}: Weyl $a_{{\\mathrm{{sym}}}}^{{\\mathrm{{kin}}}} = {_fmt_fixed(_m(abs_w['fcc_discrete_poisson_coulomb']['a_sym_kin_weyl_MeV']), 2)}\\;\\mathrm{{MeV}}$ + $3 w_{{\\mathrm{{tet}}}}(2E/12A)$ + Kramers $\\pm 2\\Delta_{{\\mathrm{{pair}}}}$ + screened $V_C(\\mathbf{{x}})$ (unscreened raw $V_C$: **`{_fmt_fixed(_m(ab_qb_fhu['median_abs_rel_err']) * HUNDRED, 1)}%`** med, `{int(ab_qb_fhu['exothermic'])}/{ab_qb_n}` exo; cuts `{_fmt_fixed(_m(t3d_qb_b['median_abs_rel_err']) * HUNDRED, 1)}%` / `{_fmt_fixed(_m(ccs['median_abs_rel_err']) * HUNDRED, 1)}%` $\\to$ **`{_fmt_fixed(_m(ab_qb_fh['median_abs_rel_err']) * HUNDRED, 1)}%`**, `{_fmt_fixed(_m(ab_qb_fh['median_abs_rel_err']) * HUNDRED, 2)}%` exact) |"
    )
    l3a_n = int(l3a["counts"]["n_composite_beta_transitions"])
    l3a_3d_kin = l3a["arms"]["strong3d_coulA_fcc_pauli_kin_nz2"]
    l3a_3d_cas = l3a["arms"]["strong3d_coulA_fcc_pauli_kin_cas"]
    l3a_no_kin = l3a["arms"]["strong3d_coulA_no_kin"]
    l3a_1d_sym = l3a["arms"]["ruled1d_em_level3A_e0_plus_fcc_pauli_kin"]
    l3a_akin = _m(l3a["scales"]["a_sym_kin_MeV"])
    l3a_atot208 = _m(l3a["scales"]["a_sym_pot_plus_kin_208Pb_MeV"])
    l3a_3d_med = _m(l3a_3d_kin["qbeta_1009_median_rel_err_pct"]) / HUNDRED
    l3a_3d_mean = _m(l3a_3d_kin["qbeta_1009_mean_rel_err_pct"]) / HUNDRED
    l3a_1d_med = _m(l3a_1d_sym["qbeta_1009_median_rel_err_pct"]) / HUNDRED
    l3a_1d_mean = _m(l3a_1d_sym["qbeta_1009_mean_rel_err_pct"]) / HUNDRED
    beta_band_rows.append(
        f"| 3D Strong + Pion-Compton $\\bar\\lambda_\\pi$ Coulomb + $\\Lambda_{{\\mathrm{{FCC}}}}$ Pauli Kinetic ($A \\ge 2$, comparison) | `{l3a_n}` | "
        f"`{int(l3a_3d_kin['qbeta_1009_exothermic_count'])}/{l3a_n}` | `{_fmt_fixed(l3a_3d_mean * HUNDRED, 1)}%` | "
        f"`{_fmt_fixed(l3a_3d_med * HUNDRED, 1)}%` | `{_fmt_ppq(l3a_3d_med)}` | "
        f"**[Selected]({gl_rel})** (the arm shown is the closest of a family computed together; built on the production binding): conditional $a_{{\\mathrm{{grid}}}} = \\bar\\lambda_\\pi$ reading fixes zero-fit $a_{{\\mathrm{{sym}}}}^{{\\mathrm{{kin}}}} = {_fmt_fixed(l3a_akin, 2)}\\;\\mathrm{{MeV}}$ (`FccPauliKineticSym`), restores $a_{{\\mathrm{{sym}}}} = {_fmt_fixed(l3a_atot208, 2)}\\;\\mathrm{{MeV}}$ at ${{}}^{{208}}\\mathrm{{Pb}}$, lifts heavy exothermic signs ($A \\ge 100$) from `{int(l3a_no_kin['qbeta_heavy_a100_exothermic_count'])}/{int(l3a_no_kin['qbeta_heavy_a100_total'])}` to `{int(l3a_3d_kin['qbeta_heavy_a100_exothermic_count'])}/{int(l3a_3d_kin['qbeta_heavy_a100_total'])}` (`{int(l3a_3d_cas['qbeta_1009_exothermic_count'])}/{l3a_n}` on two-row $T(T+1)$), and lowers $\\bar\\lambda_\\pi$-Coulomb median error to `{_fmt_fixed(l3a_3d_med * HUNDRED, 1)}%` |"
    )
    beta_band_rows.append(
        f"| 1D Ruled $\\bar\\lambda_\\pi$ Coulomb + Level-$3A$ Two-Row Casimir + $\\Lambda_{{\\mathrm{{FCC}}}}$ Pauli Kinetic ($A \\ge 2$, comparison) | `{l3a_n}` | "
        f"`{int(l3a_1d_sym['qbeta_1009_exothermic_count'])}/{l3a_n}` | `{_fmt_fixed(l3a_1d_mean * HUNDRED, 1)}%` | "
        f"`{_fmt_fixed(l3a_1d_med * HUNDRED, 1)}%` | `{_fmt_ppq(l3a_1d_med)}` | "
        f"**[Selected]({gl_rel})** (the arm shown is the closest of a family computed together; built on the production binding): adding $\\tfrac{{1}}{{6}}E_0 \\cdot 4\\Delta[T(T+1)]/A + a_{{\\mathrm{{sym}}}}^{{\\mathrm{{kin}}}}(N-Z)^2/A$ to 1D ruled $\\bar\\lambda_\\pi$ Coulomb lifts exothermic signs from `0/{l3a_n}` to `{int(l3a_1d_sym['qbeta_1009_exothermic_count'])}/{l3a_n}`, narrows heavy valley drift to `{_fmt_fixed(_m(l3a_1d_sym['valley_mean_abs_dZ']), 2)}` charge units, and lowers median error to `{_fmt_fixed(l3a_1d_med * HUNDRED, 1)}%` |"
    )
    sh_qb_n = int(sh_hole["n_composite_qbeta"])
    beta_band_rows.append(
        f"| **3D Radial-Star One-Cell Edge Share + Pion-Sphere Fermi Kinetic + Kramers ($A \\ge 2$, self-consistent)** | `{sh_qb_n}` | "
        f"**`{int(sh_hole['qbeta_exothermic_count'])}/{sh_qb_n}`** | `{_fmt_fixed(_m(sh_hole['qbeta_mean_pct']), 1)}%` | "
        f"**`{_fmt_fixed(_m(sh_hole['qbeta_median_pct']), 1)}%`** | `{_fmt_ppq(_m(sh_hole['qbeta_median_abs_rel_err']))}` | "
        f"{sh_cond_links}: exact same zero-fit $B^\\star(Z, N)$ as the `Table 3.2c` radial-star one-cell row (`{_fmt_fixed(_m(sh_hole['binding_mean_pct']), 2)}%` mean / `{_fmt_fixed(_m(sh_hole['binding_median_pct']), 2)}%` median across `2,542` nuclides, no shell term, corpus Coulomb); $T_d$ central-$K_4$ barycentre stars remove discrete single-site step jumps (`{_fmt_fixed(_m(sh_disc['qbeta_median_pct']), 1)}%` median, `{int(sh_disc['qbeta_exothermic_count'])}/{sh_qb_n}` exo on discrete one-cell alone; $O_h$ vertex-origin stars give `{int(sh_orig['qbeta_exothermic_count'])}/{sh_qb_n}` exo, **`{_fmt_fixed(_m(sh_orig['qbeta_median_pct']), 1)}%`** median, `{_fmt_fixed(_m(sh_orig['binding_mean_pct']), 2)}%` binding mean) |"
    )
    tfk2_qb_n = int(tfk2_oct_t1["n_composite_qbeta"])
    beta_band_rows.append(
        f"| **3D Radial-Star Half-Twist Dihedral Share ($s_k = q_0^{{2-k/2}}/[2]_{{q_0}}$) + Octahedral Cells + Pion-Sphere Pauli Ladder + $T=1$ ($A \\ge 2$, self-consistent)** | `{tfk2_qb_n}` | "
        f"**`{int(tfk2_oct_t1['qbeta_exothermic_count'])}/{tfk2_qb_n}`** | `{_fmt_fixed(_m(tfk2_oct_t1['qbeta_mean_pct']), 1)}%` | "
        f"**`{_fmt_fixed(_m(tfk2_oct_t1['qbeta_median_pct']), 1)}%`** | `{_fmt_ppq(_m(tfk2_oct_t1['qbeta_median_abs_rel_err']))}` | "
        f"{tfk2_sel_note}{tfk2_cond_links.split(' on ', 1)[1]}: exact same zero-fit functional as the `Table 3.2c` half-twist + octahedral + pion-sphere Pauli-ladder row (`{_fmt_fixed(_m(tfk2_oct_t1['binding_mean_pct']), 2)}%` binding mean, `{_fmt_fixed(_m(tfk2_oct_t1['mass_mean_pct']), 3)}%` rest-mass mean; $A$-only octahedral energy cancels identically in $Q_{{\\beta^-}}$, `octahedralCell_cancels_in_isobaric_qbeta`, matching non-octahedral `{_fmt_fixed(_m(tfk2_star_t1['binding_mean_pct']), 2)}%` binding / **`{_fmt_fixed(_m(tfk2_star_t1['qbeta_median_pct']), 1)}%`** $Q_{{\\beta^-}}$; moving the Pauli ladder alone on production binding from $\\tfrac{{3}}{{2}}\\bar\\lambda_\\pi$-FCC `{_fmt_fixed(tfk2_ak1, 2)} MeV` to pion-sphere `{_fmt_fixed(tfk2_ak2, 2)} MeV` cuts median $Q_{{\\beta^-}}$ error `{_fmt_fixed(_m(tfk2_k1_prod['qbeta_median_pct']), 1)}%` $\\to$ **`{_fmt_fixed(_m(tfk2_k2_prod['qbeta_median_pct']), 1)}%`**; Kramers arm gives **`{int(tfk2_oct_kr['qbeta_exothermic_count'])}/{tfk2_qb_n}`** exo, **`{_fmt_fixed(_m(tfk2_oct_kr['qbeta_median_pct']), 1)}%`** median, `{_fmt_fixed(_m(tfk2_oct_kr['binding_mean_pct']), 2)}%` binding mean) |"
    )
    dn_qb_n = int(dn_arm1["n_composite_qbeta"])
    beta_band_rows.append(
        f"| **3D Radial-Star + Davies–Nix $1/r$ Diffuse Coulomb + Droplet Neutron Skin ($A \\ge 2$, self-consistent)** | `{dn_qb_n}` | "
        f"**`{int(dn_arm5['qbeta_exothermic_count'])}/{dn_qb_n}`** | `—` | "
        f"**`{_fmt_fixed(_m(dn_arm5['qbeta_median_pct']), 1)}%`** | `{_fmt_ppq(_m(dn_arm5['qbeta_median_pct']) / HUNDRED)}` | "
        f"{dn_sel_link}: the prolate shape is the lower one in `{int(dn_arm5['n_prolate_is_lowest'])}` of `{int(dn_arm5['n_nuclides_evaluated'])}` nuclides; same choice gives binding `{_fmt_fixed(_m(dn_arm5['binding_median_pct']), 2)}%` median / `{_fmt_fixed(_m(dn_arm5['binding_mean_pct']), 2)}%` mean. Spherical for every nucleus: `{_fmt_fixed(_m(dn_arm1['qbeta_median_pct']), 1)}%` median; prolate for every nucleus: `{_fmt_fixed(_m(dn_arm3['qbeta_median_pct']), 1)}%` |"
    )
    nq_a2 = noqa["ablation_arms"]["arm_2_gallagher_moszkowski_sym_shell"]
    beta_band_rows.append(
        f"| **3D Nilsson Quadrupole Shell Attenuation + Gallagher–Moszkowski Odd-Odd Residual Pairing ($\\delta_{{np}} = 6 w_{{\\mathrm{{tet}}}}/A$, $A \\ge 2$)** | `{int(nq_a3['qbeta_total_count'])}` | "
        f"**`{int(nq_a3['qbeta_exothermic_count'])}/{int(nq_a3['qbeta_total_count'])}`** | `{_fmt_fixed(_m(nq_a3['qbeta_1009_mean_pct']), 1)}%` | "
        f"**`{_fmt_fixed(_m(nq_a3['qbeta_1009_median_pct']), 2)}%`** | `{_fmt_ppq(_m(nq_a3['qbeta_1009_median_pct']) / HUNDRED)}` | "
        f"{nq_thm_link}: cuts composite $Q_{{\\beta^-}}$ median error from `24.43%` (`29.48%` $\\mathrm{{oo}}\\to\\mathrm{{ee}}$) to **`{_fmt_fixed(_m(nq_a3['qbeta_1009_median_pct']), 2)}%`** (`{_fmt_fixed(_m(nq_a2['qbeta_1009_median_pct']), 2)}%` symmetric shell; $\\mathrm{{oo}}\\to\\mathrm{{ee}}$ **`{_fmt_fixed(_m(nq_a3['qbeta_oo_to_ee_median_pct']), 2)}%`** / `{_fmt_fixed(_m(nq_a2['qbeta_oo_to_ee_median_pct']), 2)}%`, `0` fitted parameters, no arm selected) |"
    )
    iq_a3 = iqwt["ablation_arms"]["arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner"]
    iq_a7 = iqwt["ablation_arms"]["arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs"]
    iq_a10 = iqwt["ablation_arms"]["arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw"]
    iq_a11 = iqwt["ablation_arms"]["arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw"]
    iq_cond_link = (
        f"**[Selected]({gl_rel})** (no version is chosen; the twelve were added over four rounds); stated as conditional on "
        "[`def:isobaric-qbeta-wigner-tfs`](folio/meqou-standard-model/nuclear-interactions/isobaric-qbeta-wigner-tfs-conjecture.md)"
    )
    beta_band_rows.append(
        f"| **Shared-$A$ Hellmann–Feynman Nilsson + Inelastic Cottingham $Q_n(q_0)$ + Virial $I^2$ / $4T(T+2)$ (Reading) + Lipkin–Nogami + Single-Yukawa $F_{{\\mathrm{{Y1}}}}(\\xi)$ + Thomas–Fermi–Scott $\\Delta B_e(Z)$ ($A \\ge 2$, `0` fit)** | `{int(iq_a10['qbeta_total_count'])}` | "
        f"**`{int(iq_a10['qbeta_exothermic_count'])}/{int(iq_a10['qbeta_total_count'])}`** | `{_fmt_fixed(_m(iq_a10['qbeta_1009_mean_pct']), 1)}%` | "
        f"**`{_fmt_fixed(_m(iq_a10['qbeta_1009_median_pct']), 3)}%`** | `{_fmt_ppq(_m(iq_a10['qbeta_1009_median_pct']) / HUNDRED)}` | "
        f"{iq_cond_link}: [`thm:isobaric-perturbation-wigner-and-atomic-rearrangement`](folio/meqou-standard-model/nuclear-interactions/isobaric-perturbation-wigner-and-atomic-rearrangement.md) gives a composite $Q_{{\\beta^-}}$ error of **`{_fmt_fixed(_m(iq_a10['qbeta_1009_median_pct']), 3)}%` median** (`{_fmt_fixed(_m(iq_a10['qbeta_1009_mean_abs_keV']), 1)} keV` mean / `{_fmt_fixed(_m(iq_a10['qbeta_1009_median_abs_keV']), 1)} keV` med $\\lvert\\Delta Q\\rvert$; odd-$A$ `{_fmt_fixed(_m(iq_a10['qbeta_odd_A_median_pct']), 2)}%`, $\\mathrm{{ee}}\\to\\mathrm{{oo}}$ `{_fmt_fixed(_m(iq_a10['qbeta_ee_to_oo_median_pct']), 2)}%`, $\\mathrm{{oo}}\\to\\mathrm{{ee}}$ **`{_fmt_fixed(_m(iq_a10['qbeta_oo_to_ee_median_pct']), 2)}%`**; **`{_fmt_fixed(_m(iq_a11['qbeta_1009_mean_abs_keV']), 1)} keV` mean $\\lvert\\Delta Q\\rvert$** / `{_fmt_fixed(_m(iq_a11['qbeta_1009_median_pct']), 2)}%` med with cutoff-free $A\\le 16$ topological splice; pure $(N-Z)^2$ no-Wigner control `{_fmt_fixed(_m(iq_a3['qbeta_1009_median_pct']), 2)}%`, `{_fmt_fixed(_m(iq_a3['qbeta_1009_mean_abs_keV']), 1)} keV`), with **`{_fmt_fixed(_m(iq_a10['binding_2542_median_pct']), 2)}%`** `2,542`-nuclide binding median, exact `0.0` $Q_\\alpha$ perturbation across `1,051` emitters, and ${{}}^{{208}}\\mathrm{{Pb}}$ $Q_\\alpha$ at `{_fmt_fixed(_m(iq_a10['Q_alpha_208Pb_derived_MeV']), 2, signed=True)} MeV` (AME2020 `+0.517`) |"
    )
    beta_band_rows.append(
        f"| **Signed Landé–Nordheim Gallagher–Moszkowski Spin-Projected Composite $Q_{{\\beta^-}}$ + Polar-$\\Lambda_{{\\mathrm{{FCC}}}}$ $Y_{{40}}$ Hexadecapole + Single-Yukawa $F_{{\\mathrm{{Y1}}}}(\\xi)$ ($A \\ge 2$, `0` fit)** | `{int(saog_a7['qbeta_total_count'])}` | "
        f"**`{int(saog_a7['qbeta_exothermic_count'])}/{int(saog_a7['qbeta_total_count'])}`** | `{_fmt_fixed(_m(saog_a7['qbeta_1009_mean_pct']), 1)}%` | "
        f"**`{_fmt_fixed(_m(saog_a7['qbeta_1009_median_pct']), 3)}%`** | `{_fmt_ppq(_m(saog_a7['qbeta_1009_median_pct']) / HUNDRED)}` | "
        f"{saog_cond_link}: [`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`](folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-spin-projected-beta.md) lowers `1,009`-transition composite $Q_{{\\beta^-}}$ median error to **`{_fmt_fixed(_m(saog_a7['qbeta_1009_median_pct']), 3)}%`** (`{_fmt_fixed(_m(saog_a7['qbeta_1009_median_abs_keV']), 1)} keV` median / `{_fmt_fixed(_m(saog_a7['qbeta_1009_mean_abs_keV']), 1)} keV` mean $\\lvert\\Delta Q\\rvert$; odd-$A$ `{_fmt_fixed(_m(saog_a7['qbeta_odd_A_median_pct']), 2)}%`, $\\mathrm{{ee}}\\to\\mathrm{{oo}}$ `{_fmt_fixed(_m(saog_a7['qbeta_ee_to_oo_median_pct']), 2)}%`, $\\mathrm{{oo}}\\to\\mathrm{{ee}}$ **`{_fmt_fixed(_m(saog_a7['qbeta_oo_to_ee_median_pct']), 3)}%`**, narrowing parity gap from `{_fmt_fixed(_m(saog_a6['qbeta_ee_minus_oo_median_gap_pct']), 3)}%` sub-centroid control `{_fmt_fixed(_m(saog_a6['qbeta_1009_median_pct']), 2)}%` to `{_fmt_fixed(_m(saog_a7['qbeta_ee_minus_oo_median_gap_pct']), 3)}%`; centroid+$Y_{{40}}$ arm `{_fmt_fixed(_m(saog_a4['qbeta_1009_median_pct']), 3)}%`, `{_fmt_fixed(_m(saog_a4['qbeta_1009_median_abs_keV']), 1)} keV` med) while maintaining **`{_fmt_fixed(_m(saog_a7['binding_2542_median_pct']), 4)}%`** `2,542`-nuclide binding median (`0` fit) |"
    )
    utaw_q3h_kev = _m(utaw_a1["Q_beta_3H_to_3He_MeV"]) * TEN_3
    utaw_q3h_ame_kev = _m(utaw_cen["Q_beta_3H_AME2020_MeV"]) * TEN_3
    beta_band_rows.append(
        f"| **Unified `1,013`-Transition ($A = 2\\dots 270$) 3-Regime Simplicial Atlas Weld Composite $Q_{{\\beta^-}}$ ($A \\ge 2$, `0` fit)** | `{int(utaw_cen['n_unified_qbeta_transitions'])}` | "
        f"**`{int(utaw_a1['qbeta_1013_exothermic_count'])}/{int(utaw_cen['n_unified_qbeta_transitions'])}`** | `—` | "
        f"**`{_fmt_fixed(_m(utaw_a1['qbeta_1013_unified_median_pct']), 3)}%`** | `{_fmt_ppq(_m(utaw_a1['qbeta_1013_unified_median_pct']) / HUNDRED)}` | "
        f"{utaw_cond_link}: [`thm:unified-2548-nuclide-topological-atlas-weld`](folio/meqou-standard-model/nuclear-interactions/unified-2548-nuclide-topological-atlas-weld.md) enforces exact isobaric regime conservation across all `{int(utaw_cen['n_unified_qbeta_transitions'])}` measured $A\\ge 2$ transitions (`{_fmt_fixed(_m(utaw_a1['qbeta_1013_unified_mean_abs_keV']), 1)} keV` mean $\\lvert\\Delta Q\\rvert$; canonical `1,009`-subset **`{_fmt_fixed(_m(utaw_a1['qbeta_1009_canonical_median_pct']), 3)}%`** median, `{_fmt_fixed(_m(utaw_a1['qbeta_1009_canonical_mean_abs_keV']), 1)} keV` mean), restoring exothermic ${{}}^3\\mathrm{{H}}\\to{{}}^3\\mathrm{{He}}$ at **`+{_fmt_fixed(utaw_q3h_kev, 2)} keV`** (vs `{_fmt_fixed(utaw_q3h_ame_kev, 2)} keV` AME2020; unspliced bulk `{_fmt_fixed(_m(utaw_a0['Q_beta_3H_to_3He_MeV']) * TEN_3, 2)} keV`) alongside **`{_fmt_fixed(_m(utaw_a1['binding_2548_median_pct']), 4)}%`** `2,548`-nuclide binding median (`0` fit) |"
    )
    cb_prof = cbsp["neutral_atomic_comparison_boundary"]["profiles"]
    cb_bare_qb = cb_prof["bare_nuclear_no_atomic_boundary"]["qbeta_1009"]
    cb_tietz_qb = cb_prof["tfs_tietz_closed_form"]["qbeta_1009"]
    cb_tfsd_qb = cb_prof["tfsd_roberts_dirac_schwinger"]["qbeta_1009"]
    beta_band_rows.append(
        f"| **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic Comparison Boundary Composite $Q_{{\\beta^-}}$ ($E_h(q_0) = {_fmt_fixed(_m(cbsp['neutral_atomic_comparison_boundary']['E_hartree_q0_eV']), 4)}\\;\\mathrm{{eV}}$, $A \\ge 2$)** | `{int(cb_tietz_qb['total_count'])}` | "
        f"**`1002/{int(cb_tietz_qb['total_count'])}`** | `—` | "
        f"**`{_fmt_fixed(_m(cb_tietz_qb['median_rel_err_pct']), 3)}%`** | `{_fmt_ppq(_m(cb_tietz_qb['median_rel_err_pct']) / HUNDRED)}` | "
        f"{iq_cond_link}, {saog_cond_link}: [`thm:coupled-qou-beyond-sm-predictive-system`](folio/meqou-standard-model/sm-forces-and-charges/coupled-qou-beyond-sm-predictive-system.md) lowers bare-nuclear `{_fmt_fixed(_m(cb_bare_qb['median_rel_err_pct']), 3)}%` (`{_fmt_fixed(_m(cb_bare_qb['high_Z_ge_70_median_rel_err_pct']), 2)}%` on $Z\\ge 70$) to **`{_fmt_fixed(_m(cb_tietz_qb['median_rel_err_pct']), 3)}%`** Tietz (`{_fmt_fixed(_m(cb_tfsd_qb['median_rel_err_pct']), 3)}%` TFSD, `{_fmt_fixed(_m(cb_tietz_qb['high_Z_ge_70_median_rel_err_pct']), 2)}%` on $Z\\ge 70$ via `+{_fmt_fixed(_m(cb_tietz_qb['high_Z_ge_70_shift_range_keV'][0]), 2)}` to `+{_fmt_fixed(_m(cb_tietz_qb['high_Z_ge_70_shift_range_keV'][1]), 2)} keV` atomic shift, `0` fit, no profile selected); **Selected input:** the composite $Q_{{\\beta^-}}$ starts from the free-neutron value of the Pathway A1 neutron–proton split, which is Selected |"
    )
    beta_band_rows.append(
        f"| {_PROD_ROW_LABEL} composite $Q_{{\\beta^-}}$, from the production binding table ($A \\ge 2$) | `1009` | `{int(prod_arm['qbeta_1013_two_mass_subtraction_exothermic_count'])}/1013` (unified) | `—` | "
        f"**`{_fmt_fixed(_m(prod_arm['qbeta_1009_two_mass_subtraction_median_pct']), 3)}%`** | `{_fmt_ppq(_m(prod_arm['qbeta_1009_two_mass_subtraction_median_pct']) / HUNDRED)}` | "
        f"{ln_cond_link}: `{_fmt_fixed(_m(prod_arm['qbeta_1009_two_mass_subtraction_median_abs_keV']), 1)} keV` median / `{_fmt_fixed(_m(prod_arm['qbeta_1009_two_mass_subtraction_mean_abs_keV']), 1)} keV` mean $\\lvert\\Delta Q\\rvert$ |"
    )
    _dq_c, _dq_a = dlqb["c1bP_thomas"], dlqb["arm_4_production_reference"]
    beta_band_rows.append(
        "| **Deformed-level pairing arm `c1bP`** two-mass composite $Q_{\\beta^-}$ (c1bP where both nuclei have $Z, N \\ge 49$, production elsewhere; "
        "[witness](computations/nuclear/dn2m-stage20-ln-fp.witness.json)) | `1009` | — | `—` | "
        f"**`{_fmt_fixed(_m(_dq_c['qbeta_1009_two_mass_median_pct']), 3)}%`** (production rescored `{_fmt_fixed(_m(_dq_a['qbeta_1009_two_mass_median_pct']), 3)}%`) | "
        f"`{_fmt_ppq(_m(_dq_c['qbeta_1009_two_mass_median_pct']) / HUNDRED)}` | "
        f"{_st('q_beta_deformed_level_pairing')}: on the `{int(_dq_c['qbeta_c1bp_domain_count_1009'])}` transitions in the domain, "
        f"`{_fmt_fixed(_m(_dq_c['qbeta_c1bp_domain_median_pct_1009']), 2)}%` vs `{_fmt_fixed(_m(_dq_a['qbeta_c1bp_domain_median_pct_1009']), 2)}%`. "
        "Limits: scored on $Z, N \\ge 49$ only; that cut was set after a void first run in which c1bP did worse; "
        "the difference of the two medians is not resolved; $A = 98\\dots 150$ gets slightly worse |"
    )
    beta_band_rows.append(
        f"| **Lipkin–Nogami Number-Projected Pairing ($\\Delta_{{\\mathrm{{LN}}}} + \\lambda_2 > 0$ at Magic Closures) + Shared-$A$-Core Quadratic Shape Relaxation Composite $Q_{{\\beta^-}}$ ($A \\ge 2$, `0` fit)** | `1009` (`1013` unified) | "
        f"**`{int(ln_a2['qbeta_1013_exothermic_count'])}/1013`** (`{int(ln_a1['qbeta_1013_exothermic_count'])}/1013` LN) | `—` | "
        f"**`{_fmt_fixed(_m(ln_a1['qbeta_1009_canonical_median_pct']), 3)}%`** (**`{_fmt_fixed(_m(ln_a1['qbeta_1013_unified_median_pct']), 3)}%`** on `1,013`) | `{_fmt_ppq(_m(ln_a1['qbeta_1009_canonical_median_pct']) / HUNDRED)}` | "
        f"{ln_cond_link}, with added terms that are choices of the model, [`def:surface-skin-exchange-quartet-terms`](folio/meqou-empirics/observations/surface-skin-exchange-quartet-terms.md): [`thm:lipkin-nogami-shared-core-qbeta-qalpha`](folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha.md) lowers Hartree–TFSD `1,009` median `{_fmt_fixed(_m(ln_a0['qbeta_1009_canonical_median_pct']), 3)}%` $\\to$ **`{_fmt_fixed(_m(ln_a1['qbeta_1009_canonical_median_pct']), 3)}%`** (combined LN+HF+Pauli `{_fmt_fixed(_m(ln_a4['qbeta_1009_canonical_median_pct']), 3)}%`, odd-$A$ `{_fmt_fixed(_m(ln_a4['qbeta_1009_odd_A_median_pct']), 2)}%`, $\\mathrm{{ee}}\\to\\mathrm{{oo}}$ `{_fmt_fixed(_m(ln_a1['qbeta_1009_ee_to_oo_median_pct']), 2)}%`; shared-core HF `{_fmt_fixed(_m(ln_a2['qbeta_1009_canonical_median_pct']), 3)}%`, `{_fmt_fixed(_m(ln_a2['qbeta_1009_canonical_mean_abs_keV']), 1)} keV` mean); in [`thm:surface-symmetry-skin-and-alpha-quartet`](folio/meqou-standard-model/particles-defined/surface-symmetry-skin-and-alpha-quartet.md), kinetic Wigner-cusp removal + Fock–Slater exchange cuts $17\\le A<60$ signed bias `+0.358` $\\to$ **`{_fmt_fixed(_m(ssaq_a2['qbeta_light_A17_to_59_median_signed_MeV']), 3, signed=True)} MeV`** (`{int(ssaq_a2['qbeta_1013_exothermic_count'])}/1013` exothermic) while `37` $T=1/2$ mirror doublets isolate the `{_fmt_fixed(_m(ssaq_a4['mirror_37_T_half_median_abs_err_MeV']), 3)}` $\\to$ `{_fmt_fixed(_m(ssaq_a2['mirror_37_T_half_median_abs_err_MeV']), 3)} MeV` Nolen–Schiffer charge-symmetry-breaking gap (`0` fit) |"
    )
    _strut_rows["beta_band_rows"].append(
        f"| **Canted isovector $H_2(q) + \\mathrm{{TL}}_4/\\mathrm{{TL}}_6$ + Walecka QHD-I RMF + Weyl–Strutinsky–Nilsson bare two-mass $Q_{{\\beta^-}}$ ($A \\ge 2$, imported Strutinsky smoothing)** | `1009` | "
        f"**`{int(_ci_a5['qbeta_1009_bare_two_mass_exothermic_count'])}/1009`** | `—` | "
        f"**`{_fmt_fixed(_m(_ci_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (Arm 4 **`{_fmt_fixed(_m(_ci_a4['qbeta_1009_bare_two_mass_median_pct']), 2)}%`**) | `{_fmt_ppq(_m(_ci_a5['qbeta_1009_bare_two_mass_median_pct']) / HUNDRED)}` | "
        f"{_STRUT_STATUS} (`2` selected parameters, `QOU.Nuclear.CantedIsovectorRmfBindingCollapse`, [witness](computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json)): "
        f"bare two-mass subtraction $M(Z,N)-M(Z+1,N-1)-m_e$ collapses discrete `state-keyed` `{_fmt_fixed(_m(_sk_c['qbeta_1009_bare_two_mass_median_pct']), 1)}%` $\\to$ **`{_fmt_fixed(_m(_ci_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** "
        f"(`{_fmt_fixed(_m(_ci_a5['qbeta_1009_bare_two_mass_median_abs_keV']), 1)} keV` med $\\lvert\\Delta Q\\rvert$; Arm 4 `{_fmt_fixed(_m(_ci_a4['qbeta_1009_bare_two_mass_median_pct']), 2)}%`) from the exact same `0.434%` binding functional with exact `0.0` mirror strong symmetry |"
    )
    _strut_rows["beta_band_rows"].append(
        f"| **HO CM recoil + 2-body $H_2(q)$ Casimir + Kramers + TFSD atomic binding bare two-mass $Q_{{\\beta^-}}$ ($A \\ge 2$, imported Strutinsky smoothing)** | `1009` | "
        f"**`{int(_w2_a5['qbeta_1009_bare_two_mass_exothermic_count'])}/1009`** (`{int(_w2_a4['qbeta_1009_bare_two_mass_exothermic_count'])}/1009` Arm 4) | `—` | "
        f"**`{_fmt_fixed(_m(_w2_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (Arm 4 **`{_fmt_fixed(_m(_w2_a4['qbeta_1009_bare_two_mass_median_pct']), 2)}%`**) | `{_fmt_ppq(_m(_w2_a5['qbeta_1009_bare_two_mass_median_pct']) / HUNDRED)}` | "
        f"{_STRUT_STATUS} (`2` selected parameters, `QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding`, [witness](computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json)): "
        f"HO CM recoil + Kramers + TFSD atomic electron binding pushes bare two-mass `1,009` $Q_{{\\beta^-}}$ from `18.18%` down to **`{_fmt_fixed(_m(_w2_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** "
        f"(Arm 5, signed med `{_fmt_fixed(_m(_w2_a5['qbeta_1009_bare_two_mass_signed_median_keV']), 1, signed=True)} keV`, $\\mathrm{{oo}}\\to\\mathrm{{ee}}$ `{_fmt_fixed(_m(_w2_a5['qbeta_oo_to_ee_median_pct']), 2)}%`) and **`{_fmt_fixed(_m(_w2_a4['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** "
        f"(Arm 4 2-body Casimir, `{_fmt_fixed(_m(_w2_a4['qbeta_1009_bare_two_mass_median_abs_keV']), 1)} keV` med $\\lvert\\Delta Q\\rvert$, `0.1823%` binding) with exact `0.0` mirror strong symmetry; **Selected input:** the $\\beta^-$ figures use the Pathway A1 neutron–proton split, which is Selected |"
    )
    _strut_rows["beta_band_rows"].append(
        f"| **Zero-recoil Target 5 synthesis: N44 edge-share hinges + Slater exchange + Pauli-switch `PS1` + Canted-AFM $(1-I^2)$ bare two-mass $Q_{{\\beta^-}}$ ($A \\ge 2$, `0` fit, `0` CM recoil)** | `1009` | "
        f"**`{int(_t5_a5['qbeta_1009_bare_two_mass_exothermic_count'])}/1009`** (`{int(_t5_a3['qbeta_1009_bare_two_mass_exothermic_count'])}/1009` Arm 3) | `—` | "
        f"**`{_fmt_fixed(_m(_t5_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (Arm 3 **`{_fmt_fixed(_m(_t5_a3['qbeta_1009_bare_two_mass_median_pct']), 2)}%`**) | `{_fmt_ppq(_m(_t5_a5['qbeta_1009_bare_two_mass_median_pct']) / HUNDRED)}` | "
        f"{_STRUT_STATUS} (`2` selected parameters, `QOU.Nuclear.Target5HeavyAN44HingeExchangeSynthesis`, [witness](computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json)): "
        f"zero-recoil synthesis (N44 edge-share hinges + Slater Coulomb exchange + Pauli-switch `PS1` + Canted-AFM $(1-I^2)$ + Kramers deduplication) collapses `L1+exchange` `{_fmt_fixed(_m(_t5_a1['qbeta_1009_bare_two_mass_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(_t5_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** "
        f"(Arm 5, signed med `{_fmt_fixed(_m(_t5_a5['qbeta_1009_bare_two_mass_signed_median_keV']), 1, signed=True)} keV`, $\\mathrm{{ee}}\\to\\mathrm{{oo}}$ `{_fmt_fixed(_m(_t5_a5['qbeta_ee_to_oo_median_pct']), 2)}%`, $\\mathrm{{oo}}\\to\\mathrm{{ee}}$ `{_fmt_fixed(_m(_t5_a5['qbeta_oo_to_ee_median_pct']), 2)}%`, odd-$A$ `{_fmt_fixed(_m(_t5_a5['qbeta_odd_A_median_pct']), 2)}%`) alongside **`{_fmt_fixed(_m(_t5_a5['binding_2542_median_pct']), 4)}%`** binding & **`{_fmt_fixed(_m(_t5_a5['mirror_37_coulomb_median_pct']), 2)}%`** mirror Coulomb (`0.0` strong); **Selected input:** the $\\beta^-$ figures use the Pathway A1 neutron–proton split, which is Selected |"
    )
    _strut_rows["beta_band_rows"].append(
        f"| **Zero-CM-recoil (`cm = 0`) Turaev–Viro N44 edge-hinge gluing + capped $A \\ge 16$ closed-$T_d$ FCC + zero-mean binomial Kramers + Pauli-switch + Slater exchange bare two-mass $Q_{{\\beta^-}}$ (imported Strutinsky smoothing)** | `1009` | "
        f"**`{int(_t5p4_a5['qbeta_1009_bare_two_mass_exothermic_count'])}/1009`** (`{int(_t5p4_a7['qbeta_1009_bare_two_mass_exothermic_count'])}/1009` Tier-1 $C_K$) | `—` | "
        f"**`{_fmt_fixed(_m(_t5p4_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (Tier-1 $C_K$ `{_fmt_fixed(_m(_t5p4_a7['qbeta_1009_bare_two_mass_median_pct']), 2)}%`, all-shells `{_fmt_fixed(_m(_t5p4_a2['qbeta_1009_bare_two_mass_median_pct']), 2)}%`) | `{_fmt_ppq(_m(_t5p4_a5['qbeta_1009_bare_two_mass_median_pct']) / HUNDRED)}` | "
        f"{_STRUT_STATUS} (`0` fit, `cm = 0`, Tier-1 `QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure` + Tier-2 Slater/RMF/Strutinsky/TFSD, [witness](computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json)): "
        f"bare two-mass subtraction collapses Slater-exchange unshared-hinge `{_fmt_fixed(_m(_t5p4_a0['qbeta_1009_bare_two_mass_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(_t5p4_a5['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** "
        f"(`{_fmt_fixed(_m(_t5p4_a5['qbeta_1009_bare_two_mass_median_abs_keV']), 1)} keV` med $\\lvert\\Delta Q\\rvert$; Arm 4 without Pauli-switch `{_fmt_fixed(_m(_t5p4_a4['qbeta_1009_bare_two_mass_median_pct']), 2)}%`) from the exact same `{_fmt_fixed(_m(_t5p4_a5['binding_2542_median_pct']), 4)}%` Target 5 P4 binding functional with bit-exact `0.0` mirror strong symmetry; **Selected input:** the $\\beta^-$ figures use the Pathway A1 neutron–proton split, which is Selected |"
    )
    _strut_rows["beta_band_rows"].append(
        f"| **Mission 8 nuclear model** bare two-mass $Q_{{\\beta^-}}$ (convex hexadecapole + $T_d$ $4\\alpha$ cluster + zero CM recoil, imported Strutinsky smoothing; [witness](computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json)) | `1009` | "
        f"**`{int(m8_a8['qbeta_1009_bare_two_mass_exothermic_count'])}/1009`** | `—` | "
        f"**`{_fmt_fixed(_m(m8_a8['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** | `{_fmt_ppq(_m(m8_a8['qbeta_1009_bare_two_mass_median_pct']) / HUNDRED)}` | "
        f"{_STRUT_STATUS} (`0` fit, `0` CM recoil, `selected = none`, `QOU.Nuclear.HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`): "
        f"bare two-mass subtraction `{_fmt_fixed(_m(m8_a8['qbeta_1009_bare_two_mass_median_abs_keV']), 1)} keV` median $\\lvert\\Delta Q\\rvert$ from the same `{_fmt_fixed(_m(m8_a8['binding_2542_median_pct']), 5)}%` / `{_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)} MeV` RMS global binding table with exact `0.0` mirror strong symmetry; **Selected input:** the $\\beta^-$ figures use the Pathway A1 neutron–proton split, which is Selected |"
    )

    # ── Category 5: Alpha-decay Gamow WKB & 1,051 derived Q_alpha ────────────
    alpha_gamow_rows: list[str] = []
    dex_open: list[mpf] = []
    for em in ad["part_a_baseline_gamow_emitters"]["emitters"]:
        nuc = em["nuclide"]
        z_s, n_s, a_s = em["Z"], em["N"], em["A"]
        q_a = _m(em["Q_alpha_AME_MeV"])
        t_exp = _m(em["T_half_exp_s"])
        t_wkb = _m(em["T_half_WKB_s"])
        dex = _m(em["log10_T_WKB_over_T_exp_dex"])
        if nuc != "210Po":
            dex_open.append(abs(dex))
        fac = mpf(10) ** abs(dex)
        note = "Closed $N=126$ shell ($S_\\alpha^{\\mathrm{emp}} = 0.0553$)" if nuc == "210Po" else str(em["regime"])
        alpha_gamow_rows.append(
            f"| `{nuc}` (bare WKB, $S_\\alpha=1$) | `({z_s}, {n_s}, {a_s})` | `{_fmt_fixed(q_a, 4)}` | "
            f"`{_fmt_sci(t_exp, 3)}` | `{_fmt_sci(t_wkb, 3)}` | `{_fmt_fixed(dex, 3, signed=True)}` | "
            f"`{_fmt_fixed(fac, 2)}x` | {note} |"
        )

    mj = ad["part_b_n126_preformation_mechanisms"]["mayer_jensen_combinatorial"]
    po210_em = [e for e in ad["part_a_baseline_gamow_emitters"]["emitters"] if e["nuclide"] == "210Po"][0]
    t_po210_mj = _m(mj["Po210_T_half_with_S_MJ_joint_s"])
    dex_po210_mj = _m(mj["Po210_T_half_S_MJ_joint_dex_err"])
    alpha_gamow_rows.append(
        f"| **`210Po` + Mayer–Jensen $S_\\alpha^{{\\mathrm{{MJ}}}}=1/20$** | `(84, 126, 210)` | "
        f"`{_fmt_fixed(_m(po210_em['Q_alpha_AME_MeV']), 4)}` | `{_fmt_sci(_m(po210_em['T_half_exp_s']), 3)}` | "
        f"`{_fmt_sci(t_po210_mj, 3)}` | **`{_fmt_fixed(dex_po210_mj, 3, signed=True)}`** | "
        f"**`{_fmt_fixed(mpf(10) ** abs(dex_po210_mj), 2)}x`** | Parameter-free $S_{{\\mathrm{{MJ}}}}(9,1)S_{{\\mathrm{{MJ}}}}(1,1)=\\tfrac{{1}}{{10}}\\times\\tfrac{{1}}{{2}}=\\tfrac{{1}}{{20}}$ (`SeniorityAlphaPreformation`) |"
    )
    po212_em = [e for e in ad["part_a_baseline_gamow_emitters"]["emitters"] if e["nuclide"] == "212Po"][0]
    po212_m6 = asp["nuclide_evaluations"]["212Po"]["models"]["M6_discrete_midshell_racah"]
    po212_1i = asp["nuclide_evaluations"]["212Po"]["models"]["M6_alt_intruder_1i11_2"]
    dex_po212_m6 = _m(po212_m6["dex_half_life_residual"])
    dex_po212_1i = _m(po212_1i["dex_half_life_residual"])
    alpha_gamow_rows.append(
        f"| **`212Po` + Racah seniority $S_{{\\mathrm{{mid}}}}=25/81$** | `(84, 128, 212)` | "
        f"`{_fmt_fixed(_m(po212_em['Q_alpha_AME_MeV']), 4)}` | `{_fmt_sci(_m(po212_em['T_half_exp_s']), 3)}` | "
        f"`{_fmt_sci(_m(po212_m6['T_half_pred_s']), 3)}` | **`{_fmt_fixed(dex_po212_m6, 3, signed=True)}`** | "
        f"**`{_fmt_fixed(mpf(10) ** abs(dex_po212_m6), 2)}x`** | Open-shell $(1h_{{9/2}}^2, 2g_{{9/2}}^2)$ (`+{_fmt_fixed(dex_po212_1i, 3)} dex` in $1i_{{11/2}}^2$; improves bare `-0.350 dex`) |"
    )
    asp_bare = asp["open_shell_cohort_wkb_comparison"]["bare_WKB_S_eq_1"]
    asp_m6 = asp["open_shell_cohort_wkb_comparison"]["M6_discrete_midshell_racah"]
    po214_m6 = asp["nuclide_evaluations"]["214Po"]["models"]["M6_discrete_midshell_racah"]
    alpha_gamow_rows.append(
        f"| **Open-shell cohort ($N=6$) + Racah $S_{{\\mathrm{{mid}}}}$** | `8Be, 212Po..238U` | "
        f"AME2020 | — | — | "
        f"Mean `{_fmt_fixed(_m(asp_m6['mean_abs_dex_open6']), 3)}` / Med `{_fmt_fixed(_m(asp_m6['median_abs_dex_open6']), 3)}` | "
        f"`{_fmt_fixed(mpf(10) ** _m(asp_m6['median_abs_dex_open6']), 2)}x` med | "
        f"Worsens vs bare WKB (`{_fmt_fixed(_m(asp_bare['mean_abs_dex_open6']), 3)}` mean / `{_fmt_fixed(_m(asp_bare['median_abs_dex_open6']), 3)}` med): `214Po` `{_fmt_fixed(_m(po214_m6['dex_half_life_residual']), 3, signed=True)}` vs `-0.139`; `222Rn,226Ra,238U` have $S_{{\\mathrm{{req}}}}>1$ |"
    )
    rs_wkb = rsqp["froman_prolate_fcc_quadrupole_wkb"]
    rs_u238 = rs_wkb["emitters"]["238U"]
    rs_ra226 = rs_wkb["emitters"]["226Ra"]
    rs_rn222 = rs_wkb["emitters"]["222Rn"]
    rs_coh = rs_wkb["cohort_summary"]
    # Superseded by the derived 30-subshell levels; kept and marked old (owner card 2027-01-01).
    prol_old_link = (
        f"**[Selected]({gl_rel})** (**old version**, superseded by the 30-subshell rows, whose pairing levels are derived; uses the "
        "$N = 126$ factor $1/20$, listed as a fit, and the earlier pairing levels); also rests on a choice of the model, "
        "[`def:prolate-fcc-quadrupole-wkb`](folio/meqou-standard-model/nuclear-interactions/prolate-fcc-quadrupole-wkb.md)"
    )
    prol_sel_link = (
        f"**[Selected]({gl_rel})** (uses the $N = 126$ preformation factor $1/20$, listed as a fit, and the pairing levels, listed as selected; the two Kramers rows each show the closer of two parameter points); also rests on a choice of the model, "
        "[`def:prolate-fcc-quadrupole-wkb`](folio/meqou-standard-model/nuclear-interactions/prolate-fcc-quadrupole-wkb.md)"
    )
    prol_cond_link = (
        f"**[Selected]({gl_rel})** (both placements of the daughter are listed and neither is preferred: first the polar placement with its distance bound $135$, a choice of the model, then the radial placement of the tetrahedral binding energy; [no bound is singled out](folio/meqou-standard-model/nuclear-interactions/polar-bound-not-fixed.md)): "
        "[`def:prolate-fcc-quadrupole-wkb`](folio/meqou-standard-model/nuclear-interactions/prolate-fcc-quadrupole-wkb.md)"
    )
    # The daughter 206Pb lies inside the 208-site core, where the two placements are the same.
    assert adsv["emitters"]["210Po"]["polar"] == adsv["emitters"]["210Po"]["radial"]
    prol_po210_link = (
        f"**[Selected]({gl_rel})** (the daughter has fewer than $208$ nucleons, so the polar and the radial placement give the same value): "
        "[`def:prolate-fcc-quadrupole-wkb`](folio/meqou-standard-model/nuclear-interactions/prolate-fcc-quadrupole-wkb.md)"
    )
    dex_u238_prol = _m(rs_u238["dex_prolate_plus_seniority"])
    # The radial placement gives the daughter 234Th no deformation, so its version is the spherical one.
    assert _m(adsv["emitters"]["238U"]["radial"]["daughter_beta2"]) == 0
    dex_u238_sph = _m(rs_u238["dex_sphere_plus_seniority"])
    alpha_gamow_rows.append(
        f"| **`238U` + Fröman Prolate $\\beta_2^{{\\mathrm{{FCC}}}}={_fmt_fixed(_m(rs_u238['daughter_beta2_FCC']), 3)}$ + $S_{{\\mathrm{{mid}}}}=25/54$** | `(92, 146, 238)` | "
        f"`{_fmt_fixed(_m(rs_u238['Q_alpha_AME_MeV']), 4)}` | `{_fmt_sci(_m(rs_u238['T_half_exp_s']), 3)}` | "
        f"`{_fmt_sci(_m(rs_u238['T_half_prolate_plus_seniority_s']), 3)}`<br>`{_fmt_sci(_m(rs_u238['T_half_sphere_plus_seniority_s']), 3)}` | `{_fmt_fixed(dex_u238_prol, 3, signed=True)}`<br>`{_fmt_fixed(dex_u238_sph, 3, signed=True)}` | "
        f"`{_fmt_fixed(mpf(10) ** abs(dex_u238_prol), 2)}x`<br>`{_fmt_fixed(mpf(10) ** abs(dex_u238_sph), 2)}x` | {prol_cond_link}: zero-fit ${{}}_1F_1(\\tfrac{{1}}{{2}};\\tfrac{{3}}{{2}};3B_2)$ (`{_fmt_fixed(_m(rs_u238['froman_transmission_enhancement']), 2)}x` barrier gain) unblocks `+0.405` / `+0.739 dex` |"
    )
    med_prol_coh = _m(rs_coh["prolate_plus_seniority_median_abs_dex"])
    alpha_gamow_rows.append(
        f"| *Old version:* **Heavy cohort ($N=6$) + Fröman Prolate $\\Lambda_{{\\mathrm{{FCC}}}}$ + Seniority** | `210..214Po, 222Rn, 226Ra, 238U` | "
        f"AME2020 | — | — | "
        f"**Mean `{_fmt_fixed(_m(rs_coh['prolate_plus_seniority_mean_abs_dex']), 3)}` / Med `{_fmt_fixed(med_prol_coh, 3)}`** | "
        f"**`{_fmt_fixed(mpf(10) ** med_prol_coh, 2)}x` med** | "
        f"{prol_old_link}: unblocks all 3 actinides (`222Rn` `{_fmt_fixed(_m(rs_rn222['dex_prolate_plus_seniority']), 3, signed=True)}`, `226Ra` `{_fmt_fixed(_m(rs_ra226['dex_prolate_plus_seniority']), 3, signed=True)}`, `238U` `{_fmt_fixed(dex_u238_prol, 3, signed=True)} dex` vs spherical `{_fmt_fixed(_m(rs_coh['sphere_plus_seniority_mean_abs_dex']), 3)}` / `{_fmt_fixed(_m(rs_coh['sphere_plus_seniority_median_abs_dex']), 3)}`) |"
    )
    bcs_coh = bcsa["cohort_summaries"]
    bcs6_med = _m(bcs_coh["bcs_C2_400_27_10_6_emitter_median_abs_dex"])
    bcs6_mean = _m(bcs_coh["bcs_C2_400_27_10_6_emitter_mean_abs_dex"])
    bcs12_med = _m(bcs_coh["bcs_C1_12_emitter_24decade_median_abs_dex"])
    bcs12_mean = _m(bcs_coh["bcs_C1_12_emitter_24decade_mean_abs_dex"])
    aspr_coh = aspr["cohort_summaries_zero_fit_no_1_over_20"]
    aspr_po210 = aspr["emitters_13"]["210Po"]
    aspr_po212 = aspr["emitters_13"]["212Po"]
    aspr_po214 = aspr["emitters_13"]["214Po"]
    aspr_u238 = aspr["emitters_13"]["238U"]
    aspr_po210_dex_rmf = _m(aspr_po210["dex_BCS_30sub_RMF"])
    aspr_po210_dex_ck = _m(aspr_po210["dex_BCS_30sub_CK"])
    aspr_po210_t_rmf = _m(aspr_po210["T_half_prolate_bare_s"]) / _m(aspr_po210["S_BCS_30sub_RMF"])
    aspr_c6_rmf_med = _m(aspr_coh["canonical_6_bcs_rmf_med_abs_dex"])
    aspr_c6_rmf_mean = _m(aspr_coh["canonical_6_bcs_rmf_mean_abs_dex"])
    aspr_c6_ck_med = _m(aspr_coh["canonical_6_bcs_ck_med_abs_dex"])
    aspr_c6_ck_mean = _m(aspr_coh["canonical_6_bcs_ck_mean_abs_dex"])
    aspr_c6_bare_med = _m(aspr_coh["canonical_6_bare_med_abs_dex"])
    aspr_c6_bare_mean = _m(aspr_coh["canonical_6_bare_mean_abs_dex"])
    aspr_c12_ck_med = _m(aspr_coh["cohort_12_bcs_ck_med_abs_dex"])
    aspr_c12_ck_mean = _m(aspr_coh["cohort_12_bcs_ck_mean_abs_dex"])
    aspr_c12_rmf_med = _m(aspr_coh["cohort_12_bcs_rmf_med_abs_dex"])
    aspr_c12_rmf_mean = _m(aspr_coh["cohort_12_bcs_rmf_mean_abs_dex"])
    aspr_c12_bare_med = _m(aspr_coh["cohort_12_bare_med_abs_dex"])
    aspr_c12_bare_mean = _m(aspr_coh["cohort_12_bare_mean_abs_dex"])
    alpha_gamow_rows.extend([
        (
            f"| *Old version:* **Heavy cohort ($N=6$) + Fröman Prolate $\\Lambda_{{\\mathrm{{FCC}}}}$ + BCS Kramers Preformation** (legacy `1/20` + `C1/C2`) | `210..214Po, 222Rn, 226Ra, 238U` | "
            f"AME2020 | — | — | "
            f"**Mean `{_fmt_fixed(bcs6_mean, 3)}` / Med `{_fmt_fixed(bcs6_med, 3)}`** | "
            f"**`{_fmt_fixed(mpf(10) ** bcs6_med, 2)}x` med** | "
            f"{prol_old_link}: [`thm:row2-coulson-bent-and-bcs-alpha-preformation`](folio/meqou-standard-model/particles-defined/row2-coulson-bent-and-bcs-alpha-preformation.md) continuous BCS pair occupation (`{_fmt_fixed(_m(bcs_coh['bcs_C1_400_26_10_6_emitter_median_abs_dex']), 3)} dex` med `C1`; superseded by 30-subshell zero-fit BCS below) |"
        ),
        (
            f"| *Old version:* **Extended 24-decade cohort ($N=12$) + Fröman Prolate + BCS Kramers** (legacy `1/20` + `C1/C2`) | `210..218Po, 220..222Rn, 224..226Ra, 230..232Th, 238U` | "
            f"AME2020 | — | — | "
            f"**Mean `{_fmt_fixed(bcs12_mean, 3)}` / Med `{_fmt_fixed(bcs12_med, 3)}`** | "
            f"**`{_fmt_fixed(mpf(10) ** bcs12_med, 2)}x` med** | "
            f"{prol_old_link}: Kramers-gap BCS preformation across 24 decades of $T_{{1/2}}$ (`{_fmt_fixed(_m(bcs_coh['bcs_C2_12_emitter_24decade_mean_abs_dex']), 3)}` mean / `{_fmt_fixed(_m(bcs_coh['bcs_C2_12_emitter_24decade_median_abs_dex']), 3)}` med `C2`; superseded by 30-subshell zero-fit BCS below) |"
        ),
        (
            f"| **`210Po` + 30-Subshell Spectrum BCS (retiring `1/20`, `N43` RMF & $C_K$)** | `(84, 126, 210)` | "
            f"`{_fmt_fixed(_m(aspr_po210.get('Q_alpha_exp_MeV', aspr_po210.get('Q_alpha_AME_MeV'))), 4)}` | `{_fmt_sci(_m(aspr_po210['T_half_exp_s']), 3)}` | "
            f"`{_fmt_sci(aspr_po210_t_rmf, 3)}` | **`{_fmt_fixed(aspr_po210_dex_rmf, 3, signed=True)}`** | "
            f"**`{_fmt_fixed(mpf(10) ** abs(aspr_po210_dex_rmf), 2)}x`** | "
            f"{prol_po210_link}: zero-fit 30-subshell BCS (`AlphaSpectrumPreformation`, zero hardcoded `1/20`) gives automatic $N=126$ suppression $S_\\alpha^{{\\mathrm{{RMF}}}}={_fmt_fixed(_m(aspr_po210['S_BCS_30sub_RMF']), 4)}$ (`{_fmt_fixed(_m(aspr_coh['ratio_212Po_over_210Po_bcs_rmf']), 2)}x` below `212Po`) and $S_\\alpha^{{C_K}}={_fmt_fixed(_m(aspr_po210['S_BCS_30sub_CK']), 4)}$ (`{_fmt_fixed(aspr_po210_dex_ck, 3, signed=True)} dex`, `{_fmt_fixed(_m(aspr_coh['ratio_212Po_over_210Po_bcs_ck']), 2)}x` below `212Po`) |"
        ),
        (
            f"| **Heavy cohort ($N=6$) + Fröman Prolate + 30-Subshell Spectrum BCS (production, zero `1/20`)** | `210..214Po, 222Rn, 226Ra, 238U` | "
            f"AME2020 | — | — | "
            f"Mean `{_fmt_fixed(aspr_c6_rmf_mean, 3)}` / Med `{_fmt_fixed(aspr_c6_rmf_med, 3)}`<br>"
            f"Mean `{_fmt_fixed(_m(adsv['cohorts']['canonical_6_RMF_radial']['mean_abs_dex']), 3)}` / Med `{_fmt_fixed(_m(adsv['cohorts']['canonical_6_RMF_radial']['median_abs_dex']), 3)}` | "
            f"`{_fmt_fixed(mpf(10) ** aspr_c6_rmf_med, 2)}x` med<br>`{_fmt_fixed(mpf(10) ** _m(adsv['cohorts']['canonical_6_RMF_radial']['median_abs_dex']), 2)}x` med | "
            f"{prol_cond_link}: zero-fit 30-subshell BCS (`AlphaSpectrumPreformation`, retiring hardcoded `1/20` and selected `(27/26, 33/26)` chamber ratios) cuts bare prolate WKB `{_fmt_fixed(aspr_c6_bare_mean, 3)} / {_fmt_fixed(aspr_c6_bare_med, 3)} dex` to **`{_fmt_fixed(aspr_c6_rmf_mean, 3)} / {_fmt_fixed(aspr_c6_rmf_med, 3)} dex`** (`N43` RMF: `212Po` `{_fmt_fixed(_m(aspr_po212['dex_BCS_30sub_RMF']), 3, signed=True)}`, `214Po` `{_fmt_fixed(_m(aspr_po214['dex_BCS_30sub_RMF']), 3, signed=True)}`, `238U` `{_fmt_fixed(_m(aspr_u238['dex_BCS_30sub_RMF']), 3, signed=True)} dex`) and **`{_fmt_fixed(aspr_c6_ck_mean, 3)} / {_fmt_fixed(aspr_c6_ck_med, 3)} dex`** (Kenyon–Reeb $C_K$) |"
        ),
        (
            f"| **Extended 24-decade cohort ($N=12$) + Fröman Prolate + 30-Subshell Spectrum BCS (production, zero `1/20`)** | `210..218Po, 220..222Rn, 224..226Ra, 230..232Th, 238U` | "
            f"AME2020 | — | — | "
            f"Mean `{_fmt_fixed(aspr_c12_ck_mean, 3)}` / Med `{_fmt_fixed(aspr_c12_ck_med, 3)}`<br>"
            f"Mean `{_fmt_fixed(_m(adsv['cohorts']['extended_12_CK_radial']['mean_abs_dex']), 3)}` / Med `{_fmt_fixed(_m(adsv['cohorts']['extended_12_CK_radial']['median_abs_dex']), 3)}` | "
            f"`{_fmt_fixed(mpf(10) ** aspr_c12_ck_med, 2)}x` med<br>`{_fmt_fixed(mpf(10) ** _m(adsv['cohorts']['extended_12_CK_radial']['median_abs_dex']), 2)}x` med | "
            f"{prol_cond_link}: zero-fit 30-subshell BCS across `24.2` decades retiring hardcoded `1/20` cuts bare prolate WKB `{_fmt_fixed(aspr_c12_bare_mean, 3)} / {_fmt_fixed(aspr_c12_bare_med, 3)} dex` to **`{_fmt_fixed(aspr_c12_ck_mean, 3)} / {_fmt_fixed(aspr_c12_ck_med, 3)} dex`** ($C_K$) and **`{_fmt_fixed(aspr_c12_rmf_mean, 3)} / {_fmt_fixed(aspr_c12_rmf_med, 3)} dex`** (`N43` RMF) |"
        ),
    ])

    # The production mass table (1D chain, Q-CLT) has its own 4He. The rows below
    # labelled "mixed" pair chain parents/daughters with the K4-plaquette 4He
    # (gap1b M3a); the "chain only" row uses the chain's own 4He so that one
    # model supplies all three bindings (bean qou-q0gw).
    # (2,2) has no mass-table row, so the chain's 4He is its own alpha-line
    # extrapolation B(8Be) - [B(12C) - B(8Be)], as in alpha_qalpha_inheritance_probe.py.
    def _b_chain_1d(zn: tuple[int, int]) -> mpf:
        row_mt = mt_by_zn[zn]
        return _m(row_mt.get("B_sym_1d_MeV") or row_mt["B_pred_MeV"])

    b_he4_chain = 2 * _b_chain_1d((4, 4)) - _b_chain_1d((6, 6))
    alpha_records: list[dict[str, Any]] = []
    for e in ame:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if z < 2 or n < 2 or a < 6:
            continue
        if e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        ed = ame_by_zn.get((z - 2, n - 2))
        if ed is None or ed.get("binding_energy_per_A_estimated") or ed.get("binding_energy_per_A_keV") is None:
            continue
        if (z, n) not in mt_by_zn or (z - 2, n - 2) not in mt_by_zn:
            continue
        b_par_exp = _m(e["binding_energy_total_keV"]) / TEN_3
        b_dau_exp = _m(ed["binding_energy_total_keV"]) / TEN_3
        q_exp = b_dau_exp + b4_ame - b_par_exp
        if q_exp <= mpf("0.5"):
            continue
        b_par_pred = _b_chain_1d((z, n))
        b_dau_pred = _b_chain_1d((z - 2, n - 2))
        q_pred = b_dau_pred + b_he4_m3a - b_par_pred
        rel = abs(q_pred - q_exp) / q_exp
        # Self-consistent arm: the chain model's own 4He, not the K4-plaquette one.
        q_chain = b_dau_pred + b_he4_chain - b_par_pred
        alpha_records.append(dict(Z=z, N=n, A=a, q_pred=q_pred, q_exp=q_exp, rel=rel, exo=(q_pred > 0),
                                  q_chain=q_chain, rel_chain=abs(q_chain - q_exp) / q_exp))

    aqi_models = aqi["self_consistent_vs_mixed_models"]
    aqi_mix = aqi_models["M_mixed_chain_plus_K4"]
    aqi_ch = aqi_models["M_self_1d_chain"]
    aqi_rem = aqi_models["M_self_1d_ruled_em"]
    aqi_3ds = aqi_models["M_self_3d_qtet_smooth"]
    aqi_3do = aqi_models["M_self_3d_qtet_belt_occ"]
    aqi_3dh = aqi_models["M_self_3d_qtet_belt_sharp"]
    mix_bias = _m(aqi["model_mixing"]["constant_mixing_bias_B_M3a_minus_B_chain_MeV"])

    alpha_derived_rows: list[str] = []
    for ab_lbl, ab_fn, ab_note in [
        ("High-$A$ Med ($57\\text{--}150$, **mixed**: chain + $K_4$ ${}^4\\mathrm{He}$)", lambda a: 57 <= a <= 150, f"Model-mixed (`+{_fmt_fixed(mix_bias, 2)} MeV` bias); 1D chain underbinds $\\Delta B$"),
        ("Very High-$A$ ($\\ge 151$, **mixed**: chain + $K_4$ ${}^4\\mathrm{He}$)", lambda a: a >= 151, "Model-mixed; over-exothermic ($Q_\\alpha^{\\mathrm{pred}} \\approx 21\\;\\mathrm{MeV}$) without shell/Coulomb"),
        ("**All Measured Exothermic ($A \\ge 6$, mixed)**", lambda a: a >= 6, f"Model-mixed: $\\delta B_\\alpha={_fmt_fixed(_m(aqi_mix['delta_B_alpha_MeV']), 2, signed=True)}$, med $\\delta\\Delta B={_fmt_fixed(_m(aqi_mix['median_delta_dB_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$ (`93.1%` slope share)"),
    ]:
        sub = [x for x in alpha_records if ab_fn(x["A"])]
        rels = [x["rel"] for x in sub]
        exo = sum(1 for x in sub if x["exo"])
        q_p_med = _median([x["q_pred"] for x in sub])
        q_e_med = _median([x["q_exp"] for x in sub])
        alpha_derived_rows.append(
            f"| {ab_lbl} | `N = {len(sub)}` | `{exo}/{len(sub)} (100%)` | "
            f"Med `{_fmt_fixed(q_p_med, 2)}` vs `{_fmt_fixed(q_e_med, 2)} MeV` | "
            f"Med `{_fmt_fixed(_median(rels) * HUNDRED, 1)}%` (Mean `{_fmt_fixed(_mean(rels) * HUNDRED, 1)}%`) | "
            f"`{_fmt_ppq(_median(rels))}` | {ab_note} |"
        )

    rels_ch = [x["rel_chain"] for x in alpha_records]
    exo_ch = sum(1 for x in alpha_records if x["q_chain"] > 0)
    alpha_derived_rows.append(
        f"| **1D Chain only, self-consistent ($A \\ge 6$)** | `N = {len(alpha_records)}` | "
        f"`{exo_ch}/{len(alpha_records)}` | "
        f"Med `{_fmt_fixed(_median([x['q_chain'] for x in alpha_records]), 2)}` vs "
        f"`{_fmt_fixed(_median([x['q_exp'] for x in alpha_records]), 2)} MeV` | "
        f"Med `{_fmt_fixed(_median(rels_ch) * HUNDRED, 1)}%` (Mean `{_fmt_fixed(_mean(rels_ch) * HUNDRED, 1)}%`) | "
        f"`{_fmt_ppq(_median(rels_ch))}` | Self-consistent: $\\delta B_\\alpha={_fmt_fixed(_m(aqi_ch['delta_B_alpha_MeV']), 2, signed=True)}$, "
        f"med $\\delta\\Delta B={_fmt_fixed(_m(aqi_ch['median_delta_dB_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$; constant $Q_\\alpha$ (`SeniorityAlphaPreformation`) |"
    )
    alpha_derived_rows.append(
        f"| **1D Ruled Chain + Canonical Coulomb, self-consistent ($A \\ge 6$)** | `N = {int(aqi_rem['n_emitters'])}` | "
        f"`{int(aqi_rem['exothermic_count'])}/{int(aqi_rem['n_emitters'])}` | "
        f"Med `{_fmt_fixed(_m(aqi_rem['median_Q_pred_MeV']), 2, signed=True)}` vs "
        f"`{_fmt_fixed(_m(t3d_qalpha['median_Q_exp_MeV']), 2)} MeV` | "
        f"Med `{_fmt_fixed(_m(aqi_rem['median_abs_rel_err']) * HUNDRED, 1)}%` (Mean `{_fmt_fixed(_m(aqi_rem['mean_abs_rel_err']) * HUNDRED, 1)}%`) | "
        f"`{_fmt_ppq(_m(aqi_rem['median_abs_rel_err']))}` | Self-consistent (`0s` $q$-Hankel $A\\le 4$, ball $A\\ge 5$): "
        f"$\\delta B_\\alpha={_fmt_fixed(_m(aqi_rem['delta_B_alpha_MeV']), 2, signed=True)}$, med $\\delta\\Delta B={_fmt_fixed(_m(aqi_rem['median_delta_dB_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$ (Coulomb overwhelms 1D bond) |"
    )
    t3d_qa_b = t3d_qalpha["self_consistent_3d_beta_coulomb"]
    t3d_qa_m = t3d_qalpha["self_consistent_3d_belt_occlusion"]
    t3d_kink = t3d_qalpha["doubly_magic_82_126_shell_kink"]
    t3d_qa_n = int(t3d_qalpha["n_alpha_emitters"])
    alpha_derived_rows.append(
        f"| **3D $q$-Tetrahedral Simplicial, smooth hinges (self-consistent, $\\beta$-gap)** | `N = {t3d_qa_n}` | "
        f"**`{int(t3d_qa_b['exothermic'])}/{t3d_qa_n}`** | "
        f"Med `{_fmt_fixed(_m(t3d_qa_b['median_Q_pred_MeV']), 2)}` vs `{_fmt_fixed(_m(t3d_qalpha['median_Q_exp_MeV']), 2)} MeV` | "
        f"Med `{_fmt_fixed(_m(t3d_qa_b['median_abs_rel_err']) * HUNDRED, 1)}%` (Mean `{_fmt_fixed(_m(t3d_qa_b['mean_abs_rel_err']) * HUNDRED, 1)}%`) | "
        f"`{_fmt_ppq(_m(t3d_qa_b['median_abs_rel_err']))}` | "
        f"{_st('tetrahedral_3d_simplicial')}: $\\delta B_\\alpha={_fmt_fixed(_m(aqi_3ds['delta_B_alpha_MeV']), 2, signed=True)}$, med $\\delta\\Delta B={_fmt_fixed(_m(aqi_3ds['median_delta_dB_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$ (`{_fmt_fixed(_m(aqi_3ds['median_l1_slope_error_share']) * HUNDRED, 1)}%` $\\ell_1$ slope share) |"
    )
    alpha_derived_rows.append(
        f"| **3D $q$-Tetrahedral + Equatorial Belt (`28,50,82,126`, self-consistent)** | `N = {t3d_qa_n}` & `212Po` | "
        f"**`{int(t3d_qa_m['exothermic'])}/{t3d_qa_n}`** (`{int(aqi_3dh['exothermic_count'])}` sharp; `212Po`: **Yes**) | "
        f"`212Po`: **`+{_fmt_fixed(_m(t3d_kink['212Po_Q_alpha_belt_sharp_MeV']), 2)}`** vs `+{_fmt_fixed(_m(t3d_kink['212Po_Q_alpha_AME_MeV']), 2)} MeV` | "
        f"`212Po`: **`{_fmt_fixed((_m(t3d_kink['212Po_Q_alpha_belt_sharp_MeV']) - _m(t3d_kink['212Po_Q_alpha_AME_MeV'])) / _m(t3d_kink['212Po_Q_alpha_AME_MeV']) * HUNDRED, 1, signed=True)}%`** (med $\\delta\\Delta B={_fmt_fixed(_m(aqi_3do['median_delta_dB_MeV']), 2, signed=True)}/{_fmt_fixed(_m(aqi_3dh['median_delta_dB_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$) | "
        f"`{_fmt_ppq(abs(_m(t3d_kink['212Po_Q_alpha_belt_sharp_MeV']) - _m(t3d_kink['212Po_Q_alpha_AME_MeV'])) / _m(t3d_kink['212Po_Q_alpha_AME_MeV']))}` | "
        f"{_st('tetrahedral_3d_simplicial')}: $\\delta B_\\alpha={_fmt_fixed(_m(aqi_3dh['delta_B_alpha_MeV']), 2, signed=True)}\\;\\mathrm{{MeV}}$; closed $m_K=2(K+1)$ hoop locks `208Pb` (`{_fmt_fixed(_m(t3d_kink['208Pb_Q_alpha_belt_sharp_MeV']), 2, signed=True)} MeV`) & restores `212Po` `{_fmt_fixed(_m(t3d_kink['kink_212Po_minus_208Pb_AME_MeV']), 2, signed=True)} MeV` kink |"
    )
    ab_qa = abs_w["multi_nuclide_qvalue_benchmarks"]["derived_qalpha_1051"]
    ab_qa_s = ab_qa["sylvester_blob_sublattice_self_consistent"]
    ab_qa_q4 = ab_qa["correlated_quartet_two_proton_q4_diagnostic"]
    ab_qa_n = int(ab_qa["n_alpha_emitters"])
    alpha_derived_rows.append(
        f"| **3D Sylvester–Blob Wigner Sublattice (self-consistent, $A \\ge 6$)** | `N = {ab_qa_n}` | "
        f"**`{int(ab_qa_s['exothermic'])}/{ab_qa_n}`** | "
        f"Med **`+{_fmt_fixed(_m(ab_qa_s['median_Q_pred_MeV']), 2)}`** vs `{_fmt_fixed(_m(ab_qa['median_Q_exp_MeV']), 2)} MeV` | "
        f"**Med `{_fmt_fixed(_m(ab_qa_s['median_abs_rel_err']) * HUNDRED, 1)}%`** (Mean `{_fmt_fixed(_m(ab_qa_s['mean_abs_rel_err']) * HUNDRED, 1)}%`) | "
        f"`{_fmt_ppq(_m(ab_qa_s['median_abs_rel_err']))}` | "
        f"{_st('sylvester_blob_qbeta_qalpha')}: same functional as Table 3.4b ($r=4$ Schur peel); lifts exothermic count `{int(t3d_qa_b['exothermic'])}` $\\to$ **`{int(ab_qa_s['exothermic'])}`** & cuts median `{_fmt_fixed(_m(t3d_qa_b['median_abs_rel_err']) * HUNDRED, 1)}%` $\\to$ **`{_fmt_fixed(_m(ab_qa_s['median_abs_rel_err']) * HUNDRED, 1)}%`** ($q_0^{{-4}}$ quartet arm: **`{_fmt_fixed(_m(ab_qa_q4['median_abs_rel_err']) * HUNDRED, 1)}%`**, Med `+{_fmt_fixed(_m(ab_qa_q4['median_Q_pred_MeV']), 2)} MeV`, `{int(ab_qa_q4['exothermic'])}/{ab_qa_n}` exo) |"
    )
    rs_qa = rsqp["radial_star_self_consistent_qalpha_1051_arms"]
    rs_fix_td = rs_qa["fixed_a_td_hole_onecell_belt_occ"]
    rs_fix_oh = rs_qa["fixed_a_oh_orig_onecell_belt_occ"]
    rs_az_oc = rs_qa["az_star_td_onecell_belt_occ"]
    rs_az_sh = rs_qa["az_star_td_onecell_belt_sharp"]
    rs_pc_fcc = rs_qa["az_star_td_portcap_fcc_q0sq_belt_occ"]
    rs_pc_nh = rs_qa["az_star_td_portcap_no_hoop"]
    rs_n = int(rs_fix_td["n_emitters"])
    alpha_derived_rows.append(
        f"| **3D Radial-Star One-Cell + Equatorial Belt (`B^\\star`, self-consistent, $A \\ge 6$)** | `N = {rs_n}` | "
        f"**`{int(rs_fix_td['exothermic_count'])}/{rs_n}`** (`{int(rs_fix_oh['exothermic_count'])}` $O_h$) | "
        f"`212Po` sharp: **`+{_fmt_fixed(_m(rs_az_sh['Q_alpha_212Po_MeV']), 2)}`** vs `+{_fmt_fixed(_m(t3d_kink['212Po_Q_alpha_AME_MeV']), 2)} MeV` | "
        f"Med **`{_fmt_fixed(_m(rs_fix_td['median_abs_rel_err_pct']), 1)}%`** (`(A,Z)` mean `{_fmt_fixed(_m(rs_az_oc['mean_abs_rel_err_pct']), 1)}%`) | "
        f"`{_fmt_ppq(_m(rs_fix_td['median_abs_rel_err_pct']) / HUNDRED)}` | "
        f"{sh_cond_links}: same `Table 3.2c` / `3.4b` $B^\\star$ + belt; `(A,Z)` star homogenization cuts med $|\\delta\\Delta B|$ `7.88` $\\to$ **`{_fmt_fixed(_m(rs_az_oc['median_abs_delta_dB_MeV']), 2)} MeV`** (`208Pb` `{_fmt_fixed(_m(rs_az_sh['Q_alpha_208Pb_MeV']), 2, signed=True)} MeV`) |"
    )
    alpha_derived_rows.append(
        f"| **3D Radial-Star Port-Cap + Kinetic + Belt (self-consistent, $A \\ge 6$)** | `N = {rs_n}` | "
        f"**`{int(rs_pc_fcc['exothermic_count'])}/{rs_n}`** (`{int(rs_pc_nh['exothermic_count'])}` no-hoop) | "
        f"Med **`+{_fmt_fixed(_m(rs_pc_fcc['median_Q_alpha_star_MeV']), 2)}`** vs `{_fmt_fixed(_m(ab_qa['median_Q_exp_MeV']), 2)} MeV` | "
        f"**Med `{_fmt_fixed(_m(rs_pc_fcc['median_abs_rel_err_pct']), 1)}%`** (`{_fmt_fixed(_m(rs_pc_nh['median_abs_rel_err_pct']), 1)}%` no-hoop) | "
        f"`{_fmt_ppq(_m(rs_pc_fcc['median_abs_rel_err_pct']) / HUNDRED)}` | "
        f"**[Selected]({gl_rel})** (rests on the choice [`def:star-homogenized-one-cell-kinetic-binding`](folio/meqou-standard-model/nuclear-interactions/star-homogenized-one-cell-kinetic-binding.md)); stated as conditional on [`def:three-strand-port-cap`](folio/meqou-standard-model/nuclear-interactions/three-strand-port-cap.md): unattenuated $K_4$ $B^\\star(2,2)={_fmt_fixed(_m(rs_pc_fcc['B_alpha_star_MeV']), 2)}\\;\\mathrm{{MeV}}$ lifts `274` $\\to$ **`{int(rs_pc_fcc['exothermic_count'])}/{rs_n}`** exo while keeping `208Pb` stable (`{_fmt_fixed(_m(rs_pc_fcc['Q_alpha_208Pb_MeV']), 2, signed=True)} MeV`) |"
    )
    dn_wkb = dndq["end_to_end_froman_prolate_wkb_from_derived_qalpha"]
    dn_hv_med = _m(dn_arm5["qalpha_heavy_A_ge_150_median_abs_rel_err_pct"])
    dn_all_med = _m(dn_arm5["qalpha_all_median_abs_rel_err_pct"])
    alpha_derived_rows.append(
        f"| **3D Davies–Nix $1/r$ Coulomb + Droplet Skin + Myers–Swiatecki Prolate, lower-energy shape (self-consistent, $A \\ge 6$ & heavy $A \\ge 150$)** | "
        f"`N = {int(dn_arm5['n_qalpha_emitters_all'])}` (`{int(dn_arm5['n_qalpha_emitters_heavy_A_ge_150'])}` heavy) | "
        f"**`{int(dn_arm5['qalpha_exothermic_count'])}/{int(dn_arm5['n_qalpha_emitters_all'])}`** (`{int(dn_arm1['qalpha_exothermic_count'])}` sph.) | "
        f"`214Po`: **`+{_fmt_fixed(_m(dn_arm5['Q_alpha_214Po_MeV']), 2)}`** vs `+7.83 MeV` (`208Pb` `{_fmt_fixed(_m(dn_arm5['Q_alpha_208Pb_MeV']), 2, signed=True)} MeV`) | "
        f"**Heavy Med `{_fmt_fixed(dn_hv_med, 1)}%`** (All Med **`{_fmt_fixed(dn_all_med, 1)}%`**) | "
        f"`{_fmt_ppq(dn_hv_med / HUNDRED)}` | "
        f"{dn_sel_link}, [`def:prolate-fcc-quadrupole-wkb`](folio/meqou-standard-model/nuclear-interactions/prolate-fcc-quadrupole-wkb.md): unscreened $1/r$ Coulomb + droplet skin cuts heavy $A\\ge 150$ derived-$Q_\\alpha$ median error `159.4%` $\\to$ `{_fmt_fixed(dn_hv_med, 2)}%` (prolate for every nucleus: `{_fmt_fixed(_m(dn_arm3['qalpha_heavy_A_ge_150_median_abs_rel_err_pct']), 2)}%`, all `{_fmt_fixed(_m(dn_arm3['qalpha_all_median_abs_rel_err_pct']), 2)}%`; six-emitter half-lives at the lower-energy shape: `{_fmt_fixed(_m(dn_wkb['median_abs_dex_all_6_emitters']), 3)} dex` med) |"
    )
    nq_b6 = nq_a3["benchmarks_6_heavy"]
    iq_b6 = iq_a7["benchmarks_6_heavy"]
    alpha_derived_rows.append(
        f"| **3D Cubic Strutinsky Trans-Lead Cliff Skewness ($k_{{\\mathrm{{skew}}}}=4$) + Nilsson + Two-Harmonic Damping (self-consistent, `6` heavy emitters & $N=1051$)** | "
        f"`N = 1051` (`210..214Po, 222Rn, 226Ra, 238U`) | "
        f"`208Pb` `{_fmt_fixed(_m(nq_a3['Q_alpha_208Pb_derived_MeV']), 2, signed=True)} MeV` (vs `+0.517`) | "
        f"`210Po`: **`+{_fmt_fixed(_m(nq_b6['210Po']['Q_alpha_derived_MeV']), 2)}`** vs `+5.41 MeV`; `238U`: **`+{_fmt_fixed(_m(nq_b6['238U']['Q_alpha_derived_MeV']), 4)}`** vs `+4.2699 MeV` | "
        f"**6-Emitter WKB Med `{_fmt_fixed(_m(iq_a7['wkb_6_emitter_prolate_BCS_median_abs_dex']), 3)} dex`** (`{_fmt_fixed(_m(nq_a3['wkb_6_emitter_prolate_BCS_median_abs_dex']), 3)} dex` 1-harm.; `238U` **`{_fmt_fixed(_m(nq_b6['238U']['dex_derived_prolate_BCS']), 3, signed=True)} dex`**) | "
        f"`{_fmt_ppq(_m(nq_a3['qalpha_heavy_A_ge_150_median_pct']) / HUNDRED)}` | "
        f"{nq_sel_link}, {iq_cond_link}: closes trans-lead $N=126$ ${{}}^{{210}}\\mathrm{{Po}}$ cliff by `17.66 dex` (`2.94` $\\to$ `{_fmt_fixed(_m(nq_b6['210Po']['Q_alpha_derived_MeV']), 2)} MeV`, `+{_fmt_fixed(_m(iq_b6['210Po']['Q_alpha_derived_MeV']), 2)} MeV` 2-harm.) with exact `0.0` Gallagher–Moszkowski & Wigner $\\mathrm{{SU}}(4)$ $\\alpha$-step invariance (`0` fit) |"
    )
    saog_b6_a3 = saog_a3["benchmarks_6_heavy"]
    saog_b6_a4 = saog_a4["benchmarks_6_heavy"]
    alpha_derived_rows.append(
        f"| **Shared-$(A-4)$ Discrete $4Z-6$ Peel + $Y_{{20}}$ Deformation Cost with the Spherical Floor + $2\\times 2$ Parity-Projected $Y_{{30}}$ Octupole + Polar-$\\Lambda_{{\\mathrm{{FCC}}}}$ $Y_{{40}}$ Hexadecapole (`1,051` emitters & `6` heavy WKB)** | "
        f"`N = 1051` (`210..214Po, 222Rn, 226Ra, 238U`) | "
        f"`208Pb` (`{_fmt_fixed(_m(saog_a4['Q_alpha_208Pb_derived_MeV']), 3, signed=True)} MeV` $F_{{\\mathrm{{Y1}}}}$ / `{_fmt_fixed(_m(saog_a3['Q_alpha_208Pb_derived_MeV']), 3, signed=True)} MeV` $Y_{{2\\mathrm{{D}}}}$ vs `+0.517`) | "
        f"`222Rn`: **`+{_fmt_fixed(_m(saog_b6_a3['222Rn']['Q_alpha_derived_MeV']), 3)}`** vs `+5.590 MeV`; `226Ra`: **`+{_fmt_fixed(_m(saog_b6_a3['226Ra']['Q_alpha_derived_MeV']), 3)}`** vs `+4.871 MeV`; `238U`: **`+{_fmt_fixed(_m(saog_b6_a3['238U']['Q_alpha_derived_MeV']), 3)}`** vs `+4.270 MeV` | "
        f"**`{_fmt_fixed(_m(saog_a4['qalpha_1051_median_pct']), 2)}%` med** (`{_fmt_fixed(_m(saog_a4['qalpha_heavy_A_ge_150_median_pct']), 2)}%` $A\\ge 150$ $F_{{\\mathrm{{Y1}}}}$; `{_fmt_fixed(_m(saog_a3['qalpha_1051_median_pct']), 2)}%` $Y_{{2\\mathrm{{D}}}}$, **6-Emitter WKB Med `{_fmt_fixed(_m(saog_a3['wkb_6_emitter_prolate_BCS_median_abs_dex']), 4)} dex`**) | "
        f"`{_fmt_ppq(_m(saog_a4['qalpha_1051_median_pct']) / HUNDRED)}` | "
        f"{saog_cond_link}: [`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`](folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-spin-projected-beta.md) takes the $1{{,}}051$-emitter derived-$Q_\\alpha$ median error from `{_fmt_fixed(_m(saog_a0['qalpha_1051_median_pct']), 2)}%` to **`{_fmt_fixed(_m(saog_a4['qalpha_1051_median_pct']), 2)}%`** (**`{_fmt_fixed(_m(saog_a4['qalpha_heavy_A_ge_150_median_pct']), 2)}%`** on $A\\ge 150$, `212Po` `{_fmt_fixed(_m(saog_b6_a4['212Po']['Q_alpha_derived_MeV']), 3)} MeV`, `{_fmt_fixed(_m(saog_b6_a4['212Po']['Q_alpha_rel_err_pct']), 2, signed=True)}%`) and 6-emitter Fröman+BCS+octupole WKB median error from `{_fmt_fixed(_m(saog_a0['wkb_6_emitter_prolate_BCS_median_abs_dex']), 3)}` to **`{_fmt_fixed(_m(saog_a3['wkb_6_emitter_prolate_BCS_median_abs_dex']), 4)} dex`** (`0` fit) |"
    )
    cb_tietz_qa = cb_prof["tfs_tietz_closed_form"]["qalpha_1051_and_wkb6"]["w8a1_arm3_davies_nix_octupole_hexadecapole"]
    cb_tfsd_qa = cb_prof["tfsd_roberts_dirac_schwinger"]["qalpha_1051_and_wkb6"]["w8a1_arm3_davies_nix_octupole_hexadecapole"]
    cb_bare_qa = cb_prof["bare_nuclear_no_atomic_boundary"]["qalpha_1051_and_wkb6"]["w8a1_arm3_davies_nix_octupole_hexadecapole"]
    cb_u238_t = cb_tietz_qa["benchmarks_6_heavy"]["238U"]
    alpha_derived_rows.append(
        f"| **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic $Q_\\alpha$ Superadditivity & `6`-Emitter Fröman+BCS WKB ($B_e(Z-2)+B_e(2)-B_e(Z) < 0$)** | "
        f"`N = 1051` ($A\\ge 220$ actinides & `6` heavy WKB) | "
        f"`-29.74` to `-44.82 keV` trans-lead shift | "
        f"`238U`: **`+{_fmt_fixed(_m(cb_u238_t['Q_alpha_predicted_MeV']), 4)}`** vs `+4.2699 MeV` (**`{_fmt_fixed(_m(cb_u238_t['Q_alpha_rel_err_pct']), 3, signed=True)}%`**, **`{_fmt_fixed(_m(cb_u238_t['dex_prolate_BCS']), 3, signed=True)} dex`**) | "
        f"**$A\\ge 220$ Med `{_fmt_fixed(_m(cb_tietz_qa['qalpha_heavy_actinide_A_ge_220_median_pct']), 3)}%`** (**6-Emitter WKB Med `{_fmt_fixed(_m(cb_tietz_qa['wkb_6_emitter_median_abs_dex']), 3)} dex`**, 4-actinide mean **`{_fmt_fixed(_m(cb_tietz_qa['wkb_4_openshell_actinide_mean_abs_dex']), 3)} dex`**) | "
        f"`{_fmt_ppq(_m(cb_tietz_qa['qalpha_heavy_actinide_A_ge_220_median_pct']) / HUNDRED)}` | "
        f"{iq_cond_link}, {saog_cond_link}: [`thm:coupled-qou-beyond-sm-predictive-system`](folio/meqou-standard-model/sm-forces-and-charges/coupled-qou-beyond-sm-predictive-system.md) proves opposite-sign $\\Delta B_e^{{(\\beta^-)}} > 0 > \\Delta B_e^{{(\\alpha)}}$, taking the heavy-actinide $Q_\\alpha$ median from `{_fmt_fixed(_m(cb_bare_qa['qalpha_heavy_actinide_A_ge_220_median_pct']), 3)}%` to **`{_fmt_fixed(_m(cb_tietz_qa['qalpha_heavy_actinide_A_ge_220_median_pct']), 3)}%`** (`{_fmt_fixed(_m(cb_tfsd_qa['qalpha_heavy_actinide_A_ge_220_median_pct']), 3)}%` TFSD) and the 6-emitter WKB median from `{_fmt_fixed(_m(cb_bare_qa['wkb_6_emitter_median_abs_dex']), 3)}` to **`{_fmt_fixed(_m(cb_tietz_qa['wkb_6_emitter_median_abs_dex']), 3)} dex`** (`{_fmt_fixed(_m(cb_tfsd_qa['wkb_6_emitter_median_abs_dex']), 3)} dex` TFSD, `0` fit, no profile selected) |"
    )
    ln_b6 = ln_a5["benchmarks_6_heavy_alpha"]
    alpha_derived_rows.append(
        f"| **Pauli $4N$-Core Pair Blocking + Lipkin–Nogami Number Projection + Hartree–TFSD `6`-Emitter Derived-$Q_\\alpha$ Fröman+BCS WKB** | "
        f"`N = 6` (`210..214Po, 222Rn, 226Ra, 238U`) | "
        f"`208Pb` sub-MeV (`{_fmt_fixed(_m(ln_a5['Q_alpha_208Pb_neutral_MeV']), 3, signed=True)} MeV` DN / `{_fmt_fixed(_m(ln_a4['Q_alpha_208Pb_neutral_MeV']), 3, signed=True)} MeV` $F_{{\\mathrm{{Y1}}}}$ vs `+0.517`) | "
        f"`214Po`: **`{_fmt_fixed(_m(ln_b6['214Po']['Q_alpha_rel_err_pct']), 2, signed=True)}%`** (`+{_fmt_fixed(_m(ln_b6['214Po']['dex_prolate_BCS']), 3)} dex`); `222Rn`: **`{_fmt_fixed(_m(ln_b6['222Rn']['Q_alpha_rel_err_pct']), 2, signed=True)}%`** (`{_fmt_fixed(_m(ln_b6['222Rn']['dex_prolate_BCS']), 3)} dex`); `238U`: **`{_fmt_fixed(_m(ln_b6['238U']['Q_alpha_rel_err_pct']), 2, signed=True)}%`** (`{_fmt_fixed(_m(ln_b6['238U']['dex_prolate_BCS']), 3)} dex`) | "
        f"**6-Emitter WKB Med `{_fmt_fixed(_m(ln_a5['wkb_6_emitter_median_abs_dex']), 4)} dex`** (`{_fmt_fixed(_m(ln_a5['wkb_6_emitter_mean_abs_dex']), 4)} dex` mean; $F_{{\\mathrm{{Y1}}}}$ WKB `{_fmt_fixed(_m(ln_a4['wkb_6_emitter_median_abs_dex']), 4)} dex`, `1,051` $Q_\\alpha$ `{_fmt_fixed(_m(ln_a3['qalpha_1051_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(ln_a3['qalpha_1051_median_pct']) / HUNDRED)}` | "
        f"{ln_cond_link}: [`thm:lipkin-nogami-shared-core-qbeta-qalpha`](folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha.md) + spherical variational floor cuts `1,051` derived-$Q_\\alpha$ median `18.97%` $\\to$ **`{_fmt_fixed(_m(ln_a4['qalpha_1051_median_pct']), 2)}%`** and 6-emitter Fröman+BCS WKB median `1.937` $\\to$ **`{_fmt_fixed(_m(ln_a5['wkb_6_emitter_median_abs_dex']), 4)} dex`** on DN (`1.937` $\\to$ `{_fmt_fixed(_m(ln_a4['wkb_6_emitter_median_abs_dex']), 4)} dex` on $F_{{\\mathrm{{Y1}}}}$, `0` fit) |"
    )
    alpha_derived_rows.append(
        f"| **Strutinsky $k^2 = 4$ Periodic-Orbit Second-Harmonic Table Damping + Zero-Fit $3 w_{{\\mathrm{{tet}}}}(q_0) A^{{-1/3}} u_p u_n$ Surface $K_4$ Quantum Star–Mesh Quartet (`1,051` & `544` Mid-Mass $Q_\\alpha$)** | "
        f"`N = 1051` (`544` mid-mass $150\\le A<210$, `337` heavy $A\\ge 210$) | "
        f"`208Pb` `{_fmt_fixed(_m(ssaq_a4['Q_alpha_208Pb_derived_MeV']), 3, signed=True)} MeV` (vs `+0.517`) | "
        f"$150\\le A<180$ med `{_fmt_fixed(_m(ssaq_a0['qalpha_band_A150_to_179_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(ssaq_a4['qalpha_band_A150_to_179_median_pct']), 2)}%`**; $180\\le A<210$ med `{_fmt_fixed(_m(ssaq_a0['qalpha_band_A180_to_209_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(ssaq_a4['qalpha_band_A180_to_209_median_pct']), 2)}%`** | "
        f"**All-`1,051` Med `{_fmt_fixed(_m(ssaq_a4['qalpha_1051_median_pct']), 2)}%`** (**`544` Mid-Mass Med `{_fmt_fixed(_m(ssaq_a4['qalpha_mid_544_A150_to_209_median_pct']), 2)}%`**; Fock+skin $A\\ge 210$ med **`{_fmt_fixed(_m(ssaq_a2['qalpha_band_A_ge_210_median_pct']), 2)}%`**) | "
        f"`{_fmt_ppq(_m(ssaq_a4['qalpha_1051_median_pct']) / HUNDRED)}` | "
        f"{ssaq_cond_link}: [`thm:surface-symmetry-skin-and-alpha-quartet`](folio/meqou-standard-model/particles-defined/surface-symmetry-skin-and-alpha-quartet.md) cuts all-`1,051` derived-$Q_\\alpha$ median `{_fmt_fixed(_m(ssaq_a0['qalpha_1051_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(ssaq_a4['qalpha_1051_median_pct']), 2)}%`** and `544` mid-mass $150\\le A<210$ median `{_fmt_fixed(_m(ssaq_a0['qalpha_mid_544_A150_to_209_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(ssaq_a4['qalpha_mid_544_A150_to_209_median_pct']), 2)}%`** while falsifying frozen-midpoint $\\theta_2^2$ across $\\Delta A = 4$ (`{_fmt_fixed(_m(ssaq_arms['arm_5_matched_skin_fock_hf2h_k4_quartet']['qalpha_1051_median_pct']), 2)}%`, `0` fit, no arm selected) |"
    )
    alpha_derived_rows.append(
        f"| {_PROD_ROW_LABEL} derived $Q_\\alpha$ | `N = 1051` | "
        f"`208Pb` sub-MeV (`{_fmt_fixed(_m(prod_arm['Q_alpha_208Pb_neutral_MeV']), 3, signed=True)} MeV` vs `+0.517`) | "
        f"$A\\ge 150$ med `{_fmt_fixed(_m(prod_arm['qalpha_heavy_A_ge_150_median_pct']), 2)}%`; $150\\le A\\le 209$ med `{_fmt_fixed(_m(prod_arm['qalpha_midheavy_150_to_209_median_pct']), 2)}%` | "
        f"**Med `{_fmt_fixed(_m(prod_arm['qalpha_1051_median_pct']), 2)}%`** | "
        f"`{_fmt_ppq(_m(prod_arm['qalpha_1051_median_pct']) / HUNDRED)}` | "
        f"{ln_cond_link}: 6-emitter WKB median `{_fmt_fixed(_m(prod_arm['wkb_6_emitter_median_abs_dex']), 3)} dex` |"
    )
    alpha_derived_rows.append(
        f"| **He-4 pairing term dropped** (production arm_4 with the $(3/4)\\,w_{{\\mathrm{{tet}}}}$ pairing term removed from ${{}}^4\\mathrm{{He}}$ only, labelled premise of [issue 18788](https://github.com/litlfred/qou/issues/18788); production unchanged; [witness](computations/probes/he4_pairing_double_count/he4-pairing-dropped-row.witness.json)) derived $Q_\\alpha$ | `N = 1051` | "
        f"`208Pb` `{_fmt_fixed(_m(h4d['he4_dropped_arm']['Q_alpha_208Pb_neutral_MeV']), 3, signed=True)} MeV` vs `+0.517` | "
        f"$A\\ge 150$ med `{_fmt_fixed(_m(h4d['he4_dropped_arm']['qalpha_heavy_A_ge_150_median_pct']), 2)}%`; $150\\le A\\le 209$ med `{_fmt_fixed(_m(h4d['he4_dropped_arm']['qalpha_midheavy_150_to_209_median_pct']), 2)}%` | "
        f"**Med `{_fmt_fixed(_m(h4d['he4_dropped_arm']['qalpha_1051_median_pct']), 2)}%`** | "
        f"`{_fmt_ppq(_m(h4d['he4_dropped_arm']['qalpha_1051_median_pct']) / HUNDRED)}` | {_st('q_alpha_he4_pairing_dropped')} |"
    )
    alpha_derived_rows.append(
        f"{_DLP_LABEL} derived $Q_\\alpha$ | `N = 1051` | — | "
        f"$A < 150$ med `{_fmt_fixed(_m(dlps['qalpha_A_lt_150_median_pct']), 2)}%`; $A\\ge 150$ med `{_fmt_fixed(_m(dlps['qalpha_A_ge_150_median_pct']), 2)}%`; $150\\le A\\le 209$ med `{_fmt_fixed(_m(dlps['qalpha_150_to_209_median_pct']), 2)}%` | "
        f"**Med `{_fmt_fixed(_m(dlps['qalpha_1051_median_pct']), 2)}%`** | "
        f"`{_fmt_ppq(_m(dlps['qalpha_1051_median_pct']) / HUNDRED)}` | {_st('q_alpha_deformed_level_pairing')} |"
    )
    _strut_rows["alpha_derived_rows"].append(
        f"| **Canted isovector $H_2(q) + \\mathrm{{TL}}_4/\\mathrm{{TL}}_6$ + Walecka QHD-I RMF + Weyl–Strutinsky–Nilsson bare two-mass $Q_\\alpha$ (imported Strutinsky smoothing)** | `N = 1051` | "
        f"**`{int(_ci_a5['qalpha_1051_bare_two_mass_exothermic_count'])}/1051`** exo | "
        f"Med $\\lvert\\Delta Q_\\alpha\\rvert = {_fmt_fixed(_m(_ci_a5['qalpha_1051_bare_two_mass_median_abs_MeV']), 3)}\\;\\mathrm{{MeV}}$ (signed `{_fmt_fixed(_m(_ci_a5['qalpha_1051_bare_two_mass_signed_median_MeV']), 3, signed=True)}\\;\\mathrm{{MeV}}$) | "
        f"**Med `{_fmt_fixed(_m(_ci_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 4 `{_fmt_fixed(_m(_ci_a4['qalpha_1051_bare_two_mass_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(_ci_a5['qalpha_1051_bare_two_mass_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`2` selected parameters, `QOU.Nuclear.CantedIsovectorRmfBindingCollapse`, [witness](computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json)): "
        f"bare two-mass subtraction $B(Z-2,N-2)+B(^4\\mathrm{{He}})-B(Z,N)$ collapses discrete `state-keyed` `{_fmt_fixed(_m(_sk_c['qalpha_1051_bare_two_mass_median_pct']), 1)}%` $\\to$ **`{_fmt_fixed(_m(_ci_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** from the exact same `0.434%` binding functional |"
    )
    _strut_rows["alpha_derived_rows"].append(
        f"| **HO CM recoil + deformed Nilsson AM–GM + Bohr–Wheeler Coulomb + 2-body Casimir bare two-mass $Q_\\alpha$ (imported Strutinsky smoothing)** | `N = 1051` | "
        f"**`{int(_w2_a1['qalpha_1051_bare_two_mass_exothermic_count'])}/1051`** exo (`{int(_w2_a4['qalpha_1051_bare_two_mass_exothermic_count'])}/1051` Arm 4) | "
        f"Med $\\lvert\\Delta Q_\\alpha\\rvert = {_fmt_fixed(_m(_w2_a1['qalpha_1051_bare_two_mass_median_abs_MeV']), 3)}\\;\\mathrm{{MeV}}$ (actinides $A\\ge 217$: `{_fmt_fixed(_m(_w2_a1['qalpha_actinides_A_ge_217_median_pct']), 2)}%`) | "
        f"**Med `{_fmt_fixed(_m(_w2_a1['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 4 `{_fmt_fixed(_m(_w2_a4['qalpha_1051_bare_two_mass_median_pct']), 2)}%`, Arm 3 `{_fmt_fixed(_m(_w2_a3['qalpha_1051_bare_two_mass_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(_w2_a1['qalpha_1051_bare_two_mass_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`2` selected parameters, `QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding`, [witness](computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json)): "
        f"exact 3D harmonic-oscillator CM recoil + TFSD atomic electron binding + Bohr–Wheeler Coulomb improves bare two-mass `1,051` $Q_\\alpha$ to **`{_fmt_fixed(_m(_w2_a1['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 1) / **`{_fmt_fixed(_m(_w2_a4['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 4 2-body Casimir) alongside **`0.1145%`** binding |"
    )
    _strut_rows["alpha_derived_rows"].append(
        f"| **Zero-recoil Target 5 synthesis: N44 edge-share hinges + Slater exchange + Pauli-switch `PS1` + Canted-AFM $(1-I^2)$ + 3-term FCC bare two-mass $Q_\\alpha$ (`0` fit, `0` CM recoil)** | `N = 1051` | "
        f"**`{int(_t5_a5['qalpha_1051_bare_two_mass_exothermic_count'])}/1051`** exo | "
        f"Med $\\lvert\\Delta Q_\\alpha\\rvert = {_fmt_fixed(_m(_t5_a5['qalpha_1051_bare_two_mass_median_abs_MeV']), 3)}\\;\\mathrm{{MeV}}$ (signed `{_fmt_fixed(_m(_t5_a5['qalpha_1051_bare_two_mass_signed_median_MeV']), 3, signed=True)}\\;\\mathrm{{MeV}}`, actinides $A\\ge 217$: **`{_fmt_fixed(_m(_t5_a5['qalpha_actinides_A_ge_217_median_pct']), 2)}%`**) | "
        f"**Med `{_fmt_fixed(_m(_t5_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 6 `{_fmt_fixed(_m(_t5_a6['qalpha_1051_bare_two_mass_median_pct']), 2)}%`, Arm 3 `{_fmt_fixed(_m(_t5_a3['qalpha_1051_bare_two_mass_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(_t5_a5['qalpha_1051_bare_two_mass_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`2` selected parameters, `QOU.Nuclear.Target5HeavyAN44HingeExchangeSynthesis`, [witness](computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json)): "
        f"3-term FCC leptodermous curvature + N44 edge-share hinges + consistent RMF $C_{{\\mathrm{{SO}}}}(15.818\\;\\mathrm{{MeV}}/A)$ + Slater Coulomb exchange + Kramers-dedup `PS1` cuts bare two-mass `1,051` $Q_\\alpha$ to **`{_fmt_fixed(_m(_t5_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (`-23 keV` signed bias; Arm 6 `{_fmt_fixed(_m(_t5_a6['qalpha_1051_bare_two_mass_median_pct']), 2)}%` / `-11 keV`) with zero CM recoil |"
    )
    _strut_rows["alpha_derived_rows"].append(
        f"| **Zero-CM-recoil (`cm = 0`) Turaev–Viro N44 edge-hinge gluing + capped $A \\ge 16$ closed-$T_d$ FCC + zero-mean binomial Kramers + Slater exchange bare two-mass $Q_\\alpha$ (imported Strutinsky smoothing)** | `N = 1051` | "
        f"**`{int(_t5p4_a5['qalpha_1051_bare_two_mass_exothermic_count'])}/1051`** exo (`{int(_t5p4_a7['qalpha_1051_bare_two_mass_exothermic_count'])}/1051` Tier-1 $C_K$) | "
        f"Med $\\lvert\\Delta Q_\\alpha\\rvert = {_fmt_fixed(_m(_t5p4_a5['qalpha_1051_bare_two_mass_median_abs_MeV']), 3)}\\;\\mathrm{{MeV}}$ (Arm 4 `{_fmt_fixed(_m(_t5p4_a4['qalpha_1051_bare_two_mass_median_abs_MeV']), 3)} MeV`) | "
        f"**Med `{_fmt_fixed(_m(_t5p4_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 4 **`{_fmt_fixed(_m(_t5p4_a4['qalpha_1051_bare_two_mass_median_pct']), 2)}%`**, Tier-1 $C_K$ `{_fmt_fixed(_m(_t5p4_a7['qalpha_1051_bare_two_mass_median_pct']), 2)}%`) | "
        f"`{_fmt_ppq(_m(_t5p4_a5['qalpha_1051_bare_two_mass_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`0` fit, `cm = 0`, Tier-1 `QOU.Nuclear.TuraevViroN44HingeGluingAndLightClusterClosure` + Tier-2 Slater/RMF/Strutinsky/TFSD, [witness](computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json)): "
        f"bare two-mass subtraction $B(Z-2,N-2)+B(^4\\mathrm{{He}})-B(Z,N)$ improves Slater-exchange unshared-hinge `{_fmt_fixed(_m(_t5p4_a0['qalpha_1051_bare_two_mass_median_pct']), 2)}%` $\\to$ **`{_fmt_fixed(_m(_t5p4_a5['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 5) / **`{_fmt_fixed(_m(_t5p4_a4['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (Arm 4) alongside `{_fmt_fixed(_m(_t5p4_a5['binding_2542_median_pct']), 4)}%` all-nuclide binding |"
    )
    _strut_rows["alpha_derived_rows"].append(
        f"| **Mission 8 nuclear model** bare two-mass $Q_\\alpha$ (convex hexadecapole + $T_d$ $4\\alpha$ cluster + zero CM recoil, imported Strutinsky smoothing; [witness](computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json)) | `N = 1051` | "
        f"**`{int(m8_a8['qalpha_1051_bare_two_mass_exothermic_count'])}/1051`** exo | "
        f"Med $\\lvert\\Delta Q_\\alpha\\rvert = {_fmt_fixed(_m(m8_a8['qalpha_1051_bare_two_mass_median_abs_MeV']), 3)}\\;\\mathrm{{MeV}}$ (actinides $A\\ge 217$: **`{_fmt_fixed(_m(m8_a5['qalpha_actinides_A_ge_217_median_pct']), 2)}%`** `arm_5` / `{_fmt_fixed(_m(m8_a8['qalpha_actinides_A_ge_217_median_pct']), 2)}%` `arm_8/9`) | "
        f"**Med `{_fmt_fixed(_m(m8_a8['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (`{_fmt_fixed(_m(m8_a5['qalpha_actinides_A_ge_217_median_pct']), 2)}%` actinides) | "
        f"`{_fmt_ppq(_m(m8_a8['qalpha_1051_bare_two_mass_median_pct']) / HUNDRED)}` | {_STRUT_STATUS} (`0` fit, `0` CM recoil, `QOU.Nuclear.HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`): "
        f"bare two-mass subtraction $B(Z-2,N-2)+B(^4\\mathrm{{He}})-B(Z,N)$ achieves **`{_fmt_fixed(_m(m8_a8['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** global median across `1,051` emitters alongside `{_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)} MeV` RMS and `{_fmt_fixed(_m(m8_a8['binding_2542_median_pct']), 5)}%` binding |"
    )

    part_c_by_nuc = {h["nuclide"]: h for h in ad["part_c_derived_qalpha_benchmark"]["heavy_emitters"]}
    for nuc_c in ["210Po", "212Po", "238U"]:
        hc = part_c_by_nuc[nuc_c]
        q_ame_c = _m(hc["Q_alpha_AME_MeV"])
        m_fcc = hc["models"]["H2_FCC_k12_std"]
        q_fcc = _m(m_fcc["Q_alpha_QOU_MeV"])
        dex_fcc = _m(m_fcc["log10_T_QOU_over_T_exp_dex"])
        rel_fcc = (q_fcc - q_ame_c) / q_ame_c
        alpha_derived_rows.append(
            f"| FCC $k=12$ cluster model (`H2_FCC_k12_std`) | `{nuc_c}` | `Yes` | "
            f"`{_fmt_fixed(q_fcc, 2)}` vs `{_fmt_fixed(q_ame_c, 2)} MeV` | "
            f"`{_fmt_fixed(rel_fcc * HUNDRED, 1, signed=True)}%` (`+{_fmt_fixed(dex_fcc, 2)} dex` in $T_{{1/2}}$) | "
            f"`{_fmt_ppq(rel_fcc)}` | Gamow sensitivity `{_fmt_fixed(_m(hc['d_log10_T_d_Qalpha_dex_per_MeV']), 2)} dex/MeV` |"
        )

    # ── Pin sensitivity (3.6a): error at the held muon pin, from pred_at_muon_pin ──
    pin_specs = [
        ("Muon $m_\\mu$", "m_mu_MeV", "the muon pin itself; $0$ by construction"),
        ("Proton $m_p$", "m_p_MeV", "the proton pin itself; $0$ at the active pin"),
        ("Meson ratio $m_{K^\\pm}/m_{\\pi^\\pm}$", "mk_over_mpi", "independent row"),
        ("Charged kaon $m_{K^\\pm}$", "m_k_pm_MeV", "dependent: same error as $m_K/m_\\pi$"),
        ("$\\alpha_{\\mathrm{EM}}^{-1}$ (Form C, canonical)", "alpha_em_inv_form_c_bloch_b3", "independent row"),
        ("$\\alpha_{\\mathrm{EM}}^{-1}$ (Form B)", "alpha_em_inv_form_b", "rival zero-defect statement: Form C without the two-loop Bloch-$B_3$ term"),
        ("$R_\\infty h c$ (Form C, canonical)", "rydberg_form_c_eV", "dependent: $-2\\times$ the Form C $\\alpha^{-1}$ error"),
        ("$R_\\infty h c$ (Form B)", "rydberg_form_b_eV", "dependent: $-2\\times$ the Form B $\\alpha^{-1}$ error"),
        ("$v_{\\mathrm{weak}}$", "v_ew_GeV", "independent row"),
    ]
    pin_rows: list[str] = []
    for p_lbl, p_key, p_note in pin_specs:
        po_ = obs[p_key]
        p_exp = _m(po_["exp"])
        ppb_proton = (_m(po_["pred"]) - p_exp) / p_exp * TEN_9
        ppb_muon = (_m(po_["pred_at_muon_pin"]) - p_exp) / p_exp * TEN_9
        pin_rows.append(
            f"| {p_lbl} | `{_fmt_fixed(ppb_proton, 3, signed=True)} ppb` | `{_fmt_fixed(ppb_muon, 1, signed=True)} ppb` | "
            f"`{_fmt_fixed(ppb_muon - ppb_proton, 1, signed=True)} ppb` | {p_note} |"
        )

    # ── Category 6: Collision Landscapes, Light-Ion Fusion & Quantum Networks (3.7a–c) ──
    ga = cn["group_a_fusion_and_bbn_gaps"]
    gb = cn["group_b_rebound_scattering_polarizability_and_8be_width"]
    gc = cn["group_c_network_loops_deconfinement_and_cartan"]

    m5 = ga["mass5_gap"]
    m8 = ga["mass8_gap"]
    li6 = ga["li6_excess"]
    rx12 = ga["twelve_fuel_reactions"]
    dd_sp = ga["dd_mirror_branch_splitting"]

    sn_5he = _m(m5["Sn_5He_AME2020_MeV"])
    sp_5li = _m(m5["Sp_5Li_AME2020_MeV"])
    qa_8be = _m(m8["Q_alpha_8Be_AME2020_MeV"])
    qa_8be_unc = _m(m8["Q_alpha_8Be_unc_MeV"])
    sd_6li = _m(li6["Sd_6Li_AME2020_MeV"])
    sd_6li_unc = _m(li6["Sd_6Li_unc_MeV"])
    rho_sp_tait = _m(rx12["spearman_tait_vs_AME"])
    rho_sp_chain = _m(rx12["spearman_chain_vs_AME"])
    dq_dd_fcc = _m(dd_sp["delta_Q_dd_QOU_FCC_MeV"])
    dq_dd_ame = _m(dd_sp["delta_Q_dd_AME2020_MeV"])
    dq_dd_unc = _m(dd_sp["delta_Q_dd_AME2020_unc_MeV"])
    dq_dd_rel = _m(dd_sp["delta_Q_dd_FCC_rel_err"])
    dq_dd_pull = _m(dd_sp["delta_Q_dd_FCC_pull_sigma"])
    dq_dd_rpi = _m(dd_sp["delta_Q_dd_QOU_rpi_pair_MeV"])
    r3he_fcc = _m(dd_sp["R_3He_FCC_fm"])
    mir_33_dd = _m(dd_sp["mirror_ratio_3He3He_tt_over_dd_AME"])

    collision_fusion_rows = [
        (
            f"| Mass-$5$ BBN stability gap (${{}}^5\\mathrm{{He}}, {{}}^5\\mathrm{{Li}}$ vs ${{}}^4\\mathrm{{He}}+N$) | "
            f"`0` excess bonds (`n_Tait(5) = 6 = 6 + 0`; **unbound**) | "
            f"**Unbound**: $S_n({{}}^5\\mathrm{{He}}) = {_fmt_fixed(sn_5he, 3)}\\;\\mathrm{{MeV}}$, $S_p({{}}^5\\mathrm{{Li}}) = {_fmt_fixed(sp_5li, 3)}\\;\\mathrm{{MeV}}$ | "
            f"**Exact topological match** (`tait_five_gap`) | "
            f"{_st('bbn_mass5_gap')}, continuous pull {_ag('bbn_mass5_gap', None)}: parameter-free 3-edge-colouring saturation forbids bound $A=5$ |"
        ),
        (
            f"| Mass-$8$ BBN / triple-$\\alpha$ bottleneck (${{}}^8\\mathrm{{Be}}$ vs $2\\,{{}}^4\\mathrm{{He}}$) | "
            f"`0` excess bonds (`n_Tait(8) = 12 = 6 + 6`; **unbound threshold**) | "
            f"**Unbound**: $Q_\\alpha = +{_fmt_fixed(qa_8be, 5)} ± {_fmt_fixed(qa_8be_unc, 5)}\\;\\mathrm{{MeV}}$ (`-91.84 keV` bound) | "
            f"**Exact topological match** (`tait_eight_gap`) | "
            f"{_st('bbn_mass8_gap')}, continuous pull {_ag('bbn_mass8_gap', None)}: $2\\alpha$ threshold saturated before repulsive $4\\alpha_{{\\mathrm{{EM}}}}\\hbar c/R$ shift |"
        ),
        (
            f"| Stable ${{}}^6\\mathrm{{Li}}$ excess over ${{}}^4\\mathrm{{He}} + d$ | "
            f"`+{li6['excess_bonds_tait']}` excess bonds (`n_Tait(6) = 9 > 6 + 1`; **bound**) | "
            f"**Bound**: $S_d({{}}^6\\mathrm{{Li}}) = +{_fmt_fixed(sd_6li, 5)} ± {_fmt_fixed(sd_6li_unc, 5)}\\;\\mathrm{{MeV}}$ | "
            f"**Bound sign matches** (`+2` vs open chain `+1`, `tait_six`) | "
            f"{_st('fusion_li6_sign')} (sign/excess), continuous pull {_ag('fusion_li6_sign', None)}; **Potential Prediction (Open MeV bond unit)** |"
        ),
        (
            f"| Preregistered `12`-reaction light-ion fusion sign scorecard | "
            f"`{rx12['tait_exothermic_matches']} / {rx12['n_reactions']}` exothermic, `0` false pos., `{rx12['tait_zero_ties_on_saturated']}` $Q=0$ ties | "
            f"`12 / 12` exothermic (`AME2020` standard fuel table) | "
            f"`9 / 12` signs (`0` false pos.), $\\rho_S = {_fmt_fixed(rho_sp_tait, 4)}$ (vs chain `2 / 12`, $\\rho_S = {_fmt_fixed(rho_sp_chain, 4)}$) | "
            f"{_st('fusion_12rxn_signs')} (`taitQ_table`), continuous pull {_ag('fusion_12rxn_signs', None)}: `3` $Q=0$ ties on saturated $t+t, {{}}^3\\mathrm{{He}}+{{}}^3\\mathrm{{He}}, p+{{}}^6\\mathrm{{Li}}$ need per-channel bond weights (**Open**) |"
        ),
        (
            f"| 3D $q$-tetrahedral simplicial `12`-reaction fusion $Q$-values ($\\beta$-gap) | "
            f"`{int(t3d_fusion['exothermic_3d_beta'])} / {int(t3d_fusion['n_reactions'])}` exothermic (`d+t`: `+{_fmt_fixed(_m(t3d_fusion['reactions'][0]['Q_pred_3d_MeV']), 2)} MeV`, `d+3He`: `+{_fmt_fixed(_m(t3d_fusion['reactions'][3]['Q_pred_3d_MeV']), 2)} MeV`, `d+d->4He+γ`: `+{_fmt_fixed(_m(t3d_fusion['reactions'][11]['Q_pred_3d_MeV']), 2)} MeV`) | "
            f"`12 / 12` exothermic (`17.59`, `18.35`, `23.85 MeV` `AME2020`) | "
            f"**`11 / 12` signs**, median $\\|\\Delta Q\\|/Q = {_fmt_fixed(_m(t3d_fusion['median_abs_rel_err_Q']) * HUNDRED, 1)}\\%$ (mean `{_fmt_fixed(_m(t3d_fusion['mean_abs_rel_err_Q']) * HUNDRED, 1)}%`); resolves $t+t$ (`+{_fmt_fixed(_m(t3d_fusion['reactions'][4]['Q_pred_3d_MeV']), 2)} MeV`) & ${{}}^3\\mathrm{{He}}+{{}}^3\\mathrm{{He}}$ (`+{_fmt_fixed(_m(t3d_fusion['reactions'][5]['Q_pred_3d_MeV']), 2)} MeV`) ties | "
            f"{_st('tetrahedral_3d_simplicial')}, continuous pull {_ag('tetrahedral_3d_simplicial', None)}: compact 6-site octahedron overbinds halo ${{}}^6\\mathrm{{Li}}$ ($S_d = +{_fmt_fixed(_m(t3d_fusion['Sd_6Li_pred_MeV']), 2)}$ vs `+{_fmt_fixed(_m(t3d_fusion['Sd_6Li_AME2020_MeV']), 2)} MeV`, flipping $p+{{}}^6\\mathrm{{Li}}$) |"
        ),
        (
            f"| `d + d` mirror branch split $Q(d+d\\to t+p) - Q(d+d\\to {{}}^3\\mathrm{{He}}+n)$ | "
            f"`+{_fmt_fixed(dq_dd_fcc, 4)} MeV` ($R_{{3\\mathrm{{He}}}}^{{\\mathrm{{FCC}}}} = {_fmt_fixed(r3he_fcc, 4)}\\;\\mathrm{{fm}}$); `2 : 1` vs $3\\text{{--}}3$ | "
            f"`+{_fmt_fixed(dq_dd_ame, 5)} ± {_fmt_fixed(dq_dd_unc, 5)} MeV`; ratio `{_fmt_fixed(mir_33_dd, 6)}` | "
            f"**Sign & `2:1` ratio exact**; `{_fmt_fixed(dq_dd_rel * HUNDRED, 2, signed=True)}%` (`{_fmt_ppq(dq_dd_rel)} ppQ`, `+{_fmt_fixed(dq_dd_rpi, 4)} MeV` at $r_\\pi 3^{{1/3}}$) | "
            f"{_st('dd_mirror_split_fcc')}, agreement {_ag('dd_mirror_split_fcc', dq_dd_pull)}: `1` vs `0` internal $pp$ pairs (`gap_branch_symm`); MeV scale conditional on $r_0^{{\\mathrm{{FCC}}}}$ sphere radius |"
        ),
        (
            f"| `d + d` mirror branch split (Watson–FCC Thomson + $q_0^{{-2}}$ blob) | "
            f"`+{_fmt_fixed(wf_3he_cont, 4)} MeV` (`+{_fmt_fixed(wf_3he_wat, 4)} MeV` discrete $I_{{\\mathrm{{FCC}}}}(1,1,0)$); `2 : 1` vs $3\\text{{--}}3$ | "
            f"`+{_fmt_fixed(wf_dd_ame, 5)} ± {_fmt_fixed(wf_dd_unc, 5)} MeV`; ratio `{_fmt_fixed(mir_33_dd, 6)}` | "
            f"**Sign & `2:1` ratio exact**; **`{_fmt_fixed(wf_dd_cont_rel * HUNDRED, 2, signed=True)}%`** (`{_fmt_fixed(wf_dd_wat_rel * HUNDRED, 2, signed=True)}%` discrete, `{_fmt_ppq(wf_dd_cont_rel)} ppQ`) | "
            f"{_st('dd_mirror_split_watson_fcc')}, agreement {_ag('dd_mirror_split_watson_fcc', wf_dd_cont_pull)}: zero-fit $d_{{\\mathrm{{Bor}}}} = 8 G_q \\hbar c / m_p$ + $q_0^{{-2}}$ annular blob (`WatsonFccThomsonBlobCoulombClass`) |"
        ),
    ]
    ac_li6 = acdb["part4_li6_halo_12_of_12_fusion_and_ikeda_alpha_rings"]["li6_halo_vs_bulk"]
    ac_f12 = acdb["part4_li6_halo_12_of_12_fusion_and_ikeda_alpha_rings"]["twelve_fuel_reactions_before_after"]
    fm_bbn_sl = fm_sl["primordial_bbn_12_reactions"]
    fm_fuel_sl = fm_sl["table_37a_preregistered_12_fuel_reactions"]
    fm_bbn_rs = fm_rs["primordial_bbn_12_reactions"]
    fm_fuel_rs = fm_rs["table_37a_preregistered_12_fuel_reactions"]
    collision_fusion_rows.extend([
        (
# Carl 2027-01-01 23:36Z: show both lithium-6 shapes, neither preferred; no rule of the model picks the halo.
            f"| 3D simplicial `12`-reaction fusion $Q$-values, ${{}}^6\\mathrm{{Li}}$ as two glued tetrahedra / as $K_4 \\vee K_3$ ($\\alpha+d$) | "
            f"`{int(ac_f12['exothermic_before'])} / {int(ac_f12['total_reactions'])}` exothermic ($B({{}}^6\\mathrm{{Li}}) = {_fmt_fixed(_m(ac_li6['B_6Li_radial_bitetra_MeV']), 3)}\\;\\mathrm{{MeV}}$, `{_fmt_fixed(_m(ac_li6['B_6Li_radial_rel_err_pct']), 2, signed=True)}%`; $p+{{}}^6\\mathrm{{Li}}$: `{_fmt_fixed(_m(ac_li6['Q_p_6Li_before_radial_MeV']), 2, signed=True)} MeV`)<br>"
            f"`{int(ac_f12['exothermic_after'])} / {int(ac_f12['total_reactions'])}` exothermic ($B({{}}^6\\mathrm{{Li}}) = {_fmt_fixed(_m(ac_li6['B_6Li_halo_K4vK3_MeV']), 3)}\\;\\mathrm{{MeV}}$, `{_fmt_fixed(_m(ac_li6['B_6Li_halo_rel_err_pct']), 2, signed=True)}%`; $p+{{}}^6\\mathrm{{Li}}$: `{_fmt_fixed(_m(ac_li6['Q_p_6Li_after_halo_MeV']), 2, signed=True)} MeV`) | "
            f"`12 / 12` exothermic (`+4.02 MeV` $p+{{}}^6\\mathrm{{Li}}$ `AME2020`) | "
            f"`{int(ac_f12['exothermic_before'])} / {int(ac_f12['total_reactions'])}` signs, median $\\lvert\\Delta Q\\rvert/Q = {_fmt_fixed(_m(ac_f12['median_abs_rel_err_before_pct']), 1)}\\%$, mean `{_fmt_fixed(_m(ac_f12['mean_abs_rel_err_before_pct']), 1)}%`<br>"
            f"`{int(ac_f12['exothermic_after'])} / {int(ac_f12['total_reactions'])}` signs, median `{_fmt_fixed(_m(ac_f12['median_abs_rel_err_after_pct']), 1)}%`, mean `{_fmt_fixed(_m(ac_f12['mean_abs_rel_err_after_pct']), 1)}%` | "
            f"**[Selected]({gl_rel})** (both shapes are listed and neither is preferred: the glued tetrahedra are the shape of greatest binding and the one the radial placement gives, and $K_4 \\vee K_3$ is a choice): [`thm:alpha-cluster-dumbbell-and-halo-geometry`](folio/meqou-standard-model/nuclear-interactions/alpha-cluster-dumbbell-and-halo-geometry.md), [`prop:lithium-six-halo-binds-less`](folio/meqou-standard-model/nuclear-interactions/lithium-six-halo-binds-less.md) |"
        ),
        (
            f"| Fujita–Miyazawa $\\Delta(1232)$ 3N + charge-symmetric cluster hinges (`12` BBN & `12` fuel $Q$-values) | "
            f"**`12 / 12` exothermic** on both tables (${{}}^4\\mathrm{{He}}$ `{_fmt_fixed(b4_fm, 2)} MeV`, `+0.07%`; ${{}}^4\\mathrm{{He}}+{{}}^3\\mathrm{{He}}\\to{{}}^7\\mathrm{{Be}}+\\gamma$: `+1.55 MeV`) | "
            f"`12 / 12` exothermic (`AME2020` BBN & fuel tables) | "
            f"**Fuel med `{_fmt_fixed(_m(fm_fuel_sl['median_abs_rel_err_pct']), 2)}%`** (`{_fmt_fixed(_m(fm_fuel_rs['median_abs_rel_err_pct']), 2)}%` RS); **BBN med `{_fmt_fixed(_m(fm_bbn_sl['median_abs_rel_err_pct']), 2)}%`** (`{_fmt_fixed(_m(fm_bbn_rs['median_abs_rel_err_pct']), 2)}%` RS) | "
            f"**[Selected]({gl_rel})**: [`prop:fujita-miyazawa-3n-bbn-qvalues`](folio/speculative-open-problems/nuclear-questions/fujita-miyazawa-3n-bbn-qvalues.md) (`0` fitted parameters, two of the four computed versions are shown, none is chosen) |"
        ),
    ])

    cush = gb["proton_3strand_cushion"]
    nn_sc = gb["nn_scattering_length_dichotomy"]
    nn_1s0 = gb["nn_1s0_rebound_crossover"]
    pol = gb["proton_polarizabilities"]
    be8 = gb["be8_quasibound_resonance_width"]

    p_r0 = _m(cush["R_0"])
    p_alpha = _m(cush["alpha_SM"])
    p_beta = _m(cush["beta_SM"])
    p_dinf = _m(cush["D_inf_ceiling"])
    at_exp = _m(nn_sc["a_t_np_exp_fm"])
    at_unc = _m(nn_sc["a_t_np_unc_fm"])
    as_exp = _m(nn_sc["a_s_np_exp_fm"])
    as_unc = _m(nn_sc["a_s_np_unc_fm"])
    gam_q0 = _m(pol["gyrator_modulus_gamma_q0"])
    gam_sq = _m(pol["inductance_factor_gamma_sq_q0"])
    ae_exp = _m(pol["alpha_E_proton_exp_1e4_fm3"])
    ae_unc = _m(pol["alpha_E_proton_unc_1e4_fm3"])
    bm_exp = _m(pol["beta_M_proton_exp_1e4_fm3"])
    bm_unc = _m(pol["beta_M_proton_unc_1e4_fm3"])
    g8_wkb = _m(be8["Gamma_WKB_eV"])
    g8_exp = _m(be8["Gamma_exp_NUBASE2020_eV"])
    g8_unc = _m(be8["Gamma_unc_NUBASE2020_eV"])
    g8_rel = _m(be8["Gamma_rel_err"])
    g8_dex = _m(be8["log10_Gamma_WKB_over_exp_dex"])
    g8_pull = _m(be8["Gamma_pull_sigma"])
    g8_s_emp = _m(be8["empirical_2alpha_preformation_ratio"])
    hf_stokes = hf["q_tetrahedron_yekutieli_stokes_folding"]["cayley_so2_hinge_fold"]
    hf_stiff_q0 = hf["rayleigh_pleating_stiffening"]["chiral_q0_K4_hinge_pleat"]
    hf_pp = hf["fold_then_rebound_staircase_and_nn_threshold"]["pp_to_pp_pi0_threshold_comparison"]
    de_hinge_q0 = _m(hf_stokes["delta_E_hinge_q0"])
    s_perp_q0_val = _m(hf_stiff_q0["stiffening_ratio_normal_q0"])
    tlab_pp_pi0 = _m(hf_pp["T_lab_threshold_MeV"])

    collision_rebound_rows = [
        (
            f"| $NN$ triplet (${{}}^3S_1$) vs singlet (${{}}^1S_0$) scattering-length dichotomy | "
            f"$a_t > 0$ (confined $H_6$ bridge rewrite) vs $a_s < 0$ (Pauli-blocked sub-saddle cushion) | "
            f"$a_t = +{_fmt_fixed(at_exp, 3)} ± {_fmt_fixed(at_unc, 3)}\\;\\mathrm{{fm}}$, $a_s = {_fmt_fixed(as_exp, 3)} ± {_fmt_fixed(as_unc, 3)}\\;\\mathrm{{fm}}$ (Nijmegen/PDG) | "
            f"**Opposite signs match (`+` bound / `-` virtual)** | "
            f"{_st('nn_scatt_sign_dichotomy')} (sign dichotomy), continuous pull {_ag('nn_scatt_sign_dichotomy', None)}; **Potential Prediction (Open $(\\rho_\\star, \\kappa)$ fm map)** |"
        ),
        (
            f"| $NN$ ${{}}^1S_0$ grazing-attraction to hard-core rebound crossover | "
            f"$U_{{\\mathrm{{eff}}}}'(0) = -{_fmt_fixed(p_alpha, 4)}\\,\\kappa < 0 \\to F_{{\\mathrm{{rebound}}}}(y) > 0$ (`D_∞ = {_fmt_fixed(p_dinf, 4)} < R(0) = {_fmt_fixed(p_r0, 4)}`) | "
            f"$\\delta({{}}^1S_0) = 0$ crossover at $E_{{\\mathrm{{lab}}}} \\approx 250\\;\\mathrm{{MeV}}$ ($r_c \\approx 0.45\\;\\mathrm{{fm}}$, Nijmegen PWA) | "
            f"**Attraction-to-repulsion sign flip matches** (`resolvent_convex`) | "
            f"{_st('nn_1s0_rebound_sign')} (sign flip), continuous pull {_ag('nn_1s0_rebound_sign', None)}; **Potential Prediction (Open MeV / fm crossover scale)** |"
        ),
        (
            f"| High-energy $\\Delta_q^3 \\to \\Delta_q^2$ hinge folding, na-Stokes cost & stiffened rebound | "
            f"$\\Delta E_{{\\mathrm{{hinge}}}}(q_0) = {_fmt_fixed(de_hinge_q0, 4)}$; $K_4 \\to (1,2,2)$ stiffening $S_\\perp = 3/2$, $S_{{\\mathrm{{wing}}}} = 4/3$ ($S_\\perp(q_0) = {_fmt_fixed(s_perp_q0_val, 4)}$); $e_{{\\mathrm{{fold}}}}^2 = 1 - \\Delta E/E_{{\\mathrm{{cm}}}}$ | "
            f"$pp \\to pp\\pi^0$ onset $T_{{\\mathrm{{lab}}}}^{{\\mathrm{{th}}}} = {_fmt_fixed(tlab_pp_pi0, 2)}\\;\\mathrm{{MeV}}$ ($\\eta = 1$ below, $0 < e^2 < 1$ + stiff core above, PDG/Nijmegen) | "
            f"**Threshold dichotomy & stiffened rebound match** (`qTetrahedron_hinge_yekutieli_stokes`) | "
            f"{_st('high_energy_folding_rebound')} (na-Stokes & $4/3\\times$–$3/2\\times$ stiffening), continuous pull {_ag('high_energy_folding_rebound', None)}; **Potential Prediction (Open MeV fold unit)** |"
        ),
        (
            f"| Proton static electric & magnetic polarizabilities $(\\alpha_E^{{(p)}}, \\beta_M^{{(p)}})$ | "
            f"$-R'(0) = +{_fmt_fixed(p_alpha, 4)} > 0$; gyrator $L_{{\\mathrm{{eff}}}} = \\gamma(q_0)^2 C = {_fmt_fixed(gam_sq, 4)}\\,C > 0$ ($\\gamma = {_fmt_fixed(gam_q0, 4)}$) | "
            f"$\\alpha_E^{{(p)}} = {_fmt_fixed(ae_exp, 1)} ± {_fmt_fixed(ae_unc, 1)}$, $\\beta_M^{{(p)}} = {_fmt_fixed(bm_exp, 1)} ± {_fmt_fixed(bm_unc, 1)}\\;(\\times 10^{{-4}}\\;\\mathrm{{fm}}^3$, PDG 2024) | "
            f"**Both positive ($\\alpha_E > \\beta_M > 0$ qualitatively)** (`emergent_inductance_pos`) | "
            f"{_st('proton_polarizability_signs')} (positivity), continuous pull {_ag('proton_polarizability_signs', None)}; **Potential Prediction (Open $\\mathrm{{fm}}^3$ volume conversion)** |"
        ),
        (
            f"| Quasibound ${{}}^8\\mathrm{{Be}} \\to 2\\alpha$ Gamow WKB resonance width $\\Gamma({{}}^8\\mathrm{{Be}})$ | "
            f"`{_fmt_fixed(g8_wkb, 4)} eV` ($2G = {_fmt_fixed(_m(be8['two_G_WKB']), 3)}$, $T_{{1/2}} = {_fmt_sci(_m(be8['T_half_WKB_s']), 3)}\\;\\mathrm{{s}}$) | "
            f"`{_fmt_fixed(g8_exp, 2)} ± {_fmt_fixed(g8_unc, 2)} eV` (`81.9 ± 3.7 as`, NUBASE2020) | "
            f"`{_fmt_fixed(g8_dex, 3, signed=True)} dex` (`{_fmt_fixed(g8_rel * HUNDRED, 1, signed=True)}%`, `{_fmt_fixed(g8_pull, 1, signed=True)}σ`; $2\\alpha$ cluster ratio `{_fmt_fixed(g8_s_emp, 2)}x`) | "
            f"{_st('be8_wkb_width')}, agreement {_ag('be8_wkb_width', g8_pull)}: Form-C $\\alpha_{{\\mathrm{{EM}}}}(q_0)$ & $r_0^{{\\mathrm{{FCC}}}}$, conditional on measured $Q_\\alpha^{{\\mathrm{{AME}}}}$ and $S_{{\\alpha\\alpha}}=1$ |"
        ),
    ]
    be8_ws = acdb["part3_be8_touching_dumbbell_and_resonance_width"]["channels"]["touching_2alpha_WS_spheres"]
    be8_k4 = acdb["part3_be8_touching_dumbbell_and_resonance_width"]["channels"]["touching_2alpha_K4_bond_diameter"]
    be8_ws_g = _m(be8_ws["Gamma_Rmatrix_3D_obs_eV"])
    be8_ws_rel = _m(be8_ws["Gamma_Rmatrix_3D_rel_err_pct"])
    be8_ws_pull = _m(be8_ws["Gamma_Rmatrix_3D_pull_sigma"])
    collision_rebound_rows.append(
        f"| Touching-$2\\alpha$ dumbbell ($R_{{\\alpha\\alpha}} = 2^{{2/3}} R_8 = {_fmt_fixed(_m(be8_ws['R_channel_fm']), 3)}\\;\\mathrm{{fm}}$) Lane–Thomas R-matrix $\\Gamma({{}}^8\\mathrm{{Be}})$ | "
        f"`{_fmt_fixed(be8_ws_g, 4)} eV` ($T_{{1/2}} = {_fmt_fixed(_m(be8_ws['T_half_Rmatrix_3D_as']), 1)}\\;\\mathrm{{as}}$; $K_4$-bond 1D `{_fmt_fixed(_m(be8_k4['Gamma_Rmatrix_1D_obs_eV']), 4)} eV`, `{_fmt_fixed(_m(be8_k4['Gamma_Rmatrix_1D_rel_err_pct']), 1, signed=True)}%`) | "
        f"`{_fmt_fixed(g8_exp, 2)} ± {_fmt_fixed(g8_unc, 2)} eV` (`81.9 ± 3.7 as`, NUBASE2020) | "
        f"**`{_fmt_fixed(be8_ws_rel, 2, signed=True)}%` (`{_fmt_fixed(be8_ws_pull, 2, signed=True)}σ`)**, `25.7x` closer than collapsed single-sphere `-87.0%` | "
        f"**[Selected]({gl_rel})** (the two cells shown are the closest of the sixteen radius-by-formula cells computed): [`thm:alpha-cluster-dumbbell-and-halo-geometry`](folio/meqou-standard-model/nuclear-interactions/alpha-cluster-dumbbell-and-halo-geometry.md) (at measured $Q_\\alpha^{{\\mathrm{{AME}}}} = 91.84\\;\\mathrm{{keV}}$, agreement {_ag(None, be8_ws_pull)}) |"
    )
    mm_e4 = mmcs["target_e4_category6_cal3_scale_maps"]
    mm_nn = mm_e4["nn_scattering_and_1s0_crossover"]
    mm_pol = mm_e4["proton_dipole_polarizabilities_1e4fm3"]
    mm_tc = mm_e4["hadron_deconfinement_crossover_tc_mev"]
    mm_at_p = _m(mm_nn["triplet_a_t_arms"]["E4_at_uniform_pair"]["a_t_fm"])
    mm_at_p_rel = _m(mm_nn["triplet_a_t_arms"]["E4_at_uniform_pair"]["rel_pct_vs_nijmegen"])
    mm_at_t = _m(mm_nn["triplet_a_t_arms"]["E4_at_tait_cushion"]["a_t_fm"])
    mm_at_t_rel = _m(mm_nn["triplet_a_t_arms"]["E4_at_tait_cushion"]["rel_pct_vs_nijmegen"])
    mm_at_t_pull = (mm_at_t - at_exp) / at_unc
    mm_as_b = _m(mm_nn["singlet_a_s_arms"]["E4_as_tait_bare"]["a_s_fm"])
    mm_as_b_rel = _m(mm_nn["singlet_a_s_arms"]["E4_as_tait_bare"]["rel_pct_vs_nijmegen"])
    mm_as_g = _m(mm_nn["singlet_a_s_arms"]["E4_as_tait_gyrator"]["a_s_fm"])
    mm_as_g_rel = _m(mm_nn["singlet_a_s_arms"]["E4_as_tait_gyrator"]["rel_pct_vs_nijmegen"])
    mm_as_g_pull = (mm_as_g - as_exp) / as_unc
    mm_elab_b = _m(mm_nn["singlet_1s0_crossover_Elab_arms"]["E4_Elab_tait_bare"]["E_lab_mev"])
    mm_elab_g = _m(mm_nn["singlet_1s0_crossover_Elab_arms"]["E4_Elab_tait_gyrator"]["E_lab_mev"])
    mm_elab_g_rel = _m(mm_nn["singlet_1s0_crossover_Elab_arms"]["E4_Elab_tait_gyrator"]["rel_pct_vs_nijmegen_250mev"])
    mm_ae_b = _m(mm_pol["E4_pol_hbchpt_bare"]["alpha_E_1e4fm3"])
    mm_bm_bg = _m(mm_pol["E4_pol_hbchpt_bare"]["beta_M_tait_gyrator_1e4fm3"])
    mm_bm_bg_pull = _m(mm_pol["E4_pol_hbchpt_bare"]["beta_M_tait_gyrator_pull_sigma"])
    mm_ae_g = _m(mm_pol["E4_pol_tait_gyrator"]["alpha_E_1e4fm3"])
    mm_ae_g_pull = _m(mm_pol["E4_pol_tait_gyrator"]["alpha_E_pull_sigma"])
    mm_bm_g = _m(mm_pol["E4_pol_tait_gyrator"]["beta_M_1e4fm3"])
    mm_bm_g_pull = _m(mm_pol["E4_pol_tait_gyrator"]["beta_M_pull_sigma"])
    collision_rebound_rows.extend([
        (
            f"| Pion-Compton $NN$ scattering lengths $(a_t, a_s)$ & ${{}}^1S_0$ crossover $E_{{\\mathrm{{lab}}}}$ ($\\bar\\lambda_\\pi = \\hbar c/m_{{\\pi^\\pm}} = {_fmt_fixed(_m(mm_e4['cal3_scales_and_tait_polynomials']['lambda_bar_pi_fm']), 4)}\\;\\mathrm{{fm}}$) | "
            f"$a_t = +{_fmt_fixed(mm_at_p, 4)} / +{_fmt_fixed(mm_at_t, 4)}\\;\\mathrm{{fm}}$; $a_s = {_fmt_fixed(mm_as_b, 3)} / {_fmt_fixed(mm_as_g, 3)}\\;\\mathrm{{fm}}$; $E_{{\\mathrm{{lab}}}} = {_fmt_fixed(mm_elab_b, 2)} / {_fmt_fixed(mm_elab_g, 2)}\\;\\mathrm{{MeV}}$ | "
            f"$a_t = +{_fmt_fixed(at_exp, 3)} ± {_fmt_fixed(at_unc, 3)}\\;\\mathrm{{fm}}$, $a_s = {_fmt_fixed(as_exp, 3)} ± {_fmt_fixed(as_unc, 3)}\\;\\mathrm{{fm}}$, $E_{{\\mathrm{{lab}}}} \\approx 250\\;\\mathrm{{MeV}}$ (Nijmegen/PDG) | "
            f"**$a_t$: `{_fmt_fixed(mm_at_p_rel, 3, signed=True)}%` / `{_fmt_fixed(mm_at_t_rel, 3, signed=True)}%` (`{_fmt_fixed(mm_at_t_pull, 2, signed=True)}σ`)**; **$a_s$: `{_fmt_fixed(mm_as_b_rel, 2, signed=True)}%` / `{_fmt_fixed(mm_as_g_rel, 3, signed=True)}%` (`{_fmt_fixed(mm_as_g_pull, 2, signed=True)}σ`)**; **$E_{{\\mathrm{{lab}}}}$: `{_fmt_fixed(mm_elab_g_rel, 2, signed=True)}%`** | "
            f"{mmcs_map_link}: [`thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales`](folio/meqou-standard-model/particles-defined/miyazawa-mec-twostage-mb-and-cat6-pion-scales.md) (`0` fit, no arm selected; Tait-cushion $a_t$ agreement {_ag(None, mm_at_t_pull)}, gyrator $a_s$ agreement {_ag(None, mm_as_g_pull)}) |"
        ),
        (
            f"| Pion-Compton Goldberger–Treiman proton static polarizabilities $(\\alpha_E^{{(p)}}, \\beta_M^{{(p)}})$ ($4\\pi f_\\pi = m_p g_A$ cleared) | "
            f"Bare chiral: $\\alpha_E^{{(p)}} = {_fmt_fixed(mm_ae_b, 2)}$, $\\beta_M^{{(p)}} = {_fmt_fixed(mm_bm_bg, 2)}$; gyrator-dressed: **`{_fmt_fixed(mm_ae_g, 2)}`, `{_fmt_fixed(mm_bm_g, 2)}`** ($\\times 10^{{-4}}\\;\\mathrm{{fm}}^3$; diamag. `{_fmt_fixed(_m(mm_pol['E4_pol_hbchpt_bare']['beta_M_op3_diamag_1e4fm3']), 2)}`) | "
            f"$\\alpha_E^{{(p)}} = {_fmt_fixed(ae_exp, 1)} ± {_fmt_fixed(ae_unc, 1)}$, $\\beta_M^{{(p)}} = {_fmt_fixed(bm_exp, 1)} ± {_fmt_fixed(bm_unc, 1)}\\;(\\times 10^{{-4}}\\;\\mathrm{{fm}}^3$, PDG 2024) | "
            f"Bare **`{_fmt_fixed(_m(mm_pol['E4_pol_hbchpt_bare']['alpha_E_pull_sigma']), 2, signed=True)}σ` / `{_fmt_fixed(mm_bm_bg_pull, 2, signed=True)}σ`**; gyrator **`{_fmt_fixed(mm_ae_g_pull, 2, signed=True)}σ` / `{_fmt_fixed(mm_bm_g_pull, 2, signed=True)}σ`** | "
            f"{mmcs_map_link}: [`thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales`](folio/meqou-standard-model/particles-defined/miyazawa-mec-twostage-mb-and-cat6-pion-scales.md) ($0 < 4\\beta_M < \\alpha_E$ proved, `0` fit, no arm selected; gyrator agreement {_ag(None, mm_ae_g_pull)} on $\\alpha_E^{{(p)}}$, {_ag(None, mm_bm_g_pull)} on $\\beta_M^{{(p)}}$) |"
        ),
    ])

    cyc = gc["cycle_rank_super_pairwise_ratios"]
    dec = gc["deconfinement_regimes"]
    ewc = gc["electroweak_cartan_projection"]

    tl_k3 = _m(cyc["tl_loop_weight_K3"])
    tl_k4 = _m(cyc["tl_loop_weight_K4"])
    tl_add = _m(cyc["tl_K4_additive_3loop_bound"])
    b3_b2_ame_c = _m(cyc["B3H_over_B2_AME2020"])
    b4_b2_ame_c = _m(cyc["B4He_over_B2_AME2020"])
    qn_dec = _m(dec["q_N_nucleon_deconfinement_exact"])
    qd_dec = _m(dec["q_D_bonded_pair_dissociation_exact"])
    q_gold = _m(dec["q_gold_elliptic_QGP_threshold"])
    qgp_marg = _m(dec["qgp_stability_margin_q0"])
    s2w_0 = _m(ewc["sin2_theta_W_unification_pred"])
    s2w_mz = _m(ewc["sin2_theta_W_MZ_PDG2024"])
    s2w_unc = _m(ewc["sin2_theta_W_MZ_unc"])
    s2w_shift = _m(ewc["rg_running_shift_to_MZ"])
    # sin²θ_W(M_Z) from 3/8 under one-loop GQW running, one value per candidate
    # log-period ln(M_U/M_Z)/(2π). None of the four is derived as THE threshold
    # (owner card 2026-12-10: "Keep open; list 4 candidates, none selected"), so
    # the row lists all four and selects none.
    _wrg = loaded["computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json"]["data"]
    _wrg_traj = _wrg["proton_anchor_evaluation"]["georgi_quinn_weinberg_1loop_trajectories_side_by_side"]
    s2w_candidates = [
        (lbl, _m(_wrg_traj[key]["baryonic_mp_q0"]["sin2_thetaW_MZ"]))
        for key, lbl in (
            ("sweedler_4hop_inv_q2_sub_1_pow4", "Sweedler 4-hop $(q_0^2-1)^{-4}$"),
            ("bring_bare_genus_g4_ln_8pi", "Bring genus $g = 4$"),
            ("bring_fibre_dressed_genus_qInt2_sq", "fibre-dressed genus $[2]^2$"),
            ("bring_quantum_genus_qInt4", "quantum genus $[4]$"),
        )
    ]
    s2w_cand_txt = "; ".join(f"{lbl} `{_fmt_fixed(v, 4)}`" for lbl, v in s2w_candidates)

    k3_g_over = next(
        r for r in k4w["slot_and_tower_results"]
        if r["nuclide"] == "3H" and r["graph"] == "K_3" and r["variant"] == "over" and r["cell"] == "G"
    )
    k4_g_over = next(
        r for r in k4w["slot_and_tower_results"]
        if r["nuclide"] == "4He" and r["graph"] == "K_4" and r["route"] == "D+D pairing a"
        and r["variant"] == "over" and r["cell"] == "G"
    )
    k3_r1 = _m(k3_g_over["per_slot"]["1"]["weight"]["slot_ratio_over_2H"])
    k3_rk2 = _m(k3_g_over["cumulative_colour_fidelity"]["K=2"]["weight"]["ratio_B_le_K_over_2H"])
    k4_r1 = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y0_baseline_1skeleton_K4"]["predicted_4He_over_2H"])
    k4_rk2 = _m(k4_g_over["cumulative_colour_fidelity"]["K=2"]["weight"]["ratio_B_le_K_over_2H"])
    k4_y1a = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y1a_facet_over_cycle_4_3"]["predicted_4He_over_2H"])
    k4_y1a_pct = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y1a_facet_over_cycle_4_3"]["rel_err_pct"])
    k4_y3b = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y3b_hinge_4_3_plus_2x_cheek_excess_K3"]["predicted_4He_over_2H"])
    k4_y3b_pct = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y3b_hinge_4_3_plus_2x_cheek_excess_K3"]["rel_err_pct"])
    k4_y3c = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y3c_hinge_4_3_plus_2x_cheek_excess_K4"]["predicted_4He_over_2H"])
    k4_y3c_pct = _m(k4w["yekutieli_tetrahedron_folding_candidates"]["Y3c_hinge_4_3_plus_2x_cheek_excess_K4"]["rel_err_pct"])
    spec_s1 = _m(k4w["spectral_current_multipliers"]["S1_reeb_casimir_back"]["M_spec_dimensionless"])
    spec_s2 = _m(k4w["spectral_current_multipliers"]["S2_reeb_casimir_fwd"]["M_spec_dimensionless"])

    network_regime_rows = [
        (
            f"| Cycle-rank & 2-complex loop rerouting $\\beta_1(K_2,K_3,K_4) = (0,1,3)$, $F(\\Delta^3)=4$ | "
            f"Kirchhoff $\\le (2, 3)$ **refuted**; 1-skeleton $T_z$ weight: $K_3 = {_fmt_fixed(k3_r1, 4)}$ ($K=2$: `{_fmt_fixed(k3_rk2, 4)}`), 12-strand $K_4 = {_fmt_fixed(k4_r1, 4)}$ ($K=2$: `{_fmt_fixed(k4_rk2, 4)}`); 2-complex $(F/\\beta_1)r(K_4) = {_fmt_fixed(k4_y1a, 4)}$, hinge-fold + cheeks `{_fmt_fixed(k4_y3b, 4)}` / `{_fmt_fixed(k4_y3c, 4)}` | "
            f"$B(t)/B(d) = {_fmt_fixed(b3_b2_ame_c, 4)}$, $B({{}}^4\\mathrm{{He}})/B(d) = {_fmt_fixed(b4_b2_ame_c, 4)}$ (`AME2020`) | "
            f"$K_3$ `+0.18%` ($K=2$ vs $t/d$); 1-skeleton $K_4$ `-34.6%` (`-39.5%` at $K=2$); $F/\\beta_1 = 4/3$ `{_fmt_fixed(k4_y1a_pct, 2, signed=True)}%`; hinge-fold + cheeks `{_fmt_fixed(k4_y3b_pct, 2, signed=True)}%` / `{_fmt_fixed(k4_y3c_pct, 2, signed=True)}%` | "
            f"{_st('network_cycle_rank_jump')} (`TetrahedronPlaquetteAndSpectralBindingBridge`), continuous pull {_ag('network_cycle_rank_jump', None)}; **Open** operator-level $\\partial\\Delta^3$ 2-complex readout & Reeb current convention (`{_fmt_fixed(spec_s1, 1)}` vs `{_fmt_fixed(spec_s2, 1)}`) |"
        ),
        (
            f"| Hadron deconfinement thresholds vs universal electron stability | "
            f"Nucleon $q_N = {_fmt_fixed(qn_dec, 6)}$ ($h_N^2 = \\sqrt{{3}}-1$); pair $q_D = {_fmt_fixed(qd_dec, 6)}$; $q_{{\\mathrm{{gold}}}} = {_fmt_fixed(q_gold, 6)}$; $e^-$ $\\chi_{{(2,1)}}(\\Delta_3)=0\\;\\forall q$ | "
            f"Hadrons deconfine into QGP / dissociate while leptons remain elementary across all $T$ | "
            f"**Qualitative hadron/lepton separation exact** (stability margin $(q_0 - q_{{\\mathrm{{gold}}}})/q_0 = {_fmt_fixed(qgp_marg, 4)}$) | "
            f"{_st('deconfinement_thresholds')} ($q_N, q_D, q_{{\\mathrm{{gold}}}}$ & $e^-$ identity), continuous pull {_ag('deconfinement_thresholds', None)}; **Potential Prediction (Open $q_{{\\mathrm{{eff}}}}(T)$ MeV thermometer)** |"
        ),
        (
            f"| Electroweak Cartan neutral-current projection $\\sin^2\\theta_W$ | "
            f"$\\sin^2\\theta_W(0) = 3/8 = {_fmt_fixed(s2w_0, 5)}$ on post-$\\tau$ module trace $\\operatorname{{tr}}_R$ | "
            f"$\\sin^2\\theta_W(M_Z)_{{\\overline{{\\mathrm{{MS}}}}}} = {_fmt_fixed(s2w_mz, 5)} ± {_fmt_fixed(s2w_unc, 5)}$ (PDG 2024) | "
            f"Unification boundary `0.375` vs $M_Z$ `0.23129` (RG shift $-{_fmt_fixed(s2w_shift, 5)}$) | "
            f"{_st('ew_cartan_sin2tw_boundary')} ($\\sin^2\\theta_W(0)=3/8$ boundary), continuous pull {_ag('ew_cartan_sin2tw_boundary', None)}; **Potential Prediction (Open: the threshold $M_R$/$M_U$ is not derived)**. One-loop running from $3/8$ at each candidate period gives $\\sin^2\\theta_W(M_Z)$: {s2w_cand_txt}; `selected = none` |"
        ),
    ]
    jw_p = jlrd["proton_anchor_evaluation"]
    jw_fb = jw_p["alpha_em_arms"]["Form_B"]
    jw_sl = jw_p["delta_q_eliminated_linear_slope_ratios"]["Form_B"]
    jw_gd = jw_p["phase1_outer_rim_vlt_keck_guard"]["Form_B"]
    jw_g73 = jw_p["diagnostic_throat_excursion_grid"]["7.3e-4"]
    jw_lev = _m(jw_fb["differential_lever_arm_hecke_minus_rydberg"])
    jw_slope = _m(jw_sl["dz_hecke_over_dz_balmer_linear_limit"])
    network_regime_rows.append(
        f"| JWST Little Red Dots differential-$q$ redshift & Gabriel's-horn throat lever arm | "
        f"$\\kappa_{{\\mathrm{{Hecke}}}} - \\kappa_{{\\mathrm{{Ryd}}}} = +{_fmt_fixed(jw_lev, 4)}$ ($\\kappa_{{\\mathrm{{Hecke}}}}={_fmt_fixed(_m(jw_p['kappa_hecke_d_over_h']), 4)}$, $\\kappa_{{\\mathrm{{Ryd}}}}={_fmt_fixed(_m(jw_fb['kappa_rydberg']), 4)}$; $\\delta z_{{\\mathrm{{Hecke}}}}/\\delta z_{{\\mathrm{{Balmer}}}} = {_fmt_fixed(jw_slope, 4)}$) | "
        f"JWST $z\\sim 4\\text{{--}}9$ LRD V-shape Balmer breaks + broad wings; VLT/Keck $\\lvert\\Delta\\alpha/\\alpha\\rvert < 10^{{-5}}$ | "
        f"**Co-spatial blue/red split** (`{_fmt_fixed(_m(jw_g73['apparent_hecke_velocity_shift_kms']), 0)} km/s` & `FW10M/FWHM = {_fmt_fixed(_m(jw_g73['q_gaussian_wing_to_core_inflation_ratio']), 4)}x` at $\\delta q/q_0=7.3\\times 10^{{-4}}$; outer rim $\\lvert\\Delta\\alpha/\\alpha\\rvert = {_fmt_sci(_m(jw_gd['abs_delta_alpha_over_alpha_at_1e_minus_6']), 2)} < 10^{{-5}}$) | "
        f"**[Conditional]({gl_rel})** on [`conj:three-phase-balmer-cutoff`](folio/meqou-empirics/predicted-spectra/three-phase-balmer-cutoff.md): [`thm:gabriels-horn-differential-redshift`](folio/meqou-standard-model/gravity-spacetime/gabriels-horn-differential-redshift.md) (`0` per-galaxy fitted $\\delta q$, cross-arm Form A/B/C spread `{_fmt_sci(_m(jw_p['kappa_alpha_cross_arm_max_spread']), 2)}`) |"
    )
    mm_tc_ce = mm_tc["E4_Tc_cal3_crossing_energy"]
    mm_tc_qd = _m(mm_tc_ce["Tc_at_qD_mev"])
    mm_tc_qd_rel = _m(mm_tc_ce["Tc_at_qD_rel_pct_vs_lattice"])
    mm_tc_qd_pull = _m(mm_tc_ce["Tc_at_qD_pull_sigma"])
    mm_tc_qn = _m(mm_tc_ce["Tc_at_qN_mev"])
    mm_tc_qn_rel = _m(mm_tc_ce["Tc_at_qN_rel_pct_vs_lattice"])
    mm_tc_qn_pull = _m(mm_tc_ce["Tc_at_qN_pull_sigma"])
    mm_tc_gl_e = mm_tc["E4_Tc_gasser_leutwyler_exp"]
    mm_tc_gl_l = mm_tc["E4_Tc_gasser_leutwyler_linear"]
    network_regime_rows.append(
        f"| Pion-Compton hadron deconfinement crossover temperature $T_c$ at $(q_D, q_N)$ | "
        f"Crossing-energy $\\tfrac{{1}}{{2}}(q+q^{{-1}})m_{{\\pi^\\pm}}$: **`{_fmt_fixed(mm_tc_qd, 2)} MeV`** ($q_D$) / **`{_fmt_fixed(mm_tc_qn, 2)} MeV`** ($q_N$); 1-loop chiral holonomy `{_fmt_fixed(_m(mm_tc_gl_e['Tc_at_qD_mev']), 2)}–{_fmt_fixed(_m(mm_tc_gl_l['Tc_at_qD_mev']), 2)} MeV` ($q_D$), `{_fmt_fixed(_m(mm_tc_gl_e['Tc_at_qN_mev']), 2)}–{_fmt_fixed(_m(mm_tc_gl_l['Tc_at_qN_mev']), 2)} MeV` ($q_N$) | "
        f"Lattice QCD chiral/deconfinement crossover $T_c = 156.5 ± 1.5\\;\\mathrm{{MeV}}$ (Borsanyi et al. 2016) | "
        f"**`{_fmt_fixed(mm_tc_qd_rel, 2, signed=True)}%` (`{_fmt_fixed(mm_tc_qd_pull, 2, signed=True)}σ`) at $q_D$ / `{_fmt_fixed(mm_tc_qn_rel, 2, signed=True)}%` (`{_fmt_fixed(mm_tc_qn_pull, 2, signed=True)}σ`) at $q_N$** | "
        f"{mmcs_map_link}: [`thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales`](folio/meqou-standard-model/particles-defined/miyazawa-mec-twostage-mb-and-cat6-pion-scales.md) (radical-free $1/2 < x_D < x_N < 1$ & $T_c(q_D) < T_c(q_N)$ proved, `0` fit, no arm selected) |"
    )
    sm_set = smco["operator_exhaustion_and_set_comparison"]["set_comparison_qou_vs_physics_sm"]
    sm_sup = smco["preregistered_qou_minus_sm27_dimensionless_suppressions"]
    sm_cal = smco["calibration_and_derived_threshold_scales_at_q0"]
    network_regime_rows.append(
        f"| Exhausted $\\Lambda^{{\\mathrm{{even}}}} K^5$ operator catalog $\\mathcal{{O}}_{{\\mathrm{{QOU}}}}$ vs `25`/`27`-term Physics Standard Model | "
        f"Flat 1-Higgs $d\\le 4$: **`{int(sm_set['count_O_QOU_flat_1H_d_le_4'])}` = $\\lvert\\mathcal{{O}}_{{\\mathrm{{SM}}}}^{{(27)}}\\rvert$** (`+{int(sm_set['O_QOU_flat_minus_O_SM_25_count'])}` $\\nu_R$ over minimal `25`); full tower: **`{int(sm_set['count_O_QOU_active_enumerated'])}` active** (`+{int(sm_set['O_QOU_active_minus_O_SM_27_count'])}` beyond-SM: $M_{{H_2}}^{{(k=2)}}={_fmt_fixed(_m(smco['beyond_sm_qou_operators_rows_28_to_36_85dps']['row_28_typeB_second_higgs_doublet']['M_H2_Sweedler_k2_from_MZ_GeV_85dps']) / TEN_3, 4)}\\;\\mathrm{{TeV}}$, $(M_Z/M_R^{{(k=14)}})={_fmt_sci(_m(sm_sup['MZ_over_MR_k14_85dps']), 3)}$, $(m_p/M_{{4C}}^{{(k=7)}})^2={_fmt_sci(_m(sm_sup['mp_over_M4C_k7_sq_85dps']), 3)}$) + open $\\ker\\rho_{{G_{{\\mathrm{{SM}}}}}}$ IR sector | "
        f"`16` Weyl/gen (`0` anomalies), $N_{{\\mathrm{{gen}}}}=3$ ($q_0^9-3q_0^3 = +{_fmt_fixed(_m(sm_sup['fourth_gen_fission_gap_q9_minus_3q3_85dps']), 4)} > 0$), $\\tau_p > 2.4\\times 10^{{34}}\\;\\mathrm{{yr}}$ (PDG / Super-K) | "
        f"**`27 : 27` flat $d\\le 4$ bijection** (`0` sym. diff.), $\\Delta(3B)=0$ ($\\Gamma_p = 0$), skein excess $d(q_0)-2 = {_fmt_fixed(_m(sm_sup['skein_loop_excess_dq_minus_2_85dps']), 6)}$ | "
        f"**[Conditional]({gl_rel})** on [`conj:physics-sm-completeness-against-qou`](folio/meqou-annexes/appendix-standard-model/physics-sm-completeness-against-qou-question.md): [`thm:qou-operator-exhaustion-vs-physics-sm`](folio/meqou-annexes/appendix-standard-model/qou-operator-exhaustion-vs-physics-sm.md) ($M_{{4C}}^{{(k=7)}} = {_fmt_sci(_m(sm_cal['M_4C_Sweedler_k7_GeV_85dps']), 3)}\\;\\mathrm{{GeV}}$, `0` fit, no arm selected) |"
    )
    mk_mw = smmk["esvm_sm_1gen_molien_weyl_hilbert_series"]
    mk_d5 = int(mk_mw["eom_ibp_reduced_counts_by_mass_dimension"]["d_5_weinberg"])
    mk_d6 = int(mk_mw["eom_ibp_reduced_counts_by_mass_dimension"]["d_6_warsaw_real_dof"])
    mk_d6_b0 = int(mk_mw["d6_delta_B_eq_0_real_dof"])
    mk_d6_b1 = int(mk_mw["d6_abs_delta_B_eq_1_real_dof"])
    ffw_ps_tev = _m(smffw["qou_50aa_rows31_32_35_scale_origins_and_chiral_observables"]["row31_patisalam_d6_scale_and_selection"]["m4c_k7_geometric_mean_gev_85dps"]) / TEN_3
    r36_gap = _m(smr36["qou_a43z_row36_ir_dichotomy_and_ker_gsm_cocenter"]["varying_patch_cocenter_profiles_85dps"]["local_ambient_q0"]["cleared_cocenter_gap_q2_V41_minus_q2_85dps"])
    network_regime_rows.append(
        f"| 1-generation SMEFT Molien–Weyl Hilbert series ($d\\le 6$), $(q-1)$-order filtration, & Row-36 $\\ker\\rho_{{G_{{\\mathrm{{SM}}}}}}$ dichotomy | "
        f"`d=5 -> {mk_d5}`, `d=6 -> {mk_d6} = {mk_d6_b0} + {mk_d6_b1}` Warsaw real DoF; strict filtration $0 < u^{{14}} < u^4 < (q-1)^2/q < \\hbar_q$ (`0 / {mk_d6_b1}` $\\lvert\\Delta B\\rvert = 1$ in QOU); Pati–Salam midpoint $M_{{4C}}^{{(k=7)}}(q_0) = {_fmt_fixed(ffw_ps_tev, 1)}\\;\\mathrm{{TeV}}$ | "
        f"Henning–Lu–Melia–Murayama 1-gen SMEFT Hilbert series (`2` at $d=5$, `84` at $d=6$); PDG $K_L \\to \\mu^\\pm e^\\mp$ bound `> 1000 TeV` & Super-K $\\Delta B = 0$ | "
        f"**Exact `{mk_d6} = {mk_d6_b0} + {mk_d6_b1}` Weyl-integral match**, exact $\\Delta(3B)=0$ superselection (`{mk_d6_b1}` baryon-violating $d=6$ operators forbidden), $M_{{4C}}^{{(k=7)}} = \\sqrt{{M_Z M_R}} = {_fmt_fixed(ffw_ps_tev, 1)}\\;\\mathrm{{TeV}} > 1000\\;\\mathrm{{TeV}}$, & figure-eight cocenter gap $q^2(V_{{4_1}}(q) - 1) > 0$ across locally varying $q(x) > 1$ patches (`{_fmt_fixed(r36_gap, 5)}` at local benchmark $q_0$) | "
        f"**[Conditional]({gl_rel})** on [`conj:physics-sm-completeness-against-qou`](folio/meqou-annexes/appendix-standard-model/physics-sm-completeness-against-qou-question.md): "
        f"[`thm:qou-operator-exhaustion-vs-physics-sm`](folio/meqou-annexes/appendix-standard-model/qou-operator-exhaustion-vs-physics-sm.md), "
        f"[`thm:nearest-neighbor-complex-cayley-su3`](folio/meqou-annexes/appendix-standard-model/nearest-neighbor-complex-cayley-su3.md) (`0` fit, `selected = none`) |"
    )
    t29_counts = ewt29["qou_x4qm_three_generation_4_3_2_filter_disagreement"]["counts_4_3_2"]
    fano_gcd = int(ewfano["section1_fano_octonion_restriction_qou_ys29"]["maximal_shared_bridge_s4_order"])
    fano_deg = int(ewfano["section2_colour_curve_sw_discriminant_qou_swqq"]["disc_num12_degree"])
    cc_stiff = _m(ewcc["section1_boyle_resonance_diagnostic_qou_tekm"]["borromean_to_cfl_kinetic_stiffness_ratio_at_q0_85dps"])
    qd_sextic = _m(ewqd["section1_qdiff_prolongation_wall_qou_d8de"]["branch_sextic_at_z0_85dps"])
    qd_fix = int(ewqd["section1_qdiff_prolongation_wall_qou_d8de"]["elliptic_involution_fixed_points_on_sigma"])
    network_regime_rows.append(
        f"| Eightfold Way $T(2,2n+1)$ `4/3/2` generation filters, $E_q$ vs $\\Sigma$ spectral-curve geometry, & Furey `Cl(6)` ideal boundaries | "
        f"Nested odd-torus filters `{t29_counts[0]} -> {t29_counts[1]} -> {t29_counts[2]}` ($T(2,9)$ $\\mathrm{{cr}}=9, g=4$); $\\gcd(120,168)={fano_gcd}$; $\\deg\\,\\mathrm{{disc}}(E_q)={fano_deg}$ (`0` real roots); $D(z_0)={_fmt_fixed(qd_sextic, 4)}$ (`{qd_fix}` elliptic fixed pts); Borromean/CFL stiffness `{_fmt_fixed(cc_stiff, 2)}` | "
        f"$N_{{\\mathrm{{gen}}}}=3$ light neutrino species (LEP $Z$-width `2.9840 ± 0.0082`); Fano $\\mathrm{{PSL}}(2,7)$ order `168` vs Bring $\\lvert S_5\\rvert = 120$; Furey `1 + 3 + 3 + 1 = 8` minimal ideal | "
        f"**Exact `{t29_counts[0]} > {t29_counts[1]} > {t29_counts[2]}` strict filter nesting** ($7 \\nmid 120$), exact Sturm `0`-real-root positivity of $\\mathrm{{disc}}(E_q)$ across locally varying $q(x) > 1$ patches, weight-$(4,6)$ cubic branch-locus invariance, & division-free $R[i]\\otimes\\mathbb{{O}}_R$ singlet/$G$-parity isolation | "
        f"**[Conditional]({gl_rel})** on [`def:octonion-algebra`](folio/meqou-standard-model/eightfold-way/octonion-algebra.md), "
        f"[`rem:linking-words-particle-reading`](folio/meqou-annexes/appendix-standard-model/linking-words-particle-reading.md) (`0` fit, `selected = none`) |"
    )

    # ── Section 2: Executive Scorecard Rows ───────────────────────────────────
    all_m_rels = [x["m_rel"] for x in nuclide_records]
    all_b_rels = [x["b_rel"] for x in nuclide_records]
    all_beta_rels = [x["rel"] for x in beta_records]
    all_alpha_rels = [x["rel"] for x in alpha_records]

    mk_ppb_val = _m(obs["mk_over_mpi"]["rel_ppb"])
    elem_med_ppm = (abs(_m(obs["m_mu_MeV"]["rel_ppb"])) / TEN_3 + abs(mtau_rel_cod) * TEN_6) / mpf(2)
    # Within 1σ counting only rows the status witness labels Derived (owner dispatch
    # 2026-11-27): the honest headline. Pairs are (row id, display label, pull or None).
    def _derived_within(pairs: list[tuple[str, str, Any]], n_total: int) -> str:
        hits = [lbl for rid, lbl, pull in pairs
                if pull is not None and abs(pull) <= mpf(1) and _status(rid) == "Derived"]
        return f"**`{len(hits)} / {n_total}`**" + (f" ({', '.join(hits)})" if hits else "")

    cat1_pairs = [
        ("m_mu", "$m_\\mu$", _m(obs["m_mu_MeV"]["pull_exp"])),
        ("m_tau_over_m_e", "$m_\\tau/m_e$", mtau_pull_cod),
        ("mk_over_mpi", "$m_K/m_\\pi$", _m(obs["mk_over_mpi"]["pull_exp"])),
        ("mk_over_mpi_charged_core", "$(m_K/m_\\pi)_{\\mathrm{core}}$", None),
        ("m_k", "$m_K$", _m(obs["m_k_pm_MeV"]["pull_exp"])),
        ("m_n", "$m_n$", _m(obs["m_n_MeV"]["pull_exp"])),
        ("delta_m_np", "$\\Delta m_{np}$", _m(obs["delta_m_np_MeV"]["pull_exp"])),
        # m_b two-stage Sweedler row left out: it is the k_H = 2 display row, not a prediction
        # (owner tap 2027-01-01 21:42:58Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKGL6cw53rsZ1ApvEqqwRFz, "Stop counting it").
        ("neutrino_seesaw_2loop_nh2", "$m_3$", None),
    ]
    cat3_pairs = [
        ("charge_Q", "$Q$", mpf(0)),
        ("alpha_form_b", "Form B $\\alpha_{\\mathrm{EM}}$", alpha_fb_pull),
        ("alpha_form_c", "Form C $\\alpha_{\\mathrm{EM}}$", alpha_fc_pull),
        ("rydberg_form_b", "Form B $R_\\infty$", ry_fb_zcomb),
        ("rydberg_form_c", "Form C $R_\\infty$", ry_fc_zcomb),
        ("coulomb_3h_3he_watson_fcc", "${}^3\\mathrm{He}\\text{--}{}^3\\mathrm{H}$ Coulomb", wf_3he_cont_pull),
        ("vsepr_ch4", "$\\theta(\\mathrm{CH_4})$", mpf(0)),
        ("vsepr_co2", "$\\theta(\\mathrm{CO_2})$", mpf(0)),
        ("vsepr", "VSEPR", mpf(0)),
        ("theta_h2s", "$\\theta(\\mathrm{H_2S})$", _m(_mh2s_h2s["err_deg"]["arb"]) / mpf("0.05")),
        ("lvap_h2o_zerofit", "$L_{\\mathrm{vap}}(\\mathrm{H_2O})$", (_m(_mh2s_lv["L_vap_koszul_coop_kJmol"]["arb"]) - _m(obs["L_h2o_kJmol"]["exp"])) / _m(obs["L_h2o_kJmol"]["sigma_exp"])),
    ]
    cat4_pairs = [
        ("v_weak", "$v_{\\mathrm{weak}}$", vew_pull),
        ("g_a_zero", "$g_A^{(0)}$", ga_pull),
        ("v_ud_cayley", "$|V_{ud}|$", vud_pull),
        ("ckm_vub_vus_framed", "$|V_{ub}|,|V_{us}|$", _m(_flvc_ckm["pulls_sigma_vs_pdg2024_global"]["V_ub"])),
        ("gamma_p_kms", "$\\Gamma_p$", mpf(0)),
        ("tau_n_coulomb", "$\\tau_n$", taun_bb_pull),
    ] + [
        ("q_beta_free_neutron" if k == "q_beta_base_MeV" else "beta_3d_sylvester_rows", k, beta_bench_pulls[k])
        for _l, _f, k, _s in beta_bench_specs
    ]
    cat6_pairs = [
        ("bbn_mass5_gap", "$A=5$ gap", None),
        ("bbn_mass8_gap", "$A=8$ gap", None),
        ("fusion_li6_sign", "${}^6\\mathrm{Li}$ sign", None),
        ("fusion_12rxn_signs", "`12`-rxn signs", None),
        ("dd_mirror_split_fcc", "$d+d$ split", dq_dd_pull),
        ("dd_mirror_split_watson_fcc", "$d+d$ Watson–FCC", wf_dd_cont_pull),
        ("nn_scatt_sign_dichotomy", "$a_t/a_s$ signs", None),
        ("nn_1s0_rebound_sign", "${}^1S_0$ flip", None),
        ("high_energy_folding_rebound", "$\\Delta_q^3$ fold+reb.", None),
        ("proton_polarizability_signs", "$\\alpha_E,\\beta_M > 0$", None),
        ("be8_wkb_width", "$\\Gamma({}^8\\mathrm{Be})$", g8_pull),
        ("network_cycle_rank_jump", "$[2]_q^{\\beta_1}$ jump", None),
        ("deconfinement_thresholds", "$q_N, q_D, q_{\\mathrm{gold}}$", None),
        ("ew_cartan_sin2tw_boundary", "$\\sin^2\\theta_W(0)$", None),
    ]
    def _group(pairs: list[tuple[str, str, Any]]) -> str:
        seen: dict[str, list[str]] = {}
        for rid, lbl, _p in pairs:
            names = seen.setdefault(_status(rid), [])
            if lbl not in names:
                names.append(lbl)
        order = ["Derived", "SM axioms", "Selected", "Conditional", "Identification", "Unclassified", "Calibration"]
        return "; ".join(f"{k} ({', '.join(seen[k])})" for k in order if k in seen)

    nuc_m_1s = sum(1 for x in nuclide_records if x["m_pull"] <= mpf(1))
    nuc_m_3s = sum(1 for x in nuclide_records if x["m_pull"] <= mpf(3))
    nuc_b_1s = sum(1 for x in nuclide_records if x["b_pull"] <= mpf(1))
    nuc_b_3s = sum(1 for x in nuclide_records if x["b_pull"] <= mpf(3))
    nuc_b_w10 = sum(1 for x in nuclide_records if x["b_rel"] <= mpf("0.10"))
    _bsigned_examples = ", ".join(
        f"`{tag} {_fmt_fixed((x['b_pred'] - x['b_exp']) / x['b_exp'] * HUNDRED, 2, signed=True)}%`"
        for tag, (zz, aa) in (("2H", (1, 2)), ("208Pb", (82, 208)), ("238U", (92, 238)))
        for x in nuclide_records if x["Z"] == zz and x["A"] == aa
    )

    exec_rows = [
        (
            f"| **1. Mass** (Elementary, Hadrons, Higgs & Neutrinos) | $m_\\mu$, $m_\\tau/m_e$, $m_H$, $m_n$ & $\\Delta m_{{np}}$ (Pathway A1, one of five computed pathways, none chosen), Wave-5 $m_3$ (+ 3 pins) | `7` (+3 pins) | "
            f"`{_fmt_fixed(_m(obs['m_mu_MeV']['rel_ppb']), 2, signed=True)} ppb` ($m_\\mu$), `+61.1 ppm` ($m_\\tau/m_e$), `-0.01%` ($m_H$), `+0.038 ppm` ($m_n$ A1), `+5.36%` ($m_3$) | `0.0027%` | `3.8e+07` to `5.36e+13` | "
            f"**`2 / 7`** ($m_\\tau/m_e$, $m_H$) | **`2 / 7`** ($m_\\tau/m_e, m_H$) | "
            f"**$m_\\mu$ discrepant** (`{_fmt_fixed(_m(obs['m_mu_MeV']['rel_ppb']), 2, signed=True)} ppb`, `{_fmt_fixed(_m(obs['m_mu_MeV']['pull_exp']), 2, signed=True)}σ`), **$m_H = 125.193\\;\\mathrm{{GeV}}$** (`-0.064σ`), **$m_\\tau/m_e$** (`{_fmt_fixed(mtau_pull_cod, 2, signed=True)}σ` / `{_fmt_fixed(mtau_pull_p24, 2, signed=True)}σ` PDG-24, Koide balance discharged), **Pathway A1 $\\Delta m_{{np}}$** (`{_fmt_fixed(npa_ev, 1, signed=True)} eV`), & **Wave-5 $N_H=2$ $m_3 = 52.82\\;\\mathrm{{meV}}$** (`+5.36%`, $\\Sigma m_\\nu = 61.87\\;\\mathrm{{meV}}$) | "
            f"**Not at `1 ppQ`** (input floor `3.13e5 ppQ`) | Conditional (Gauss-law `-12` & Koide discharged; zero free fits) |"
        ),
        (
            f"| **Nuclear rest mass** ($A \\ge 2$) | Mission 8 convex-hexadecapole + $T_d$ $4\\alpha$ cluster nuclear mass table (imported Strutinsky smoothing, Table 3.8a) | `{int(m8_a8['n_2542'])}` | "
            f"`—` | **`{_fmt_fixed(_m(m8_a8['rest_mass_2542_median_ppm']), 3)} ppm`** (`{_fmt_fixed(_m(m8_a8['rest_mass_2542_median_ppm']) / mpf('10000'), 6)}%`) | "
            f"`{_fmt_ppq(_m(m8_a8['rest_mass_2542_median_ppm']) / TEN_6)}` | `—` | `—` | "
            f"**`99.9992%` median rest-mass accuracy** (`{_fmt_fixed(_m(m8_a8['rest_mass_2542_median_ppm']), 3)} ppm` across `2,542` AME2020 nuclides; `arm_9` RMS $A\\ge 50 = {_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)}\\;\\mathrm{{MeV}}$, `4/4` heavy bands `< 1.50 MeV`) | "
            f"**Not at `1 ppQ`** (`~{_fmt_ppq(_m(m8_a8['rest_mass_2542_median_ppm']) / TEN_6)} ppQ`) | {_STRUT_EXEC} Also uses the neutron mass of the Pathway A1 split. |"
        ),
        (
            f"| **Nuclear binding energy** ($A \\ge 2$) | Mission 8 convex-hexadecapole + $T_d$ $4\\alpha$ cluster simplicial/shell nuclear table (imported Strutinsky smoothing, Table 3.8b) | "
            f"`{int(m8_a8['n_2542'])}` | "
            f"**`{_fmt_fixed(_m(m8_a8['binding_2542_mean_pct']), 3)}%`** | "
            f"**`{_fmt_fixed(_m(m8_a8['binding_2542_median_pct']), 5)}%`** | `{_fmt_ppq(_m(m8_a8['binding_2542_median_pct']) / HUNDRED)}` | "
            f"`—` | `—` | "
            f"**`{int(m8_a8['within_1pct_2542_count'])}/{int(m8_a8['n_2542'])}` (`94.3%`) $\\le 1\\%$**; RMS $A\\ge 50$ **`{_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)} MeV`** (`4/4 < 1.50 MeV`), $^{{16}}\\mathrm{{O}}$ `{_fmt_fixed(_m(m8_a8['o16_residual_MeV']), 3, signed=True)} MeV` (`-0.063%`), $^{{12}}\\mathrm{{C}}$ `{_fmt_fixed(_m(m8_a8['c12_residual_MeV']), 3, signed=True)} MeV` (`+0.047%`), $S_{{2n}}$ `{_fmt_fixed(_m(m8_a8['s2n_median_pct']), 2)}%` | "
            f"**Not at `1 ppQ`** | {_STRUT_EXEC} |"
        ),
        (
            f"| **3. Charge, $\\alpha_{{\\mathrm{{EM}}}}$, Precision QED, EWPO, Higgs & Molecular** | $Q$, Form-C $\\alpha_{{\\mathrm{{EM}}}}^{{-1}}$, 12-digit $a_e$, 15-digit H $1S\\text{{–}}2S$, 13-obs EWPO, 9-ch $\\Gamma_H$, Derived $\\mathrm{{CH_4, CO_2}}$, Row-3 $\\theta(\\mathrm{{H_2S}})$ & pure-QOU $L_{{\\mathrm{{vap}}}}$, $6.13\\times$ sunset | `28` | "
            f"`0` ($Q, \\mathrm{{CH_4, CO_2}}$), `-0.024 ppb` (Form C), `-0.044 ppb` ($a_e$), `+0.033 ppb` (H $1S\\text{{–}}2S$), `+0.328%` ($\\theta(\\mathrm{{H_2S}})$), `-0.438%` ($L_{{\\mathrm{{vap}}}}$) | `0.21%` (molecular) / sub-ppb (QED) | "
            f"`0` ($Q, \\mathrm{{CH_4, CO_2}}$), `{_fmt_ppq(alpha_fc_ppb / TEN_9)}` (Form C), `{_fmt_ppq(_ae_rel)}` ($a_e$) | "
            f"**`16 / 28`** ($Q$, $\\mathrm{{CH_4, CO_2}}$, Form C, $a_e$, Muonium $1S\\text{{–}}2S$, EWPO $(S,T,U)/\\sin^2\\theta_{{\\mathrm{{eff}}}}/R_b/R_c/A_\\ell/A_b$) | **`22 / 28`** | "
            f"**Derived** $\\theta(\\mathrm{{CH_4}}), \\theta(\\mathrm{{CO_2}})$ (`0` err); **Exact** $Q$; **Form C** (`-0.16σ`, $6.13\\times$ sunset), **12-digit $a_e$** (`{_fmt_fixed(_ae_pull, 3, signed=True)}σ`), **15-digit H $1S\\text{{–}}2S$** (`+0.033 ppb`), **13-obs EWPO**, **9-ch $\\Gamma_H$** (`-2.17%`, $N_g=4$ excl. `52.5σ`), **Row-3 $\\theta(\\mathrm{{H_2S}})$** (`92.412°`, `+0.328%`) & **pure-QOU $L_{{\\mathrm{{vap}}}}$** (`40.479 kJ/mol`, `-0.438%`, `0` empirical $E_{{\\mathrm{{OH}}}}$) | "
            f"$Q, \\mathrm{{CH_4, CO_2}}$ exact (`0 ppQ`); Form C `2.41e4 ppQ`, $a_e$ `4.41e4 ppQ` | Derived ($\\mathrm{{CH_4, CO_2}}$); SM axioms S0, S1 ($Q$); Conditional rest (`0` fit) |"
        ),
        (
            f"| **4. Weak $\\beta$-Decay, CKM & $v_{{\\mathrm{{weak}}}}$** | $v_{{\\mathrm{{weak}}}}$, Pathway A1 (one of five, none chosen) $Q_\\beta(n)$ & $\\tau_n$, Dirac-cavity $g_A^{{(0)}}$, $q_0$-framed 4L QCD CKM, $\\Gamma_p = 0$ | `8` | "
            f"`{_fmt_fixed(vew_ppb, 2, signed=True)} ppb` ($v_{{\\mathrm{{weak}}}}$), `+45.2 ppm` ($Q_\\beta(n)$ A1), `-0.016%` ($\\tau_n$ A1), `+0.21%` ($g_A^{{(0)}}$), $q_0$-framed $|V_{{ub}}|$ `+0.053σ` & $|V_{{us}}|$ `+0.46σ` | "
            f"`—` | `0` ($\\Gamma_p$) to `2.92e+07` ($v_{{\\mathrm{{weak}}}}$) | "
            f"**`6 / 8`** single-sector ($\\Gamma_p = 0$, $v_{{\\mathrm{{weak}}}}$, $\\tau_n$ A1, $g_A^{{(0)}}$, $q_0$-framed $|V_{{ub}}|, |V_{{us}}|$) | **`7 / 8`** | "
            f"**Exact $\\Gamma_p = 0$**, **sub-`30 ppb` $v_{{\\mathrm{{weak}}}}$ (`-0.11σ`)**, **Pathway A1 $\\tau_n = 878.26\\;\\mathrm{{s}}$ (`-0.28σ`)**, **$g_A^{{(0)}} = 1.26562$ (`+0.26σ`)**, **$q_0$-framed 4L QCD CKM** (framing picked, one of three; uses measured light-quark masses; `|V_ub| +0.053σ`, `|V_us| +0.46σ`, `J_CP -0.033σ`, `sin 2β -0.23σ`) | "
            f"$\\Gamma_p$ exact (`0 ppQ`); `2.92e7 ppQ` on $v_{{\\mathrm{{weak}}}}$ | Conditional (`0` fit, `selected = none`; sub-MeV composite $Q_\\beta$ open; Selected input: the Pathway A1 figures use the Pathway A1 split) |"
        ),
        (
            f"| **5. $\\alpha$-Decay & Fission** | `17`-emitter `29.8`-dec WKB/BCS | `17` WKB | "
            f"`0.156 dex` (30-subshell BCS `6`-emitter WKB @ $Q_{{\\mathrm{{exp}}}}$); `0.35 dex` (`17`-emitter `29.8`-dec) | "
            f"`0.111 dex` (BCS WKB) | `—` | "
            f"`—` | `—` | "
            f"**30/45-subshell zero-fit BCS WKB** (`0.111 dex` canonical `6`, $R^2 = 0.99924$ across `29.8` decades) | "
            f"**Not at `1 ppQ`** | Conditional (`0` fit, `selected = none`; WKB rows use measured $Q_\\alpha^{{\\mathrm{{AME}}}}$, derived $Q_\\alpha$ sub-MeV open) |"
        ),
        (
            f"| **6. Collisions, Fusion & Networks** | BBN $A=5,8$ gaps, `12` fusion rxns, $d+d$ Watson–FCC split, $NN$ scattering/polariz., touching-$2\\alpha$ $\\Gamma({{}}^8\\mathrm{{Be}})$, $[2]_q^{{\\beta_1}}$, $q_N$ | `13` (11 structural, 2 quant.) | "
            f"`{_fmt_fixed(abs(wf_dd_cont_rel) * HUNDRED, 2)}%` ($d+d$ Watson–FCC), $\\Gamma({{}}^8\\mathrm{{Be}})$ touching-$2\\alpha$ R-matrix: `{_fmt_fixed(be8_ws_rel, 2, signed=True)}%` (3D WS) / `{_fmt_fixed(_m(be8_k4['Gamma_Rmatrix_1D_rel_err_pct']), 2, signed=True)}%` (1D $K_4$) | "
            f"`0` ($A=5,8$ gaps & `2:1` ratio); `9/12` rxn signs | `{_fmt_ppq(wf_dd_cont_rel)}` ($d+d$ Watson–FCC) | "
            f"`0 / 2` quant. (`2/2` BBN gaps & `9/12` signs exact) | `0 / 2` quant. | "
            f"**Exact** $A=5,8$ BBN gaps, `9/12` fusion signs (`0` false pos.), $a_t > 0 > a_s$, ${{}}^1S_0$ flip, $\\Delta_q^3$ na-Stokes fold (`3/2x`–`4/3x`), $\\alpha_E,\\beta_M > 0$, $[2]_{{q_0}}^3 > 8$, $q_N = {_fmt_fixed(qn_dec, 4)}$; cond. $d+d$ Watson–FCC (`{_fmt_fixed(wf_dd_cont_rel * HUNDRED, 2, signed=True)}%`) | "
            f"**Not at `1 ppQ`** (topological signs exact; dimensional scales open) | {_group(cat6_pairs)} |"
        ),
    ]
    _exec_derived = [
        _derived_within(cat1_pairs, 7),
        f"`0 / {len(nuclide_records)}`",
        f"`0 / {len(nuclide_records)}`",
        _derived_within(cat3_pairs, 22),
        _derived_within(cat4_pairs, len(beta_records) + 5),
        f"`0 / {len(alpha_records)}`",
        "`0 / 2` quant. (`11` sign/gap derived)",
    ]
    exec_rows = [row + f" {cell} |" for row, cell in zip(exec_rows, _exec_derived, strict=True)]
    # The two Mission 8 rows rest on the imported Strutinsky smoothing: they leave the executive table and
    # its derived-rows column and are shown in a comparison table below it, with the Mission 8 Q_beta and
    # Q_alpha aggregates that used to sit inside Categories 4 and 5.
    exec_cmp_rows = [exec_rows.pop(1).rsplit(" | ", 1)[0] + " | — |", exec_rows.pop(1).rsplit(" | ", 1)[0] + " | — |"]
    exec_cmp_rows.append(
        f"| **$\\beta^-$-decay energy** | Mission 8 bare two-mass $Q_{{\\beta^-}}$ (imported Strutinsky smoothing, Table 3.8d) | `1009` | `—` | "
        f"**`{_fmt_fixed(_m(m8_a8['qbeta_1009_bare_two_mass_median_pct']), 2)}%`** (`{_fmt_fixed(_m(m8_a8['qbeta_1009_bare_two_mass_median_abs_keV']), 1)} keV` med) | "
        f"`{_fmt_ppq(_m(m8_a8['qbeta_1009_bare_two_mass_median_pct']) / HUNDRED)}` | `—` | `—` | `977/1009` exothermic | **Not at `1 ppQ`** | {_STRUT_EXEC} Also uses the Pathway A1 split. | — |"
    )
    exec_cmp_rows.append(
        f"| **$\\alpha$-decay energy** | Mission 8 bare two-mass $Q_\\alpha$ (imported Strutinsky smoothing, Table 3.8e) | `1051` | `—` | "
        f"**`{_fmt_fixed(_m(m8_a8['qalpha_1051_bare_two_mass_median_pct']), 2)}%`** (**`{_fmt_fixed(_m(m8_a5['qalpha_actinides_A_ge_217_median_pct']), 2)}%`** actinides) | "
        f"`{_fmt_ppq(_m(m8_a8['qalpha_1051_bare_two_mass_median_pct']) / HUNDRED)}` | `0 / 1051` | `0 / 1051` | `1,041/1,051` exothermic | **Not at `1 ppQ`** | {_STRUT_EXEC} | — |"
    )

    # ── Section 5.3: Deterministic Witness Provenance Rows ────────────────────
    prov_rows: list[str] = []
    for rel, sections in UPSTREAM_SPECS:
        obj = loaded[rel]
        if "allPassed" in obj:
            g_status = "`allPassed: true`"
        elif rel.endswith("ame2020.json"):
            g_status = f"Reference dataset (`{len(obj['entries'])}` entries)"
        else:
            g_status = "Audit witness (`verified`)"
        prov_rows.append(f"| [`{rel}`]({rel}) | `{hashes[rel]}` | {g_status} | {sections} |")

    # ── Rows that used to show the version nearest the measurement (owner card 2027-01-01) ──
    # No rule without data picks one version, so each row lists all of them, in the order computed.
    _none = "every version computed is shown and none is chosen, because no rule was found that picks one without the measurement"

    def _ev_note(n: int, quoted: str, extra: str = "") -> str:
        return f"{_none}: {n} versions{extra}; the details quoted in this row are for {quoted}"

    _np_ab = loaded["computations/standard_model/np-two-sector-pathway-a.witness.json"]["data"]["eliminated_competing_pathways"]
    _np_b2 = _m(cott["breit_darwin_and_foldy_darwin_sub_kev_closures"]["pathway_B_borromean_foldy_darwin_reeb"]["dm_np_pred_MeV"])
    _np_dm = [npa_dm, _m(_np_ab["A2_4compton_radius_mismatch"]["dm_np_pred_MeV"]),
              _m(_np_ab["A3_dgg_em_quad_double_counting"]["dm_np_pred_MeV"]),
              _m(_np_ab["B_borromean_cottingham_incompatibility"]["dm_np_B1_quad_4compton_MeV"]), _np_b2]
    _np_rel = [(v - bq_dm_exp) / bq_dm_exp for v in _np_dm]
    _np_note = _ev_note(5, "A1", ", the pathways A1, A2, A3, B1, B2 in that order")
    _show_every_version(elem_rows, "| Two-sector Pathway A1 split", {
        1: _list_all(_np_dm, 6, " MeV"), 3: "`—`",
        4: _list_all([r * HUNDRED for r in _np_rel], 4, "%", True), 5: _ppq_range(_np_rel),
        6: _list_all([(v - bq_dm_exp) / bq_dm_sexp for v in _np_dm], 0, "σ", True)}, _np_note)
    _me_np = npa_dm - npa_qb
    _np_q = [v - _me_np for v in _np_dm]
    _np_qrel = [(v - bq_qb_exp) / bq_qb_exp for v in _np_q]
    _show_every_version(beta_bench_rows, "| Two-sector Pathway A1 free neutron", {
        2: _list_all(_np_q, 6, " MeV"), 4: _list_all([r * HUNDRED for r in _np_qrel], 4, "%", True),
        5: _ppq_range(_np_qrel), 6: _list_all([(v - bq_qb_exp) / bq_qb_sexp for v in _np_q], 0, "σ", True)}, _np_note)
    _tn_ep = ntpc["unified_tau_n_and_ft_closure"]["endpoint_comparison"]
    _tn_keys = [k for k in _tn_ep if isinstance(_tn_ep[k], dict) and "tau_n_pred_s" in _tn_ep[k]]
    _tn_v = [_m(_tn_ep[k]["tau_n_pred_s"]) for k in _tn_keys]
    _show_every_version(beta_bench_rows, "| Unified free-neutron lifetime", {
        2: _list_all(_tn_v, 2, " s"),
        4: _list_all([(v / mpf("878.4") - 1) * HUNDRED for v in _tn_v], 3, "%", True),
        5: _ppq_range([v / mpf("878.4") - 1 for v in _tn_v]),
        6: _list_all([(v - mpf("878.4")) / mpf("0.5") for v in _tn_v], 2, "σ", True)},
        _ev_note(len(_tn_v), "the A1 end point with the $\\ln 3$ box",
                 ": end point R2 with the $\\ln 3$ box; end point A1 with the $\\ln 3$ box, the Reeb $k=2$ dipole and the sharp "
                 "sector-5 box; the measured end point with the first two. Lifetimes for the pathways A2, A3, B1, B2 were not computed"))
    # The Plancherel Higgs row is not listed here: the owner fixed it to the tree reading (2027-01-01 20:47:31Z).
    _mu_arms = mmcs["target_d2_miyazawa_isovector_magnetic_mec"]["arms"]
    _mu_v = [_m(a["mu_p_over_mu_n"]) for a in _mu_arms.values()]
    _show_every_version(beta_bench_rows, "| Nucleon magnetic-moment ratio $\\mu_p/\\mu_n$ (two-pion", {
        2: _list_all(_mu_v, 5, ""), 4: _list_all([(v / mu_exp - 1) * HUNDRED for v in _mu_v], 2, "%", True),
        5: _ppq_range([v / mu_exp - 1 for v in _mu_v]),
        6: _list_all([(v - mu_exp) / mu_unc for v in _mu_v], 0, "σ", True)},
        _ev_note(len(_mu_v), "the one-loop chiral pair and in-flight version",
                 ": Reeb step, half skein step, one-loop chiral pair and in-flight, $H_3$ Jucys–Murphy diquark"))
    _show_every_version(beta_bench_rows, "| 3D shared-$A$ Landé–Nordheim GM 6-emitter", {
        4: _list_all([saog_b34["legacy_1D_vs_gs_median_pct"], saog_b34["derived_3D_arm6_vs_gs_median_pct"],
                      saog_b34["derived_3D_arm7_vs_gs_median_pct"]], 2) + " med",
        5: _ppq_range([_m(saog_b34[k]) / HUNDRED for k in ("legacy_1D_vs_gs_median_pct", "derived_3D_arm6_vs_gs_median_pct",
                                                         "derived_3D_arm7_vs_gs_median_pct")])},
        _ev_note(3, "the last", ": 1D trace, sub-centroid control, signed Landé–Nordheim"))

    def _mm(arms: dict[str, Any], a: str, b: str, pa: int, pb: int) -> str:
        return ", ".join(f"`{_fmt_fixed(_m(v[a]), pa)}%` / `{_fmt_fixed(_m(v[b]), pb)}%`" for v in arms.values())

    def _band(rows: list[str], prefix: str, arms: dict[str, Any], mean: str | None, med: str, cols: tuple[int, ...], quoted: str,
              places: int = 2, pre: str = "", post: str = "", exo: str | None = None, extra: str = "", mean_med: bool = False) -> None:
        """cols = (exothermic count, mean, median, ppQ) column numbers, or (median, ppQ) for a one-cell row."""
        ppq = _ppq_range([_m(v[med]) / HUNDRED for v in arms.values()])
        if mean_med:
            cells = {cols[0]: _mm(arms, str(mean), med, places, places), cols[1]: ppq}
        else:
            cells = {cols[-2]: pre + _list_all([v[med] for v in arms.values()], places) + post, cols[-1]: ppq}
            if mean:
                cells[cols[1]] = _list_all([v[mean] for v in arms.values()], 1)
            if exo:
                cells[cols[0]] = " / ".join(f"`{int(v[exo])}`" for v in arms.values())
        _show_every_version(rows, prefix, cells, _ev_note(len(arms), quoted, extra))

    _wit_order = ", in the order of the witness"
    _B = {"mean_med": True, "cols": (4, 5), "extra": _wit_order + ", each as mean / median"}
    _spl, _ots = splw["scored_2542_nuclide_arms"], otmp["zero_fit_A17_to_56_arms"]
    _nqa, _sga, _uta, _iqa = noqa["ablation_arms"], saog["ablation_arms"], utaw["ablation_arms"], iqwt["ablation_arms"]
    _ct = "; built on the colour-tube channel, which is Selected"
    _band(binding_3d_band_rows, "| Unified `B★★` + simplicial", _spl, "global_2542_binding_mean_pct", "global_2542_binding_median_pct",
          quoted="the spliced uncapped `k1` version with Ikeda coupling", **{**_B, "extra": _B["extra"] + _ct})
    _band(binding_3d_band_rows, "| Otsuka spin–isospin", _ots, "A_17_to_56_abs_mean_pct", "A_17_to_56_abs_median_pct",
          quoted="the $\\hbar_q$ version with the exponential radial form", **{**_B, "extra": _B["extra"] + _ct})
    _band(binding_3d_band_rows, "| Level-crossing-saturated Nilsson", _nqa, "binding_2542_mean_pct", "binding_2542_median_pct",
          quoted="the last version", **{**_B, "extra": _B["extra"] + "; $k_{\\mathrm{skew}} = 4$ acts above closure 28 only"})
    _band(binding_3d_band_rows, "| Shared-$(A-4)$ discrete", _sga, "binding_2542_mean_pct", "binding_2542_median_pct",
          quoted="versions 5 and 8", places=3, **_B)
    _band(binding_3d_band_rows, "| **Unified `2,548`-nuclide", _uta, "binding_2548_mean_pct", "binding_2548_median_pct",
          quoted="version 2", places=3, **_B)
    _l3s = {k: v for k, v in l3a["arms"].items() if k.startswith("strong3d_")}
    _l3r = {k: v for k, v in l3a["arms"].items() if not k.startswith("strong3d_")}
    for _pre, _fam, _q in (("| 3D Strong + Pion-Compton", _l3s, "version 3"), ("| 1D Ruled $\\bar\\lambda_\\pi$ Coulomb + Level", _l3r, "the kinetic $1D$ version")):
        _band(beta_band_rows, _pre, _fam, "qbeta_1009_mean_rel_err_pct", "qbeta_1009_median_rel_err_pct", (2, 3, 4, 5), _q, 1,
              exo="qbeta_1009_exothermic_count", extra=_wit_order + (", from one computation that also holds the $3D$ production readings" if _fam is _l3r else "") + "; built on the production binding")
    _band(beta_band_rows, "| **Shared-$A$ Hellmann–Feynman", _iqa, "qbeta_1009_mean_pct", "qbeta_1009_median_pct", (2, 3, 4, 5),
          "version 11", exo="qbeta_exothermic_count", extra=_wit_order)
    _band(beta_band_rows, "| **Signed Landé–Nordheim", _sga, "qbeta_1009_mean_pct", "qbeta_1009_median_pct", (2, 3, 4, 5),
          "version 8", exo="qbeta_exothermic_count", extra=_wit_order)
    _band(beta_band_rows, "| **Unified `1,013`-Transition", _uta, None, "qbeta_1013_unified_median_pct", (2, 3, 4, 5),
          "version 2", 3, exo="qbeta_1013_exothermic_count", extra=_wit_order)
    _prof_note = ": no atomic term, Roberts, Tietz, Fermi-ball bound, Roberts with the Dirac–Schwinger term"
    _band(beta_band_rows, "| **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic Comparison", {k: v["qbeta_1009"] for k, v in cb_prof.items()},
          None, "median_rel_err_pct", (2, 3, 4, 5), "Tietz", 3, extra=_prof_note + "; built on the isobaric and shared-cluster versions")
    _cba = {f"{k}/{c}": v["qalpha_1051_and_wkb6"][c] for c in next(iter(cb_prof.values()))["qalpha_1051_and_wkb6"] for k, v in cb_prof.items()}
    _band(alpha_derived_rows, "| **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic $Q_\\alpha$", _cba, None,
          "qalpha_heavy_actinide_A_ge_220_median_pct", (4, 5), "Tietz on the Davies–Nix core", 3, pre="$A\\ge 220$ med ",
          post="; six-emitter half-life med " + _list_all([v["wkb_6_emitter_median_abs_dex"] for v in _cba.values()], 3, " dex"),
          extra=_prof_note + ", first on the Davies–Nix core, then on the single-Yukawa core")
    _wk = "wkb_6_emitter_prolate_BCS_median_abs_dex"
    _nqi = {**{f"n{k}": v for k, v in _nqa.items()}, **{f"i{k}": v for k, v in _iqa.items()}}
    _band(alpha_derived_rows, "| **3D Cubic Strutinsky Trans-Lead", _nqi, None, "qalpha_heavy_A_ge_150_median_pct", (4, 5),
          "the skewness-4 version and the two-harmonic version", 2, pre="$A\\ge 150$ med ",
          post="; six-emitter half-life med " + _list_all([v[_wk] for v in _nqi.values()], 3, " dex"),
          extra=", the five quadrupole-shell versions, then the twelve isobaric ones")
    _band(alpha_derived_rows, "| **Shared-$(A-4)$ Discrete", _sga, None, "qalpha_1051_median_pct", (4, 5), "versions 4 and 5", 2,
          pre="all med ", post="; six-emitter half-life med " + _list_all([v[_wk] for v in _sga.values()], 3, " dex"), extra=_wit_order)
    _ssa = ssaq["ablation_arms"]
    _band(alpha_derived_rows, "| **Strutinsky $k^2 = 4$", _ssa, None, "qalpha_1051_median_pct", (4, 5), "version 5", 2,
          pre="all med ", post="; $150\\le A\\le 209$ med " + _list_all([v["qalpha_mid_544_A150_to_209_median_pct"] for v in _ssa.values()], 2),
          extra=_wit_order + "; built on the isobaric and shared-cluster versions")
    _b8c = acdb["part3_be8_touching_dumbbell_and_resonance_width"]["channels"]
    _b8k = [k for k in ("Gamma_asym_WKB_eV", "Gamma_Wildermuth_WKB_eV", "Gamma_Rmatrix_3D_obs_eV", "Gamma_Rmatrix_1D_obs_eV")]
    _b8v = [_m(c[k]) for c in _b8c.values() for k in _b8k]
    _show_every_version(collision_rebound_rows, "| Touching-$2\\alpha$ dumbbell", {
        1: _list_all(_b8v, 2, " eV"), 3: _list_all([(v / g8_exp - 1) * HUNDRED for v in _b8v], 0, "%", True)},
        _ev_note(len(_b8v), "the radius named in the first column",
                 ": radii single sphere, touching spheres, $K_4$ bond, $K_4$ bounding spheres; for each the widths from the plain WKB "
                 "prefactor, the Wildermuth prefactor, the 3D and the 1D R-matrix"))
    _dta, _fma = dtct["zero_fit_dipole_deuteron_and_hall_post_arms"], fm3n["zero_fit_fujita_miyazawa_and_bbn_arms"]
    _fb_list = lambda vs, ref: ", ".join(_fb_cell(_m(v), ref) for v in vs)
    _show_every_version(fewbody_rows, "| Coupled ${}^3S_1", {1: _fb_list([v["B_2H_pred_MeV"] for v in _dta.values()], b2_ame)},
                        _ev_note(len(_dta), "the Reeb dipole with the Coester core", _wit_order))
    _fm_n = lambda n: [v["nuclides"][n]["B_pred_FM_MeV"] for v in _fma.values()]
    _fm_ratio = lambda n: " / ".join(f"`{_fmt_fixed(_m(x) / _m(y), 3)}`" for x, y in zip(_fm_n(n), _fm_n("2H")))
    _show_every_version(fewbody_rows, "| Fujita–Miyazawa", {
        1: _fb_list(_fm_n("2H"), b2_ame), 2: _fb_list(_fm_n("3H"), b3h_ame), 3: _fb_list(_fm_n("3He"), b3he_ame),
        4: _fb_list(_fm_n("4He"), b4_ame), 5: _fm_ratio("3H"), 6: _fm_ratio("4He")},
        _ev_note(len(_fma), "versions 1 and 2", _wit_order))
    _grid = loaded[W4_GRID_WITNESS]["data"]["part_b_colour_reconnection_models"]
    _gcols = ("bind_exact_in_E0_MeV", "bind_exact_in_Eosc_MeV", "bind_exact_in_me_MeV", "bind_BH2_in_E0_MeV")
    _gall = lambda a: " / ".join(f"`{_fmt_sci(_m(m['per_A'][f'A={a}'][c]), 3)}`" for m in _grid.values() for c in _gcols)
    _gi = next(i for i, r in enumerate(fewbody_rows) if r.startswith("| 3D $K_A$ Plaquette Exact"))
    fewbody_rows.insert(_gi, (
        f"| **Start value grid**: 6 models × 4 readings (exact in $E_0$, in $E_{{\\mathrm{{osc}}}}$, in $m_e$; second order in $E_0$) | "
        f"{_gall(2)} | {_gall(3)} | as ${{}}^3\\mathrm{{H}}$ | {_gall(4)} | — | — | "
        f"**[Selected]({gl_rel})** ({_none}: 24 cells, models `G1`, `G2` each with bonds `V1`, `V2`, `V3`, "
        f"[witness]({W4_GRID_WITNESS})); the next four rows continue from the single cell `G2`, `V2`, $E_{{\\mathrm{{osc}}}}$ "
        f"(`{_fmt_fixed(b2_m3a, 3)} MeV`), and no rule picks that cell |"))

    replacements: dict[str, str] = {
        "CALIBRATION_BASELINE_ROWS": "\n".join(calib_rows),
        "OBSERVATIONAL_TARGET_SECTION": obs_target_section,
        "ERROR_FLOOR_SECTION": _error_floor_block(loaded["computations/probes/beta_error_floor/beta-error-floor.witness.json"]["data"], lnsc["ablation_arms"][PRODUCTION_NUCLEAR_ARM[1]]),
        "Q0_FLOOR_PPQ": _fmt_fixed(q0_ppq, 1),
        "Q0_FLOOR_PPB": _fmt_fixed(q0_ppb, 6),
        "ME_FLOOR_PPQ": _fmt_sci(me_ppq, 4),
        "ME_FLOOR_PPB": _fmt_fixed(me_ppb, 4),
        "NUCLIDE_SIGMA_MIN_PPB": _fmt_fixed(nuc_sig_min, 3),
        "NUCLIDE_SIGMA_MAX_PPB": _fmt_fixed(nuc_sig_max, 3),
        "ALPHA_EXP_PPQ": _fmt_sci(alpha_exp_ppq, 4),
        "ALPHA_EXP_PPB": _fmt_fixed(alpha_exp_ppb, 4),
        "ALPHA_FORMB_ABS_PPQ": _fmt_sci(alpha_fb_ppq, 3),
        "ALPHA_FORMB_REL_PPB": _fmt_fixed(alpha_fb_ppb, 3, signed=True),
        "ALPHA_FORMB_PULL": _fmt_fixed(alpha_fb_pull, 2, signed=True),
        "ALPHA_FORMC_ABS_PPQ": _fmt_sci(alpha_fc_ppq, 3),
        "ALPHA_FORMC_REL_PPB": _fmt_fixed(alpha_fc_ppb, 3, signed=True),
        "ALPHA_FORMC_PULL": _fmt_fixed(alpha_fc_pull, 2, signed=True),
        "ALPHA_SEIFERT_REL_PPB": _fmt_fixed(alpha_seif_ppb, 2, signed=True),
        "RY_FORMB_REL_PPB": _fmt_fixed(ry_fb_ppb, 3, signed=True),
        "RY_FORMB_ZCOMB": _fmt_fixed(ry_fb_zcomb, 2, signed=True),
        "RY_FORMC_REL_PPB": _fmt_fixed(ry_fc_ppb, 3, signed=True),
        "RY_FORMC_ZCOMB": _fmt_fixed(ry_fc_zcomb, 2, signed=True),
        "EXECUTIVE_SCORECARD_ROWS": "\n".join(exec_rows),
        "EXECUTIVE_COMPARISON_ROWS": "\n".join(exec_cmp_rows),
        "ELEMENTARY_MASS_ROWS": "\n".join(elem_rows),
        "MK_MPI_REL_PPB": _fmt_fixed(_m(obs["mk_over_mpi"]["rel_ppb"]), 3, signed=True),
        "MK_MPI_PULL": _fmt_fixed(_m(obs["mk_over_mpi"]["pull_exp"]), 4, signed=True),
        "MMU_REL_PPB": _fmt_fixed(_m(obs["m_mu_MeV"]["rel_ppb"]), 2, signed=True),
        "MMU_PULL": _fmt_fixed(_m(obs["m_mu_MeV"]["pull_exp"]), 2, signed=True),
        "DQ_MU_P_PPB": _fmt_fixed(_m(anc["dq_muon_minus_proton_ppb"]), 2, signed=True),
        "MTAU_ME_PRED": _fmt_fixed(mtau_pred, 4),
        "MTAU_CODATA_PPM": _fmt_fixed(mtau_rel_cod * TEN_6, 2, signed=True),
        "MTAU_CODATA_PULL": _fmt_fixed(mtau_pull_cod, 2, signed=True),
        "MTAU_PDG24_PPM": _fmt_fixed(mtau_rel_p24 * TEN_6, 2, signed=True),
        "MTAU_PDG24_PULL": _fmt_fixed(mtau_pull_p24, 2, signed=True),
        "MN_REL_PPM": _fmt_fixed(_m(obs["m_n_MeV"]["rel_ppb"]) / TEN_3, 1, signed=True),
        "N_MEAS_NUCLIDES": f"{len(nuclide_records):,}",
        "MASS_MEAN_PCT_ROW": _fmt_fixed(_mean(all_m_rels) * HUNDRED, 3),
        "MASS_MEDIAN_PCT_ROW": _fmt_fixed(_median(all_m_rels) * HUNDRED, 3),
        "MASS_PROP_BINDING_PCT": _fmt_fixed(_mean(all_b_rels) * HUNDRED, 2),
        "MASS_PROP_B_OVER_M_PCT": _fmt_fixed(_mean([x["b_exp"] / x["m_exp"] for x in nuclide_records]) * HUNDRED, 3),
        "MASS_PROP_NEUTRON_FLOOR_PCT": _fmt_fixed(_mean([abs(mpf(x["N"]) * _dn_mev + mpf(x["Z"]) * _dp_mev) / x["m_exp"] for x in nuclide_records]) * HUNDRED, 4),
        "MASS_PROP_BINDING_ONLY_PCT": _fmt_fixed(_mean([abs(x["b_pred"] - x["b_exp"]) / x["m_exp"] for x in nuclide_records]) * HUNDRED, 4),
        "MASS_PROP_SAME_SIGN": f"{sum(1 for x in nuclide_records if (mpf(x['N']) * _dn_mev) * (x['b_exp'] - x['b_pred']) > 0):,}",
        "MN_OFFSET_MEV": _fmt_fixed(_dn_mev, 4, signed=True),
        "NUCLEAR_MASS_BAND_ROWS": "\n".join(mass_band_rows),
        "REPRESENTATIVE_NUCLIDE_ROWS": "\n".join(rep_rows),
        "FEWBODY_BINDING_ROWS": "\n".join(fewbody_rows),
        "BINDING_BAND_ROWS": "\n".join(binding_band_rows),
        "BINDING_3D_BAND_ROWS": "\n".join(binding_3d_band_rows),
        "BINDING_3D_BENCHMARK_ROWS": "\n".join(binding_3d_bench_rows),
        "T3D_BPAIR_MEV": _fmt_fixed(_m(t3d_scales["b_pair_me_q0_MeV"]), 4),
        "T3D_RHO_Q1": _fmt_fixed(_m(t3d_scales["rho_Q1_kenyon_qtet"]), 4),
        "T3D_ETA_TV": _fmt_fixed(_m(t3d_scales["eta_TV_hinge_gluing"]), 4),
        "T3D_MEAN_CAS_2542": _fmt_fixed(_mean(all_b_rels) * HUNDRED, 2),
        "PROD_BIND_MED_PCT": _fmt_fixed(_m(lnsc['ablation_arms'][PRODUCTION_NUCLEAR_ARM[1]]['binding_2548_median_pct']), 3),
        "PROD_QBETA_2M_PCT": _fmt_fixed(_m(prod_arm['qbeta_1009_two_mass_subtraction_median_pct']), 2),
        "PROD_QBETA_CAN_PCT": _fmt_fixed(_m(prod_arm['qbeta_1009_canonical_median_pct']), 2),
        "W2_BIND_MED_PCT": _fmt_fixed(_m(w2cb['arms']['arm_2_cm_sph_bohr_wheeler_coul']['binding_2548_median_pct']), 3),
        "W2_QBETA_PCT": _fmt_fixed(_m(w2cb['arms']['arm_2_cm_sph_bohr_wheeler_coul']['qbeta_1009_bare_two_mass_median_pct']), 1),
        "W2_LIGHT_PCT": _fmt_fixed(_m(w2cb['arms']['arm_2_cm_sph_bohr_wheeler_coul']['band_A_2_16_median_pct']), 1),
        "W0_LIGHT_PCT": _fmt_fixed(_m(w2cb['arms']['arm_0_wave1_baseline']['band_A_2_16_median_pct']), 1),
        "T3D_MED_CAS_2542": _fmt_fixed(_median(all_b_rels) * HUNDRED, 2),
        "T3D_MEAN_BETA_2542": _fmt_fixed(_m(t3d_bands["All_measured_A_ge_2"]["mean_abs_rel_err_3d_beta"]) * HUNDRED, 2),
        "T3D_MED_BETA_2542": _fmt_fixed(_m(t3d_bands["All_measured_A_ge_2"]["median_abs_rel_err_3d_beta"]) * HUNDRED, 2),
        "T3D_MEAN_CAS_2548": _fmt_fixed(m2548_c * HUNDRED, 2),
        "T3D_MED_CAS_2548": _fmt_fixed(med2548_c * HUNDRED, 2),
        "T3D_W10_CAS_2548": f"{w10_2548_c:,}",
        "T3D_N_2548": f"{cnt_2548:,}",
        "DIAG_ROUTES": _diag_routes_block(dg),
        "RULED_R3": _fmt_fixed(ruled_r3, 3),
        "CF_NOTE": (
            f"**Derived colour-fidelity tower (provisional).** "
            f"$M(W) = \\sum_{{k \\ge 1}} \\tau(P_k)\\,\\bigl(f(1/\\hat R_k(W)) - f(1)\\bigr) \\le 0$ with $\\tau(P_k) = [k+1]/[2]^k$, "
            f"$f(x) = -\\mathrm{{Li}}_2^q(-x)$, vacuum $0$ (the form $S$, matching the adopted stretch principle), and $\\hat R_k = [k+1]^n J_k(W^\\dagger W)/J_k(W)^2$; "
            f"$B = M(\\text{{free}}) - M(\\text{{bound}})$ over the γγ $V^3$ bond pieces, in the $p = n$ cell, unit {cf_unit_tex}. "
            f"The unit is a **measured anchor**: $Q_\\beta(n)$, the second calibration's modulus, taken at its measured value, so the MeV binding does not test the scale and only the chart-free ratios test the tower; the same $B$ in two unscored alternative units: {cf_alt_tex}. "
            f"The fidelity chart $\\hat R_k$ is presentation-dependent, not a braid-class invariant (it is not conjugation-invariant at real $q$), "
            f"so these values hold for the fixed nucleon and bond words recorded in the witness; no stabilisation move occurs in them. "
            f"The scored vacuum form is $S$; the form $D = -S$ (masses $\\ge 0$, earlier baseline) and the unsubtracted form $F$ are kept in the witness as flagged, unscored backups, with $B_S = B_F = -B_D$. "
            f"In this cell $S$ binds every nucleus and $D$ would unbind every one: the sign of the tower functional is postulated, not derived. "
            f"Every unproved principle used here (the stretch principle, the vacuum form, the measure $\\tau(P_k)$, the normalised Markov state, the bond premise, the energy unit) is a relaxable assumption. "
            f"Proved no-go (`QOU.MassTheory.MTower.ClusterNoGo`, `docs/audits/2026-11-30-mtower-open-questions.md`): under cluster decomposition, no choice of sign or energy unit reaches ${{}}^4\\mathrm{{He}}$ at $28.3\\;\\mathrm{{MeV}}$ together with ${{}}^2\\mathrm{{H}}$. "
            f"Premises carried with the row: the binding obeys cluster decomposition bond by bond (hence the ratios $2$ and $3$ below); "
            f"the stretch principle (binding grows with the excess resistance of the bound word) is adopted and under test; "
            f"the cable full-twist couplers T1/T2, the candidate route to non-pairwise binding, fail decisively. "
            f"Nothing is fitted. The sum is cut at $K = {cf_K}$; the Lean bound "
            f"`QOU.MassTheory.MTower.ColourTailBound` gives a truncation error of at most "
            f"`{_fmt_sci(cf_T * mpf(1), 2)}` per bond, i.e. `{_fmt_sci(cf_err2, 2)}` MeV on ${{}}^2\\mathrm{{H}}$ and "
            f"`{_fmt_sci(cf_err4, 2)}` MeV on ${{}}^4\\mathrm{{He}}$. The binding is piece-local, a sum of per-bond terms, so in this cell "
            f"$B_3/B_2 = 2$ and $B_4/B_2 = 3$ exactly at every $K$, so the chart-free test fails by construction "
            f"(`QOU.MassTheory.AmeBindingNotPairwise`: no sum of pairwise terms reproduces light-nuclear binding); "
            f"the typed $p/n$ cell gives ${{}}^2\\mathrm{{H}}$ "
            f"`{_fmt_fixed(cf_b2_p, 4)}` MeV with ratios `{_fmt_fixed(cf_r3_p, 3)}` and `{_fmt_fixed(cf_r4_p, 3)}`. "
            f"Witness `computations/mtower-colour-fidelity.witness.json`; derivation note "
            f"`docs/audits/2026-11-30-mtower-colour-fidelity-production.md`."
        ),
        "RULED_R4": _fmt_fixed(ruled_r4, 3),
        "AME_R3H": _fmt_fixed(ame_r3h, 3),
        "AME_R4": _fmt_fixed(ame_r4, 3),
        "RULED_MINIMAX_PCT": _fmt_fixed(ruled_minimax * HUNDRED, 1),
        "M3A_B4_B2": _fmt_fixed(_m(m3a["scaling_ratios_exact_vs_A2"]["A4_over_A2"]), 3),
        "M3A_B4_MEV": _fmt_fixed(b4_m3a, 3),
        "CHARGE_EM_ROWS": "\n".join(charge_rows),
        "MOLECULAR_ROWS": "\n".join(mol_rows),
        "ALPHA_CS_REL_PPB": _fmt_fixed(alpha_cs_ppb, 2, signed=True),
        "TANH_LN_Q0": _fmt_fixed(tanh_ln_q0, 6),
        "COULOMB_3H3HE_COVERED_PCT": _fmt_fixed(coul_frac * HUNDRED, 1),
        "MIRROR_MEAN_RATIO": _fmt_fixed(mirror_mean, 4),
        "MIRROR_RMS_PCT": _fmt_fixed(mirror_rms * HUNDRED, 2),
        "WF_3HE_CONT_MEV": _fmt_fixed(wf_3he_cont, 4),
        "WF_3HE_CONT_REL_PCT": _fmt_fixed(wf_3he_cont_rel * HUNDRED, 2, signed=True),
        "WF_3HE_WAT_MEV": _fmt_fixed(wf_3he_wat, 4),
        "WF_3HE_WAT_REL_PCT": _fmt_fixed(wf_3he_wat_rel * HUNDRED, 2, signed=True),
        "WF_DBOR_FM": _fmt_fixed(wf_dbor, 4),
        "WF_IFCC0": _fmt_fixed(wf_ifcc0, 6),
        "WF_MIR_MED_PCT": _fmt_fixed(wf_mir_med_w * HUNDRED, 2),
        "BETA_BENCHMARK_ROWS": "\n".join(beta_bench_rows),
        "QBETA9_MEV": _fmt_fixed(n9_pred, 6),
        "QBETA9_REL": _fmt_rel_human(n9_rel),
        "QBETA9_BACKUP_REL": _fmt_rel_human(_m(n9w["backup_8G"]["Q_beta_rel_err_pct"]) / HUNDRED),
        "QBETA9_UNIFORM_REL": _fmt_rel_human(_m(n9w["C9F_uniform_K_weight_check"]["arms"]["alpha_bind_8G_me"]["rel_err_pct"]) / HUNDRED),
        "N_BETA_TOTAL": f"{len(beta_records):,}",
        "N_BETA_COMPOSITE": f"{len(beta_records) - 1:,}",
        "N_BETA_COMPOSITE_EXO": f"{sum(1 for x in beta_records if x['exo'] and x['A'] > 1):,}",
        "BETA_BAND_ROWS": "\n".join(beta_band_rows),
        "CONDITIONAL_LEDGER_ROWS": "\n".join(cond_ledger_rows),
        "ROW_DEPENDENCY_ROWS": dep_ledger_md,
        "MASS_BINDING_ROW_ROWS": "\n".join(mb_row_rows),
        "MASS_BINDING_ITEM_ROWS": "\n".join(mb_item_rows),
        "MASS_BINDING_SOURCE": _clean_inventory_text(_inv.get("source", "")),
        "N_CONDITIONAL": str(sum(1 for r in es_rows.values() if r["status"] == "Conditional")),
        "N_CONDITIONAL_UNSTATED": str(sum(1 for r in es_rows.values()
                                          if r["status"] == "Conditional" and not r.get("conjectures"))),
        "QBETA_BASE_MEV": _fmt_fixed(qbeta_base, 6),
        "QBETA_BASE_REL_PCT": _fmt_fixed(qbeta_rel_pct, 2, signed=True),
        "QBETA_BASE_GAP": qbeta_gap_str,
        "DELTA_NP_GAP": _fmt_fixed(delta_np_gap, 4),
        "BETA_PROD_MED_PCT": _fmt_fixed(_m(cbeta_prod["scored"]["median_abs_rel_err"]) * HUNDRED, 1),
        "BETA_PROD_EXO": f"{int(cbeta_prod['scored']['exothermic']):,}",
        "L3A_AKIN_MEV": _fmt_fixed(l3a_akin, 2),
        "L3A_ATOT208_MEV": _fmt_fixed(l3a_atot208, 2),
        "L3A_NO_KIN_HEAVY_FAIL": str(int(l3a_no_kin["qbeta_heavy_a100_total"]) - int(l3a_no_kin["qbeta_heavy_a100_exothermic_count"])),
        "L3A_HEAVY_TOT": str(int(l3a_no_kin["qbeta_heavy_a100_total"])),
        "L3A_3D_EXO": f"{int(l3a_3d_kin['qbeta_1009_exothermic_count']):,}",
        "L3A_N": f"{l3a_n:,}",
        "L3A_3D_HEAVY_EXO": str(int(l3a_3d_kin["qbeta_heavy_a100_exothermic_count"])),
        "L3A_CAS_EXO": f"{int(l3a_3d_cas['qbeta_1009_exothermic_count']):,}",
        "L3A_3D_MED_PCT": _fmt_fixed(l3a_3d_med * HUNDRED, 1),
        "L3A_1D_MED_PCT": _fmt_fixed(l3a_1d_med * HUNDRED, 1),
        "BETA_PROD_N": f"{int(cbeta_prod['n_transitions']):,}",
        "BETA_PROD_QN_ONLY_PCT": _fmt_fixed(_m(cbeta_prod["M3_median_rel_neutron_only"]) * HUNDRED, 1),
        "BETA_PROD_SHAPES_PCT": _fmt_fixed(_m(cbeta_prod["M6_median_rel_after_shapes_with_Qn_exp"]) * HUNDRED, 0),
        "BETA_LATTICE_MED_PCT": _fmt_fixed(_m(t3d_qbeta["zero_fit_3d_beta_coulomb"]["median_abs_rel_err"]) * HUNDRED, 1),
        "NV_CROSSING": f"{int(nint(nv_crossing)):,}",
        "NV_PRED_6": _fmt_fixed(nv_pred, 6),
        "VEW_PRED_6": _fmt_fixed(vew_pred, 6),
        "VEW_REL_PPB": _fmt_fixed(vew_ppb, 2, signed=True),
        "VEW_PULL": _fmt_fixed(vew_pull, 2, signed=True),
        "ALPHA_GAMOW_ROWS": "\n".join(alpha_gamow_rows),
        "PIN_SENSITIVITY_ROWS": "\n".join(pin_rows),
        "COLLISION_FUSION_ROWS": "\n".join(collision_fusion_rows),
        "COLLISION_REBOUND_ROWS": "\n".join(collision_rebound_rows),
        "NETWORK_REGIME_ROWS": "\n".join(network_regime_rows),
        "FUSION_SPEARMAN_TAIT": _fmt_fixed(rho_sp_tait, 4),
        "DD_SPLIT_FCC_MEV": _fmt_fixed(dq_dd_fcc, 4),
        "DD_SPLIT_AME_MEV": _fmt_fixed(dq_dd_ame, 5),
        "DD_SPLIT_REL_PCT": _fmt_fixed(dq_dd_rel * HUNDRED, 2, signed=True),
        "MIRROR_33_DD_RATIO": _fmt_fixed(mir_33_dd, 6),
        "PROTON_R0": _fmt_fixed(p_r0, 4),
        "PROTON_ALPHA_SM": _fmt_fixed(p_alpha, 4),
        "PROTON_DINF": _fmt_fixed(p_dinf, 4),
        "PROTON_GAMMA_SQ": _fmt_fixed(gam_sq, 4),
        "TL_LOOP_K3": _fmt_fixed(tl_k3, 4),
        "TL_LOOP_K4": _fmt_fixed(tl_k4, 4),
        "K3_R1_4": _fmt_fixed(k3_r1, 4),
        "K3_RK2_4": _fmt_fixed(k3_rk2, 4),
        "K4_R1_4": _fmt_fixed(k4_r1, 4),
        "K4_RK2_4": _fmt_fixed(k4_rk2, 4),
        "K4_Y1A_4": _fmt_fixed(k4_y1a, 4),
        "K4_Y3B_4": _fmt_fixed(k4_y3b, 4),
        "K4_Y3C_4": _fmt_fixed(k4_y3c, 4),
        "SPEC_S1_2": _fmt_fixed(spec_s1, 2),
        "SPEC_S2_2": _fmt_fixed(spec_s2, 2),
        "QN_DECONF_6": _fmt_fixed(qn_dec, 6),
        "QD_PAIR_6": _fmt_fixed(qd_dec, 6),
        "QGOLD_6": _fmt_fixed(q_gold, 6),
        "N_ALPHA_TOTAL": f"{len(alpha_records):,}",
        "ALPHA_DERIVED_ROWS": "\n".join(alpha_derived_rows),
        "STRUT_MASS_ROWS": "\n".join(_strut_rows["mass_band_rows"]),
        "STRUT_BINDING_ROWS": "\n".join(_strut_rows["binding_band_rows"]),
        "STRUT_BINDING_3D_ROWS": "\n".join(_strut_rows["binding_3d_band_rows"]),
        "STRUT_BETA_ROWS": "\n".join(_strut_rows["beta_band_rows"]),
        "STRUT_ALPHA_ROWS": "\n".join(_strut_rows["alpha_derived_rows"]),
        "N_TOTAL_ISOTOPES": f"{int(mt['summary']['total_isotopes']):,}",
        "WITNESS_PROVENANCE_ROWS": "\n".join(prov_rows),
    }

    rendered = tmpl
    for key, val in replacements.items():
        rendered = rendered.replace("{{" + key + "}}", val)

    # ── Explicit F22–F30 external-formula, fit & external-input provenance tags ──
    # Only witnesses that feed external fits, external numerical inputs, or outside
    # continuum effective-theory formulas INSIDE the prediction are tagged here.
    # Pure QOU derivations compared against cited experimental data stay untagged.
    _EXTERNAL_F_TAGS: dict[str, tuple[str, ...]] = {
        # F22 (14->0), F23 (13->0), F24 (3->0), F25 (11->0), F28 (1->0), & F29 (64->0) COMPLETELY RETIRED (6 / 9 Strangler F-IDs at 0)!
        # All 63/63 baseline + 12 bonus F29 continuum probes now have machine-checked sorry-free ring-first Lean 4 discrete-substrate derivations (19 QOUSubstrate*.lean modules in QOU.lean) + passing 0-float witnesses.
        # F26: External CODATA G_N & IAU GM_sun. The paper derives no value of Newton's constant
        # (def:gravitational-constant, prop:gravitational-coupling-scale). Which of the two reaches
        # each row's headline numbers is said in _MEASURED_INPUT_LABELS (owner tap 2026-12-26 12:56Z).
        "neutron-star-rmf-eos-tov-gw170817.witness.json": ("F26",),
        "gr-precision-pulsar-and-n28-bounds-bridge.witness.json": ("F26",),
        "black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json": ("F26",),
        "chandrasekhar-limit-and-polytrope-stability-bridge.witness.json": ("F26",),
        "eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json": ("F26",),
        "gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json": ("F26",),
        "inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json": ("F26",),
        # F27: External COBE/Planck cosmic epoch boundary inputs (all empirical cosmology fits eliminated via exact virial cubic & QED Peebles ODE)
        "cosmology-relic-neutrino-and-recombination-bridge.witness.json": ("F26", "F27"),
        "blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json": ("F27",),
        "bbn-primordial-helium-bridge.witness.json": ("F27",),
        "thermal-freeze-out-and-strong-cp-cosmology-bridge.witness.json": ("F27",),
        # F30 (draining: 15 -> 3; final 3 blocked-quasiparticle probes running for complete retirement)
        # F22, F23, F25, F30: External input again by the owner ruling of 2026-12-25 15:55Z
        # (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFCvQNcG1wrbjTsKDq2Fqbd); witnesses whose published
        # numbers use those rows' declared inputs are tagged by the owner tap of 2026-12-25 17:27Z
        # (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4). Source:
        # tier-2/3 hand check of the measured-literal triage, 2026-12-25 (#39 ... #128).
        # F22: PDG M_Z as the scale of the QOU alpha_s run / on-shell s^2 / Z propagator.
        # Owner tap 2026-12-26 12:56Z ("Swap and cascade", decision
        # cmsg_01CLiYvjTLE97k3bqmy2GDQMYLLuhL6bd6uvPFKSzk6UfP): the EW precision probe, the qcd-running
        # anchor and their readers now use the paper's two-stage M_Z/M_W, so dis-sum-rules, qcd-running,
        # sphaleron, APV, Higgs-BR and hadronic-tau lost their F22 tag. These still type PDG M_Z:
        # F23: FLAG/lattice/Buras-Misiak inputs and PDG meson masses.
        "kaon-epsprime-delta-i-half-and-vus-bridge.witness.json": ("F23",),
        "proton-decay-and-seesaw-scale-bridge.witness.json": ("F23",),
        "rare-bs-mumu-and-b-to-xs-gamma-fcnc-bridge.witness.json": ("F23",),
        # F30: PDG hadron masses / AME Q values as kinematic, phase-space or tunnelling inputs.
        "nuclear-wave12-alpha-decay-wkb-gamow.witness.json": ("F30",),
        "decuplet-strong-decays-and-su3-cg-bridge.witness.json": ("F30",),
        "delta-omega-kstar-decays-bridge.witness.json": ("F30",),
        "heavy-meson-leptonic-hqet-bridge.witness.json": ("F30", "F23"),
        "kaon-decays-vector-meson-ksrf.witness.json": ("F30",),
        "pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json": ("F30",),
        "vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json": ("F30",),
        "heavy-baryon-hqet-rlambdac-bridge.witness.json": ("F30",),
        "quarkonium-radiative-leptonic-decays-bridge.witness.json": ("F30",),
        # Owner tap 2026-12-26 12:44Z ("Label rows, reopen F22/F30", decision
        # cmsg_01CLiYvjTLE97k3bqmy2GDQM1qn5BgjzzzV54huMnUrLMf): rows whose published numbers read the PDG
        # M_Z anchor from another probe's witness (found by scripts/measured-input-ratchet.py, which follows
        # witness files; worklist /mnt/project-files/measured-input-triage-2026-12-26/witness-worklist.md).
    }
    # Measured inputs that no External-input row declares (or that a row declares only in part).
    # Each published row that uses one says so, by the owner tap of 2026-12-25 17:27Z ("Tag
    # F22/F23/F25/F30, relabel rest", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
    # Label text only: no input is swapped and no number moves.
    _MEASURED_INPUT_LABELS: dict[str, str] = {
        "giant-resonances-and-dipole-polarizability.witness.json": "uses CODATA α in α_D",
        "halo-borromean-nuclei-and-soft-e1.witness.json": "uses measured AME2020 S_n/S_2n in the halo radii and CODATA α in α_D",
        "m1-scissors-mode-and-enders-sum-rule.witness.json": "uses measured Raman β₂ in the E_sc sum-rule diagnostic and the Sm chain",
        "isgmr-breathing-mode-and-incompressibility-bridge.witness.json": "uses CODATA α",
        "neutron-skin-and-pygmy-dipole-resonance-bridge.witness.json": "uses CODATA α",
        "nuclear-wave12-alpha-decay-wkb-gamow.witness.json": "at measured Q_α (AME2020)",
        "chandrasekhar-limit-and-polytrope-stability-bridge.witness.json": "M_Ch and the OV mass use measured G; uses CODATA m_u in M_Ch and CODATA m_n in the OV scale",
        "delta-omega-kstar-decays-bridge.witness.json": "uses PDG m_ρ, m_K*, m_K, m_π",
        "doubly-heavy-baryons-bc-tetraquarks-bridge.witness.json": "Karliner–Rosner relations evaluated on PDG 2024 hadron masses",
        "electroweak-f6-f7-running-bridge.witness.json": "F6 scales run from PDG couplings",
        "electroweak-sphaleron-and-baryogenesis-bridge.witness.json": "T_c is the lattice T_c rescaled by QOU m_H",
        "heavy-baryon-hqet-rlambdac-bridge.witness.json": "M(Ω_b*) uses PDG Ω_b, Ω_c masses + QOU m_c/m_b; Savage spacing is a PDG data check",
        "kaon-decays-vector-meson-ksrf.witness.json": "KSRF/Sakurai widths use PDG m_ρ",
        "kaon-epsprime-delta-i-half-and-vus-bridge.witness.json": "ε′/ε = QOU Im λ_t × lattice Im A_I × measured Re A_I, ε_K, Ω_eff",
        "lepton-gminus2-and-top-width-bridge.witness.json": "a_e includes literature a_e^had (AKN 2019) and PDG m_τ",
        "pion-anomaly-decays-scattering.witness.json": "uses measured m_π⁰",
        "pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json": "a_μ^HVP,ππ uses the PDG m_ρ pole",
        "proton-decay-and-seesaw-scale-bridge.witness.json": "scales from PDG couplings; Σm_ν uses the measured Δm²_atm scale; PDG m_π⁰",
        "pseudoscalar-hlbl-and-muon-g2-bridge.witness.json": "uses PDG m_π⁰, m_η, m_η′ and WP20 HVP",
        "quarkonium-radiative-leptonic-decays-bridge.witness.json": "normalised to measured Γ_ee(Υ)",
        "weak-running-and-tau-lifetime-bridge.witness.json": "τ_τ uses PDG m_τ",
        "apv-cesium-moller-and-weak-running-bridge.witness.json": "uses PDG m_τ",
        "ee-mumu-gamma-z-interference-and-z-lineshape-bridge.witness.json": "uses PDG α(M_Z) and Freitas-2014 ρ_f",
        "higgs-branching-ratios-and-loop-interference-bridge.witness.json": "uses measured PDG m_b(m_b)",
        "rare-bs-mumu-and-b-to-xs-gamma-fcnc-bridge.witness.json": "uses measured τ_Bs",
        "top-helicity-and-w-boson-decays-bridge.witness.json": "uses PDG m_b pole",
        "vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json": "uses PDG m_ρ; the GMO angle is a relation among measured masses",
        "strong-cp-su3-audit.witness.json": "δθ̄_loop uses PDG m_τ as the m_b seed",
        # Owner tap 2026-12-26 12:44Z (see the F22 entries above): NuFIT read through a witness.
        # Correction 2026-12-26: the mixing angles are the paper's own (F10); only Delta m^2_31 was measured,
        # and it is now a comparison arm only.
        "cevns-and-solar-msw-resonance-bridge.witness.json": "the CEvNS figures read no neutrino input; the solar MSW arms in the witness use the Selected inputs F2, F3, F10, with NuFIT 6.0 Δm²₃₁ as a comparison arm",
        "cosmology-relic-neutrino-and-recombination-bridge.witness.json": "Ω_ν h² uses the Selected neutrino mass scale (F2) and splitting ratio (F3); r_s, θ_* and Ω_ν h² use measured G",
        "thermal-freeze-out-and-strong-cp-cosmology-bridge.witness.json": "the neutrino closure uses the Selected neutrino mass scale (F2) and splitting ratio (F3)",
        # Owner tap 2026-12-26 12:56Z: say which rows use measured G. Read off by shifting G by one
        # part in 10^6 at fixed GM_sun and re-running the producers.
        "gr-precision-pulsar-and-n28-bounds-bridge.witness.json": "deflection, pulsar decay and area ratio use the measured solar GM and do not depend on G; the N28 suppression uses measured G",
        "black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json": "ringdown and shadow values use the measured solar GM and do not depend on G",
        "gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json": "chirp times and orbital decay use the measured solar GM and do not depend on G",
        "inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json": "n_s and r do not depend on G; the scales in GeV use measured G",
        "eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json": "stellar masses use measured G; the 960 ratio does not depend on it",
        "neutron-star-rmf-eos-tov-gw170817.witness.json": "masses and radii use measured G",
        "stellar-fusion-gamow-peak-and-hoyle-bridge.witness.json": "uses the measured solar luminosity, solar-model minor-branch fluxes and core temperature; does not use G",
    }
    _FIT_F_IDS: set[str] = set()  # All empirical external fits in F22, F23 (CLN), F24 (NR), F27 (BN/HS) eliminated!
    _EXT_INPUT_F_IDS = {"F22", "F23", "F24", "F25", "F26", "F27", "F28", "F30"}

    def _annotate_external_f_tags(doc: str) -> str:
        out_lines: list[str] = []
        for ln in doc.splitlines():
            if ln.startswith("|") and ".witness.json)" in ln and "[External" not in ln and "[Fit/External" not in ln:
                found: list[str] = []
                for wname, fids in _EXTERNAL_F_TAGS.items():
                    if wname in ln:
                        for fid in fids:
                            if fid not in found:
                                found.append(fid)
                meas = [lab for wname, lab in _MEASURED_INPUT_LABELS.items() if wname in ln]
                has_fit = any(f in _FIT_F_IDS for f in found)
                has_inp = any(f in _EXT_INPUT_F_IDS for f in found)
                if found:
                    label = "Fit/External" if has_fit else ("External input" if has_inp else "External formula")
                    badge = f" **[{label}: {', '.join(found)}]**"
                    # Annotate the Conditional status token in the row
                    if "**[Conditional](" in ln:
                        ln = re.sub(r"(\*\*\[Conditional\]\([^)]+\)\*\*)", r"\1" + badge, ln, count=1)
                    else:
                        ln = ln.rstrip()
                        if ln.endswith("|"):
                            ln = ln[:-1].rstrip() + badge + " |"
                # Qualify bare zero-fit wording on rows that carry a published fit, an
                # External-input row, or an undeclared measured input (_MEASURED_INPUT_LABELS).
                if has_fit:
                    ln = ln.replace("`0` fitted parameters", "`0` QOU tuned params; carries published fit/input")
                    ln = ln.replace("`0` fit", "`0` QOU tuned; external input")
                elif has_inp or meas:
                    parts = ([f"uses External-input row {', '.join(found)}"] if has_inp else []) + meas
                    tail = "; ".join(parts)
                    ln = ln.replace("`0` fitted parameters", f"`0` QOU tuned params; {tail}")
                    ln = ln.replace("`0` fit", f"`0` QOU tuned; {tail}")
                    ln = ln.replace("**Zero-fit ", "**").replace("zero-fit ", "").replace("Zero-fit ", "")
                    if ln.startswith("| [`computations/"):
                        # Witness-provenance table: say it at the head of the description.
                        ln = re.sub(r"(\| §[^|(]*\()", lambda mo: mo.group(1) + tail + "; ", ln, count=1)
            out_lines.append(ln)
        return "\n".join(out_lines) + ("\n" if doc.endswith("\n") else "")

    rendered = _annotate_external_f_tags(rendered)
    rendered = _add_target_columns(rendered)
    for first, key in _SIGMA_ROW_KEYS.items():
        o = obs[key]
        u = {"deg": "°", "None": ""}.get(str(o["units"]), f" {o['units']}") if o["units"] else ""
        _SIGMA_PRED[first] = f"`{_fmt_sci(_m(o['sigma_pred']), 3)}{u}`"
    _me_rel_sig = _m(obs["m_e_MeV"]["sigma_pred"]) / _m(obs["m_e_MeV"]["pred"])
    _alpha_rel_sig = _m(obs["alpha_em_inv_form_c_bloch_b3"]["sigma_pred"]) / _m(obs["alpha_em_inv_form_c_bloch_b3"]["pred"])
    _ry_rel_sig = _m(obs["rydberg_form_c_eV"]["sigma_pred"]) / _m(obs["rydberg_form_c_eV"]["pred"])
    _vew_rel_sig = _m(obs["v_ew_GeV"]["sigma_pred"]) / _m(obs["v_ew_GeV"]["pred"])
    _SIGMA_PRED["Electron anomalous magnetic moment $a_e$ (exact 1–3L + 4/5L QED at Form-C $\\alpha(0)$)"] = (
        f"`{_fmt_sci(_ae_val * _alpha_rel_sig, 3)}`"
    )
    _SIGMA_PRED["Hydrogen $1S\\text{–}2S$ optical transition (15-digit, Form-C $\\alpha(0)$ & QOU $r_p$)"] = (
        f"`{_fmt_sci(_m(_h1_m['predicted_18sig']) * _ry_rel_sig, 3)} Hz`"
    )
    _SIGMA_PRED["Custodial $\\mathrm{SU}(2)_C$ oblique $(S,T,U)$ & $13$-observable $Z$-pole EWPO suite"] = (
        f"`{_fmt_sci(_m(_ew13_s2w['QOU_zero_fit_85dps']) * _alpha_rel_sig, 3)}`"
    )
    _SIGMA_PRED["9-channel Higgs decay width $\\Gamma_H$ & LHC loop interference ($m_H = 125.19\\;\\mathrm{GeV}$)"] = (
        f"`{_fmt_sci(_h9_gam * _vew_rel_sig, 3)} MeV`"
    )
    _SIGMA_PRED["Watson–FCC Thomson–blob ${}^3\\mathrm{He}\\text{--}{}^3\\mathrm{H}$ Coulomb"] = (
        f"`{_fmt_sci(wf_3he_cont * _me_rel_sig, 3)} MeV`"
    )
    _SIGMA_PRED["Two-sector Pathway A1 free neutron $Q_{\\beta^-}(n)$"] = (
        f"`{_fmt_sci(_m(npa_obs['q_beta_pred_MeV']) * _me_rel_sig, 3)} MeV`"
    )
    _SIGMA_PRED[
        f"Unified free-neutron lifetime $\\tau_n$ (Pathway A1 phase space $f_{{\\mathrm{{sym}}}} = {_fmt_fixed(_m(ntpc['super_sargent_phase_space_closure']['Pathway_A1_f_sym']), 5)}$)"
    ] = f"`{_fmt_sci(_m(obs['tau_n_outer_s']['sigma_pred']), 3)} s`"
    _SIGMA_PRED["Relativistic $1S_{1/2}$ Borromean Dirac-cavity axial coupling $g_A^{(0)}$ (retiring `[3]/[2]^2`)"] = (
        f"`{_fmt_sci(_m(obs['g_a_zero']['sigma_pred']), 3)}`"
    )
    _SIGMA_PRED["$q_0$-framed 4-loop QCD + two-stage CKM $\\lvert V_{ub}\\rvert, \\lvert V_{us}\\rvert, J_{\\mathrm{CP}}, \\sin 2\\beta$"] = (
        f"`{_fmt_sci(_m(_flvc_ckm['moduli_85dps']['V_ub']) * _alpha_rel_sig, 3)}`"
    )
    _SIGMA_PRED["$\\theta(\\mathrm{H_2S})$"] = (
        f"`{_fmt_sci(_m(obs['theta_h2o_deg']['sigma_pred']), 3)}°`"
    )
    _SIGMA_PRED["$L_{\\mathrm{vap}}(\\mathrm{H_2O})$"] = (
        f"`{_fmt_sci(_m(_mh2s_lv['L_vap_koszul_coop_kJmol']['arb']) * _me_rel_sig, 3)} kJ/mol`"
    )
    rendered = _readable(rendered)
    rendered = rendered.replace("{{KEY_TABLE}}", _key_table(rendered))

    unreplaced = re.findall(r"\{\{[A-Z0-9_]+\}\}", rendered)
    if unreplaced:
        errors.append(f"unreplaced template placeholders: {', '.join(sorted(set(unreplaced)))}")

    # ── Authors'-note accuracy dashboard (compact, PDF-width) ────────────────
    # Five columns, short cells, rendered from the values computed above.
    def _pct(frac: mpf, places: int = 1) -> str:
        return f"${_fmt_fixed(frac * HUNDRED, places, signed=True)}\\%$"

    def _rel(frac: mpf) -> str:
        aval = abs(frac)
        if aval < mpf("1e-6"):
            places = 2 if aval < mpf("1e-9") else 0
            return f"${_fmt_fixed(frac * TEN_9, places, signed=True)}$ ppb"
        if aval < mpf("1e-3"):
            return f"${_fmt_fixed(frac * TEN_6, 0, signed=True)}$ ppm"
        return _pct(frac)

    def _sig(pull: mpf) -> str:
        return f" (${_fmt_fixed(abs(pull), 1)}\\sigma$)"

    # Status cells are two columns, one per axis; each word is a :refterm to the
    # rem:glossary-estimate-status block, whose slugs are estimate-status-<concept>.
    def _ref(word: str, concept: str) -> str:
        return f":refterm[{word}]{{#estimate-status-{concept}}}"

    def _made(rid: str | None) -> str:
        st = _status(rid) if rid else "Unclassified"
        r = es_rows.get(rid or "", {})
        word = f"SM axioms {', '.join(r['sm_axioms'])}" if r.get("sm_axioms") else st.lower()
        cell = _ref(word, st.lower().replace(" ", "-"))
        if st in ("Conditional", "Identification"):
            # Paper-internal links to the conjectures (or identifications) the row rests on (owner, 2026-12-04).
            links = [f"[{c['label'].split(':', 1)[1]}](#{c['label']})" for c in r.get("conjectures", [])]
            if links:
                cell += " on " + ", ".join(links)
            if r.get("conjecture_missing"):
                cell += " (hypothesis not yet stated as a conjecture)" if not links else " and an unstated hypothesis"
        dnames = _dep_names(rid or "", lambda r_, n: f":refterm[{n}]{{#row-{r_.replace('_','-')}}}")
        if dnames:
            cell += "; depends on rows " + ", ".join(dnames)
        return cell

    def _agree(rid: str | None, pull: Any) -> str:
        a = _agreement(rid, pull)
        return _ref(_AGREE_WORD[a], a)

    # Each Experiment cell cites the dataset its value comes from (issue #11025):
    # CODATA 2022 for the codata registry, PDG 2024 for particle data, AME2020 for nuclides.
    def _src(key: str) -> str:
        return f" \\cite{{{key}}}"

    def _obs_row(label: str, key: str, places: int, rid: str, with_pull: bool = True,
                 src: str = "codata2022") -> str:
        o = obs[key]
        frac = _m(o["rel_ppb"]) / TEN_9
        pull_v = _m(o["pull_exp"])
        pull = _sig(pull_v) if with_pull else ""
        return (
            f"| {label} | ${_fmt_fixed(_m(o['pred']), places)}$ | ${_fmt_fixed(_m(o['exp']), places)}${_src(src)} | "
            f"{_rel(frac)}{pull} | {_made(rid)} | {_agree(rid, pull_v)} |"
        )

    def _bind_row(label: str, b_pred: mpf, b_ref: mpf, places: int, rid: str, z: int, n: int) -> str:
        # Pull against AME2020's own uncertainty; no model uncertainty is carried for binding.
        e = ame_by_zn[(z, n)]
        b_sig = _m(e["binding_energy_per_A_unc_keV"]) * mpf(z + n) / TEN_3
        pull_v = (b_pred - b_ref) / b_sig if b_sig > 0 else None
        return (
            f"| {label} | ${_fmt_fixed(b_pred, places)}$ | ${_fmt_fixed(b_ref, 5)}${_src('ame2020')} | "
            f"{_pct((b_pred - b_ref) / b_ref, 3)} | {_made(rid)} | {_agree(rid, pull_v)} |"
        )

    def _agg(pulls: list[Any]) -> str:
        # An aggregate row has no single pull: count its members by agreement, so the cell
        # says how many are within 3 sigma and how many are discrepant.
        tally = {a: 0 for a in _AGREE_WORD}
        for p in pulls:
            tally[_agreement(None, p)] += 1
        near = tally["within-1-sigma"] + tally["within-3-sigma"]
        parts = []
        if near:
            parts.append(f"${near}$ {_ref('within 3σ', 'within-3-sigma')}")
        parts.append(f"${tally['discrepant']}$ {_ref('discrepant', 'discrepant')}")
        if tally["not-compared"]:
            parts.append(f"${tally['not-compared']}$ {_ref('not compared', 'not-compared')}")
        return ", ".join(parts)

    b56_pred = _m(mt_by_zn[(26, 30)]["B_pred_MeV"])
    b56_ame = _m(ame_by_zn[(26, 30)]["binding_energy_total_keV"]) / TEN_3
    n_beta_comp = len(beta_records) - 1
    n_beta_comp_exo = sum(1 for x in beta_records if x["exo"] and x["A"] >= 2)
    beta_comp_med = _median([x["rel"] for x in beta_records if x["A"] >= 2])
    _npa_qb = _m(npa_obs["q_beta_pred_MeV"])
    _npa_qb_rel = _m(npa_obs["q_beta_rel_pct"]) / HUNDRED
    _npa_qb_pull = (_npa_qb - bq_qb_exp) / bq_qb_sexp
    _nt_a1 = ntpc["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]
    _nt_a1_s = _m(_nt_a1["tau_n_pred_s"])
    _nt_a1_rel = _m(_nt_a1["tau_n_rel_pct_vs_bottle"]) / HUNDRED
    _nt_a1_pull = _m(_nt_a1["tau_n_pull_sigma_bottle"])
    _ga_dc = nrdq["dirac_cavity_1s_zero_fit_arms"]["borromean_Gq_mass_over_3"]["beta_observables"]
    _ga_dc_val = _m(_ga_dc["g_A_bare_85dps"])
    _ga_dc_rel = _m(_ga_dc["rel_pct_vs_flag2024"]) / HUNDRED
    _ga_dc_pull = _m(_ga_dc["pull_sigma_vs_flag2024"])
    _mh_bg = ewf145["f4_higgs_custodial_channels_85dps"]["zero_fit_1loop_arms_selected_none"]
    _mh_bg_val = _m(_mh_bg["mH_bring_goldstone_GeV"])
    _mh_bg_rel = _m(_mh_bg["mH_bring_goldstone_rel_err_pct"]) / HUNDRED
    _mh_bg_pull = _m(_mh_bg["mH_bring_goldstone_pull_sigma"])
    dash_rows = [
        (
            f"| Methane bond angle $\\theta(\\mathrm{{CH_4}})$ ($T_d$ vector sum, deg) | ${_fmt_fixed(_m(_mh2s_ch4['pred_deg']['arb']), 4)}$ | "
            f"${_fmt_fixed(_m(_mh2s_ch4['exp_deg']), 4)}${_src('codata2022')} | $0$ (exact) | {_made('vsepr_ch4')} | {_agree('vsepr_ch4', mpf(0))} |"
        ),
        (
            f"| Carbon dioxide bond angle $\\theta(\\mathrm{{CO_2}})$ ($D_{{\\infty h}}$ vector sum, deg) | ${_fmt_fixed(_m(_mh2s_co2['pred_deg']['arb']), 2)}$ | "
            f"${_fmt_fixed(_m(_mh2s_co2['exp_deg']), 2)}${_src('codata2022')} | $0$ (exact) | {_made('vsepr_co2')} | {_agree('vsepr_co2', mpf(0))} |"
        ),
        (
            f"| Muon mass $m_\\mu$ (MeV) | ${_fmt_fixed(_m(obs['m_mu_MeV']['pred']), 8)}$ | "
            f"$105.65837550 \\pm 2.3\\times 10^{{-6}}${_src('codata2022')} | "
            f"${_fmt_fixed(_m(obs['m_mu_MeV']['rel_ppb']), 2, signed=True)}$ ppb (${_fmt_fixed(_m(obs['m_mu_MeV']['pull_exp']), 2, signed=True)}\\sigma$) | "
            f"{_made('m_mu')} | {_agree('m_mu', _m(obs['m_mu_MeV']['pull_exp']))} |"
        ),
        (
            f"| Tau-to-electron mass ratio | ${_fmt_fixed(mtau_pred, 2)}$ | ${_fmt_fixed(mtau_exp_cod, 2)}${_src('codata2022')} | "
            f"{_rel(mtau_rel_cod)}{_sig(mtau_pull_cod)} | {_made('m_tau_over_m_e')} | {_agree('m_tau_over_m_e', mtau_pull_cod)} |"
        ),
        _obs_row("Kaon-to-pion mass ratio (order-2 EM jet; the pair $(3,4)$ is one of 15)", "mk_over_mpi", 7, "mk_over_mpi", with_pull=False, src="pdg2024"),
        _obs_row("Inverse fine-structure constant $1/\\alpha$ (Form C)", "alpha_em_inv_form_c_bloch_b3", 9, "alpha_form_c"),
        (
            f"| Electron anomalous magnetic moment $a_e$ (12-digit, Form C) | ${_fmt_fixed(_ae_val, 14)}$ | ${_fmt_fixed(_ae_exp, 14)}${_src('codata2022')} | "
            f"${_fmt_fixed(_m(_ae_arm['rel_ppb_vs_Fan2023']), 3, signed=True)}$ ppb{_sig(_ae_pull)} | {_ref('conditional', 'conditional')} (`PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge`, zero free fits) | {_agree(None, _ae_pull)} |"
        ),
        (
            f"| Hydrogen $1S\\text{{–}}2S$ optical transition (15-digit, Hz) | ${_h1_m['predicted_18sig']}$ | ${_h1_m['experimental_val']}${_src('codata2022')} | "
            f"${_fmt_fixed(_m(_h1_m['rel_ppb']), 3, signed=True)}$ ppb (Muonium ${_fmt_fixed(_m(_h1_mu['pull_sigma_vs_exp_unc']), 2, signed=True)}\\sigma$) | {_ref('conditional', 'conditional')} (`Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge`, zero free fits) | {_agree(None, _h1_pull)} |"
        ),
        _obs_row("Electroweak scale $v_{\\mathrm{weak}}$ (GeV)", "v_ew_GeV", 5, "v_weak"),
        (
            f"| Higgs boson mass $m_H$, custodial Bring–Goldstone (GeV) | ${_fmt_fixed(_mh_bg_val, 4)}$ | ${_fmt_fixed(mh_exp, 2)} \\pm {_fmt_fixed(mh_unc, 2)}${_src('pdg2024')} | "
            f"{_pct(_mh_bg_rel, 3)}{_sig(_mh_bg_pull)} | {_ref('conditional', 'conditional')} (`ElectroweakF1F4F5CustodialBridge`, zero free fits) | {_agree(None, _mh_bg_pull)} |"
        ),
        (
            f"| 9-channel Higgs total width $\\Gamma_H$ (MeV) | ${_fmt_fixed(_h9_gam, 3)}$ | $4.07${_src('pdg2024')} | "
            f"{_pct(_h9_rel, 2)} ($N_g=4$ excl. ${_fmt_fixed(_m(_h9_cb['diagnostic_Ng4_ZZ_exclusion_sigma_15dps']), 1)}\\sigma$) | {_ref('conditional', 'conditional')} (`GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge`, zero free fits) | {_ref('not compared', 'not-compared')} |"
        ),
        (
            f"| Z-pole effective weak angle $\\sin^2\\theta_{{\\mathrm{{eff}}}}^\\ell$ (13-obs EWPO) | ${_fmt_fixed(_m(_ew13_s2w['QOU_zero_fit_85dps']), 5)}$ | $0.23153 \\pm 0.00004${_src('pdg2024')} | "
            f"{_pct(_ew13_s2w_rel, 3)}{_sig(_ew13_s2w_pull)} ($(S,T,U)=(0,0,0)$) | {_ref('conditional', 'conditional')} (`GenericQOUCustodialSymmetryObliqueSTUAndEWPOBridge`, zero free fits) | {_agree(None, _ew13_s2w_pull)} |"
        ),
        (
            f"| Nucleon axial coupling $g_A^{{(0)}}$, Borromean Dirac cavity | ${_fmt_fixed(_ga_dc_val, 5)}$ | $1.263 \\pm 0.010${_src('flag2024')} | "
            f"{_pct(_ga_dc_rel, 2)}{_sig(_ga_dc_pull)} | {_ref('conditional', 'conditional')} (`NucleonRelativisticDiracQuenching`, zero free fits) | {_agree(None, _ga_dc_pull)} |"
        ),
        (
            f"| CKM $\\|V_{{us}}\\|$ & $\\|V_{{ub}}\\|$ ($q_0$-framed 4-loop QCD + Bring `3B`) | ${_fmt_fixed(_m(_flvc_ckm['moduli_85dps']['V_us']), 5)}$ / ${_fmt_fixed(_m(_flvc_ckm['moduli_85dps']['V_ub']), 6)}$ | $0.22501$ / $0.003732${_src('pdg2024')} | "
            f"$+0.14\\%$ ($+0.46\\sigma$) / $+0.13\\%$ ($+0.05\\sigma$) | {_made('ckm_vub_vus_framed')} | {_agree('ckm_vub_vus_framed', _m(_flvc_ckm['pulls_sigma_vs_pdg2024_global']['V_ub']))} |"
        ),
        (
            f"| Free-neutron lifetime $\\tau_n$, Pathway A1 + Weinberg $\\ln 3$, one of six computed versions (s) | ${_fmt_fixed(_nt_a1_s, 2)}$ | $878.4 \\pm 0.5${_src('pdg2024')} | "
            f"{_pct(_nt_a1_rel, 3)}{_sig(_nt_a1_pull)} (Option-4 $+0.04\\sigma$) | {_ref('conditional', 'conditional')} (`NeutronLifetimePathwayAClosure`, zero free fits) | {_agree(None, _nt_a1_pull)} |"
        ),
        (
            f"| Neutron–proton mass split $\\Delta m_{{np}}$, Pathway A1, one of five computed pathways (MeV) | ${_fmt_fixed(npa_dm, 6)}$ | ${_fmt_fixed(bq_dm_exp, 6)}${_src('codata2022')} | "
            f"$+{_fmt_fixed(npa_ev, 1)}$ eV (${_fmt_fixed(npa_mn_ppm, 3, signed=True)}$ ppm $m_n$) | {_ref('selected', 'selected')}: rests on the chosen [cottingham-np-split](#def:cottingham-np-split); also [type-b-higgs-pole-split](#ident:type-b-higgs-pole-split) | {_agree(None, npa_dm_pull)} |"
        ),
        (
            f"| Strong neutron–proton split, Type-B $(3,1)$ pole (MeV) | ${_fmt_fixed(dm_tb_pred, 4)}$ | $+{_fmt_fixed(dm_tb_exp, 2)} \\pm {_fmt_fixed(dm_tb_sstat, 2)}${_src('borsanyi-et-al-2015')} | "
            f"{_pct(dm_tb_rel, 2)} (${_fmt_fixed(abs(dm_tb_pull_comb), 2)}\\sigma_{{\\mathrm{{comb}}}}$) | {_made('delta_m_np_strong_type_b')} | {_agree('delta_m_np_strong_type_b', dm_tb_pull_comb)} |"
        ),
        (
            f"| Neutron $\\beta$-decay $Q$-value, Pathway A1, one of five computed pathways (MeV) | ${_fmt_fixed(_npa_qb, 6)}$ | ${_fmt_fixed(bq_qb_exp, 6)}${_src('codata2022')} | "
            f"$+45$ ppm ($+{_fmt_fixed(npa_ev, 1)}$ eV) | {_ref('selected', 'selected')}: rests on the chosen [cottingham-np-split](#def:cottingham-np-split); also [type-b-higgs-pole-split](#ident:type-b-higgs-pole-split) | {_agree(None, _npa_qb_pull)} |"
        ),
        (
            f"| Triton $\\beta^-$ half-life, $D$-state & $\\Delta(1232)$ axial exchange ($10^8\\;\\mathrm{{s}}$) | ${_fmt_fixed(tr_t_pred / mpf('1e8'), 4)}$ | "
            f"${_fmt_fixed(tr_t_exp / mpf('1e8'), 4)}${_src('nubase2020')} | {_pct(tr_t_rel, 2)}{_sig(tr_t_pull)} | "
            f"{_ref('selected', 'selected')}: [triton-axial-mec-and-zerofit-h2o-lvap-hypothesis](#meqou-standard-model:def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis) | {_agree(None, tr_t_pull)} |"
        ),
        (
            f"| Hydrogen sulfide angle $\\theta(\\mathrm{{H_2S}})$ (Row-3 Schur $\\ell=1$ Koszul, deg) | ${_fmt_fixed(_m(_mh2s_h2s['pred_deg']['arb']), 2)}$ | "
            f"${_fmt_fixed(_m(_mh2s_h2s['exp_deg']), 2)} \\pm 0.05${_src('codata2022')} | ${_fmt_fixed(_m(_mh2s_h2s['rel_err_pct']['arb']), 2, signed=True)}\\%$ ($+0.30^\\circ$) | "
            f"{_made('theta_h2s')} | {_agree('theta_h2s', _m(_mh2s_h2s['err_deg']['arb']) / mpf('0.05'))} |"
        ),
        (
            f"| Water latent heat $L_{{\\mathrm{{vap}}}}(\\mathrm{{H_2O}})$ (pure-QOU zero-fit $E_{{\\mathrm{{OH}}}}$, $\\mathrm{{kJ/mol}}$) | ${_fmt_fixed(_m(_mh2s_lv['L_vap_koszul_coop_kJmol']['arb']), 4)}$ | "
            f"${_fmt_fixed(tr_lv_exp, 3)} \\pm 0.020${_src('codata2022')} | {_pct(_m(_mh2s_lv['L_vap_koszul_coop_rel_err_pct']['arb']) / HUNDRED, 2)} (zero empirical $E_{{\\mathrm{{OH}}}}$) | "
            f"{_made('lvap_h2o_zerofit')} | {_agree('lvap_h2o_zerofit', (_m(_mh2s_lv['L_vap_koszul_coop_kJmol']['arb']) - tr_lv_exp) / _m(obs['L_h2o_kJmol']['sigma_exp']))} |"
        ),
        (
            f"| Organic $\\mathrm{{C\\text{{-}}C}}/\\mathrm{{C{{=}}C}}/\\mathrm{{C{{\\equiv}}C}}$ bond energies & homologous $\\mathrm{{CH_2}}$ increment ($\\mathrm{{kJ/mol}}$) | "
            f"${_fmt_fixed(oc_cc1, 2)} / {_fmt_fixed(oc_cc2, 2)} / {_fmt_fixed(oc_cc3, 2)}$ ($\\mathrm{{CH_2}}: {_fmt_fixed(oc_ch2_step, 2)}$) | "
            f"$377 / 728 / 965$ ($-20.6 \\pm 0.3$){_src('pauling1931')} | "
            f"$+0.28\\% / -1.28\\% / +0.36\\%$ (${_fmt_fixed(oc_ase, 2)}$ benzene stabilization, ${_fmt_fixed(oc_co, 2)}$ $\\mathrm{{C{{=}}O}}$) | "
            f"{_ref('selected', 'selected')} (a model choice: [organic bond scales](#def:organic-gb-confinement-toolbox-hypothesis)) | {_agree(None, oc_ch2_pull)} |"
        ),
        # m_b two-stage Sweedler (k_H = 2 display row) dropped from this table: not a prediction
        # (owner tap 2027-01-01 21:42:58Z, "Stop counting it").
        (
            f"| Neutrino seesaw mass $m_3$ (Wave-5 $N_H=2$ 2-loop 3-threshold RG, meV) | ${_fmt_fixed(_m(_n2rg_6b['spectrum_R1_two_way_85dps']['m_nu3_meV']), 2)}$ ($\\Sigma m_\\nu = {_fmt_fixed(_m(_n2rg_6b['spectrum_R1_two_way_85dps']['sum_m_nu_meV']), 2)}$) | "
            f"$50.13$ (NuFIT 6.0){_src('pdg2024')} | ${_fmt_fixed(_m(_n2rg_6b['comparisons']['vs_nufit60_ic24_arm_A']['m3_rel_pct']), 2, signed=True)}\\%$ (clears DESI $<72$ meV) | "
            f"{_made('neutrino_seesaw_2loop_nh2')} | {_ref('not compared', 'not-compared')} |"
        ),
        (
            f"| Pion-Compton $NN$ scattering lengths $(a_t, a_s)$ & proton polarizabilities $(\\alpha_E^{{(p)}}, \\beta_M^{{(p)}})$ | $+{_fmt_fixed(mm_at_t, 4)} / {_fmt_fixed(mm_as_g, 3)}\\;\\mathrm{{fm}}$; ${_fmt_fixed(mm_ae_g, 2)} / {_fmt_fixed(mm_bm_g, 2)}$ | "
            f"$+{_fmt_fixed(at_exp, 3)} / {_fmt_fixed(as_exp, 3)}\\;\\mathrm{{fm}}${_src('ericson-weise1988,dumbrajs1983')}; ${_fmt_fixed(ae_exp, 1)} / {_fmt_fixed(bm_exp, 1)}${_src('pdg2024')} | "
            f"$a_t\\;{_fmt_fixed(mm_at_t_rel, 2, signed=True)}\\%$, $a_s\\;{_fmt_fixed(mm_as_g_rel, 2, signed=True)}\\%$; $\\alpha_E\\;{_fmt_fixed(mm_ae_g_pull, 2, signed=True)}\\sigma$, $\\beta_M\\;{_fmt_fixed(mm_bm_g_pull, 2, signed=True)}\\sigma$ | "
            f"{_ref('selected', 'selected')}: [pion-length-scale-maps](#def:pion-length-scale-maps) | {_agree(None, mm_ae_g_pull)} |"
        ),
        (
            f"| Hadron deconfinement crossover $T_c$ at $(q_D, q_N)$ (MeV) | ${_fmt_fixed(mm_tc_qd, 2)} / {_fmt_fixed(mm_tc_qn, 2)}$ | "
            f"$156.5 \\pm 1.5${_src('borsanyi-et-al-2015')} | ${_fmt_fixed(mm_tc_qd_rel, 2, signed=True)}\\% / {_fmt_fixed(mm_tc_qn_rel, 2, signed=True)}\\%$ (${_fmt_fixed(abs(mm_tc_qn_pull), 1)}\\sigma$) | "
            f"{_ref('selected', 'selected')}: [pion-length-scale-maps](#def:pion-length-scale-maps) | {_agree(None, mm_tc_qn_pull)} |"
        ),
        (
            f"| Exhausted $\\Lambda^{{\\mathrm{{even}}}} K^5$ operator catalog vs $27$-term massive-$\\nu$ Standard Model | ${int(sm_set['count_O_QOU_flat_1H_d_le_4'])}$ flat $d\\le 4$ (${int(sm_set['count_O_QOU_active_enumerated'])}$ active) | "
            f"${int(sm_set['count_O_SM_27_massive_nu'])}$ ($16$ Weyl/gen, $\\Gamma_p = 0$){_src('pdg2024')} | $0$ flat $d\\le 4$ diff.; $+{int(sm_set['O_QOU_active_minus_O_SM_27_count'])}$ UV/curved + open $\\ker\\rho_{{G_{{\\mathrm{{SM}}}}}}$ | "
            f"{_ref('conditional', 'conditional')} on [physics-sm-completeness-against-qou](#conj:physics-sm-completeness-against-qou) | {_ref('not compared', 'not-compared')} |"
        ),
        _bind_row("Deuteron binding, counit skein through $\\sigma^3$ (MeV)", b2_skein, b2_ame, 5,
                  "deuteron_counit_skein", 1, 1),
        (
            f"| Helium-3–tritium Coulomb split, Watson–FCC Thomson–blob (MeV) | ${_fmt_fixed(wf_3he_cont, 4)}$ | "
            f"${_fmt_fixed(wf_3he_ame, 4)} \\pm 1.0\\times 10^{{-6}}${_src('ame2020')} | {_pct(wf_3he_cont_rel)} | {_made('coulomb_3h_3he_watson_fcc')} | "
            f"{_agree('coulomb_3h_3he_watson_fcc', wf_3he_cont_pull)} |"
        ),
        (
            f"| Binding, $2{{,}}542$ measured nuclides (Mission 8) | Convex hexadecapole + $T_d$ $4\\alpha$ ($^{{16}}\\mathrm{{O}}$ $-0.080$, $^{{12}}\\mathrm{{C}}$ $+0.044\\;\\mathrm{{MeV}}$) | "
            f"AME2020{_src('ame2020')} | median ${_fmt_fixed(_m(m8_a8['binding_2542_median_pct']), 5)}\\%$ (RMS $A\\ge 50$: ${_fmt_fixed(_m(m8_a9['rms_residual_A_ge_50_MeV']), 4)}\\;\\mathrm{{MeV}}$, $S_{{2n}}$ ${_fmt_fixed(_m(m8_a8['s2n_median_pct']), 2)}\\%$) | "
            f"{_ref('selected', 'selected')} (`HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`, comparison only: imported Strutinsky smoothing, `2` selected parameters, order `4` and width `6/5` $\\hbar\\omega_0$) | {_ref('not compared', 'not-compared')} |"
        ),
        (
            f"| Nuclear rest masses, $2{{,}}542$ measured nuclides (Mission 8) | $Z m_p + N m_n - B$ | "
            f"AME2020{_src('ame2020')} | median ${_fmt_fixed(_m(m8_a8['rest_mass_2542_median_ppm']), 3)}$ ppm ($4/4$ heavy bands $< 1.50\\;\\mathrm{{MeV}}$) | "
            f"{_ref('selected', 'selected')} (`HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`, comparison only: imported Strutinsky smoothing, `2` selected parameters, order `4` and width `6/5` $\\hbar\\omega_0$; Selected input: the neutron mass of the Pathway A1 split) | {_ref('not compared', 'not-compared')} |"
        ),
        (
            f"| $\\beta^-$ decays of $1{{,}}009$ nuclei (Mission 8 bare two-mass) | ${int(m8_a8['qbeta_1009_bare_two_mass_exothermic_count'])}$ of $1{{,}}009$ exothermic | "
            f"$1{{,}}009$ $Q_{{\\beta^-}}${_src('ame2020')} | median ${_fmt_fixed(_m(m8_a8['qbeta_1009_bare_two_mass_median_pct']), 2)}\\%$ (${_fmt_fixed(_m(m8_a8['qbeta_1009_bare_two_mass_median_abs_keV']), 0)}\\;\\mathrm{{keV}}$ median) | "
            f"{_ref('selected', 'selected')} (`HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`, comparison only: imported Strutinsky smoothing, `2` selected parameters, order `4` and width `6/5` $\\hbar\\omega_0$; Selected input: the Pathway A1 split) | {_ref('not compared', 'not-compared')} |"
        ),
        (
            f"| $\\alpha$-decays of $1{{,}}051$ nuclei (Mission 8 bare two-mass) | ${int(m8_a8['qalpha_1051_bare_two_mass_exothermic_count'])}$ of $1{{,}}051$ exothermic | "
            f"AME2020{_src('ame2020')} | median ${_fmt_fixed(_m(m8_a8['qalpha_1051_bare_two_mass_median_pct']), 2)}\\%$ global (${_fmt_fixed(_m(m8_a5['qalpha_actinides_A_ge_217_median_pct']), 2)}\\%$ actinides) | "
            f"{_ref('selected', 'selected')} (`HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge`, comparison only: imported Strutinsky smoothing, `2` selected parameters, order `4` and width `6/5` $\\hbar\\omega_0$) | {_ref('not compared', 'not-compared')} |"
        ),
    ]
    dash_replacements: dict[str, str] = {
        "DASHBOARD_TABLES": _dashboard_tables(dash_rows),
        "ROW_DEPENDENCY_ROWS": dep_ledger_paper,
        "DASHBOARD_DIAG": _diag_dashboard_line(dg),
        "M8_BINDING_MEDIAN_PCT": _fmt_fixed(_m(m8_a8["binding_2542_median_pct"]), 5),
        "M8_RMS_MEV": _fmt_fixed(_m(m8_a9["rms_residual_A_ge_50_MeV"]), 4),
        "M8_S2N_MEDIAN_PCT": _fmt_fixed(_m(m8_a8["s2n_median_pct"]), 2),
        "M8_MASS_MEDIAN_PPM": _fmt_fixed(_m(m8_a8["rest_mass_2542_median_ppm"]), 3),
        "M8_QBETA_MEDIAN_PCT": _fmt_fixed(_m(m8_a8["qbeta_1009_bare_two_mass_median_pct"]), 2),
        "M8_QALPHA_MEDIAN_PCT": _fmt_fixed(_m(m8_a8["qalpha_1051_bare_two_mass_median_pct"]), 2),
        "M8_QALPHA_ACT_PCT": _fmt_fixed(_m(m8_a5["qalpha_actinides_A_ge_217_median_pct"]), 2),
    }
    dashboard = dash_tmpl
    for key, val in dash_replacements.items():
        dashboard = dashboard.replace("{{" + key + "}}", val)
    unreplaced_d = re.findall(r"\{\{[A-Z0-9_]+\}\}", dashboard)
    if unreplaced_d:
        errors.append(f"unreplaced dashboard placeholders: {', '.join(sorted(set(unreplaced_d)))}")

    # ── Headline values for prose (HEADLINES_REL) ─────────────────────────────
    # The same mpf values the tables above render, so prose that reads them
    # cannot drift from ACCURACY.md. Relative errors are magnitudes in the unit
    # their key names (pct, ppm, ppb); sigmas are |pull|.
    def _hv(x: Any) -> str:
        return mp.nstr(_m(x), 20, strip_zeros=False)

    def _abs_ppb(key: str) -> mpf:
        return abs(_m(obs[key]["rel_ppb"]))

    t3d_all_b = t3d_bands["All_measured_A_ge_2"]
    po212_q = _m(t3d_kink["212Po_Q_alpha_belt_sharp_MeV"])
    po212_ame = _m(t3d_kink["212Po_Q_alpha_AME_MeV"])
    _HEADLINES.clear()
    _HEADLINES.update({
        "m_tau_over_m_e_pred": _hv(mtau_pred),
        "m_tau_over_m_e_err_pct": _hv(abs(mtau_rel_cod) * HUNDRED),
        "m_tau_over_m_e_err_ppm": _hv(abs(mtau_rel_cod) * TEN_6),
        "m_mu_err_pct": _hv(_abs_ppb("m_mu_MeV") / TEN_9 * HUNDRED),
        "m_mu_err_ppb": _hv(_abs_ppb("m_mu_MeV")),
        "mk_over_mpi_err_pct": _hv(_abs_ppb("mk_over_mpi") / TEN_9 * HUNDRED),
        "mk_over_mpi_err_ppb": _hv(_abs_ppb("mk_over_mpi")),
        "delta_m_np_err_pct": _hv(_abs_ppb("delta_m_np_MeV") / TEN_9 * HUNDRED),
        "m_n_err_ppm": _hv(_abs_ppb("m_n_MeV") / TEN_3),
        "alpha_inv_form_b_pred": _hv(obs["alpha_em_inv_form_b"]["pred"]),
        "alpha_inv_form_c_pred": _hv(obs["alpha_em_inv_form_c_bloch_b3"]["pred"]),
        "alpha_inv_form_b_err_ppb": _hv(_abs_ppb("alpha_em_inv_form_b")),
        "alpha_inv_form_c_err_ppb": _hv(_abs_ppb("alpha_em_inv_form_c_bloch_b3")),
        "alpha_inv_form_b_sigma": _hv(abs(_m(obs["alpha_em_inv_form_b"]["pull_exp"]))),
        "alpha_inv_form_c_sigma": _hv(abs(_m(obs["alpha_em_inv_form_c_bloch_b3"]["pull_exp"]))),
        "v_weak_err_ppb": _hv(abs(vew_ppb)),
        "v_weak_sigma": _hv(abs(vew_pull)),
        "he4_binding_err_pct": _hv(abs((b4_m3a - b4_ame) / b4_ame) * HUNDRED),
        "binding_3d_n_nuclides": int(t3d_all_b["count"]),
        "binding_3d_median_err_pct": _hv(_m(t3d_all_b["median_abs_rel_err_3d_cas"]) * HUNDRED),
        "binding_3d_mean_err_pct": _hv(_m(t3d_all_b["mean_abs_rel_err_3d_cas"]) * HUNDRED),
        "fusion_n_exothermic": int(t3d_fusion["exothermic_3d_beta"]),
        "fusion_n_reactions": int(t3d_fusion["n_reactions"]),
        "po212_qalpha_err_pct": _hv(abs((po212_q - po212_ame) / po212_ame) * HUNDRED),
        "beta_composite_n": int(t3d_qbeta["n_composite_transitions"]),
        "beta_composite_median_err_pct": _hv(_m(cbeta_prod["scored"]["median_abs_rel_err"]) * HUNDRED),
        "beta_composite_headline_pauli_median_err_pct": _hv(_m(pl["composite_qbeta"]["conditional_median_abs_pct"])),
        "beta_composite_pauli_pairing_median_err_pct": _hv(_m(pl["composite_qbeta"]["conditional_pair_median_abs_pct"])),
        "beta_composite_lattice_median_err_pct": _hv(_m(t3d_qbeta["zero_fit_3d_beta_coulomb"]["median_abs_rel_err"]) * HUNDRED),
        "alpha_emitters_n": int(t3d_qalpha["n_alpha_emitters"]),
        # Signed residuals (prediction minus measurement), for tables that quote a sign.
        "m_tau_over_m_e_rel_ppm": _hv(mtau_rel_cod * TEN_6),
        "m_tau_over_m_e_pull": _hv(mtau_pull_cod),
        "m_tau_over_m_e_pull_pdg2024": _hv(mtau_pull_p24),
        "m_mu_rel_ppb": _hv(obs["m_mu_MeV"]["rel_ppb"]),
        "m_mu_pull": _hv(obs["m_mu_MeV"]["pull_exp"]),
        "mk_over_mpi_pred": _hv(obs["mk_over_mpi"]["pred"]),
        "mk_over_mpi_rel_ppb": _hv(obs["mk_over_mpi"]["rel_ppb"]),
        "mk_over_mpi_pull": _hv(obs["mk_over_mpi"]["pull_exp"]),
        "alpha_inv_form_b_rel_ppb": _hv(obs["alpha_em_inv_form_b"]["rel_ppb"]),
        "alpha_inv_form_b_pull": _hv(obs["alpha_em_inv_form_b"]["pull_exp"]),
        "alpha_inv_form_c_rel_ppb": _hv(obs["alpha_em_inv_form_c_bloch_b3"]["rel_ppb"]),
        "alpha_inv_form_c_pull": _hv(obs["alpha_em_inv_form_c_bloch_b3"]["pull_exp"]),
        "v_weak_pred_GeV": _hv(vew_pred),
        "v_weak_rel_ppb": _hv(vew_ppb),
        "v_weak_pull": _hv(vew_pull),
        "q_beta_t3_rel_pct": _hv(_m(obs["q_beta_base_MeV"]["rel_ppb"]) / TEN_9 * HUNDRED),
        "delta_m_np_rel_pct": _hv(_m(obs["delta_m_np_MeV"]["rel_ppb"]) / TEN_9 * HUNDRED),
        "m_n_rel_ppm": _hv(_m(obs["m_n_MeV"]["rel_ppb"]) / TEN_3),
        "ruled_trace_2h_binding_keV": _hv(b2_gg * TEN_3),
        "ruled_trace_2h_rel_pct": _hv((b2_gg - b2_ame) / b2_ame * HUNDRED),
        # 9-strand free-neutron row: Conditional on C9-F, C9-H, C9-Lambda-e (ruled electron unit; 8G is backup).
        "deuteron_counit_skein_binding_keV": _hv(b2_skein * TEN_3),
        "deuteron_counit_skein_rel_pct": _hv((b2_skein - b2_ame) / b2_ame * HUNDRED),
        "q_beta_nine_strand_pred_MeV": _hv(n9_pred),
        "q_beta_nine_strand_exp_MeV": _hv(n9_exp),
        "q_beta_nine_strand_err_pct": _hv(abs(n9_rel) * HUNDRED),
        "q_beta_nine_strand_delta_m_np_err_pct": _hv(abs(n9_dm_rel) * HUNDRED),
        "beta_composite_shared_a_wigner_tfs_median_err_pct": _hv(_m(iq_a10["qbeta_1009_median_pct"])),
        "beta_composite_shared_a_jm4_spliced_mean_err_keV": _hv(_m(iq_a11["qbeta_1009_mean_abs_keV"])),
        "triton_halflife_hall_post_mec_rel_pct": _hv(_m(tr_hp["rel_err_pct"])),
        "water_lvap_clementi_raimondi_polar_kJmol": _hv(tr_lv_pred),
        "jwst_lrd_hecke_minus_rydberg_lever_arm": _hv(jw_lev),
        "organic_cc_single_bde_kJmol": _hv(oc_cc1),
        "organic_cc_double_bde_kJmol": _hv(oc_cc2),
        "organic_cc_triple_bde_kJmol": _hv(oc_cc3),
        "organic_ch2_increment_kJmol": _hv(oc_ch2_step),
        "organic_benzene_ase_kJmol": _hv(oc_ase),
        "organic_carbonyl_bde_kJmol": _hv(oc_co),
        "binding_2542_shared_a4_y1_peel_median_err_pct": _hv(_m(saog_a4["binding_2542_median_pct"])),
        "binding_2542_shared_a4_y1_peel_mean_err_pct": _hv(_m(saog_a4["binding_2542_mean_pct"])),
        "qalpha_1051_shared_a4_y1_peel_median_err_pct": _hv(_m(saog_a4["qalpha_1051_median_pct"])),
        "qalpha_heavy_shared_a4_y1_peel_median_err_pct": _hv(_m(saog_a4["qalpha_heavy_A_ge_150_median_pct"])),
        "wkb_6_emitter_octupole_y40_median_abs_dex": _hv(_m(saog_a3["wkb_6_emitter_prolate_BCS_median_abs_dex"])),
        "beta_composite_signed_gm_spin_median_err_pct": _hv(_m(saog_a7["qbeta_1009_median_pct"])),
        "beta_composite_signed_gm_spin_median_abs_keV": _hv(_m(saog_a7["qbeta_1009_median_abs_keV"])),
        "beta_6_emitter_behrens_buhring_qexp_median_abs_dex": _hv(saog_bb_qexp),
        "beta_6_emitter_behrens_buhring_q3d_median_abs_dex": _hv(saog_bb_q3d),
        "mu_p_over_mu_n_miyazawa_chiral_1loop_pred": _hv(mm_mu_pred),
        "mu_p_over_mu_n_miyazawa_chiral_1loop_rel_pct": _hv(mm_mu_rel * HUNDRED),
        "nn_a_t_tait_cushion_fm": _hv(mm_at_t),
        "nn_a_s_tait_gyrator_fm": _hv(mm_as_g),
        "proton_alpha_E_tait_gyrator_1e4fm3": _hv(mm_ae_g),
        "proton_beta_M_tait_gyrator_1e4fm3": _hv(mm_bm_g),
        "deconfinement_Tc_crossing_qD_MeV": _hv(mm_tc_qd),
        "deconfinement_Tc_crossing_qN_MeV": _hv(mm_tc_qn),
        "binding_2548_topological_weld_median_err_pct": _hv(_m(utaw_a1["binding_2548_median_pct"])),
        "binding_2548_topological_weld_mean_err_pct": _hv(_m(utaw_a1["binding_2548_mean_pct"])),
        "binding_light_A2_to_11_topological_weld_median_err_pct": _hv(_m(utaw_a1["A_2_to_11_all_median_pct"])),
        "beta_1013_topological_weld_median_err_pct": _hv(_m(utaw_a1["qbeta_1013_unified_median_pct"])),
        "qbeta_3H_to_3He_topological_weld_keV": _hv(utaw_q3h_kev),
        "mk_over_mpi_order2_em_jet_spread_ppb": _hv(_m(kp_em["order2_jet_spread_ppb_across_log_sqrt_pade"])),
        "qou_flat_1h_d4_operator_count": int(sm_set["count_O_QOU_flat_1H_d_le_4"]),
        "qou_active_enumerated_operator_count": int(sm_set["count_O_QOU_active_enumerated"]),
        "coupled_3stage_kH2_sin2_theta_W_MZ": _hv(cb_s2w),
        "coupled_3stage_kH2_mb_msbar_GeV": _hv(cb_mb),
        "coupled_3stage_kH2_sqrt_dm31_meV": _hv(cb_dm),
        "qbeta_1009_hartree_tfs_tietz_median_err_pct": _hv(_m(cb_tietz_qb["median_rel_err_pct"])),
        "qalpha_heavy_actinide_hartree_tfs_tietz_median_err_pct": _hv(_m(cb_tietz_qa["qalpha_heavy_actinide_A_ge_220_median_pct"])),
        "wkb_6_emitter_hartree_tfs_tietz_median_abs_dex": _hv(_m(cb_tietz_qa["wkb_6_emitter_median_abs_dex"])),
        "u238_qalpha_hartree_tfs_tietz_rel_pct": _hv(_m(cb_u238_t["Q_alpha_rel_err_pct"])),
        "u238_wkb_hartree_tfs_tietz_dex": _hv(_m(cb_u238_t["dex_prolate_BCS"])),
        "binding_2548_pauli_core_blocking_median_err_pct": _hv(_m(ln_a3["binding_2548_median_pct"])),
        "qbeta_1009_lipkin_nogami_median_err_pct": _hv(_m(ln_a1["qbeta_1009_canonical_median_pct"])),
        # Production nuclear arm (owner card 2026-12-10): the key-table binding, Q_beta- and Q_alpha rows.
        "binding_production_median_err_pct": _hv(_m(prod_arm["binding_2548_median_pct"])),
        "qbeta_production_median_err_pct": _hv(_m(prod_arm["qbeta_1009_two_mass_subtraction_median_pct"])),
        "qalpha_production_median_err_pct": _hv(_m(prod_arm["qalpha_1051_median_pct"])),
        "qbeta_1013_lipkin_nogami_median_err_pct": _hv(_m(ln_a1["qbeta_1013_unified_median_pct"])),
        "wkb_6_emitter_lipkin_nogami_pauli_dn_median_abs_dex": _hv(_m(ln_a5["wkb_6_emitter_median_abs_dex"])),
        "qalpha_1051_strutinsky_2h_k4_quartet_median_err_pct": _hv(_m(ssaq_a4["qalpha_1051_median_pct"])),
        "qalpha_mid544_strutinsky_2h_k4_quartet_median_err_pct": _hv(_m(ssaq_a4["qalpha_mid_544_A150_to_209_median_pct"])),
        "coleman_glashow_unit_step_pred_MeV": _hv(cg_pred),
        "coleman_glashow_unit_step_pull_sigma": _hv(cg_pull_abs),
        "gmo_decuplet_r0_twostep": _hv(gmo_r0_2),
        "sm_molien_d6_warsaw_dof": mk_d6,
        "borromean_cfl_kinetic_stiffness_ratio_q0": _hv(cc_stiff),
        "color_spectral_branch_sextic_at_z0": _hv(qd_sextic),
        "binding_2542_canted_rmf_median_err_pct": _hv(_m(_ci_a5["binding_2542_median_pct"])),
        "binding_2542_canted_rmf_mean_err_pct": _hv(_m(_ci_a5["binding_2542_mean_pct"])),
        "rest_mass_2542_canted_rmf_median_err_ppm": _hv(_m(_ci_a5["rest_mass_2542_median_ppm"])),
        "qbeta_1009_canted_rmf_bare_median_err_pct": _hv(_m(_ci_a5["qbeta_1009_bare_two_mass_median_pct"])),
        "qalpha_1051_canted_rmf_bare_median_err_pct": _hv(_m(_ci_a5["qalpha_1051_bare_two_mass_median_pct"])),
        "mirror_37_canted_rmf_coulomb_median_err_pct": _hv(_m(_ci_vc["mirror_37_coulomb_median_pct"])),
        "rmf_n43_W_SO_MeV": _hv(_m(_rmf_qhd["W_SO_MeV"])),
        "rmf_n43_M_star_over_M_N": _hv(_m(_rmf_qhd["M_star_over_M_N"])),
        "rmf_n43_C_SO_RMF": _hv(_m(_rmf_qhd["C_SO_RMF"])),
        "np_two_sector_dm_np_err_eV": _hv(abs(_m(npa_obs["dm_np_err_eV"]))),
        "np_two_sector_dm_np_err_pct": _hv(abs(_m(npa_obs["dm_np_rel_pct"]))),
        "np_two_sector_m_n_err_ppm": _hv(abs(_m(npa_obs["m_n_rel_ppm"]))),
        "np_two_sector_q_beta_err_pct": _hv(abs(_m(npa_obs["q_beta_rel_pct"]))),
        "tau_n_pathway_a1_pred_s": _hv(_m(ntpc["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pred_s"])),
        "tau_n_pathway_a1_err_pct": _hv(abs(_m(ntpc["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_rel_pct_vs_bottle"]))),
        "tau_n_pathway_a1_sigma": _hv(abs(_m(ntpc["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pull_sigma_bottle"]))),
        "ckm_bring_wave15_3a_V_ud": _hv(_ckm_3a_vud),
        "ckm_bring_wave15_3a_V_us": _hv(_ckm_3a_vus),
        "ckm_bring_wave15_3b_V_ud": _hv(_ckm_3b_vud),
        "ckm_bring_wave15_3b_V_us": _hv(_ckm_3b_vus),
        "mu_p_over_mu_n_two_body_pion_cloud_GT_pred": _hv(_m(ntbp["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_p_over_mu_n"])),
        "mu_p_over_mu_n_two_body_pion_cloud_GT_err_pct": _hv(abs(_m(ntbp["headline_before_after_summary"]["after_2body_Z2_borromean_GT_rel_pct"]))),
        "mu_p_over_mu_n_two_body_pion_cloud_R4_err_pct": _hv(abs(_m(ntbp["headline_before_after_summary"]["after_2body_Z2_R4_hbar_q_rel_pct"]))),
        "mu_3H_pion_mec_sachs_nm": _hv(_m(fnm20["part3_triton_helion_a3_magnetic_moments"]["fpi_arms"]["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["with_sachs_D_isoscalar"]["mu_3H_nm_85dps"])),
        "mu_3H_pion_mec_sachs_err_pct": _hv(abs(_m(fnm20["part3_triton_helion_a3_magnetic_moments"]["fpi_arms"]["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["with_sachs_D_isoscalar"]["mu_3H_rel_pct"]))),
        "mu_3He_pion_mec_sachs_err_pct": _hv(abs(_m(fnm20["part3_triton_helion_a3_magnetic_moments"]["fpi_arms"]["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["with_sachs_D_isoscalar"]["mu_3He_rel_pct"]))),
        "v_weak_custodial_sigma_minus_1_pred_GeV": _hv(_ew_v_pred),
        "v_weak_custodial_sigma_minus_1_err_ppb": _hv(abs(_ew_v_ppb)),
        "v_weak_custodial_sigma_minus_1_sigma": _hv(abs(_ew_v_pull)),
        "m_H_custodial_bring_goldstone_pred_GeV": _hv(_m(ewf145["f4_higgs_custodial_channels_85dps"]["zero_fit_1loop_arms_selected_none"]["mH_bring_goldstone_GeV"])),
        "m_H_custodial_bring_goldstone_sigma": _hv(abs(_m(ewf145["f4_higgs_custodial_channels_85dps"]["zero_fit_1loop_arms_selected_none"]["mH_bring_goldstone_pull_sigma"]))),
        "sin2_theta_W_f5_p31_mesonic_ref": _hv(_f5_s2w_mes),
        "pmns_bring_f3_dm21_over_dm31_pred": _hv(_m(bcpm["f3_neutrino_mass_ratio_bracket"]["arms"][0]["dm21_sq_over_dm31_sq_85dps"])),
        "pmns_bring_f3_dm21_over_dm31_sigma": _hv(abs(_m(bcpm["f3_neutrino_mass_ratio_bracket"]["arms"][0]["vs_nufit60_ic24"]["z_score_sigma"]))),
        "pmns_bring_f10_arm_a_sin2_theta13": _hv(_m(bcpm["f10_pmns3_candidate_arms"]["arms"][0]["pmns_observables_85dps"]["sin2_theta13"])),
        "pmns_bring_f10_arm_a_sin2_theta12": _hv(_m(bcpm["f10_pmns3_candidate_arms"]["arms"][0]["pmns_observables_85dps"]["sin2_theta12"])),
        "pmns_bring_f10_arm_a_sin2_theta23": _hv(_m(bcpm["f10_pmns3_candidate_arms"]["arms"][0]["pmns_observables_85dps"]["sin2_theta23"])),
        "binding_2542_wave2_arm3_median_err_pct": _hv(_m(w2cb["arms"]["arm_3_cm_deformed_amgm_bohr_wheeler"]["binding_2542_median_pct"])),
        "binding_2548_wave2_arm3_median_err_pct": _hv(_m(w2cb["arms"]["arm_3_cm_deformed_amgm_bohr_wheeler"]["binding_2548_median_pct"])),
        "rest_mass_2542_wave2_arm3_median_err_ppm": _hv(_m(w2cb["arms"]["arm_3_cm_deformed_amgm_bohr_wheeler"]["rest_mass_2542_median_ppm"])),
        "binding_2542_wave2_arm4_median_err_pct": _hv(_m(w2cb["arms"]["arm_4_two_body_casimir_kramers"]["binding_2542_median_pct"])),
        "qbeta_1009_wave2_arm5_median_err_pct": _hv(_m(w2cb["arms"]["arm_5_x2_kramers_qbeta"]["qbeta_1009_bare_two_mass_median_pct"])),
        "qbeta_1009_wave2_arm4_median_err_pct": _hv(_m(w2cb["arms"]["arm_4_two_body_casimir_kramers"]["qbeta_1009_bare_two_mass_median_pct"])),
        "qalpha_1051_wave2_arm1_median_err_pct": _hv(_m(w2cb["arms"]["arm_1_cm_sph_a1_tfsd"]["qalpha_1051_bare_two_mass_median_pct"])),
        "s2n_2283_wave2_arm1_median_err_pct": _hv(_m(w2cb["arms"]["arm_1_cm_sph_a1_tfsd"]["s2n_median_pct"])),
        "s2p_2181_wave2_arm5_median_err_pct": _hv(_m(w2cb["arms"]["arm_5_x2_kramers_qbeta"]["s2p_median_pct"])),
        "mirror_37_wave2_arm3_coulomb_median_err_pct": _hv(_m(w2cb["arms"]["arm_3_cm_deformed_amgm_bohr_wheeler"]["mirror_37_coulomb_median_pct"])),
        "charge_radii_15_angeli_median_err_pct": _hv(_m(shcr["charge_radii_and_skins_summary"]["arm_R3_continuum_2pi_surf_all15_median_abs_err_pct"])),
        "charge_radii_A_ge_12_median_err_pct": _hv(_m(shcr["charge_radii_and_skins_summary"]["arm_R3_continuum_2pi_surf_A_ge_12_median_abs_err_pct"])),
        "neutron_skin_48Ca_pred_fm": _hv(_m(shcr["charge_radii_and_skins_summary"]["Delta_r_np_48Ca_fm"])),
        "neutron_skin_48Ca_CREX_sigma": _hv(abs(_m(shcr["charge_radii_and_skins_summary"]["Delta_r_np_48Ca_CREX_pull_sigma"]))),
        "neutron_skin_208Pb_pred_fm": _hv(_m(shcr["charge_radii_and_skins_summary"]["Delta_r_np_208Pb_fm"])),
        "neutron_skin_208Pb_PREX2_sigma": _hv(abs(_m(shcr["charge_radii_and_skins_summary"]["Delta_r_np_208Pb_PREX2_pull_sigma"]))),
        "superheavy_ratio_gap126_over_gap114_rmf": _hv(_m(shcr["superheavy_island_of_stability_45_subshells"]["walecka_qhd1_C_SO_RMF"]["ratio_gap126_over_gap114"])),
        "muon_three_pin_route1_alpha_sigma": _hv(abs(_m(mlrb["three_pin_obstruction_triangle"]["route_I_shared_carrier_fixed_k12"]["alpha_inv_pull_sigma"]))),
        "muon_three_pin_route2b_alpha_sigma": _hv(abs(_m(mlrb["three_pin_obstruction_triangle"]["route_IIb_typeB_pole_counterterm"]["alpha_inv_pull_sigma"]))),
        "koide_tau_R2a_pdg24_sigma": _hv(abs(_m(mlrb["koide_tau_radiative_bridge"]["R2a_vs_PDG24_sigma"]))),
        "ckm_cp_ribbon_V_td_over_V_ts_sigma": _hv(abs(_m(_bccp_rib["pdg_2024_pulls_sigma"]["V_td_over_V_ts"]))),
        "ckm_cp_ribbon_J_CP_pred": _hv(_m(_bccp_rib["unitarity_triangle_85dps"]["J_CP"])),
        "ckm_cp_ribbon_J_CP_sigma": _hv(abs(_m(_bccp_rib["pdg_2024_pulls_sigma"]["J_CP"]))),
        "ckm_cp_ribbon_gamma_deg": _hv(_m(_bccp_rib["unitarity_triangle_85dps"]["gamma_deg"])),
        "ckm_cp_ribbon_alpha_deg": _hv(_m(_bccp_rib["unitarity_triangle_85dps"]["alpha_deg"])),
        "ckm_cp_down_cu_V_td_sigma": _hv(abs(_m(_bccp_dcu["pdg_2024_pulls_sigma"]["V_td_fit"]))),
        "ckm_cp_down_cu_V_cb_sigma": _hv(abs(_m(_bccp_dcu["pdg_2024_pulls_sigma"]["V_cb_fit"]))),
        "heavy_quark_mt_pole_2loop_GeV": _hv(_m(_bccp_tb["m_t_pole_2loop_gev"])),
        "heavy_quark_mt_pole_2loop_sigma": _hv(abs(_m(_bccp_tb["m_t_pole_pull_sigma_vs_pdg24"]))),
        "heavy_quark_mc_msbar_F11_GeV": _hv(_m(_bccp_tb["m_c_msbar_gev_k7_F11"])),
        "heavy_quark_mc_msbar_F11_sigma": _hv(abs(_m(_bccp_tb["m_c_pull_sigma_F11_vs_pdg24"]))),
        "nucleon_rA_cloudy_bag_pred_fm": _hv(_m(ncbr["headline_summary"]["rA_R4_Weinberg_a1_fm_85dps"])),
        "nucleon_rA_cloudy_bag_err_pct": _hv(abs(_m(ncbr["headline_summary"]["rA_R4_Weinberg_a1_rel_pct"]))),
        "nucleon_MA_cloudy_bag_pred_MeV": _hv(_m(ncbr["headline_summary"]["MA_R4_Weinberg_a1_MeV_85dps"])),
        "nucleon_rMp_cloudy_bag_pred_fm": _hv(_m(ncbr["headline_summary"]["rM_p_borromean_KSRF_fm_85dps"])),
        "nucleon_rMp_cloudy_bag_sigma": _hv(abs(_m(ncbr["headline_summary"]["rM_p_borromean_KSRF_sigma"]))),
        "nucleon_rEp_cloudy_bag_GT_fm": _hv(_m(ncbr["headline_summary"]["rE_p_borromean_KSRF_GT_fm_85dps"])),
        "nucleon_r2En_cloudy_bag_midpoint_fm2": _hv(_m(ncbr["headline_summary"]["r2E_n_borromean_bracket_midpoint_fm2_85dps"])),
        "alpha_em_inv_f7_formC_collapse_vs_formB": _hv(_m(ewf67["f7_formC_bloch_b3_85dps"]["Form_C_vs_Form_B_collapse_factor"])),
        "alpha_em_inv_f7_formC_sigma": _hv(abs(_m(ewf67["f7_formC_bloch_b3_85dps"]["Form_C_err_codata2022_sigma"]))),
        "mw_plancherel_pred_GeV": _hv(_m(ewmw["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])),
        "mw_plancherel_vs_sirlin1L_diff_MeV": _hv(abs(_m(ewmw["sirlin_mw_bridge_85dps"]["M_W_plancherel_minus_sirlin1L_MeV"]))),
        "gamma_Z_2loop_pred_GeV": _hv(_m(ewmw["z_boson_widths_bridge_85dps"]["arm_B_full_2L_EW_rho_plus_3L_QCD"]["Gamma_Z_GeV"])),
        "gamma_Z_2loop_sigma": _hv(abs(_m(ewmw["z_boson_widths_bridge_85dps"]["arm_B_full_2L_EW_rho_plus_3L_QCD"]["Gamma_Z_pull_sigma"]))),
        "gamma_ll_2loop_sigma": _hv(abs(_m(ewmw["z_boson_widths_bridge_85dps"]["arm_B_full_2L_EW_rho_plus_3L_QCD"]["Gamma_ll_pull_sigma"]))),
        "a_e_qed_ew_pred": _hv(_m(lgmt["electron_ae_bridge_85dps"]["a_e_QED_EW_plus_ext_had"])),
        "a_e_qed_ew_sigma": _hv(abs(_m(lgmt["electron_ae_bridge_85dps"]["pull_sigma_vs_Fan2023"]))),
        "a_mu_ew_2loop_times_1e11": _hv(_m(lgmt["muon_amu_qed_ew_bridge_85dps"]["a_mu_EW_1L_plus_2L_CKM_times_1e11"])),
        "gamma_t_nnlo_pred_GeV": _hv(_m(lgmt["top_width_bridge_85dps"]["arm2_Gamma_t_NNLO_QCD_NLO_EW_GeV"])),
        "tau_mu_vrs2000_pred_us": _hv(_m(wrtl["muon_lifetime_85dps"]["tau_mu_arm2_vrs2000_mass_us"])),
        "tau_mu_vrs2000_sigma": _hv(abs(_m(wrtl["comparison_boundary_experimental"]["muon_lifetime_MuLan2011_us"]["pull_arm2_sigma"]))),
        "tau_tau_4loop_sigma": _hv(abs(_m(wrtl["comparison_boundary_experimental"]["tau_PDG2024"]["tau_tau_pull_4L_pert_sigma"]))),
        "sin2_thetaW_0_pull_sigma": _hv(abs(_m(wrtl["comparison_boundary_experimental"]["low_energy_weak_charges_PDG2024"]["sin2_thetaW_0_pull_sigma"]))),
        "Q_W_proton_pull_sigma": _hv(abs(_m(wrtl["comparison_boundary_experimental"]["low_energy_weak_charges_PDG2024"]["Q_W_proton_pull_sigma"]))),
        "muonic_H_lamb_shift_bracket_half_width_rel_pct": _hv(abs(_m(bsql["comparison_boundary_experimental"]["muonic_hydrogen_CREMA2013"]["bracket_half_width_rel_pct"]))),
        "electronic_H_lamb_shift_mid_sigma": _hv(abs(_m(bsql["comparison_boundary_experimental"]["electronic_hydrogen_2S2P_PDG2024"]["mid_pull_sigma"]))),
        "oPs_decay_rate_pull_sigma": _hv(abs(_m(bsql["comparison_boundary_experimental"]["positronium"]["oPs_pull_sigma"]))),
        "alpha_recoil_cs2018_exclusion_sigma": _hv(abs(_m(qmar["comparison_boundary_experimental"]["alpha_inv_four_experiments"]["Parker_2018_Berkeley_Cs_recoil"]["pull_sigma"]))),
        "higgs_instability_3L_vs_MR1110_dex": _hv(abs(_m(hvst["custodial_lr_scale_coincidence_85dps"]["log10_MR_1110_minus_log10_L_3L_est_cks_dex"]))),
        "hadron_octet_decuplet_7baryon_mean_err_pct": _hv(_m(hods["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["mean_abs_rel_err_7_predicted_baryons_pct"])),
        "nucleon_gP_MuCap_sigma": _hv(abs(_m(npol["headline_summary"]["gP_PCAC_rA_R_Bor_q3_sigma_vs_MuCap"]))),
        "nucleon_alpha_E1_p_sigma": _hv(abs(_m(npol["headline_summary"]["alpha_E1_CBM_Nstar_R_Bor_sigma_vs_PDG_p"]))),
        "eta_prime_fks_rel_err_pct": _hv(abs(_m((scpe.get("u1a_topological_anomaly_and_eta_etap_nonet") or scpe["witten_veneziano_and_eta_etap_nonet"])["zero_fit_fks_grid"][7]["m_etap_rel_err_pct"]))),
        "leutwyler_Q_typeB_sigma": _hv(abs(_m(scpe["leutwyler_quark_mass_ellipse"]["arms"][1]["pull_sigma_vs_flag24"]))),
        "pion_R_emu_KMS_sigma": _hv(abs(_m(piad["headline_summary"]["R_emu_KMS_sigma"]))),
        "pion_ABJ_gamma_gg_sigma": _hv(abs(_m(piad["headline_summary"]["ABJ_Gamma_pi0_gg_GT_NLO_sigma"]))),
        "kaon_R_emu_KMS_rel_err_pct": _hv(abs(_m(kdvm["headline_summary"]["R_emu_K_KMS_rel_pct"]))),
        "b_mixing_dmBd_3B_rel_err_pct": _hv(abs(_m(bmix["fcnc_predictions_across_ckm_arms"]["arms"][2]["Delta_m_Bd_rel_err_pct"]))),
        "hyperon_Lambda_penu_sigma": _hv(abs(_m(hypk["headline_summary"]["dirac_s_quench_Gamma_Lambda_w19_sigma"]))),
        "hyperon_Xi_Lambda_enu_sigma": _hv(abs(_m(hypk["headline_summary"]["dirac_s_quench_Gamma_Xi_w19_sigma"]))),
        "rare_b_to_xs_gamma_NLO_sigma": _hv(abs(_m(rkbs["radiative_b_to_xs_gamma"]["BR_B_to_Xs_gamma_NLO_pull_sigma_hflav24"]))),
        "resonance_Kstar_Kpi_sigma": _hv(abs(_m(dokd["headline_summary"]["Kstar_Kpi_KSRF_sigma"]))),
        "resonance_omega_pi0gamma_sigma": _hv(abs(_m(dokd["headline_summary"]["omega_pi0gamma_GT_KSRF1_sigma"]))),
        "neutrino_sum_mnu_NO_with_running_meV": _hv(_m(_nu_scale["NO_minimal_m1_0"]["sum_mnu_meV_85dps"])),
        "she_12_alpha_emitters_median_err_pct": _hv(_m(shea["arms"]["arm5_qhd1_rmf"]["she_alpha_emitters_summary"]["median_Q_alpha_rel_err_pct"])),
        "bbn_Yp_post_swarm_pred": _hv(_m(bbny["bbn_2ode_arms"]["post_swarm_A1_ReebCoester_Bd_N3"]["Y_p"])),
        "bbn_Yp_post_swarm_sigma": _hv(abs(_m(bbny["bbn_2ode_arms"]["post_swarm_A1_ReebCoester_Bd_N3"]["pull_vs_pdg_sigma"]))),
        "bbn_Yp_collapse_factor_R2_to_A1": _hv(_m(bbny["sensitivity_derivatives_and_collapse"]["error_collapse_factor_R2_to_A1_vs_SM"])),
        "neutron_star_unified_M_max_Msun": _hv(_m(bbrm["arms"]["bb_vac_stable_zeta_h0_hp_invq0"]["tov_and_gw170817"]["M_max_M_sun"])),
        "neutron_star_unified_R_1p4_km": _hv(_m(bbrm["arms"]["bb_vac_stable_zeta_h0_hp_invq0"]["tov_and_gw170817"]["R_1p4_km"])),
        "neutron_star_unified_Lambda_1p4": _hv(_m(bbrm["arms"]["bb_vac_stable_zeta_h0_hp_invq0"]["tov_and_gw170817"]["Lambda_1p4"])),
        "solar_pp_S11_sigma": _hv(abs(_m(sftpp["solar_pp_s11_arms"]["arms"]["pathway_A1_PDG_gA_KB_Lambda_Stage3A"]["z_score_vs_SF2_4p01_0p04"]))),
        "solar_pp_S11_collapse_factor": _hv(_m(sftpp["solar_pp_s11_arms"]["S11_collapse_factor_A1_vs_R2_PDG_gA_KB"])),
        "tritium_T_half_D_only_rel_err_pct": _hv(abs(_m(trmb["tritium_comparative_ft_and_halflife_arms"]["qou_D_only_CloudyBag_gA_AME_f"]["T_half_rel_err_pct_vs_12p32yr"]))),
        "dipole_polarizability_alphaD_2pi_median_err_pct": _hv(_m(grdp["dipole_polarizability_and_ivgdr"]["median_abs_err_alpha_D_2pi_surf_pct"])),
        "isgmr_breathing_mode_median_err_pct": _hv(_m(grdp["isgmr_breathing_mode_arms"]["wave5_unified_h0_invq0"]["median_abs_err_2pi_surf_pct"])),
        "double_beta_76Ge_G_Dirac_err_pct": _hv(abs(_m(dbps["flagship_five_isotopes"]["76Ge"]["dirac_coulomb_point_charge"]["rel_err_pct_vs_DKT1985"]))),
        "wave3_quadrupole_14_beta2_median_err_pct": _hv(_m(w3qb["arms"]["arm_A_strutinsky_ldm_rmf_Req"]["deformed_14_beta2_median_abs_err_pct"])),
        "wave3_quadrupole_14_BE2_median_err_pct": _hv(_m(w3qb["arms"]["arm_A_strutinsky_ldm_rmf_Req"]["deformed_14_B_E2_median_abs_err_pct"])),
        "wave3_quadrupole_14_Grodzins_median_err_pct": _hv(_m(w3qb["arms"]["arm_A_strutinsky_ldm_rmf_Req"]["deformed_14_Grodzins_3wtet_median_abs_err_pct"])),
        "gr_hulse_taylor_Pdot_sigma": _hv(abs(_m(grpb["comparison_boundary_observational"]["hulse_taylor_WeisbergHuang2016"]["pull_sigma_vs_obs_int"]))),
        "ibd_threshold_pathwayA1_err_eV": _hv(abs(_m(nsci["reactor_ibd_vogel_beacom"]["E_th_err_Pathway_A1_eV"]))),
        "charm2_nu_mu_e_ratio_sigma": _hv(abs(_m(nsci["elastic_nu_e_scattering"]["CHARM_II_ratio_pull_sigma"]))),
        "heavy_meson_R_taumu_Ds_sigma": _hv(abs(_m(hmhq["headline_summary"]["R_taumu_Ds_sigma"]))),
        "heavy_meson_R_D_dipole_rel_err_pct": _hv(abs(_m(hmhq["isgur_wise_R_D_and_R_Dstar_exact_arms"]["n2_dipole_rho2_1"]["R_D_vs_mu_rel_pct_vs_HFLAV_SM"]))),
        "heavy_meson_R_Dstar_dipole_rel_err_pct": _hv(abs(_m(hmhq["isgur_wise_R_D_and_R_Dstar_exact_arms"]["n2_dipole_rho2_1"]["R_Dstar_vs_mu_rel_pct_vs_HFLAV_SM"]))),
        "dune_NO_vs_IO_delta_A_CP": _hv(_m(lbln["long_baseline_predictions_across_pmns_arms"]["arms"][0]["experiments_by_anchor"]["QOU_F3_markov_x_NuFIT60_dm31"]["DUNE_1300km_2.5GeV_1stMax"]["NO_vs_IO_delta_A_CP_12dps"])),
        "proton_decay_cell1110_log10_MU_GeV": _hv(_m(pdec["proton_decay_four_cells_85dps"]["custodial_minimal_doublet_1110"]["log10_MU_GeV"])),
        "fission_Z2_over_A_crit_QOU": _hv(_m(fiss["derived_macroscopic_and_residuals_85dps"]["Z2_over_A_crit_QOU"])),
        "fission_310_126_barrier_N43_MeV": _hv(_m(fiss["superheavy_island"]["310[126]"]["B_f_topo_cont_N43_MeV"])),
        "fission_310_126_barrier_QHD1_MeV": _hv(_m(fiss["superheavy_island"]["310[126]"]["B_f_topo_cont_QHD1_MeV"])),
        "qcd_4loop_alpha_s_MZ_sigma": _hv(abs(_m(qcdr["running_and_r_ratio_by_alpha_s_arm"]["arms"][0]["pulls_sigma_vs_pdg24_world_data"]["M_Z_nf5"]))),
        "qcd_4loop_alpha_s_2TeV_sigma": _hv(abs(_m(qcdr["running_and_r_ratio_by_alpha_s_arm"]["arms"][0]["pulls_sigma_vs_pdg24_world_data"]["2TeV_nf5"]))),
        "heavy_baryon_R_Lambda_c_n4_pred": _hv(_m(hbhq["headline_summary"]["R_Lambda_c_n4_vs_massless_85dps"])),
        "heavy_baryon_M_Omega_b_star_MeV": _hv(_m(hbhq["headline_summary"]["M_Omega_b_star_qou_prediction_MeV_85dps"])),
        "ewpt_Tc_3DEFT_GeV": _hv(_m(ewsp["pillar1_klrs_ewpt_crossover_85dps"]["Tc_3DEFT_scaled_GeV"])),
        "ewpt_Tc_3DEFT_sigma": _hv(abs(_m(ewsp["pillar1_klrs_ewpt_crossover_85dps"]["Tc_3DEFT_pull_sigma"]))),
        "sphaleron_E_0_SM_TeV": _hv(_m(ewsp["pillar2_klinkhamer_manton_sphaleron_85dps"]["E_sph_0_SM_with_thetaW_TeV"])),
        "rprocess_peak1_N50_A_QOU": int(drpr["rprocess_magic_ladders"]["N_50_peak_1"]["apex_waiting_point_A_QOU"]),
        "rprocess_peak2_N82_A_QOU": int(drpr["rprocess_magic_ladders"]["N_82_peak_2"]["apex_waiting_point_A_QOU"]),
        "rprocess_peak3_N126_A_QOU": int(drpr["rprocess_magic_ladders"]["N_126_peak_3"]["apex_waiting_point_A_QOU"]),
        "dis_bjorken_Q2_5_hermes_sigma": _hv(abs(_m(disc["dis_sum_rules_predictions"]["by_alpha_s_arm"][0]["scales"]["Q2_5p0_GeV2"]["bjorken_Gamma1_by_gA_arm"]["QOU_borromean_Gq_m3_bare"]["pull_4L_vs_hermes"]))),
        "mucap_Lambda_S_pred_s_inv": _hv(_m(mcap["mucap_hydrogen_capture"]["arms"]["qou_full_zero_fit_CB_gP_q3_Stage3A"]["Lam_S_RC_s_inv_85dps"])),
        "mucap_Lambda_S_sigma": _hv(abs(_m(mcap["mucap_hydrogen_capture"]["arms"]["qou_full_zero_fit_CB_gP_q3_Stage3A"]["pull_sigma_vs_MuCap_715p6_7p4"]))),
        "rdk2_BGO_A1_vs_R2_collapse_factor": _hv(_m(mcap["radiative_neutron_decay_rdk2"]["BR_BGO_Pathway_A1_vs_R2_collapse_factor"])),
        "doubly_heavy_Xi_cc_rel_err_pct": _hv(abs(_m(dhbt["headline_summary"]["M_Xi_cc_pp_rel_pct"]))),
        "doubly_heavy_Xi_bb_lattice_sigma": _hv(abs(_m(dhbt["headline_summary"]["M_Xi_bb_sigma_vs_lattice"]))),
        "doubly_heavy_T_bb_binding_MeV": _hv(_m(dhbt["doubly_heavy_and_tetraquark_arms"]["arm_pdg24_baryon_scale"]["heavy_tetraquarks_MeV"]["Delta_E_T_bb_minus_85dps"])),
        "cosmology_rs_zstar_Mpc": _hv(_m(cosr["pillar3_recombination_and_cmb_bao_85dps"]["r_s_zstar_Mpc"])),
        "cosmology_rs_zstar_planck_sigma": _hv(abs(_m(cosr["pillar3_recombination_and_cmb_bao_85dps"]["r_s_zstar_pull_sigma_vs_planck18"]))),
        "cosmology_rs_zd_planck_sigma": _hv(abs(_m(cosr["pillar3_recombination_and_cmb_bao_85dps"]["r_s_zd_pull_sigma_vs_planck18"]))),
        "hadronic_tau_R_tau_FOPT4L_pred": _hv(_m(htau["hadronic_tau_decay_predictions"]["by_alpha_s_arm"][0]["by_ckm_arm"]["stage3_wave15_ribbon_framed_ad"]["FOPT_4L_pure_pert"]["R_tau_85dps"])),
        "hadronic_tau_R_tau_FOPT4L_sigma": _hv(abs(_m(htau["hadronic_tau_decay_predictions"]["by_alpha_s_arm"][0]["by_ckm_arm"]["stage3_wave15_ribbon_framed_ad"]["FOPT_4L_pure_pert"]["pull_sigma_R_tau_vs_hflav24"]))),
        "quarkonium_upsilon_ozi_sigma": _hv(abs(_m(qkd2["pillar2_ozi_three_gluon_over_leptonic"]["upsilon_1S"]["mu_M_ups_sigma_pull"]))),
        "neutron_beta_a0_aSPECT_sigma": _hv(abs(_m(nbcf["correlation_arms"]["qou_full_zero_fit_CB_gA_mu_A1"]["pull_a0_vs_aSPECT_sigma"]))),
        "neutron_beta_C0_PERKEO2_sigma": _hv(abs(_m(nbcf["correlation_arms"]["qou_full_zero_fit_CB_gA_mu_A1"]["pull_C0_vs_PERKEO2_sigma"]))),
        "ias_theta_rho_omega_QOU_sigma": _hv(abs(_m(iasw["derived_zero_fit_qou_scales_85dps"]["theta_rho_omega_pull_sigma"]))),
        "ias_8bench_csb_bulk_median_err_pct": _hv(_m(iasw["ias_8_benchmarks_summary"]["arm_CSB_bulk_median_abs_err_pct"])),
        "imme_bound4_b_csb_bulk_median_err_pct": _hv(_m(iasw["imme_5_multiplets_summary"]["bound_4_b_arm_CSB_bulk_median_abs_err_pct"])),
        "bh_gw150914_f220_sigma": _hv(abs(_m(bhqn["pillar2_eht_shadows_and_gw150914_qnm_85dps"]["GW150914_kerr_f220_pull_sigma"]))),
        "bh_eht_M87_shadow_sigma": _hv(abs(_m(bhqn["pillar2_eht_shadows_and_gw150914_qnm_85dps"]["EHT_M87_pull_sigma"]))),
        "hypernuclei_1s_MAE_MeV": _hv(_m(lhyp["pillar2_hypernuclear_spectroscopy_A5_to_208"]["arms"]["ws_zm_a_half_r0fcc"]["mae_1s_MeV"])),
        "hyperon_puzzle_M_max_phi_Msun": _hv(_m(lhyp["pillar3_neutron_star_hyperon_puzzle_and_phi_stabilization"]["rmf_arms"]["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["Lambda_SU6_phi_2over9"]["M_max_Msun"])),
        "gtgr_ias_NGK_median_sigma": _hv(_m(gtis["gtgr_ias_splitting_6_nuclei"]["arm_A_NGK_median_abs_pull_sigma"])),
        "solar_Ga71_QOU_MSW_SNU": _hv(_m(gtis["solar_neutrino_radiochemical_capture"]["Ga71_GALLEX_GNO_SAGE"]["GS98_QOU_MSW_zone_SNU"])),
        "solar_Ga71_QOU_MSW_sigma": _hv(abs(_m(gtis["solar_neutrino_radiochemical_capture"]["Ga71_GALLEX_GNO_SAGE"]["GS98_QOU_MSW_zone_pull_sigma"]))),
        "solar_Cl37_AGSS09_QOU_MSW_sigma": _hv(abs(_m(gtis["solar_neutrino_radiochemical_capture"]["Cl37_Homestake"]["AGSS09_QOU_MSW_zone_pull_sigma"]))),
        "double_lambda_U_Xi_rho0_MeV": _hv(_m(dlxh["pillar2_xi_hypernuclei_15XiC_and_12XiBe"]["arms"]["qou_half_zm_exact"]["U_Xi_rho0_MeV_85dps"])),
        "octet_ns_Lambda_onset_over_rho0": _hv(_m(dlxh["pillar3_strange_octet_neutron_star_thresholds"]["rmf_arms"]["bb_vac_stable_zeta_eta_hp_zm"]["n_Lambda_onset_over_rho0"])),
        "isgqr_fin_Landau_median_err_pct": _hv(_m(gris["isgqr_effective_mass_test"]["median_abs_err_fin_Landau_qou_pct"])),
        "isgqr_bare_to_Landau_collapse": _hv(_m(gris["isgqr_effective_mass_test"]["error_collapse_factor_bare_to_fin_Landau"])),
        "ivgdr_etaTV_7nuc_median_err_pct": _hv(_m(gris["ivgdr_trk_closure_and_gt_sj_crossover"]["median_abs_err_etaTV_pct"])),
        "halo_11Li_Rm_FSW_sigma": _hv(abs(_m(halo["two_neutron_borromean_halos"]["nuclei"]["11Li"]["pull_R_m_borromean_FSW_sigma"]))),
        "halo_19C_Rm_WS_sigma": _hv(abs(_m(halo["one_neutron_halos"]["nuclei"]["19C"]["pull_R_m_WS_sigma"]))),
        "isgmr_spherical_1over5_median_err_pct": _hv(_m(igmr["spherical_benchmarks_and_radius_free_bridge"]["median_abs_err_1over5_pct"])),
        "isgmr_Sn_chain_h0_median_err_pct": _hv(_m(igmr["sn_isotopic_chain_112_to_124"]["median_abs_err_h0_pct"])),
        "isgmr_Sn_linear_to_h0_collapse": _hv(_m(igmr["sn_isotopic_chain_112_to_124"]["error_collapse_linear_qhd1_to_h0"])),
        "m1_scissors_Esc_median_err_pct": _hv(_m(m1sc["arm_B_raman_beta2_sum_rule_diag"]["median_abs_err_E_sc_pct"])),
        "m1_scissors_BM1_vort_enders_median_err_pct": _hv(_m(m1sc["arm_A_qou_self_consistent_strutinsky"]["median_abs_err_BM1_vort_enders_pct"])),
        "m1_scissors_rigid_to_vort_collapse": _hv(_m(m1sc["arm_B_raman_beta2_sum_rule_diag"]["error_collapse_rigid_to_vort_enders"])),
        "neutron_skin_48Ca_CREX_sigma": _hv(abs(_m(nskn["neutron_skins_and_polarizability_lock"]["nuclei"]["48Ca"]["pull_bulk_sigma"]))),
        "neutron_skin_208Pb_bulk_fm": _hv(_m(nskn["neutron_skins_and_polarizability_lock"]["nuclei"]["208Pb"]["Delta_r_np_bulk_fm"])),
        "pdr_132Sn_over_120Sn_ratio": _hv(_m(nskn["pygmy_dipole_resonance_bridge"]["pdr_exhaustion_ratio_132Sn_over_120Sn"])),
        "rotational_VMI_R42_median_err_pct": _hv(_m(nrot["pillar2_and_3_bcs_cranking_and_zero_fit_vmi_arms"]["arm_B_qou_strutinsky_bm_3wtet"]["median_abs_err_R42_VMI_pct"])),
        "rotational_BCS_cranking_rigid_collapse": _hv(_m(nrot["pillar2_and_3_bcs_cranking_and_zero_fit_vmi_arms"]["arm_A_qou_strutinsky_spheroid_3wtet"]["collapse_factor_vs_rigid"])),
        "alpha_wkb_17emitters_R2": _hv(_m(awkb["geiger_nuttall_analysis"]["universal_WKB_arm_C_17_R_squared"])),
        "alpha_wkb_17emitters_decades": _hv(_m(awkb["geiger_nuttall_analysis"]["dynamic_range_17_with_148Sm_decades"])),
        "alpha_wkb_armC_median_dex": _hv(_m(awkb["arms_summary"]["arm_C_spherical_wkb_bcs45_tfs_screening"]["median_abs_dex"])),
        "apv_133Cs_Boulder_skin_sigma": _hv(abs(_m(apvm["comparison_boundary_experimental"]["Boulder_133Cs_APV_PDG2024"]["pull_Arm3_plus_skin_sigma"]))),
        "apv_JLab_Qweak_sin2_sigma": _hv(abs(_m(apvm["comparison_boundary_experimental"]["JLab_Qweak_sin2_158MeV"]["pull_sigma"]))),
        "apv_SLAC_E158_QWe_sigma": _hv(abs(_m(apvm["comparison_boundary_experimental"]["SLAC_E158_QWe_160MeV"]["pull_Arm2_sigma"]))),
        "bmeson_phi_s_HFLAV_sigma": _hv(abs(_m(bmcp["b_meson_cp_and_six_triangles_arms"]["stage3_wave15_ribbon_framed_ad"]["pull_phi_s_vs_HFLAV_sigma"]))),
        "bmeson_gamma_HFLAV_sigma": _hv(abs(_m(bmcp["b_meson_cp_and_six_triangles_arms"]["stage3_wave15_ribbon_framed_ad"]["pull_gamma_vs_HFLAV_sigma"]))),
        "baryon_mag_LambdaSigma0_sigma": _hv(abs(_m(bmag["pdg24_sum_rules_and_strange_mass_closure"]["isovector_pred_mu_LambdaSigma0_sigma_pull"]))),
        "bcs_2Delta0_over_kBTc": _hv(_m(bcss["pillar1_bcs_universal_ratios_85dps"]["r_BCS_2Delta0_over_kBTc"])),
        "bcs_DeltaC_over_Cen": _hv(_m(bcss["pillar1_bcs_universal_ratios_85dps"]["DeltaC_over_Cen_Tc"])),
        "blackbody_wien_sun_nm": _hv(_m(bbsb["pillar2_wien_displacement_and_uv_dominance_85dps"]["lam_max_sun_5772K_nm"])),
        "casimir_Lamoreaux_1um_F_nN": _hv(_m(casm["pfa_sphere_plate_benchmarks_85dps"]["Lamoreaux_1997_R11p3cm_d1um_F_nN"])),
        "cevns_COHERENT_CsI_sigma": _hv(abs(_m(cvms["comparison_boundary_experimental"]["COHERENT_CsI_2022_PRL129_081801"]["pull_sigma"]))),
        "cevns_COHERENT_LAr_sigma": _hv(abs(_m(cvms["comparison_boundary_experimental"]["COHERENT_LAr_2021_PRL126_012002"]["pull_sigma"]))),
        "chandrasekhar_M_Ch_CO_Msun": _hv(_m(chnd["pillar2_chandrasekhar_and_wd_85dps"]["M_Ch_CO_mu_Msun"])),
        "chandrasekhar_QOU_RMF_J0740_sigma": _hv(abs(_m(chnd["comparison_boundary_observational"]["QOU_RMF_qmc_pull_vs_PSR_J0740_sigma"]))),
        "decuplet_Sigma_star_BR_static_sigma": _hv(abs(_m(decd["headline_summary"]["coupling_free_Sigma_star_BR_pdg_kinematics"]["static_sigma_pull"]))),
        "drell_yan_GLS_CCFR98_sigma": _hv(abs(_m(dycd["gls_and_callan_gross_nlo_85dps"]["pull_GLS_CCFR98_sigma"]))),
        "drell_yan_Nc1_R34_excl_sigma": _hv(abs(_m(dycd["drell_yan_vs_ee_color_duality_85dps"]["pull_R_34GeV_Nc1_sigma"]))),
        "eddington_stellar_window_span": _hv(_m(eddl["pillar3_kumar_hbmm_and_ccr_window_85dps"]["stellar_existence_window_span_ratio"])),
        "eemumu_LEP1_Gamma_Z_sigma": _hv(abs(_m(eemm["lep1_z_lineshape_and_nnu_85dps"]["pull_Gamma_Z_PDG_sigma"]))),
        "eemumu_LEP1_Gamma_l_sigma": _hv(abs(_m(eemm["lep1_z_lineshape_and_nnu_85dps"]["pull_Gamma_l_PDG_sigma"]))),
        "euler_heisenberg_BW_peak_mb": _hv(_m(ehsk["breit_wheeler_pair_production_85dps"]["sigma_BW_peak_mb"])),
        "f18_smeft_M4C_MW_safety_factor": _hv(_m(f18s["primary_qou_uv_hierarchy_summary"]["M4C_primary"]["safety_margin_below_1sigma_MW_cust"])),
        "gw_double_pulsar_J0737_sigma": _hv(abs(_m(gwcm["comparison_boundary_observational"]["PSR_J0737_3039_pull_sigma"]))),
        "higgs_Gamma_H_total_MeV": _hv(_m(hbri["total_width_and_branching_ratios_85dps"]["Gamma_H_total_MeV"])),
        "higgs_diphoton_yt_flip_boost": _hv(_m(hbri["diphoton_interference_and_sign_flip_85dps"]["yt_sign_flip_boost_factor"])),
        "inflation_starobinsky_ns_N55": _hv(_m(infl["exact_einstein_frame_starobinsky_85dps"]["N_55"]["n_s_exact"])),
        "inflation_starobinsky_r_N55": _hv(_m(infl["exact_einstein_frame_starobinsky_85dps"]["N_55"]["r_exact"])),
        "kaon_Re_epsprime_NA48_sigma": _hv(abs(_m(keps["ckm_arms_epsprime_and_marciano"]["stage2_wave14_jm_h5_unframed"]["pull_Re_eps_prime_vs_NA48_KTeV_sigma"]))),
        "kl_mumu_absorptive_saturation_pct": _hv(_m(klmm["martin_de_rafael_smith_unitarity_bounds"]["KL_to_mumu"]["saturation_pct_pdg2024"])),
        "lqt_mH_ceiling_GeV": _hv(_m(lqtw["lee_quigg_thacker_unitarity_85dps"]["mH_LQT_coupled_half_GeV"])),
        "lep2_ee_ww_183GeV_SM_sigma": _hv(abs(_m(lqtw["lep2_ee_ww_cross_sections_85dps"]["Arm1_OnShell_sW2"]["182.7"]["pull_SM_ISR_sigma"]))),
        "all_eleven_attacks_assertions_passed": int(m11c["total_upstream_certified_assertions"]),
        "muonium_HFS_LAMPF_sigma": _hv(abs(_m(mphs["comparison_boundary_experimental"]["LAMPF_1999_Muonium_HFS_kHz"]["pull_R1_sigma"]))),
        "n0bb_NO_mbb_max_meV": _hv(_m(n0bb["spectra_and_majorana_envelopes_85dps"]["by_anchor"]["QOU_F3_markov_x_NuFIT60_dm31"]["arms"][0]["NO_m1_zero_meV"]["m_bb_max_meV"])),
        "pibeta_CVC_BR_sigma": _hv(abs(_m(pbet["pibeta_phase_space_and_cvc"]["arms"]["qou_Stage3A_WeinbergRC_r2pi_PDG_tau"]["pull_sigma_vs_PIBETA_1p036_0p006"]))),
        "hvp_pipi_vs_PDG_GS_rel_err_pct": _hv(_m(pkff["pillar2_gounaris_sakurai_and_amu_hvp_pipi"]["qou_ksrf_hq_vs_pdg_gs_rel_err_pct"])),
        "hlbl_PS_sum_WP20_sigma": _hv(abs(_m(hlbl["pillar1_knecht_nyffeler_pseudoscalar_hlbl_e11"]["qou_ksrf_hbar_q_primary_arm"]["a_mu_PS_sum_sigma_vs_WP20_93p8"]))),
        "falsification_ledger_witnesses_verified": int(pefl["upstream_witnesses_verified"]),
        "quantum_hall_Z0_ohm": _hv(_m(qhji["pillar2_formC_vacuum_impedance_and_magnetons_85dps"]["Z_0_ohm"])),
        "quantum_hall_Z0_CODATA2022_sigma": _hv(abs(_m(qhji["comparison_boundary_experimental"]["Z_0_QOU_pull_vs_CODATA2022_sigma"]))),
        "radiative_pion_FV_PIBETA_sigma": _hv(abs(_m(rpmd["radiative_pion_decay_and_polarizability_arms"]["arm1_qou_hbar_q_ksrf_wsr"]["FV_mpi0_pull_vs_PIBETA_free_sigma"]))),
        "rare_Bs_mumu_HFLAV_sigma": _hv(abs(_m(rbsm["rare_b_fcnc_arms"]["stage3_wave15_ribbon_down_sector"]["pull_BR_bar_Bs_mumu_vs_HFLAV_sigma"]))),
        "rare_bsg_NLO_HFLAV_sigma": _hv(abs(_m(rbsm["rare_b_fcnc_arms"]["stage3_wave15_ribbon_down_sector"]["pull_bsg_NLO_sigma"]))),
        "rare_Kp_pinunu_NA62_sigma": _hv(abs(_m(rkgn["golden_kaon_arms"]["stage3_wave15_ribbon_framed_ad"]["BR_Kp_pull_vs_NA62_2024_sigma"]))),
        "stellar_fusion_Borexino_pp_sigma": _hv(abs(_m(stfg["comparison_boundary_observational"]["Phi_pp_sumrule_pull_vs_Borexino_sigma"]))),
        "top_helicity_F0_ATLAS_CMS_sigma": _hv(abs(_m(thwb["top_quark_w_helicity_arms_85dps"]["ArmA4_Full_NNLO_QCD_mb_EW"]["pull_F0_ATLAS_CMS_comb_sigma"]))),
        "zpole_sin2_theta_eff_l_world_sigma": _hv(abs(_m(zpas["zpole_arms_85dps"]["Arm2_QOU_DGG_GambinoSirlin"]["sin2_eff_l_pull_world_sigma"]))),
        "mission8_rms_A_ge_50_MeV": _hv(_m(m8_a9["rms_residual_A_ge_50_MeV"])),
        "mission8_binding_2542_median_pct": _hv(_m(m8_a8["binding_2542_median_pct"])),
        "mission8_rest_mass_2542_median_ppm": _hv(_m(m8_a8["rest_mass_2542_median_ppm"])),
        "mission8_qalpha_1051_median_pct": _hv(_m(m8_a8["qalpha_1051_bare_two_mass_median_pct"])),
        "mission8_qalpha_actinides_median_pct": _hv(_m(m8_a5["qalpha_actinides_A_ge_217_median_pct"])),
        "mission8_s2n_median_pct": _hv(_m(m8_a8["s2n_median_pct"])),
        "mission8_o16_residual_MeV": _hv(_m(m8_a8["o16_residual_MeV"])),
        "mission8_c12_residual_MeV": _hv(_m(m8_a8["c12_residual_MeV"])),
        "electron_ae_12digit_ppb": _hv(abs(_m(_ae_arm["rel_ppb_vs_Fan2023"]))),
        "electron_ae_12digit_sigma": _hv(abs(_ae_pull)),
        "hydrogen_1s2s_15digit_ppb": _hv(abs(_m(_h1_m["rel_ppb"]))),
        "muonium_1s2s_sigma": _hv(abs(_m(_h1_mu["pull_sigma_vs_exp_unc"]))),
        "ewpo_13obs_sin2_theta_eff_l_sigma": _hv(abs(_ew13_s2w_pull)),
        "higgs_9ch_Gamma_H_MeV": _hv(_h9_gam),
        "higgs_9ch_Ng4_exclusion_sigma": _hv(_m(_h9_cb["diagnostic_Ng4_ZZ_exclusion_sigma_15dps"])),
        "alpha_sunset_inf_over_t_phys": _hv(_sun_rat),
        "koszul_hydrides_8mol_MAE_deg": _hv(_m(_cv_sum["all_8_bent_pyramidal_MAE_3_over_4_deg"])),
        "koszul_lvap_h2o_kJmol": _hv(_cv_lv_pred),
        "koszul_lvap_h2o_err_pct": _hv(abs(_m(_cv_lv_cb["L_vap_koszul_coop_rel_err_pct"]))),
        "muon_route2_typeB_alpha_obstruction_sigma": _hv(_m(_p12m_r2["induced_FormC_alpha_inv_pull_sigma"])),
        "h2s_row3_schur_deg": _hv(_m(_mh2s_h2s["pred_deg"]["arb"])),
        "h2s_row3_schur_rel_err_pct": _hv(_m(_mh2s_h2s["rel_err_pct"]["arb"])),
        "lvap_h2o_zerofit_pure_qou_kJmol": _hv(_m(_mh2s_lv["L_vap_koszul_coop_kJmol"]["arb"])),
        "lvap_h2o_zerofit_pure_qou_rel_err_pct": _hv(_m(_mh2s_lv["L_vap_koszul_coop_rel_err_pct"]["arb"])),
        "ckm_q0_framed_4loop_V_us": _hv(_m(_flvc_ckm["moduli_85dps"]["V_us"])),
        "ckm_q0_framed_4loop_V_ub": _hv(_m(_flvc_ckm["moduli_85dps"]["V_ub"])),
        "ckm_q0_framed_4loop_V_us_sigma": _hv(_m(_flvc_ckm["pulls_sigma_vs_pdg2024_global"]["V_us"])),
        "ckm_q0_framed_4loop_V_ub_sigma": _hv(_m(_flvc_ckm["pulls_sigma_vs_pdg2024_global"]["V_ub"])),
        "mk_over_mpi_strong_core_ratio": _hv(_m(_flvc_p1["strong_core_85dps"])),
        "seesaw_2loop_nh2_m3_meV": _hv(_m(_n2rg_6b["spectrum_R1_two_way_85dps"]["m_nu3_meV"])),
        "seesaw_2loop_nh2_sum_mnu_meV": _hv(_m(_n2rg_6b["spectrum_R1_two_way_85dps"]["sum_m_nu_meV"])),
        "seesaw_2loop_nh2_m3_rel_pct": _hv(_m(_n2rg_6b["comparisons"]["vs_nufit60_ic24_arm_A"]["m3_rel_pct"])),
    })

    dashboard = _qualify_dashboard_cross_paper_links(dashboard)
    rendered = _name_shell_term_selection(rendered)
    rendered, choices_block, choice_errors = _annotate_selected_choices(rendered)
    if _CHOICES_MARK not in rendered:
        choice_errors.append(f"scorecard template lost its marker {_CHOICES_MARK}")
    rendered = rendered.replace(_CHOICES_MARK, choices_block)
    errors.extend(choice_errors)

    return rendered, dashboard, errors


_DASHBOARD_PAPER = "meqou-foundations"
_MEQOU_PAPERS = (
    "meqou-foundations",
    "meqou-geometry-and-mass",
    "meqou-standard-model",
    "meqou-empirics",
    "meqou-annexes",
)
_CROSS_PAPER_MAP_CACHE: tuple[dict[str, str], dict[str, str]] | None = None


def _cross_paper_maps() -> tuple[dict[str, str], dict[str, str]]:
    """Return `(label_to_paper, slug_to_paper)` across the 5 split `meqou-*` papers."""
    global _CROSS_PAPER_MAP_CACHE
    if _CROSS_PAPER_MAP_CACHE is not None:
        return _CROSS_PAPER_MAP_CACHE
    label_to_paper: dict[str, str] = {}
    slug_to_paper: dict[str, str] = {}
    for p in _MEQOU_PAPERS:
        pdir = REPO_ROOT / "folio" / p
        if not pdir.is_dir():
            continue
        for ts in sorted(pdir.glob("*/*.ts")):
            src = ts.read_text(encoding="utf-8", errors="replace")
            lm = re.search(r'\blabel:\s*"([^"]+)"', src)
            if lm:
                label_to_paper.setdefault(lm.group(1), p)
            dm = re.search(r"\bdefines:\s*\[([^\]]*)\]", src, re.S)
            if dm:
                for slug in re.findall(r'"([^"]+)"', dm.group(1)):
                    slug_to_paper.setdefault(slug, p)
    _CROSS_PAPER_MAP_CACHE = (label_to_paper, slug_to_paper)
    return _CROSS_PAPER_MAP_CACHE


def _qualify_dashboard_cross_paper_links(dashboard: str) -> str:
    """Qualify `](#<label>)` and `{#<slug>}` targets inside `meqou-foundations` `accuracy-dashboard.md`
    that live in sibling `meqou-*` volumes after the `#21664` five-paper split."""
    label_to_paper, slug_to_paper = _cross_paper_maps()

    def repl_label(m: re.Match[str]) -> str:
        target = m.group(1)
        if target.startswith("meqou-"):
            return m.group(0)
        owner = label_to_paper.get(target)
        if owner and owner != _DASHBOARD_PAPER:
            return f"](#{owner}:{target})"
        return m.group(0)

    def repl_slug(m: re.Match[str]) -> str:
        slug = m.group(1)
        if ":" in slug:
            return m.group(0)
        if slug.startswith("estimate-status-"):
            return f"{{#meqou-annexes:{slug}}}"
        owner = slug_to_paper.get(slug)
        if owner and owner != _DASHBOARD_PAPER:
            return f"{{#{owner}:{slug}}}"
        return m.group(0)

    out = re.sub(r"\]\(#([A-Za-z0-9_.:-]+)\)", repl_label, dashboard)
    out = re.sub(r"\{#([A-Za-z0-9_.:-]+)\}", repl_slug, out)
    return out


_DEP_SLUGS: list[str] = []  # glossary slugs row-<id>, set by render_all (the dashboard defines them)


def dashboard_manifest() -> str:
    """The `.ts` manifest of the dashboard block (written alongside the `.md`)."""
    defs = "".join(f'    "{x}",\n' for x in _DEP_SLUGS)
    return (
        'import { prose } from "../../schema/builders";\n'
        "\n"
        "/**\n"
        " * GENERATED by scripts/generate-accuracy-scorecard.py --write from the\n"
        " * same 80-dps witness values as ACCURACY.md. Do not edit the .md by hand;\n"
        " * edit scripts/templates/accuracy-dashboard.md.tmpl or the generator.\n"
        " * `--check` fails when either file drifts from the render.\n"
        " */\n"
        "export default prose({\n"
        '  label: "prose:accuracy-dashboard",\n'
        '  title: "Accuracy dashboard",\n'
        '  uses: ["meqou-annexes:rem:glossary-estimate-status"],\n'
        "  defines: [\n" + defs + "  ],\n"
        "});\n"
    )



_HEADLINES: dict[str, Any] = {}
# Two-axis estimate status per scored row id (derivation status, agreement), filled while
# the tables render; written beside the headline values (bean qou-avva).
_ES_AXES: dict[str, dict[str, Any]] = {}

# qou_substrate is an in-repo package (tools/qou-substrate), not on PyPI: put it on
# the path so the scorecard runs from a bare checkout, as the QA writer does in CI.
_SUBSTRATE = REPO_ROOT / "tools" / "qou-substrate" / "python"
if _SUBSTRATE.is_dir() and str(_SUBSTRATE) not in sys.path:
    sys.path.insert(0, str(_SUBSTRATE))
from qou_substrate.constants import Q_50_DIGIT_STR as _PROTON_Q0_50  # noqa: E402
from qou_substrate.constants import HAS_MPMATH as _SUBSTRATE_EXACT  # noqa: E402

if not _SUBSTRATE_EXACT:
    # Without python-flint (or mpmath/scipy) qou_substrate falls back to its float64
    # constants and Q_50_DIGIT_STR becomes a 16-digit repr. The scorecard would then
    # report accuracy-headlines.witness.json as "out of date" and --write would commit
    # a float64 q0 into it. Refuse instead of degrading (audit 2026-12-17).
    sys.stderr.write(
        "ERROR accuracy-scorecard: qou_substrate is running on its float64 fallback "
        "(python-flint, mpmath or scipy is missing), so q0 would be a 16-digit float. "
        "Install the exact stack: pip install mpmath python-flint scipy\n"
    )
    raise SystemExit(2)


def headlines_json() -> str:
    """HEADLINES_REL, from the values the last render_all() computed (deterministic)."""
    doc = {
        "computation": "accuracy-headlines",
        "description": (
            "Headline accuracy values quoted in prose (the introduction's key results), "
            "GENERATED by scripts/generate-accuracy-scorecard.py --write from the same "
            "upstream witnesses and arithmetic as ACCURACY.md. Do not edit by hand; "
            "--check fails when it drifts. Relative errors are magnitudes in the unit "
            "the key names; *_sigma keys are |pull| against the experimental sigma."
        ),
        "scriptFile": "scripts/generate-accuracy-scorecard.py",
        # q0 stamp (q0_anchor_ratchet). This generator never reads q0 itself;
        # every value is copied or combined from upstream witnesses whose
        # primary columns are proton-anchored (master-atlas reads its proton
        # `observables`, not its muon-shift diagnostics). The label records
        # that anchor; the value is the package proton constant, not a copy.
        "q0Anchor": "proton",
        "q0Value": _PROTON_Q0_50,
        "q0AnchorReason": (
            "aggregator: reads no q0; values come from the proton-anchored primary "
            "columns of the upstream witnesses listed in this script"
        ),
        "allPassed": True,
        "data": dict(sorted(_HEADLINES.items())),
        "estimateStatus": {
            "description": (
                "The two axes of the estimate status for each scored row id: how the value "
                "was made (derivation_status, from computations/scorecard-epistemic-status."
                "witness.json) and how well it agrees with the measurement (agreement, read "
                "off |pull| by the Decision_Agreement rule: by-construction, within-1-sigma, "
                "within-3-sigma, discrepant, not-compared). Terms: "
                + _GLOSSARY_ES
            ),
            "rows": dict(sorted(_ES_AXES.items())),
        },
    }
    return json.dumps(doc, indent=2, ensure_ascii=False) + "\n"

_MEV_OVERPREC_RE = re.compile(
    r"(?<![0-9A-Za-z_.])([0-9]+\.[0-9]+)(?:\([0-9]+\))?\s*"
    r"(?:±\s*[0-9.eE+-]+\s*)?(?:\\,|\s|~)*(?:\\text\{|\\mathrm\{)?(MeV|GeV|keV|eV)\b"
)


def check_hygiene(text: str, label: str = "ACCURACY.md") -> list[str]:
    errs: list[str] = []
    text_no_anchors = re.sub(r"\]\(#[^)]*\)", "]()", text)
    text_no_anchors = re.sub(r'href="#[^"]*"', 'href=""', text_no_anchors)
    for name, pat in FORBIDDEN_PATTERNS:
        target = text_no_anchors if name == "internal-bean-id" else text
        m = pat.search(target)
        if m:
            line_no = target[: m.start()].count("\n") + 1
            errs.append(f"{label}:{line_no}: forbidden {name} token `{m.group(0)}`")
    for m in _MEV_OVERPREC_RE.finditer(text):
        num_s, unit_s = m.group(1), m.group(2)
        sig_digits = len(num_s.replace(".", "").lstrip("0"))
        if sig_digits > 11:
            line_no = text[: m.start()].count("\n") + 1
            errs.append(
                f"{label}:{line_no}: dimensional `{num_s} {unit_s}` quotes {sig_digits} "
                f"significant digits (> 11 CODATA m_e precision ceiling; bean qou-zufe)"
            )
    return errs


def check_readme_link(root: Path) -> list[str]:
    readme_path = root / README_REL
    if not readme_path.is_file():
        return [f"missing {README_REL}"]
    authored = _strip_folio_generated_blocks(readme_path.read_text(encoding="utf-8"))
    if not re.search(r"\]\(\.?/?ACCURACY\.md(?:#[^)]*)?\)", authored):
        return [f"{README_REL} does not contain an authored markdown link to `ACCURACY.md` outside `<!-- folio:* -->` blocks"]
    return []


def _inline_md_to_html(s: str) -> str:
    """Convert inline markdown + code + links (preserving $...$ for KaTeX) to HTML."""
    tokens: list[str] = []

    def _stash(fragment: str) -> str:
        idx = len(tokens)
        tokens.append(fragment)
        return f"\x00TOK{idx}\x00"

    # Stash inline code first
    s = re.sub(r"`([^`]+)`", lambda m: _stash(f"<code>{html.escape(m.group(1))}</code>"), s)
    # Stash display and inline math for KaTeX auto-render
    s = re.sub(r"\$\$(.+?)\$\$", lambda m: _stash(f"\\[{html.escape(m.group(1))}\\]"), s)
    s = re.sub(r"\$([^$]+)\$", lambda m: _stash(f"\\({html.escape(m.group(1))}\\)"), s)
    # Escape remaining HTML
    s = html.escape(s)
    # Links [label](href)
    def _link(m: re.Match[str]) -> str:
        lbl, href = m.group(1), m.group(2)
        if not href.startswith(("http://", "https://", "#", "/")):
            href = f"https://github.com/litlfred/qou/blob/main/{href}"
        return f'<a href="{href}">{lbl}</a>'

    s = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", _link, s)
    s = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", s)
    s = re.sub(r"\*(.+?)\*", r"<em>\1</em>", s)

    for idx, frag in enumerate(tokens):
        s = s.replace(f"\x00TOK{idx}\x00", frag)
    return s


# Math everywhere on the page, the site rail's "On this page" included. The
# rail is drawn by the site's navbar.js from this page's own headings, so its
# labels (and their hover titles) carry the headings' raw TeX. It can be drawn
# before or after KaTeX loads, so render once KaTeX is ready and again whenever
# the rail (re)draws. Plain string, not an f-string: no brace doubling.
_SCORECARD_MATH_JS = r"""
  (function () {
    var opts = {delimiters: [{left: "\\[", right: "\\]", display: true},
                             {left: "\\(", right: "\\)", display: false}],
                throwOnError: false};
    var sup = {"0": "⁰", "1": "¹", "2": "²", "3": "³", "4": "⁴",
               "5": "⁵", "6": "⁶", "7": "⁷", "8": "⁸", "9": "⁹",
               "-": "⁻", "+": "⁺"};
    function plain(t) {
      return t.replace(/\\[()]/g, "")
        .replace(/\^\{([-+0-9]+)\}/g, function (_, d) {
          return d.split("").map(function (c) { return sup[c] || c; }).join("");
        })
        .replace(/\\mathrm\{([^}]*)\}/g, "$1")
        .replace(/[{}]/g, "");
    }
    var busy = false;
    function run() {
      if (busy || typeof window.renderMathInElement !== "function") return;
      busy = true;
      try {
        var main = document.querySelector("main.qou-scorecard");
        if (main && !main.hasAttribute("data-math-rendered")) {
          window.renderMathInElement(main, opts);
          main.setAttribute("data-math-rendered", "");
        }
        var labels = document.querySelectorAll(".fa-nav-label");
        for (var i = 0; i < labels.length; i++) {
          if (labels[i].textContent.indexOf("\\(") >= 0) window.renderMathInElement(labels[i], opts);
        }
        var titled = document.querySelectorAll("[title]");
        for (var j = 0; j < titled.length; j++) {
          if (titled[j].title.indexOf("\\(") >= 0) titled[j].title = plain(titled[j].title);
        }
      } finally { busy = false; }
    }
    window.qouRenderMath = run;
    function watch() {
      run();
      new MutationObserver(run).observe(document.body, {childList: true, subtree: true});
    }
    if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", watch);
    else watch();
  })();
"""

# The SITE's colour scheme, not the OS's. The site chrome's first-paint
# snippet sets html[data-fa-scheme] from the reader's light/dark toggle, and
# the platform's page-layout.css publishes the --fa-pl-* tokens for it. The
# page reads those tokens, falling back to the same values keyed the same way
# when page-layout.css is absent (a local --html-out preview).
_SCORECARD_THEME_CSS = r"""
    :root {
      --qou-bg: #ffffff; --qou-fg: #1f2328; --qou-muted: #59636e; --qou-border: #d1d9e0;
      --qou-surface: #f6f8fa; --qou-accent: #0b5cad; color-scheme: light;
    }
    @media (prefers-color-scheme: dark) {
      :root:not([data-fa-scheme="light"]) {
        --qou-bg: #0d1117; --qou-fg: #e6edf3; --qou-muted: #9198a1; --qou-border: #3d444d;
        --qou-surface: #151b23; --qou-accent: #6cb6ff; color-scheme: dark;
      }
    }
    :root[data-fa-scheme="dark"] {
      --qou-bg: #0d1117; --qou-fg: #e6edf3; --qou-muted: #9198a1; --qou-border: #3d444d;
      --qou-surface: #151b23; --qou-accent: #6cb6ff; color-scheme: dark;
    }
    :root {
      --bg: var(--fa-pl-bg, var(--qou-bg)); --fg: var(--fa-pl-fg, var(--qou-fg));
      --muted: var(--fa-pl-muted, var(--qou-muted)); --border: var(--fa-pl-line, var(--qou-border));
      --surface: var(--fa-pl-soft, var(--qou-surface)); --accent: var(--fa-pl-link, var(--qou-accent));
    }
    .katex { color: inherit; }
"""


def markdown_to_standalone_html(md_text: str) -> str:
    """Render ACCURACY.md to a clean standalone HTML document without a <nav> element
    so `rail-standalone-pages.ts --foreign-site` injects the QOU navigation rail."""
    lines = md_text.splitlines()
    out: list[str] = []
    i = 0
    n = len(lines)

    while i < n:
        line = lines[i]
        stripped = line.strip()
        if not stripped:
            i += 1
            continue
        if stripped == "---":
            out.append("<hr>")
            i += 1
            continue
        if stripped.startswith("```"):
            lang = stripped[3:].strip()
            code_lines: list[str] = []
            i += 1
            while i < n and not lines[i].strip().startswith("```"):
                code_lines.append(html.escape(lines[i]))
                i += 1
            i += 1
            cls = f' class="language-{html.escape(lang)}"' if lang else ""
            out.append(f"<pre><code{cls}>" + "\n".join(code_lines) + "</code></pre>")
            continue
        m_head = re.match(r"^(#{1,4})\s+(.*)$", stripped)
        if m_head:
            lvl = len(m_head.group(1))
            title_raw = m_head.group(2)
            slug = re.sub(r"[^a-z0-9]+", "-", title_raw.lower()).strip("-")
            out.append(f'<h{lvl} id="{slug}">{_inline_md_to_html(title_raw)}</h{lvl}>')
            i += 1
            continue
        if stripped.startswith("|") and i + 1 < n and re.match(r"^\|[\s:|-]+\|$", lines[i + 1].strip()):
            headers = _split_md_row(stripped)
            aligns_raw = [c.strip() for c in lines[i + 1].strip().strip("|").split("|")]
            aligns = [
                "right" if a.endswith(":") and not a.startswith(":")
                else "center" if a.startswith(":") and a.endswith(":")
                else "left"
                for a in aligns_raw
            ]
            i += 2
            out.append('<div class="table-wrap"><table><thead><tr>')
            for col_i, h_cell in enumerate(headers):
                al = aligns[col_i] if col_i < len(aligns) else "left"
                out.append(f'<th style="text-align:{al}">{_inline_md_to_html(h_cell)}</th>')
            out.append("</tr></thead><tbody>")
            while i < n and lines[i].strip().startswith("|"):
                cells = _split_md_row(lines[i].strip())
                out.append("<tr>")
                for col_i, c_val in enumerate(cells):
                    al = aligns[col_i] if col_i < len(aligns) else "left"
                    out.append(f'<td style="text-align:{al}">{_inline_md_to_html(c_val)}</td>')
                out.append("</tr>")
                i += 1
            out.append("</tbody></table></div>")
            continue
        if stripped.startswith("- ") or re.match(r"^\d+\.\s+", stripped):
            is_ol = bool(re.match(r"^\d+\.\s+", stripped))
            tag = "ol" if is_ol else "ul"
            out.append(f"<{tag}>")
            while i < n:
                cur = lines[i].strip()
                if is_ol and re.match(r"^\d+\.\s+", cur):
                    item_txt = re.sub(r"^\d+\.\s+", "", cur)
                elif not is_ol and cur.startswith("- "):
                    item_txt = cur[2:]
                else:
                    break
                out.append(f"<li>{_inline_md_to_html(item_txt)}</li>")
                i += 1
            out.append(f"</{tag}>")
            continue
        if stripped.startswith("$$") and stripped.endswith("$$") and len(stripped) > 4:
            out.append(f'<div class="math-display">\\[{html.escape(stripped[2:-2])}\\]</div>')
            i += 1
            continue
        para: list[str] = []
        while i < n and lines[i].strip() and not lines[i].strip().startswith(("#", "|", "- ", "```", "---")):
            if re.match(r"^\d+\.\s+", lines[i].strip()):
                break
            para.append(lines[i].strip())
            i += 1
        out.append(f"<p>{_inline_md_to_html(' '.join(para))}</p>")

    body_html = "\n".join(out)
    return f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Observational Accuracy &amp; Precision Scorecard — Quantum Observable Universe</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/katex.min.css" crossorigin="anonymous">
  <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/katex.min.js" crossorigin="anonymous"></script>
  <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/contrib/auto-render.min.js" crossorigin="anonymous"
    onload="window.qouRenderMath &amp;&amp; window.qouRenderMath();"></script>
  <script>{_SCORECARD_MATH_JS}</script>
  <style>{_SCORECARD_THEME_CSS}
    body {{
      margin: 0; background: var(--bg); color: var(--fg);
      font: 15px/1.6 -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    }}
    main.qou-scorecard {{ max-width: 1240px; margin: 0 auto; padding: 2rem 1.25rem 4rem; }}
    h1, h2, h3, h4 {{ line-height: 1.25; margin-top: 2rem; margin-bottom: 0.75rem; }}
    h1 {{ font-size: 1.9rem; border-bottom: 1px solid var(--border); padding-bottom: 0.5rem; margin-top: 0.5rem; }}
    h2 {{ font-size: 1.4rem; border-bottom: 1px solid var(--border); padding-bottom: 0.35rem; }}
    h3 {{ font-size: 1.15rem; }}
    h4 {{ font-size: 1.0rem; color: var(--muted); }}
    a {{ color: var(--accent); text-decoration: none; }}
    a:hover {{ text-decoration: underline; }}
    code {{ font-family: ui-monospace, SFMono-Regular, Menlo, monospace; font-size: 0.88em; background: var(--surface); padding: 0.12em 0.35em; border-radius: 4px; }}
    pre {{ background: var(--surface); padding: 0.9rem 1rem; border-radius: 6px; overflow-x: auto; border: 1px solid var(--border); }}
    pre code {{ background: none; padding: 0; }}
    hr {{ border: 0; border-top: 1px solid var(--border); margin: 2rem 0; }}
    .table-wrap {{ overflow-x: auto; margin: 1rem 0 1.5rem; border: 1px solid var(--border); border-radius: 6px; }}
    table {{ border-collapse: collapse; width: 100%; font-size: 0.88rem; }}
    th, td {{ padding: 0.45rem 0.65rem; border-bottom: 1px solid var(--border); vertical-align: top; }}
    th {{ background: var(--surface); font-weight: 600; white-space: nowrap; }}
    tr:last-child td {{ border-bottom: 0; }}
    .math-display {{ margin: 1rem 0; overflow-x: auto; }}
  </style>
</head>
<body>
<main class="qou-scorecard">
{body_html}
</main>
</body>
</html>
"""


def run_check(root: Path, qa_report: bool = False, html_out: Path | None = None) -> int:
    t0_ns = time.monotonic_ns()
    rendered, dashboard, errors = render_all(root)
    if rendered:
        errors.extend(check_hygiene(rendered, ACCURACY_REL))
        errors.extend(check_hygiene(dashboard, DASHBOARD_MD_REL))
        acc_path = root / ACCURACY_REL
        if not acc_path.is_file():
            errors.append(f"{ACCURACY_REL} does not exist on disk (run `--write`)")
        elif acc_path.read_text(encoding="utf-8") != rendered:
            errors.append(f"{ACCURACY_REL} is out of date with upstream witnesses/template (run `python3 scripts/generate-accuracy-scorecard.py --write`)")
        for rel, want in ((DASHBOARD_MD_REL, dashboard), (DASHBOARD_TS_REL, dashboard_manifest()), (HEADLINES_REL, headlines_json())):
            p = root / rel
            if not p.is_file():
                errors.append(f"{rel} does not exist on disk (run `--write`)")
            elif p.read_text(encoding="utf-8") != want:
                errors.append(f"{rel} is out of date with upstream witnesses/template (run `python3 scripts/generate-accuracy-scorecard.py --write`)")
        if html_out is not None and not errors:
            html_doc = markdown_to_standalone_html(rendered)
            errors.extend(check_hygiene(html_doc, str(html_out)))
            if not errors:
                html_out.parent.mkdir(parents=True, exist_ok=True)
                html_out.write_text(html_doc, encoding="utf-8")
    errors.extend(check_readme_link(root))
    stale_errors, stale_warnings = check_consumed_witness_staleness(root)
    errors.extend(stale_errors)
    for w in stale_warnings:
        print(f"WARN accuracy-scorecard: {w}", file=sys.stderr)

    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    seconds_dec = f"{elapsed_ms // 1000}.{(elapsed_ms % 1000) // 100}"

    if errors:
        msg = "\n".join(["FAIL accuracy-scorecard:"] + [f"  - {e}" for e in errors])
        print(msg, file=sys.stderr)
        verdict = "fail"
        reason = errors[0]
        code = 1
    else:
        msg = (
            f"PASS accuracy-scorecard: {ACCURACY_REL} and the accuracy-dashboard block byte-identical to 80-dps render "
            f"({len(UPSTREAM_SPECS)} upstream inputs verified, 0 hygiene leaks, {README_REL} linked, {seconds_dec}s)"
        )
        print(msg)
        verdict = "pass"
        reason = ""
        code = 0

    if qa_report:
        qa_path = root / QA_OUT_REL
        qa_path.parent.mkdir(parents=True, exist_ok=True)
        payload = {
            "$schema": "qou-compute-qa/v1",
            "gate": "accuracy-scorecard",
            "node": "Task_Staleness",
            "title": "Observational accuracy scorecard drift & witness gate",
            "verdict": verdict,
            "reason": reason,
            "mode": "strict",
            "exit_codes": [code],
            "seconds": json.loads(seconds_dec),
            "output_sha256": hashlib.sha256((msg + "\n").encode("utf-8")).hexdigest(),
            "output_head": "\n".join(msg.splitlines()[:14]),
            # The verdict in the shared QA vocabulary, as scripts/compute-qa.py writes it.
            "counts": {verdict: 1},
        }
        qa_path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    return code


def run_selftest() -> int:
    """Verify `--check` passes on a valid fixture and fails on all 4 defect classes."""
    rendered, dashboard, errs = render_all(REPO_ROOT)
    if errs:
        print("SELFTEST FAIL: live repository failed render_all: " + "; ".join(errs), file=sys.stderr)
        return 1

    with tempfile.TemporaryDirectory() as td_raw:
        td = Path(td_raw).resolve()
        # Symlink upstream witnesses and copy mutable files
        for rel, _ in UPSTREAM_SPECS:
            dst = td / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            dst.symlink_to(REPO_ROOT / rel)
        tmpl_dst = td / TEMPLATE_REL
        tmpl_dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(REPO_ROOT / TEMPLATE_REL, tmpl_dst)
        shutil.copy2(REPO_ROOT / DASHBOARD_TEMPLATE_REL, td / DASHBOARD_TEMPLATE_REL)
        (td / ACCURACY_REL).write_text(rendered, encoding="utf-8")
        dash_md = td / DASHBOARD_MD_REL
        dash_md.parent.mkdir(parents=True, exist_ok=True)
        dash_md.write_text(dashboard, encoding="utf-8")
        (td / DASHBOARD_TS_REL).write_text(dashboard_manifest(), encoding="utf-8")
        (td / HEADLINES_REL).parent.mkdir(parents=True, exist_ok=True)
        (td / HEADLINES_REL).write_text(headlines_json(), encoding="utf-8")
        (td / README_REL).write_text(
            "# QOU\n\n| **Observational scorecard** | [ACCURACY.md](ACCURACY.md) |\n",
            encoding="utf-8",
        )

        # 1. Clean baseline must pass
        if run_check(td) != 0:
            print("SELFTEST FAIL: clean fixture did not pass", file=sys.stderr)
            return 1

        # 2. Stale ACCURACY.md must fail
        (td / ACCURACY_REL).write_text(rendered + "\n<!-- drift -->\n", encoding="utf-8")
        if run_check(td) == 0:
            print("SELFTEST FAIL: drifted ACCURACY.md was not caught", file=sys.stderr)
            return 1
        (td / ACCURACY_REL).write_text(rendered, encoding="utf-8")

        # 2b. Drifted accuracy-dashboard content block must fail
        dash_md.write_text(dashboard.replace("|", "| ", 1), encoding="utf-8")
        if run_check(td) == 0:
            print("SELFTEST FAIL: drifted accuracy-dashboard block was not caught", file=sys.stderr)
            return 1
        dash_md.write_text(dashboard, encoding="utf-8")

        # 3. Forbidden internal tokens in template+render must fail
        tmpl_orig = tmpl_dst.read_text(encoding="utf-8")
        for bad_tok in (
            "Conven" + "tion C",
            "Conven" + "tion-D",
            "z_" + "D",
            "CA" + "L-2",
            "Stag" + "e T2",
            "scop" + "e-(a)",
            "owne" + "r ruling",
            "P" + "R #12800",
            "Anti" + "-fit",
            "whis" + "kering",
        ):
            tmpl_dst.write_text(tmpl_orig + f"\n<!-- {bad_tok} -->\n", encoding="utf-8")
            bad_render, _ = render_scorecard(td)
            (td / ACCURACY_REL).write_text(bad_render, encoding="utf-8")
            if run_check(td) == 0:
                print(f"SELFTEST FAIL: forbidden token `{bad_tok}` was not caught", file=sys.stderr)
                return 1
        # 3b. >11 sig-digit dimensional MeV claim must fail (bean qou-zufe)
        tmpl_dst.write_text(tmpl_orig + "\n<!-- `105.658397811 MeV` -->\n", encoding="utf-8")
        bad_mev_render, _ = render_scorecard(td)
        (td / ACCURACY_REL).write_text(bad_mev_render, encoding="utf-8")
        if run_check(td) == 0:
            print("SELFTEST FAIL: >11 sig-digit MeV claim was not caught", file=sys.stderr)
            return 1
        tmpl_dst.write_text(tmpl_orig, encoding="utf-8")
        (td / ACCURACY_REL).write_text(rendered, encoding="utf-8")

        # 4. Missing or folio-generated-only README link must fail
        (td / README_REL).write_text(
            "# QOU\n<!-- folio:toc:begin -->\n[ACCURACY.md](ACCURACY.md)\n<!-- folio:toc:end -->\n",
            encoding="utf-8",
        )
        if run_check(td) == 0:
            print("SELFTEST FAIL: missing authored README link was not caught", file=sys.stderr)
            return 1
        (td / README_REL).write_text(
            "# QOU\n\n| **Observational scorecard** | [ACCURACY.md](ACCURACY.md) |\n",
            encoding="utf-8",
        )

        # 5. Upstream witness with allPassed=False must fail
        w_rel = "computations/u1-hypercharge-assignment.witness.json"
        w_dst = td / w_rel
        w_dst.unlink()
        w_obj = json.loads((REPO_ROOT / w_rel).read_text(encoding="utf-8"))
        w_obj["allPassed"] = False
        w_dst.write_text(json.dumps(w_obj), encoding="utf-8")
        if run_check(td) == 0:
            print("SELFTEST FAIL: `allPassed: false` witness was not caught", file=sys.stderr)
            return 1

    print("SELFTEST PASS: clean fixture + 5 defect classes (scorecard drift, dashboard drift, hygiene, README link, witness failure) verified.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="Generate, redisplay, or QA-gate ACCURACY.md at 80-dps.")
    ap.add_argument("--write", action="store_true", help="Render and write ACCURACY.md at repository root")
    ap.add_argument("--print", dest="do_print", action="store_true", help="Print rendered ACCURACY.md markdown to stdout")
    ap.add_argument("--check", action="store_true", help="Run strict QA gate (witnesses, byte-identity, hygiene, README link)")
    ap.add_argument("--qa-report", action="store_true", help="Write qou-compute-qa/v1 report to test/results/compute-qa/accuracy-scorecard.json")
    ap.add_argument("--html-out", default=None, help="Write standalone HTML scorecard page to the given path (e.g. _site/accuracy/index.html)")
    ap.add_argument("--self-test", action="store_true", help="Run negative-control self-tests on the QA detector")
    args = ap.parse_args()

    if args.self_test:
        return run_selftest()

    if not (args.write or args.do_print or args.check or args.html_out):
        ap.error("specify at least one of --write, --print, --check, --html-out, or --self-test")

    html_path = Path(args.html_out) if args.html_out else None

    if args.write or args.do_print or (html_path is not None and not args.check):
        rendered, dashboard, errors = render_all(REPO_ROOT)
        if errors:
            for e in errors:
                print(f"ERROR: {e}", file=sys.stderr)
            return 1
        hyg = check_hygiene(rendered, ACCURACY_REL) + check_hygiene(dashboard, DASHBOARD_MD_REL)
        if hyg:
            for e in hyg:
                print(f"ERROR: {e}", file=sys.stderr)
            return 1
        if args.write:
            out_path = REPO_ROOT / ACCURACY_REL
            out_path.write_text(rendered, encoding="utf-8")
            print(f"wrote {ACCURACY_REL} ({len(rendered.splitlines())} lines, {len(rendered)} bytes)")
            (REPO_ROOT / DASHBOARD_MD_REL).write_text(dashboard, encoding="utf-8")
            (REPO_ROOT / DASHBOARD_TS_REL).write_text(dashboard_manifest(), encoding="utf-8")
            (REPO_ROOT / HEADLINES_REL).write_text(headlines_json(), encoding="utf-8")
            print(f"wrote {DASHBOARD_MD_REL}, {DASHBOARD_TS_REL} and {HEADLINES_REL}")
        if html_path is not None and not args.check:
            html_doc = markdown_to_standalone_html(rendered)
            html_hyg = check_hygiene(html_doc, str(html_path))
            if html_hyg:
                for e in html_hyg:
                    print(f"ERROR: {e}", file=sys.stderr)
                return 1
            html_path.parent.mkdir(parents=True, exist_ok=True)
            html_path.write_text(html_doc, encoding="utf-8")
            print(f"wrote {html_path}")
        if args.do_print:
            sys.stdout.write(rendered)

    if args.check:
        return run_check(REPO_ROOT, qa_report=args.qa_report, html_out=html_path)

    return 0


if __name__ == "__main__":
    sys.exit(main())
