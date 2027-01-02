#!/usr/bin/env python3
"""Epistemic status of every compared row on the accuracy scorecard (ACCURACY.md).

Compute-accuracy epic item A2 (owner dispatch 2026-11-27, "dispatch siblings to do
all"). The scorecard used to carry a free-text "Status" per row, written in the
renderer, and several of those strings had drifted from the corpus: the meson ratio
m_K/m_pi was labelled "Derived" while the corpus records its (3,4) fusion pair as
scan-selected, and the alpha_EM Form B row was counted as derived although its own
witness names three hypotheses it is conditional on.

This producer moves the label out of the renderer. Each row gets exactly one of

    Calibration  an input the model is pinned to (CAL-1/2/3 or the q0 pin); not scored
    Derived      computed from the model with no hypothesis, choice or fit outstanding
    Selected     an object (pair, cell, chart, branch) was chosen against the target;
                 a fit by AGENTS.md "NO FITTING", even with no continuous parameter
    Conditional  derived given a named, unproved hypothesis (a section-3b-cond class,
                 a conjecture, or an inherited conditional input)
    Identification  computed from the model, every hypothesis it names an identification
                 block (ident:, a reading of proved algebra as a physical quantity), resting on
                 no inventory item and depending only on Calibration, Derived or Identification
                 rows; assigned here from a Conditional row, never written in ROWS (owner
                 ruling 2026-12-15, card option "New kind, ident: labels")
    SM axioms    every choice the value uses is fixed by the Standard Model axioms S0 to S2
                 (def:standard-model); the row names which, in SM_AXIOMS (owner ruling
                 2027-01-01 18:05Z). A row that also uses a selected ingredient stays Selected
    Unclassified no corpus artefact decides it yet; shown as a visible gap

and a BASIS: a repository file plus a verbatim excerpt that must occur in it. The
producer refuses (assertion fails, allPassed false, the scorecard gate goes red) if
any basis file is missing or no longer contains its excerpt, so a label cannot
outlive the artefact that decides it. The renderer
(scripts/generate-accuracy-scorecard.py) reads only this witness for the label.

No numbers are computed here; there is no float arithmetic.

Usage: python3 computations/scorecard_epistemic_status.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
sys.path.insert(0, str(HERE))

import _path_bridge  # noqa: E402, F401
from witness_base import WitnessBuilder  # noqa: E402

STATUSES = ("Calibration", "Derived", "Selected", "Conditional", "Identification", "SM axioms", "Unclassified")

# Two-axis vocabulary (owner card "Two axes", 2026-11-29; litlfred/folio-assistant-sci#253):
# the label above is the DERIVATION axis (how the value was made). The AGREEMENT axis (how
# well it matches) is read off each row's pull by the rule below, which is the
# Decision_Agreement table of folio-assistant-sci schemas/estimate-status.dmn. Every term is
# a concept of the estimate-status SKOS scheme. "Open" is agreement = discrepant, not a label.
SKOS_SCHEME = "https://litlfred.github.io/folio-assistant-sci/v0/ns/glossary/estimate-status"
SKOS_SOURCE = "https://github.com/litlfred/folio-assistant-sci/blob/main/glossary/estimate-status.glossary.json"
AGREEMENTS = ("by-construction", "within-1-sigma", "within-3-sigma", "discrepant", "not-compared")
AGREEMENT_RULE = [
    {"when": "the measurement is one of the calibration inputs", "agreement": "by-construction"},
    {"when": "no measurement with a stated uncertainty, or no pull", "agreement": "not-compared"},
    {"when": "|pull| <= 1", "agreement": "within-1-sigma"},
    {"when": "|pull| <= 3", "agreement": "within-3-sigma"},
    {"when": "|pull| > 3", "agreement": "discrepant"},
]

ALPHA_LADDER = "computations/alpha-em-schwinger-ladder.witness.json"
BRING_ZERO_MODE = "folio/quantum-observable-universe/lean/QOU/MassTheory/EmCouplingBringZeroMode.lean"
PER_OBS = "computations/per-observable-100x-status.witness.json"
MK_AUDIT = "docs/audits/2026-11-20-mk-mpi-derivation-status.md"
RULINGS = "docs/coordination/owner-rulings.md"
KOIDE = "computations/probes/gap2b_mtau_s3_circulant_koide_test/gap2b-mtau-s3-circulant-koide-probe.witness.json"
KOIDE_FIBRE_PROP = "folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight.md"
COLLISION_NET = "computations/obs/collision_and_network_predictions_scorecard.py"
CUSHION_LEAN = "folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/Cushion.lean"
FOLDING_REBOUND_LEAN = "folio/quantum-observable-universe/lean/QOU/Core/ElectricalFoldingRebound.lean"
EW_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean"
WZ_FIBRE_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/CarrierFibreSurfaceMassRatio.lean"
SEIFERT = "computations/alpha/alpha-em-seifert-kappa-pairing.witness.json"
BLFE = "computations/binding-log-free-energy.witness.json"
STANDARD_MODEL_DEF = "folio/meqou-standard-model/sm-forces-and-charges/standard-model.md"
COLOUR_FIDELITY = "docs/audits/2026-11-30-mtower-colour-fidelity-production.md"
MUON_RELATION = "docs/audits/2026-11-28-muon-mass-relation.md"
MASTER_ATLAS = "computations/master_atlas_jacobian_80dps.py"
MOL_TABLE = "computations/molecular_angle_master_table.py"
MASS_TABLE = "computations/mass-table-comprehensive.witness.json"
TET3D_PROBE = "computations/probes/tetrahedral_3d_electrical_stokes_binding_table_probe.py"
COULOMB_3H = "computations/charge_coulomb_tn3he_derived.py"
MIRROR = "computations/mirror-nuclei-coulomb-systematics.witness.json"
WATSON_FCC_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean"
DLP_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/DeformedLevelPairingShell.lean"
QS_STAGGER_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/QuasiSpinSeniorityStaggering.lean"
FCC_POISSON_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/FccDiscretePoissonCoulomb.lean"
LAMB_SE_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/LambSelfEnergyRealState.lean"
LAMB_HO_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/LambHigherOrderTerms.lean"
QVALUE_D = "computations/spectral_decomposition_qvalue_d.py"
WEAK_KMS_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean"
PAULI_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/PauliLadderFermiSpacing.lean"
T1_PAIRING_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/T1InterfacePairing.lean"
INNER_BOX_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean"
OUTER_RC_LEAN = "folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/NeutronOuterRadiativeCorrection.lean"
FCC_GT_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/FccGamowTellerSelection.lean"
COMPOSITE_BETA_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean"
TYPE_B_POLE_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/TypeBHiggsPoleSplit.lean"
TYPE_B_MUON_DISCHARGE_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean"
BORROMEAN_QUAD_LEAN = "folio/quantum-observable-universe/lean/QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean"
VSEPR_CLOSURE_LEAN = "folio/quantum-observable-universe/lean/QOU/Molecular/VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge.lean"
PROTON12_MUON_LEAN = "folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonTwelveAndMuonUnconditionalClosureBridge.lean"
MUON_CHOICES_LEAN = "folio/quantum-observable-universe/lean/QOU/MassTheory/MuonLawFromThreeChoices.lean"
KOIDE_SEESAW_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/KoideBalanceDischargeAndSeesawThresholdRGBridge.lean"
FLAVOR_CLOSURE_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/FlavorVubVusKaonPionAndTwoStageMbClosureBridge.lean"
CLUSTER2BC_LEAN = "folio/quantum-observable-universe/lean/QOU/StandardModel/Cluster2BCQEDKashaevAndStructuralDischargeBridge.lean"
# Generated outputs may not be a basis: a label checked against the page it labels is circular.
DEUTERON_SKEIN = "docs/audits/2026-12-04-deuteron-h2-conway-skein-jet.md"
GENERATED = ("ACCURACY.md",)

# row id -> (status, basis file, verbatim excerpt that must occur in the basis file, gloss)
# Which Standard Model axioms (def:standard-model) fix the choice of each "SM axioms" row.
SM_AXIOMS: dict[str, tuple[tuple[str, ...], str]] = {
    "charge_Q": (("S0", "S1"), "overall sign: convention N37; the nucleons read as $uud$ and $udd$"),
}

ROWS: dict[str, tuple[str, str, str, str]] = {
    # Table 3.1a
    "m_e": ("Calibration", PER_OBS, "CAL-1 anchor", "calibration input 1"),
    "m_p": ("Calibration", PER_OBS, "CAL-2 numerical anchor", "q0 pin; not scored"),
    "m_pi": ("Calibration", "skills/local/calibration-and-fitting.md", "m_π (PDG)", "CAL-3 proxy; calibration input 3"),
    # 2026-12-31 (W5 #22171): ProtonKoszulAugmentationPremise discharged via Gauss-law colour-singlet
    # projection and MuonLeptonRelation discharged via 2-letter Koszul resolution; residual minimal leaf
    # MinimalResidualSubstrateBridge (F31UnitWeightPremise + MuonKoszulEtaDressingPremise) stays honestly Conditional.
    # 2027-01-01 (owner card, "Split it, mark the row Selected"): the relation is a choice of the model,
    # stated as def:muon-lepton-relation; what is proved is prop:muon-law-and-its-unit.
    "m_mu": ("Selected", MUON_CHOICES_LEAN, "theorem relation_iff_unit",
             "rests on a choice of the model, def:muon-lepton-relation: m_mu/m_e = Vol(4_1)/hbar_q^2 at the proton-pinned q0. "
             "Given the two-letter dressing, the relation is equivalent to an undressed mass m_e Vol(4_1), which is not derived "
             "(prop:muon-law-and-its-unit); the classical volume and the truncation at the leading term were kept by closeness to the "
             "measured mass; the proton pin keeps ProtonKoszulAugmentationPremise (zero instances); "
             "the +211.21 ppb (+9.70 sigma) residual is open"),
    # 2026-12-31 (W5 #22171): Route-II m_mu_type_b (Selected, 12 -> 12 - delta_k) is proved obstructed
    # by route_II_typeB_obstruction_vs_route_III_invariance (+79.47 ppb / +518.55 sigma destruction of Form-C 1/alpha)
    # and kept out of the scorecard.
    # 2027-01-01 (owner card, "Yes, drop the row and open the PR"): m_mu_eta_screened retired. The factor is not a separate
    # choice (QOU/MassTheory/MuonEtaFactorForced.lean); the row's record is in fsh-guts/retired-rows/accuracy.
    # 2027-01-01 (owner card, "Yes, mark the tau Selected"): the row takes the model muon mass, which rests on
    # the choice def:muon-lepton-relation (rule of 2026-12-10: one selected ingredient makes the estimate selected).
    "m_tau_over_m_e": ("Selected", KOIDE_SEESAW_LEAN, "theorem koideBalance_iff_amplitude_lock_on_doublet",
                       "takes the model muon mass as an input, which rests on a choice of the model, def:muon-lepton-relation; "
                       "the Koide step is a second choice, def:lepton-equipartition (prop:equipartition-chooses-the-tau); KoideBalance is equivalent to the S_3 doublet amplitude lock "
                       "r^2 = 2 a_0^2 with exact SO(2) phase-rotation invariance (decoupled from the Klein j-invariant phase) and "
                       "LeptonTwoRuleReading constructed unconditionally in KoideBalanceDischargeAndSeesawThresholdRGBridge; "
                       "pivotal q > 1 weights d = [2]_{q_0} are strictly excluded at -1352.24 sigma, isolating the single minimal "
                       "scalar leaf LeptonSchurWeylAmplitudeLockPremise (classical d = 2 fibre-functor 4 = 4 weight); "
                       "yields m_tau/m_e = 3477.4423 (+0.923 sigma CODATA 2022) and m_tau = 1776.9694 MeV (+0.437 sigma PDG 2024)"),
    "neutrino_seesaw_2loop_nh2": ("Conditional", KOIDE_SEESAW_LEAN, "theorem weinberg_rg_sm_vs_nh2_hd_sign_dichotomy",
                                  "Wave-5 N_H = 2 H_d-coupled 2-loop 3-threshold seesaw RG closure (zero fitted parameters, selected = none): "
                                  "proves pure N_H = 1 SM cannot reverse the -19.48% Weinberg running sign, whereas H_d-coupled kappa_d "
                                  "at zero-fit SO(10) y_b = y_t unification tan(beta) = y_t(M_Z)/y_b(M_Z) collapses m_3 3.6x to 52.818 meV "
                                  "(+5.36% vs NuFIT 6.0; Sum m_nu = 61.87 meV passing Planck and DESI 2024); conditional on SeesawTwoLoopThresholdRGQuarantinePremise"),
    # 2027-01-02: Conditional -> Selected. The core has one ingredient, the pair (3, 4), and that is the selected one.
    "mk_over_mpi_charged_core": ("Selected", "docs/audits/2027-01-02-every-version-quark-seesaw-kaon.md", "The pair (3, 4) was kept because it came closest",
                                 "strong charged-meson core sqrt([3]_q [4]_q) = 3.53675923 (-101.55 ppm vs PDG charged m_{K+-}/m_{pi+-}): "
                                 "uniquely characterized in N^2 by pair rules 1 and 2 (lowest channel [2]_q, highest channel [6]_q) and proved by the Urech/FLAG Dashen-violation sign-threshold theorem "
                                 "(FLAG 2024 eps_D = 0.73 +- 0.17 sits 63.40 sigma below eps_D^crit = 11.5087) to be the charged-meson core; "
                                 "conditional on minimal h = 5 ladder premise A_K1 (FlavorAndKaonClosureQuarantinePremise)"),
    "mk_over_mpi": ("Selected", MK_AUDIT, "selected",
                    "full +51.48 ppb formula including short-distance EM order-2 jet resummation 1 + ln(1 + hbar_q): "
                    "while the strong charged core sqrt([3]_q[4]_q) is characterized by pair rules 1 and 2 and the Dashen-violation theorem "
                    "(mk_over_mpi_charged_core), the short-distance EM addend A_K2 and O(hbar_q^3) jet choice remain honestly Selected/quarantined"),
    "m_k": ("Selected", MK_AUDIT, "selected", "dependent row, not an independent test: m_K = (m_K/m_pi) x m_pi pin, so its error is the "
                    "m_K/m_pi error; inherits the selection of the short-distance EM addend A_K2"),
    # 2027-01-02: Conditional -> Selected. The factor q0 on the 2-3 down step is one of three versions and nothing derives
    # it; the Lean theorem only says that it raises |V_ub|. The row also uses the measured m_u, m_d, m_s.
    "ckm_vub_vus_framed": ("Selected", "docs/audits/2027-01-02-every-version-quark-seesaw-kaon.md", "Nothing derives the factor on the 2-3 down step",
                           "q_0-framed Bring-surface and 4-loop QCD CKM closure (zero fitted parameters, selected = none): "
                           "exact Hodge-dual skew-Cayley SU(3) lift resolves both legacy -3.41 sigma |V_ub| and -9.24% |V_us| outliers "
                           "(pure Bring 3B zero-mass: |V_us| = 0.22567 +0.97 sigma, |V_ub| = 0.003787 +0.61 sigma, J_CP -0.51 sigma; "
                           "4-loop QCD 2 GeV q_0-framed two-stage: |V_us| = 0.22533 +0.46 sigma, |V_ub| = 0.003737 +0.053 sigma, "
                           "J_CP = 3.075e-5 -0.033 sigma, sin(2 beta) = 0.6951 -0.23 sigma, |theta_bar_tree| = 0); "
                           "conditional on conj:common-scale-skew-cayley-ckm-texture and FlavorAndKaonClosureQuarantinePremise"),
    "mb_twostage_sweedler": ("Conditional", FLAVOR_CLOSURE_LEAN, "theorem twostage_sweedler_mb_top_yukawa_lift_exact",
                             "unified two-stage Sweedler (k_U = 7, k_H = 2) + 4-loop QCD + 3-loop CKS threshold quark-mass closure "
                             "(zero fitted parameters, selected = none): +4 I_IR > 0 top-Yukawa beta flip lifts m_b(m_b) from -2.07% "
                             "to 4.17579 GeV (-0.172%, -1.03 sigma vs PDG 2024), alongside m_c(m_c) = 1.27571 GeV (+0.59 sigma) and "
                             "m_t^pole = 172.5135 GeV (-0.19 sigma); conditional on FlavorAndKaonClosureQuarantinePremise"),
    "m_n": ("Conditional", PER_OBS, "INHERITS A CONDITIONAL Q_beta",
            "calibration cross-check (rem:calibration-inputs); m_p + m_e + Q_beta; Q_beta conditional on C1-C3, "
            "per-state normalisation ([2]^3/3)|tr V^3| (owner 2026-12-05, card 'Per-state, divide by 3')"),
    "delta_m_np": ("Conditional", PER_OBS, "INHERITS A CONDITIONAL Q_beta",
                   "calibration cross-check (rem:calibration-inputs); inherits the conditional Q_beta (C1-C3), "
                   "per-state normalisation ([2]^3/3)|tr V^3| (owner 2026-12-05)"),
    "delta_m_np_strong_type_b": ("Conditional", TYPE_B_POLE_LEAN, "class TypeBHiggsPoleSplitClass",
                                 "conditional on TypeBHiggsPoleSplitClass: strong n-p isospin splitting "
                                 "|chi_{(3,1)}((V^3 - 1)(D_1 - 1))| m_p = (q_0^2 - 1)^4 m_p = +2.72065 MeV vs "
                                 "continuum lattice QCD +2.52 +- 0.17(stat) +- 0.24(syst) MeV (Borsanyi et al. 2015)"),
    "m_n_borromean_quadrupole": ("Conditional", BORROMEAN_QUAD_LEAN, "class BorromeanDiquarkQuadrupoleSplitClass",
                                 "conditional on BorromeanDiquarkQuadrupoleSplitClass: neutron mass m_p + q_0^(-1/2) R_Bor^(4)(q_0) m_p "
                                 "= 939.573486 MeV (+8.58 ppm vs CODATA 2022, zero free parameters; cuts -18.35 ppm scored residual by 2.14x)"),
    "delta_m_np_borromean_quadrupole": ("Conditional", BORROMEAN_QUAD_LEAN, "class BorromeanDiquarkQuadrupoleSplitClass",
                                        "conditional on BorromeanDiquarkQuadrupoleSplitClass: pre-fibre H_3(q) Borromean diquark polarization "
                                        "(+1.37109 MeV) plus trace-free quark charge quadrupole R-framing contraction (-0.06970 MeV), net "
                                        "Delta m_np = q_0^(-1/2) R_Bor^(4)(q_0) m_p = 1.30140 MeV (+0.6235% vs CODATA 2022, cutting -1.333% by 2.14x)"),
    # Table 3.2a (K_A rows: owner ruling 2026-11-25 scope note)
    "ka_rows": ("Selected", RULINGS, "is the cell nearest AME out of a 6",
                "the 2H start value is the grid cell nearest AME out of 6 models x 4 charts"),
    "deuteron_counit_skein": ("Conditional", DEUTERON_SKEIN, "skein reading wired by owner",
                              "E+ = m_e[3][4]/3 times the trefoil Conway polynomial nabla_3(q - 1/q) = 1 + h^2 "
                              "(g2 = 1 exactly, no tail; Lean DeuteronConwaySkeinJet). Conditional on carrying the "
                              "counit skein through the whole channel word sigma^3; owner 2026-12-04 23:50Z "
                              "'Lean proven wire up'. Large-colour alternative E+/nabla_3 kept open"),
    "ruled_trace_2h": ("Conditional", BLFE, "tower factor ruled, not derived",
                       "gamma-gamma bond V(2)^3 picked by the cheapest-passing rule, not by the binding; "
                       "the tower E_0 factor is ruled, not derived; p = n in this cell, so flavour is not resolved"),
    # 2026-12-04 owner (thread "Wire proven and conditional results into compute"): "wire up
    # CONDOITIONAL too if improves (or w/in same scale)". Production binding minus the Pauli-ladder
    # occupation energy at the radius-law Fermi spacing. Q_beta median 167 % -> 62 %; total
    # binding mean 30.4 % -> 33.6 % (same scale). def:pauli-ladder-fermi-spacing (a chosen definition since 2027-01-01; named as a selected ingredient in inventory item A11).
    # 2026-12-18 Carl "wire in compute if lean" (relayed by thread "Wire last week's results into production"):
    # c1bP (bean qou-dn2m, PR 13543) as a Conditional row beside production, production unchanged. Rescored on
    # main (D_Thomas, #15352): binding 2548 median 0.528 % vs 0.557 %; Q_alpha 1051 median 20.10 % vs 17.93 %
    # (same scale, owner rule 2026-12-04). def:deformed-level-pairing-shell.
    # Selected, not Conditional (review by thread "Wire last week's results into production", 17:00Z): c1bP keeps
    # production arm_4's core and its pairing rule, so it inherits the selected constants: the 1/sqrt(A) pairing
    # strength 3 w_tet/sqrt(A) (labelled reading, owner card 2026-12-11), the LN window of +-10 doublets, and the rest of arm_4's core. It drops arm_4's k_skew = 4 spherical shell table.
    # 2026-12-26 Carl's tap "Yes, wire the fixed-point values" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMGNgMR46xkSX8XdECC6FWXQ):
    # LN at its fixed point in all three c1bP rows, as in production (#19636); the fixed 10/8 step counts are gone.
    "binding_deformed_level_pairing": ("Selected", DLP_LEAN, "class DeformedLevelPairingShell",
                                       "production core with its shell and pairing replaced by Strutinsky shell plus "
                                       "ladder-referenced Lipkin-Nogami pairing on the Delta N <= 2 deformed oscillator "
                                       "levels (D_Thomas), minimised over a deformation grid containing the sphere; uses "
                                       "production's selected pairing constants (1/sqrt(A) strength 3 w_tet/sqrt(A) and the LN "
                                       "window; LN solved at its fixed point); rests on the choice def:deformed-level-pairing-shell"),
    # 2026-12-26 Carl's tap "Score a He-4-dropped row beside it" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMMUbeN1NpfRvcoYWPnZm1Sm,
    # issue #18788). Labelled row beside production; production unchanged until the owner picks.
    "q_alpha_he4_pairing_dropped": ("Selected", QS_STAGGER_LEAN, "def pairingEnergy (G Ω v : R) (k : ℕ) : R",
                                    "production arm_4 Q_alpha with the (3/4) w_tet pairing term removed from He-4 only, on the "
                                    "labelled premise that the He-4 like edge is the one-slot pair interaction (issue 18788); "
                                    "every other nucleus keeps production's selected pairing constants"),
    "q_alpha_deformed_level_pairing": ("Selected", DLP_LEAN, "class DeformedLevelPairingShell",
                                       "derived Q_alpha on the deformed-level pairing binding; same premises and selected "
                                       "constants as binding_deformed_level_pairing"),
    # 2026-12-25 Carl's tap "Selected Q_beta row beside c1bP" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM6nFRFjE9TwJ9QuV9U8z8Vo),
    # stage 19 of bean qou-dn2m (PR 19330, checks PR 19340). Selected for the same inherited constants as the binding row.
    "q_beta_deformed_level_pairing": ("Selected", DLP_LEAN, "class DeformedLevelPairingShell",
                                      "two-mass Q_beta- on the deformed-level pairing binding, c1bP used only where both "
                                      "nuclei have Z, N >= 49 (arm_4 elsewhere); same premises and selected constants as "
                                      "binding_deformed_level_pairing. Limits: the Z, N >= 49 cut was set after a void first "
                                      "run in which c1bP did worse; the difference of the two medians is not resolved; "
                                      "A 98-150 gets slightly worse"),
    "binding_pauli_ladder": ("Conditional", PAULI_LEAN, "class FermiSpacing",
                             "production binding minus the two-species Pauli-ladder energy at spacing 8 eps_F/(3A); "
                             "conditional on FermiSpacing (radius-law density and Fermi-gas level spacing, both Readings) "
                             "and on the production binding's own port cap and spectral measure; no fitted parameter"),
    # 2026-12-06 (user choice "Ladder plus edge share"): Pauli ladder on the triangle-count edge share, PR 12275, issue 12274.
    "binding_pauli_ladder_edge_share": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/EdgeShareIsMarkovPowerOfCellsUncapped.lean",
                                        "class EdgeShareIsMarkovPowerOfCellsUncapped",
                                        "conditional on FermiSpacing and on EdgeShareIsMarkovPowerOfCellsUncapped (bond share the Markov parameter to the power n_t/n_e, no instance); "
                                        "the exponent is a cell count, not derived; DOMAIN A>=4 (owner card 2026-12-07): the ladder's 1/A odd-odd step is untested at A<=3 and gives 2H +23.3 MeV "
                                        "(PRs 12659, 12670); on 4<=A<=20 light nuclei go from 14.55 to 15.13 % mean error and medium nuclei from 4.6 to 5.9 % against the edge share alone, "
                                        "the gain is the heavy bulk (A>=60: 3.35 to 1.98 %); "
                                        "ladder uses eps_F = 35.02 MeV (FCC radius law); shell term is the production float64 module; corpus Coulomb at its default cell"),
    # 2026-12-06 (owner card "Share alone, no ladder"): one-cell edge share, PR 12425, issue 12424.
    # 2026-12-17 audit of the Conditional rows: Conditional -> Selected. The rule class audit records that
    # the switch point was chosen after the lone-edge result and not scanned; the gloss below said so already.
    "binding_one_cell_edge_share": ("Selected", "docs/audits/2026-12-06-one-cell-edge-share-rule-class.md",
                                    '"t_e <= 1" was chosen after the lone-edge result',
                                    "selected: stated as conditional on OneCellEdgeShareRule (bond share the Markov parameter for an edge in at most one tetrahedron, 1/2 otherwise; no instance) "
                                    "and on the production port cap and spectral measure; READING, not derived: the jump from 1/2 to the Markov parameter at one cell has no trace-rule account "
                                    "(it is a pure q-effect, constant at q=1) and the switch point t_e<=1 was chosen after the lone-edge result; "
                                    "light nuclei A<=20 stay at 13.7 % mean error; 4He remains 23.7 % under-bound; shell term fixed per nucleus from the production witness; "
                                    "corpus Coulomb at its default cell; the Pauli ladder is NOT applied (it worsens this share: 5.84 / 4.07 %)"),
    # 2026-12-18 (owner taps 14:39Z "Prove, then preregister a row", 14:40Z "wire up in compute and paper"): PR 15460, bean qou-h1e0.
    "binding_projector_bond_share": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/ProjectorBondShare.lean",
                                     "class BondShareIsProjectorTrace",
                                     "bond share tr P0 = 1/[2]^2 on every edge (P0 = e/[2], the j=0 channel projector of the ruled cup-cap bond e = q - sigma); "
                                     "conditional on BondShareIsProjectorTrace (a share is the trace probability of its channel projector; no instance) and on the production spectral measure; "
                                     "proved: tr P0 + tr P1 = 1 and 4 tr P0 <= 1 for every q (equality only at q^2 = 1), so the port count holds; "
                                     "preregistered (commit df6bb889c4); edges carry half the production edge term, the flat ~34 % shortfall is the missing cell binding (qou-h1e0); "
                                     "shell term fixed per nucleus; corpus Coulomb at its default cell"),
    # 2026-12-18 (owner tap 14:55Z "Open it and wire a row"): bean qou-h1e0.
    "binding_two_ended_projector_share": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/TwoEndedProjectorShare.lean",
                                          "class BondEnergyCountsBothEnds",
                                          "bond share 2 tr P0 = 2/[2]^2 on every edge (the projector occupancy tr P0 at each end of the bond); "
                                          "conditional on BondEnergyCountsBothEnds (a bond's share is the sum of its two ends' occupancies; no instance), on BondShareIsProjectorTrace and on the production spectral measure; "
                                          "proved: the P1 + P2 end budget 3 at degree 12 is the bond budget 6 (W6), and 2u <= 1 for every q with equality only at q^2 = 1, so production's 1/2 is its classical limit; "
                                          "preregistered (commit 8b5f0581bc); shell term fixed per nucleus; corpus Coulomb at its default cell"),
    # 2026-12-18 owner tap 15:45Z ("Derive W4 in Lean, then wire"), bean qou-h1e0: quartet cell term + corpus Coulomb law.
    "binding_quartet_cell_law_h": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/QuartetK4Share.lean",
                                   "class QuartetCellTerm",
                                   "production binding plus n_q = min(floor(Z/2), floor(N/2)) complete-quartet cells of 2 w4 = (4 + 2 w_like) b_pair (half the pair energy of the quartet's 6 bonds), "
                                   "with the Coulomb term read at law H, c_H(A)^2 = c_fcc^2 + (q0^4 - c_fcc^2)(3/A)^(2/3); "
                                   "conditional on QuartetCellTerm and CoulombRadiusLawH (no instances) and the production premises; "
                                   "proved: W4 is not a port share (bulk end sum 15/4 > 3; reallocation gains at most 4(1 - w) b < w4 when 5w > 2); "
                                   "preregistered (commit 67daac2207) but NOT blind (the level was seen first, disclosed); production's c = q0^2 is unchanged"),
    # 2026-12-18 Carl "wire in compute" 16:39Z (via thread "Wire last week's results into production"): closed-loop q-form rows.
    # 2026-12-28 owner card 21:02Z "Yes, wire one half": cell share exactly 1/2 (QuartetCellShareInvariant.share_half).
    "binding_quartet_loop_law_h": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/QuartetLoopHalf.lean",
                                   "class QuartetBondsCloseLoop",
                                   "bulk share 2/[2]^2 (two ends at tr P0) on every contact, plus n_q complete-quartet cells of (1/2)(4 + 2 w_like) b_pair, "
                                   "the braid-invariant (vacuum-trace) share of the quartet's six bonds, exactly 1/2 at every q (QuartetCellShareInvariant.share_half); Coulomb at law H; "
                                   "conditional on QuartetBondsCloseLoop, BondEnergyCountsBothEnds, BondShareIsProjectorTrace and CoulombRadiusLawH (no instances); "
                                   "proved: the share is exactly 1/2 at every q (the earlier increment Delta(q0) is not braid invariant; scores agree to 0.0005 points); only a complete quartet reaches the vacuum ring (QuartetSingletClosure); "
                                   "preregistered (commits 38992a6721, 5769a62a54)"),
    "binding_quartet_loop_law_l2": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/QuartetLoopHalf.lean",
                                    "class QuartetBondsCloseLoop",
                                    "as the law-H closed-loop row with the Coulomb term at law L2; conditional on QuartetBondsCloseLoop, BondEnergyCountsBothEnds, "
                                    "BondShareIsProjectorTrace and CoulombRadiusLawL2 (no instances); cell share exactly 1/2; preregistered (commits 38992a6721, 5769a62a54)"),
    "binding_quartet_cell_law_l2": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/QuartetK4Share.lean",
                                    "class QuartetCellTerm",
                                    "production binding plus n_q complete-quartet cells of 2 w4 = (4 + 2 w_like) b_pair, "
                                    "with the Coulomb term read at law L2, c_L2(A) = c_fcc + (q0^2 - c_fcc) A^(-1/3); "
                                    "conditional on QuartetCellTerm and CoulombRadiusLawL2 (no instances) and the production premises; "
                                    "same no-go as the law-H row; preregistered (commit 67daac2207) but NOT blind (disclosed); production's c = q0^2 is unchanged"),
    # 2026-12-13 (owner card "Conditional row, tr E bulk", A of "A B C"): PR 14142, issue 14141.
    # 2026-12-17 owner card "A: Inherited -> Selected": Conditional -> Selected.
    "binding_turnback_bulk_share": ("Selected", RULINGS,
                                    "Rows built on a selected row become Selected",
                    "selected by inheritance (the one-cell switch point of the one-cell edge-share row); "
                                    "conditional on ClosedEdgeCarriesTurnback (an edge in at most one tetrahedron carries sigma, share tr sigma = z_D; "
                                    "an edge in two or more carries the turnback E = q - sigma, share tr E = 1/[2]; no instance) and on the production port cap and spectral measure; "
                                    "the trace values are proved (tr E = 1/[2] under convention D, tr sigma + tr E = q, 1/[2] mirror-invariant); the element assignment is a READING; "
                                    "numerically the same as PR 12539's decoy D1 (Gibbs level average 0.494 is indistinguishable at q0, but its classical limit is 3/8, tr E's is 1/2); "
                                    "the port count gives 1/4 = tr(E/[2]) at q=1, and that the loop factor [2] uses no ports is not derived; "
                                    "light nuclei unchanged from the one-cell row; shell term fixed per nucleus; corpus Coulomb at its default cell"),
    # 2026-12-13 (owner card "Conditional column, unpolarised"): full bond share on A<=4 edges, PR 14128, issue 14126.
    "binding_light_full_bond_share": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/ProductionBindingHypotheses.lean",
                                      "class ThreeStrandPortCap",
                                      "comparison column, A<=4 only (2H, 3H, 3He, 4He): bond share 1 on every edge, the cap3Strand occupancy min(1, 3/d) at degree <= 3 "
                                      "(occupancy_eq_cap3Strand, sorry-free, premises: one strand pair per bond from the K4-saturation reading of 4He, saturation by energy "
                                      "minimisation, symmetry; ThreeStrandPortCap has an instance only from those premises, whose class SymmetricSaturatedStrandPlacement has none); unpolarised pair weight; the spin-isospin split alone does NOT give share 1 "
                                      "(2H -45.2 %, PR 14128); the scored rows and the bulk 1/2 are unchanged and the jump from share 1 to the bulk 1/2 is underived; "
                                      "3He uses the min(Z,N) mirror labelling; corpus Coulomb at its default cell"),
    # binding_edge_share_unknown_mechanism retired on 2027-01-01 (owner card "Yes, all three"): its exponent sqrt 2 was picked for closeness to 1/2.
    "q_beta_pauli_ladder": ("Conditional", PAULI_LEAN, "class FermiSpacing",
                            "composite Q_beta- on the Pauli-ladder binding; the A-only reference cancels "
                            "(ladderShift_isobar_diff); conditional on FermiSpacing and the production binding"),
    # 2026-12-05 owner card "Make the T=1 interface pairing a Conditional beta- row?" -> "A: Yes, as a
    # Conditional row". One pair bonus P = -U1 ln mu_plus per completed like pair, on top of the Pauli
    # ladder. Q_beta median 62.2 % -> 59.0 %; light band A 17-56 not helped. conj:t1-interface-pairing.
    "q_beta_pauli_pairing": ("Conditional", T1_PAIRING_LEAN, "class PairBonus",
                             "composite Q_beta- on the Pauli-ladder binding plus one T = 1 pair bonus per completed "
                             "like pair; shifts +P/-P/0 are proved (qbeta_shift_*); conditional on PairBonus (P = -U1 ln "
                             "mu_plus is a Reading, preregistered but not blind), FermiSpacing and the production binding"),
    "rank_two_fermi_hop_qbeta": (
        "Conditional",
        "folio/quantum-observable-universe/lean/QOU/Nuclear/AnnularBlobCoulombAndSylvesterDecay.lean",
        "theorem rank_two_fermi_hop_sylvester",
        "rank-2 Fermi-hop Sylvester factorization, Kramers odd-even pairing step, and FCC surface coordination "
        "damping proved over CommRing R, evaluated with Weyl kinetic symmetry 11.6823 MeV and discrete FCC "
        "Poisson V_C(x) (conditional on SylvesterBoundaryDecayClass, FccDiscretePoissonCoulombClass, continuum "
        "Fermi-gas Wigner-Seitz screening, and 3 w_tet coupling; uses measured free-neutron Q_beta baseline)",
    ),
    "sylvester_blob_qbeta_qalpha": (
        "Conditional",
        "folio/quantum-observable-universe/lean/QOU/Nuclear/AnnularBlobCoulombAndSylvesterDecay.lean",
        "class SylvesterBoundaryDecayClass",
        "no fitted parameter, conditional on SylvesterBoundaryDecayClass, Jackson 0s wavepacket overlap "
        "f_s(q_0) q_0^{-2} E_C^(bare), Wigner (Z/2Z)^2 sublattice hypergeometric homogenization, and "
        "odd-nucleon singlet surface pairing, with B(1,0) = 0 electromagnetic self-energy subtraction",
    ),
    # Owner card 2026-12-04 16:46Z "Add it as a Conditional row" (KG req:math-sci-discipline#conditional-admission):
    # production binding with every simplex on the MIN of its vertex caps (per-nucleon 3-port budget).
    "binding_min_port_budget": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean",
                                "class PerNucleonPortBudget",
                                "conditional on PerNucleonPortBudget (min of vertex caps on every simplex; each nucleon keeps "
                                "its 3 strand-pair ports; no instance); more faithful to the colour-port count than the "
                                "geometric mean, same error scale (mean ~44% vs 31%); no fitted parameter"),
    # 2026-12-05 (user tap "Yes, wire as Conditional", route A): bonds keep the bulk share 1/2 at
    # every contact, cells keep the production cap (reading R-b). Reading, not derived. Bean qou-h1e0.
    "binding_contact_budget": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/ContactDependentBudgetConjecture.lean",
                               "class BondShareIsContactCount",
                               "conditional on BondShareIsContactCount (bond share s = 1/2 at every contact, no instance); "
                               "flat -12% underbinding above A = 16 is the open pair-weight scale (linear-spectral-measure); "
                               "share-3 cap conflicts with the merged 6-port W6 row; production placement may double-count the shell term; not derived"),
    # 2026-12-31 (W12 #22175): central-difference O(delta^2) and variable-mismatch algebra discharged
    # in Cluster2BCQEDKashaevAndStructuralDischargeBridge; minimal leaf KashaevHbarVariableIdentificationLeaf isolated.
    "kashaev_hbar_readout": ("Conditional", CLUSTER2BC_LEAN, "theorem kashaev_hbar_central_diff_and_variable_mismatch",
                             "conditional on KashaevHbarVariableIdentificationLeaf (reading real-q_0 m_mu/m_e = V/hbar_q^2 from root-of-unity Kashaev N = 2 pi/hbar; "
                             "all O(delta^2) central-difference, raw-prefactor excess, and variable-mismatch inequalities are unconditionally proved in "
                             "Cluster2BCQEDKashaevAndStructuralDischargeBridge; no instance for a physical family)"),
    "tetrahedral_3d_simplicial": ("Conditional", "computations/tetrahedral_3d_simplicial_binding.py",
                                  "zero fitted parameters",
                                  "no fitted parameter, conditional on the contact-dependent bond budget (bond share 1/2 at every contact, "
                                  "class BondShareIsContactCount, no instance; owner tap 2026-12-05), its three-strand cell cap min(1, 3/deg(v)) "
                                  "and linear spectral measure q_0 * M_1(q_0^{-1}); 3D FCC q-tetrahedral "
                                  "electrical-Stokes + Turaev-Viro hinge simplicial network at (m_e, q_0); "
                                  "radial placement plus the folded-Yukawa shell term for A >= 16 (owner card "
                                  "2026-12-04, 'Switch, as a Conditional row'; class ShellTerm, resting on the bond-range "
                                  "and radial spin-orbit classes)"),
    "nuclear_rest_mass_3d": ("Conditional", "computations/mass_table_comprehensive.py",
                             "TetrahedralSimplicialEvaluator",
                             "composite nuclear rest mass M(Z,N) = Z m_p + N m_n - B_3D(Z,N) across 2,542 measured "
                             "AME2020 nuclides; no fitted parameter, conditional on its three-strand port cap and "
                             "linear spectral measure (plus conditional constituent m_n) and, for A >= 16, on the "
                             "folded-Yukawa shell term (class ShellTerm)"),
    # Table 3.3a
    # 2027-01-01 owner ruling ("selected from SM axioms should indicated SM axioms, not selected.") and card
    # "Relabel all 8, open the PR": the states are axioms S0 and S1, so the row names them.
    "charge_Q": ("SM axioms", STANDARD_MODEL_DEF, "**S1** *(One generation, after Furey)*",
                 "the strands (S0) and one generation with its hypercharges (S1) are Standard Model axioms; the overall sign is convention N37 and proton = uud, neutron = udd is the usual identification. Algebra in Cluster2BCQEDKashaevAndStructuralDischargeBridge: chiral cubic anomaly "
                 "factorization 18 y_Q (y_u + 4 y_Q)(y_u - 2 y_Q) = 0, exact N46 equivalence (Q_u + 2 Q_d = 0) <-> 6 y_Q = 1 <-> (Q_nu = 0), "
                 "and exact electric charges (2/3, -1/3, +1, 0, -1, 0) are proved unconditionally; "
                 "the representation content that ChargeQRepresentationContentLeaf isolates is that of S0 and S1"),
    # 2026-11-28: the three classes this row used to name no longer gate it (audit
    # docs/audits/2026-11-28-form-b-alpha-premise-status.md). ArchimedeanLimit is proved
    # on (0,1), the only range used (archimedeanLimit_Ioo); BlochSuslinUniqueness is
    # proved in its corrected complex form (BlochSuslinComplex.lean); BringZeroModeBlochClass
    # is expected false and not needed, since 2/(3pi) is derived from the tiling and
    # Gauss-Bonnet. What stays conditional is the additive form itself.
    "alpha_form_b": ("Selected", RULINGS, "One sentence: 'That the two torus knots of genus 4 set the electromagnetic coupling is an assumption'",
                     "selected: rests on the assumption that the two torus knots of genus 4 set the electromagnetic coupling (owner card 2027-01-01); "
                     "the factor q in the leading term q[9][10] is also chosen, not derived: the crossing values that would give it contradict the sliding rule unless q = 1; "
                     "rival zero-defect statement, shown beside the canonical Form C (owner, 2026-12-15): "
                     "1/alpha = q[9][10] + 2/(3pi) + alpha*H*(1 - h^2 alpha) with nothing added at order alpha^2; "
                     "Form B and Form C cannot both hold (formB_formC_exclusive). Proved: 2/(3pi) from the tiling "
                     "and Gauss-Bonnet, and the vertex-pair scalar -h^2 (EmFermionLoopFourTopology); conditional or "
                     "open: mu1 = 1/(8pi), the index 9 and the additive assembly"),
    "alpha_form_c": ("Selected", RULINGS, "One sentence: 'That the two torus knots of genus 4 set the electromagnetic coupling is an assumption'",
                     "selected: rests on the assumption that the two torus knots of genus 4 set the electromagnetic coupling (owner card 2027-01-01); "
                     "the factor q in the leading term q[9][10] is also chosen, not derived: the crossing values that would give it contradict the sliding rule unless q = 1; "
                     "the value c2 of the alpha^2 term is free (prop:two-loop-coefficient-free)"),
    "rydberg_form_b": ("Selected", RULINGS, "One sentence: 'That the two torus knots of genus 4 set the electromagnetic coupling is an assumption'",
                       "selected by inheritance (uses the fine-structure constant, whose indices 9 and 10 are an assumption; owner card 2027-01-01); "
                       "dependent row, not an independent test: (1/2) m_e alpha^2 with Form B alpha, so its error is "
                       "-2x the alpha^-1 error; rival zero-defect statement of Form C"),
    "rydberg_form_c": ("Selected", RULINGS, "One sentence: 'That the two torus knots of genus 4 set the electromagnetic coupling is an assumption'",
                       "selected by inheritance (uses the fine-structure constant, whose indices 9 and 10 are an assumption; owner card 2027-01-01); "
                       "dependent row, not an independent test: (1/2) m_e alpha^2 with Form C alpha, so its error is "
                       "-2x the alpha^-1 error; inherits its hypothesis"),
    "coulomb_3h_3he_watson_fcc": ("Conditional", WATSON_FCC_LEAN, "class WatsonFccThomsonBlobCoulombClass",
                                  "zero-fit Borromean d_Bor = 8 G_q hbar c / m_p + q_0^{-2} annular blob & Watson-FCC Green's function; "
                                  "conditional on WatsonFccThomsonBlobCoulombClass"),
    # PR #10883 reworked as Conditional (owner card 2026-12-07 "Rework it as Conditional"): never Derived.
    "coulomb_3h_3he_fcc_poisson": ("Conditional", FCC_POISSON_LEAN, "class FccDiscretePoissonCoulombClass",
                                   "zero-fit, no blob: one nearest-neighbour pair on the FCC grid at spacing (3/2) lambda_bar_pi (N47), "
                                   "lattice Green function s (G(0) - 1) with Watson's origin value; "
                                   "conditional on FccDiscretePoissonCoulombClass"),
    # 2026-12-31 (W12 #22175): closed-form A_61, B_62, B_40 identities & Euler-gamma cancellation discharged;
    # pointwise RealStateCutIdentity reduced to single scalar moment leaf RealStateCutMomentLeaf.
    "h_lamb_all_orders": ("Conditional", CLUSTER2BC_LEAN, "theorem lamb_higher_order_closed_form_identities",
                          "derived chain plus recoil, (Z alpha)^6 self-energy and vacuum polarisation, two-loop "
                          "and finite size (model r_E^p); closed-form A_{61}, B_{62}, B_{40} identities and exact Euler-gamma "
                          "cancellation are unconditionally discharged in Cluster2BCQEDKashaevAndStructuralDischargeBridge, "
                          "isolating the minimal continuum leaf LambHigherOrderContinuumQEDLeaf (and TabulatedLambCoefficients)"),
    "h_lamb_derived_chain": ("Conditional", CLUSTER2BC_LEAN, "theorem lamb_real_state_cut_moment_reduction",
                             "leading-order Bethe term plus alpha(Z alpha)^5 vacuum-polarisation 5 pi/48 and self-energy "
                             "(139/32 - 2 ln 2) pi; pointwise cut identity is reduced strictly to ONE scalar integral leaf "
                             "RealStateCutMomentLeaf (K = K_lit, verified to 2.5e-22) in Cluster2BCQEDKashaevAndStructuralDischargeBridge"),
    # 2026-12-07 owner card 13:37Z ("Coulomb only, show binding cost", issue #12889): production
    # Coulomb is the FCC site sum for A >= 5 and the 0s q-Hankel ball at c = q0^2 for A <= 4.
    "mirror_coulomb": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombSiteSum.lean",
                       "class SitePackedCharge",
                       "production Coulomb (owner card 2026-12-07): A >= 5 conditional on SitePackedCharge "
                       "(d = (3/2) lambda_pi not derived, range lambda_pi/2; no instance); A = 3 conditional on "
                       "CellFibreSteps (c = q0^2)"),
    # 2026-12-03 owner (thread: "wire up to accuracy.md"): c = q0^2, two meridian steps of the
    # unknot inside the exceptional divisor (holonomy q per step is the corpus fact; the step
    # count two is the conjecture). Non-blind: a comparison had pointed at c ~ q0^2.07. Issue #11005.
    # 2026-12-17 audit: Conditional -> Selected. The block itself says the value is a choice and not blind.
    "mirror_coulomb_cell_q0sq": ("Selected", "folio/meqou-empirics/observations/coulomb-cell-fibre-steps.md",
                                 "it is not blind",
                                 "selected: stated as conditional on CellFibreSteps (unknot = two meridian steps in the exceptional divisor; no instance); "
                                 "step holonomy q proved, step count two assumed; c = q0^2 not blind"),
    # 2026-12-05 owner tap ("Wire as Conditional row", PR #11819): charge on the FCC sites, pair sum
    # with no self-term, spacing d = (3/2) lambda_pi and range lambda_pi/2. Spacing and placement are
    # the hypothesis (bean qou-mbfv); preregistered, S1 and S4 failed.
    "mirror_coulomb_site_sum": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombSiteSum.lean",
                                "class SitePackedCharge",
                                "conditional on SitePackedCharge (site-packed charge, d = (3/2) lambda_pi, range lambda_pi/2; "
                                "no instance); pair count Z(Z-1) proved, spacing and placement assumed"),
    # 2026-12-07 owner card ("Record + one-density column", 02:12Z): Coulomb, shell term and Pauli ladder
    # all read one density (FCC core folded with the strand-pair Yukawa); comparison column, production
    # unchanged. Issue #12686; audit docs/audits/2026-12-07-one-density-three-radii.md.
    "binding_one_density": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/OneDensityThreeReadings.lean",
                            "class OneDensity",
                            "conditional on OneDensity (one density per nucleus: FCC core c_fcc folded with the Yukawa range "
                            "lambda_pi/2, read by Coulomb, shell term and ladder; no instance) and on the production strong part; "
                            "units scaling proved, density assumed"),
    # 2026-12-07 owner card ("Both, as Conditional rows", 06:46:55Z): the octahedral cell term on the
    # one-density base; production unchanged. Issue #12738; audit docs/audits/2026-12-07-octahedral-cells-extensive-term.md.
    "binding_one_density_octahedral": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/OctahedralCellTerm.lean",
                                       "class OctahedralCellTerm",
                                       "conditional on OctahedralCellTerm (every complete FCC octahedron carries b rho^4 times its capped "
                                       "vertex weight; no instance) and on the one-density row's classes; weight from the per-vertex rho "
                                       "pattern, not derived"),
    # 2026-12-07 owner card ("Add TF as a second row", 07:13:23Z): the same row with TF edges.
    "binding_one_density_octahedral_tf": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/EdgeLinkClosureShare.lean",
                                          "class EdgeShareLogAffineInClosure",
                                          "conditional on EdgeShareLogAffineInClosure (edge share log-affine in the closed-dihedral "
                                          "fraction between z_D and 1/2; no instance), on OctahedralCellTerm and on the one-density "
                                          "row's classes; endpoints from the corpus, the interpolation is not derived"),
    # 2026-12-07 owner card ("Do all of these, row first", 15:41:41Z): the TF row minus the derived Pauli
    # ladder; production unchanged. Issue #12900, PR #12901; audit docs/audits/2026-12-07-strong-light-pauli.md.
    "binding_one_density_octahedral_tf_ladder": ("Conditional", PAULI_LEAN, "class FermiSpacing",
                                                 "conditional on FermiSpacing (Pauli-ladder spacing at the FCC core density, "
                                                 "Yukawa-folded; no instance) and on the TF row's classes; ladder energy proved, "
                                                 "spacing assumed"),
    "mirror_coulomb_watson_fcc": ("Conditional", WATSON_FCC_LEAN, "class WatsonFccThomsonBlobCoulombClass",
                                  "zero-parameter Thomson electrostatic ground-state minimization on Lambda_FCC with Watson Green's function "
                                  "& q_0^{-2} annular blob across A=3..39; conditional on WatsonFccThomsonBlobCoulombClass"),
    # 2026-12-31 (W12 #22170): exhaustive Category 3 molecular classification in
    # VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge (2 Derived + 5 Conditional = 7 Classified,
    # 0 Unclassified, 0 Selected; zero empirical E_OH).
    "vsepr_ch4": ("Derived", VSEPR_CLOSURE_LEAN, "theorem ch4_tetrahedral_angle_from_vector_sum",
                  "Tier-1 T_d vector sum 4 + 12 cos(theta) = 0 gives theta(CH4) = arccos(-1/3) = 109.4712 deg (0.000% error, zero hypotheses)"),
    "vsepr_co2": ("Derived", VSEPR_CLOSURE_LEAN, "theorem co2_linear_angle_from_vector_sum",
                  "Tier-1 D_{inf h} vector sum 2 + 2 cos(theta) = 0 gives theta(CO2) = 180.0000 deg (0.000% error, zero hypotheses)"),
    "vsepr": ("Conditional", VSEPR_CLOSURE_LEAN, "theorem vsepr_h2s_lvap_category3_closure",
              "Row-2 heteroleptic hydrides (NH3 106.6533 deg -0.016%, H2O 104.4370 deg -0.039%, C2H4 116.6126 deg +0.011%) "
              "from K_4/K_3 Coulson-Bent rehybridization (0 fitted parameters, selected = none); conditional on Row3CoreValenceOrthogonalityPremise"),
    "theta_h2s": ("Conditional", VSEPR_CLOSURE_LEAN, "theorem radial_node_count_and_inner_p_shell_dichotomy",
                  "UPGRADED Selected -> Conditional (VSEPRClassificationH2SOrthogonalityAndZeroFitLVapBridge): uniform Row n = 2..5 core-valence Koszul Schur l = 1 screening law "
                  "kappa_p(n) = (n - 2)[3]_{q_0} retires the per-molecule 90 deg selection and yields theta(H2S) = 92.4122 deg (+0.328%, "
                  "6.98x error reduction vs legacy -2.29%), with proved ordering 90 < theta(H2Se) < theta(H2S) < theta(PH3); "
                  "conditional on the premise named in rem:core-valence-koszul-hybridization-and-bond-angles-comparison (Row3CoreValenceOrthogonalityPremise)"),
    "lvap_h2o_zerofit": ("Selected", RULINGS, "One sentence: 'That the two torus knots of genus 4 set the electromagnetic coupling is an assumption'",
                         "selected by inheritance (uses the fine-structure constant, whose indices 9 and 10 are an assumption; owner card 2027-01-01); "
                         "100% zero-fit water enthalpy of vaporization from (m_e, alpha_QOU(q_0), q_0) via H_3(q_0) Wedderburn E_{cov,0}, "
                         "Pauling-Coulson-Bent hybridization, AX2E2 lone-pair weight, and K_4 Koszul cooperativity: "
                         "L_vap(H2O) = 40.4791 kJ/mol (-0.438% pure QOU; 40.5409 kJ/mol -0.286% Clementi-Raimondi cross-check; "
                         "0 empirical E_OH); conditional on conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis and ZeroFitWaterLVapPremise"),
    # Table 3.4a
    "beta_tm_rows": ("Conditional", FCC_GT_LEAN, "class BetaTransferMatrixPerQuarkScaleClass",
                     "bare monotone transfer-matrix skein shift |log_q(P_dau/P_par)| hbar_q m_e/3 with zero fitted parameter; "
                     "LogFormUniqueness forces the c log form and leaves c free, so these six rows are conditional on the "
                     "step scale 3 c = (1 - q^-1) m_e, one step per crossing of the electron word (BetaTransferMatrixPerQuarkScaleClass, no instance)"),
    # Table 3.4a, six composite emitters: the scored ground-state Q (owner card 2026-12-21,
    # "Score the binding-difference route"); the skein rows above stay as the labelled baseline.
    "beta_3d_sylvester_rows": ("Conditional", COMPOSITE_BETA_LEAN, "class CompositeBetaShapeAndBenchmarkClass",
                               "3D binding difference Q = Q_n + dB_sym + dB_pair + dB_shell - dE_C (rank-2 Fermi-hop "
                               "Sylvester symmetry step, Wigner SU(4) pairing, discrete-Poisson Wigner-Seitz Watson-FCC "
                               "Coulomb), zero fitted parameter, scored against AME2020 ground-to-ground Q; conditional on "
                               "def:composite-beta-fns-and-3d-benchmark-qbeta"),
    "q_beta_free_neutron": ("Conditional", PER_OBS, "qbeta_conditional_t3_split",
                            "calibration cross-check (rem:calibration-inputs); T^3 weight-trace split on V^3, per-state normalisation "
                            "([2]^3/3, owner 2026-12-05); conditional on C1-C3"),
    "q_beta_borromean_quadrupole": ("Conditional", BORROMEAN_QUAD_LEAN, "class BorromeanDiquarkQuadrupoleSplitClass",
                                    "conditional on BorromeanDiquarkQuadrupoleSplitClass: free-neutron beta-decay Q-value "
                                    "Delta m_np - m_e = q_0^(-1/2) R_Bor^(4)(q_0) m_p - m_e = 0.790397 MeV (+1.0307% vs CODATA 2022, "
                                    "zero free parameters; instantiates NucleonSplitScale conditionally at Lambda = m_p, cutting -2.204% by 2.14x)"),
    "q_beta_nine_strand": ("Conditional", "computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json",
                           "C9-Lambda",
                           "9-strand KMS release 2 Lambda ln q0; conditional on C9-F, C9-H and C9-Lambda (scale 8G m_e); "
                           "QOU/Nuclear/NineStrandConditionalDischarge.lean reduces C9-F/C9-H to postulates, does not discharge them; scored beside the T^3 split (owner 2026-12-02)"),
    "q_beta_nine_strand_weyl_sinh": ("Selected", "computations/probes/np_qbeta_strangle/near_hit_redteam/findings.md",
                                     "Selected, not Conditional",
                                     "9-strand KMS release 2 (8 G_q^sinh m_e) ln q0; the scale Lambda = 8G m_e was chosen among corpus scales "
                                     "(this row = the 8G backup x 1.000206) (red team 2026-12-04, look-elsewhere 1.0-2.3 %; owner card 2026-12-04 'Yes, all four fixes'); "
                                     "the sinh normaliser s - 1/s rests on one named premise, the Jackson grid weight is the pivotal weight of a letter of V "
                                     "(size from the crossing and W0, sign from W2; QOU.Audit.SelectedChoiceCuts, owner card 2027-01-01 'Named premise on the row'); "
                                     "the Borromean octahedral state sum reads the grid step as q^(+-2), the ratio of V's two pivotal weights, not q^(+-1) (probe 2027-01-01, thm:borromean-n-dim-jones; owner card 2027-01-01 'Both: fix the page and add the note'); "
                                     "also conditional on C9-F, C9-H and the restated carrier WeylBalancedHermitianScale"),
    # 2026-12-17 audit: Conditional -> Selected. The row subtracts a Coulomb split from the Weyl-sinh
    # free-neutron value, which is the Selected row above (one selected ingredient, owner rule 2026-12-10).
    "q_beta_tritium_15_strand": ("Selected", "computations/probes/np_qbeta_strangle/near_hit_redteam/findings.md",
                                 "Selected, not Conditional",
                                 "selected by inheritance from the Weyl-sinh free-neutron row; 15-strand K_3 mirror-doublet reduction Q_beta(3H) = Q_beta(n) - Delta E_Coul(3He - 3H) "
                                 "(Delta B_{strong+Tellegen} = 0 proved in fifteen_strand_tritium_qbeta_reduction); conditional on "
                                 "the selected Weyl-balanced scale and the readout identification behind StrongChargeSymmetryK3 (chi_pp = chi_nn, proved for pair readouts, owner card 2026-12-13); scored on every Coulomb energy the model computes, never on the measured mirror split, owner card 2026-12-04"),
    "v_weak": ("Conditional", EW_LEAN, "ElectroweakVevFixedPointClass",
               "conditional on ElectroweakVevFixedPointClass"),
    # Owner card 2026-12-18 15:49:59Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMFkdFeDykJdmCo2PLX7YhGb), option
    # "Promote, record t28 negative": the kappa-hat row is Conditional on three named premises.
    "sin2_thetaw_msbar_kappa_hat": ("Conditional", WZ_FIBRE_LEAN, "class WZCarrierFibreSurfaceMass",
                                    "MS-bar s-hat^2(M_Z) = 1 - c^2_OS (1 - Delta rho-hat) (DGG 2015 full SM) from QOU's on-shell "
                                    "M_W/M_Z = (P_3/P_2)([2]_q/2)^2; conditional on WZCarrierFibreSurfaceMass "
                                    "(CarrierMassOnFibreSurface, StepFromHeckeTrace, MassLinear) and the torus-link triplet; "
                                    "external Delta alpha_had^(5); a corollary of s^2_OS"),
    "g_a_zero": ("Conditional", WEAK_KMS_LEAN, "WeakAxialAndCabibboCayleyClass",
                 "reflection-depleted axial coupling g_A^(0)(q_0) = (5/3)([3]_{q_0}/[2]_{q_0}^2); no fitted parameter; "
                 "identification: the class field only defines g_A^(0) as this expression, so a trivial instance exists; "
                 "the factor 5/3 is cited [owner card 2026-12-13, flavour thread, PR 14089 audit]; the row label follows the ident: rule of 2026-12-15 and moves to Identification once these fields are an ident: block of their own, separate from the coefficient-4 choice in def:weak-axial-cabibbo-cayley that v_ud_cayley shares"),
    "g_a_shared_g": ("Conditional", "folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonMagneticMoment.lean",
                     "class SharedGWithinLargeNcBand",
                     "g_A = G(q_0) d with the magnetic row's G = 3 - 4/[3]_{q_0} and d = [3]/[2]^2; no fitted parameter, "
                     "conditional on SharedGWithinLargeNcBand (no instance): the two G's agree within the large-N_c relative band 1/N_c^2"),
    "mu_p_mu_n": ("Conditional", CLUSTER2BC_LEAN, "theorem mu_p_mu_n_onebody_q_deformed_and_miyazawa_bypass",
                  "algebraic one-body q-CG suppression (2 mu_p < -3 mu_n for q > 1) and exact G-parity two-pion Miyazawa exchange "
                  "bypass preserving mu_p + mu_n and g_A = G d proved in Cluster2BCQEDKashaevAndStructuralDischargeBridge; "
                  "formal zero-global-instance carrier NucleonMagneticCurrentLeaf states the hadronic magnetic current identification"),
    "v_ud_cayley": ("Conditional", WEAK_KMS_LEAN, "WeakAxialAndCabibboCayleyClass",
                    "unitary Cayley Cabibbo weight |V_ud(q_0)| = (1 + 4 P_q^coll)^{-1/2} with exact |V_ud|^2 + |V_us|^2 = 1; "
                    "no fitted parameter; the class fields cabibbo_ud_cayley, cabibbo_us_cayley are identifications "
                    "(they define V_ud, V_us as Cayley expressions), but the coefficient 4 in the Cayley form is a named "
                    "choice, so the row stays conditional on it; misses the data by +17.2 sigma [PR 14089 audit]"),
    "gamma_p_kms": ("Conditional", CLUSTER2BC_LEAN, "theorem baryon_superselection_full_discharge_and_gamma_p_zero",
                    "FULL ALGEBRAIC DISCHARGE in Cluster2BCQEDKashaevAndStructuralDischargeBridge: constructs all three "
                    "BaryonNumberModSuperselection fields for arbitrary N_g >= 2 (N_g = 3 corollary) from 't Hooft sphaleron "
                    "Delta B in N_g Z, m_p < m_n, and binding bound, proving exact Gamma_p = 0 via Pusz-Woronowicz KMS passivity; "
                    "minimal QFT leaf ProtonNoDeltaB1OperatorLeaf isolates absence of sub-Planckian Delta B = 1 leptoquark operators"),
    "tau_n_bare": ("Conditional", WEAK_KMS_LEAN, "NeutronLifetimeWeakBridgeClass",
                   "free-neutron lifetime tau_n^bare from Bring-Schwinger G_F, g_A^(0)(q_0), |V_ud(q_0)|, and bare "
                   "phase space f_0(W_0); conditional on ElectroweakVevFixedPointClassP, WeakAxialAndCabibboCayleyClass, "
                   "and NeutronLifetimeWeakBridgeClass"),
    "tau_n_coulomb": ("Conditional", WEAK_KMS_LEAN, "NeutronLifetimeWeakBridgeClass",
                      "free-neutron lifetime tau_n^{f_C} with Behrens-Buhring Dirac Coulomb phase space f_C = 1.6887; "
                      "conditional on ElectroweakVevFixedPointClassP, WeakAxialAndCabibboCayleyClass, and "
                      "NeutronLifetimeWeakBridgeClass"),
    "tau_n_inner_sym3": ("Conditional", INNER_BOX_LEAN, "class InnerGammaWRadiativeBoxAndAtomicShiftClass",
                    "free-neutron lifetime with the outer correction and the inner gamma-W box Delta_R^V(q0) from Sirlin's formula evaluated on model inputs (model alpha, Bring-Schwinger M_Z, m_A = m_p + 2 m_pi, 3Y = 6Qbar = 1, A_g = 0) and the elastic photon factor delta_RC^lambda on g_A, 5/3 axial arm; the premises 3Y = 1 (quark hypercharge is open in the corpus), A_g = 0 and m_A are assumptions; no arm is selected; the pion-induced part of delta_RC^lambda is not carried, and the literature band (1.4-2.6 %) moves this row by -1.8 to -3.7 % (docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md); conditional on InnerGammaWRadiativeBoxAndAtomicShiftClass (no instance) and the tau_n^{f_C} classes"),
    "tau_n_inner_sharedg": ("Conditional", INNER_BOX_LEAN, "class InnerGammaWRadiativeBoxAndAtomicShiftClass",
                    "free-neutron lifetime with the outer correction and the inner gamma-W box Delta_R^V(q0) from Sirlin's formula evaluated on model inputs (model alpha, Bring-Schwinger M_Z, m_A = m_p + 2 m_pi, 3Y = 6Qbar = 1, A_g = 0) and the elastic photon factor delta_RC^lambda on g_A, shared-G axial arm, which carries the unclosed G tension with mu_p/mu_n; the premises 3Y = 1 (quark hypercharge is open in the corpus), A_g = 0 and m_A are assumptions; no arm is selected; the pion-induced part of delta_RC^lambda is not carried, and the literature band (1.4-2.6 %) moves this row by -1.8 to -3.7 % (docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md); conditional on InnerGammaWRadiativeBoxAndAtomicShiftClass (no instance) and the tau_n^{f_C} classes"),
    "tau_n_outer": ("Conditional", OUTER_RC_LEAN, "class OuterRadiativeDressingClass",
                    "free-neutron lifetime tau_n^{f_C} divided by (1 + delta_out), delta_out = (alpha/2pi) gbar the "
                    "spectrum average of Sirlin's outer function with the model alpha and recoil endpoint (owner card "
                    "2026-12-04); the inner correction Delta_R^V and delta_RC^lambda are not included; conditional on "
                    "OuterRadiativeDressingClass (no instance) and the tau_n^{f_C} classes"),
    "ft_00_superallowed": ("Conditional", FCC_GT_LEAN, "class FccGamowTellerSelectionClass",
                           "superallowed 0+ -> 0+ comparative half-life Ft = K_beta / (2 |V_ud(q_0)|^2) with |M_F|^2 = 2, "
                           "|M_GT|^2 = 0 (3113.46 s vs Hardy-Towner 3072.27 +/- 0.72 s, +1.34%); zero fitted parameter, "
                           "conditional on ElectroweakVevFixedPointClassP, WeakAxialAndCabibboCayleyClass, and "
                           "FccGamowTellerSelectionClass (inner radiative correction Delta_R^V not included)"),
    "t_half_3h_mirror": ("Conditional", FCC_GT_LEAN, "class FccGamowTellerSelectionClass",
                         "triton K_3 mirror-doublet half-life t_{1/2}(3H -> 3He) with proved 64-state Slater matrix elements "
                         "|M_F|^2 = 1, |M_GT|^2 = 3 (B_eff = 1 + 3 g_A^(0)(q_0)^2 = 5.72134) and Dirac-Coulomb phase space at "
                         "measured AME2020 endpoint (3.7712e8 s vs 3.8878e8 s, -3.00%); conditional on "
                         "ElectroweakVevFixedPointClassP, WeakAxialAndCabibboCayleyClass, and FccGamowTellerSelectionClass"),
    "t_half_137cs_1u": ("Conditional", FCC_GT_LEAN, "class FccGamowTellerSelectionClass",
                        "first-forbidden unique 137Cs -> 137Ba*(11/2-) half-life (Delta n_osc = 1, 1h_{11/2} -> 1g_{7/2}, "
                        "proved Mayer-Jensen S_MJ = 1/96, Behrens-Buhring 1u shape factor at ENSDF endpoint: 2.0782e9 s vs "
                        "9.490e8 s, +118.99%); conditional on ElectroweakVevFixedPointClassP, WeakAxialAndCabibboCayleyClass, "
                        "and FccGamowTellerSelectionClass"),
    # Section 3.7 (Collision Landscapes, Fusion Topology & Quantum-Network Predictions)
    "bbn_mass5_gap": ("Conditional", COLLISION_NET, "tait_a5_excess == 0",
                      "proper 3-edge-colouring bond cap gives n_Tait(5) = n_Tait(4) + n_Tait(1) (0 excess bonds), "
                      "predicting unbound 5He and 5Li with zero parameters; the bound n_bonds <= nTait = min(C(A,2), 3 floor(A/2)) is proved from the port identification (ToricConicOpt.TaitCapBound.card_le_nTait, PR 14165); conditional only on the saturation choice (the ground state attains the cap; attainment proved for A = 4, 5, 6, 8, 12) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "bbn_mass8_gap": ("Conditional", COLLISION_NET, "tait_a8_excess == 0",
                      "proper 3-edge-colouring bond cap gives n_Tait(8) = 2 n_Tait(4) (0 excess bonds), "
                      "predicting unbound 8Be threshold before repulsive Coulomb shift; the bound n_bonds <= nTait = min(C(A,2), 3 floor(A/2)) is proved from the port identification (ToricConicOpt.TaitCapBound.card_le_nTait, PR 14165); conditional only on the saturation choice (the ground state attains the cap; attainment proved for A = 4, 5, 6, 8, 12) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "fusion_li6_sign": ("Conditional", COLLISION_NET, "tait_a6_excess == 2",
                        "sign/topological excess (+2 bonds over 4He + d) derived; MeV bond-energy unit open; the bound n_bonds <= nTait = min(C(A,2), 3 floor(A/2)) is proved from the port identification (ToricConicOpt.TaitCapBound.card_le_nTait, PR 14165); conditional only on the saturation choice (the ground state attains the cap; attainment proved for A = 4, 5, 6, 8, 12) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "fusion_12rxn_signs": ("Conditional", COLLISION_NET, "n_tait_exo_match == 9",
                           "9/12 exothermic signs derived from parameter-free T3 bond count (0 false positives, "
                           "3 saturated-graph Q=0 ties requiring per-channel bond splitting); the bound n_bonds <= nTait = min(C(A,2), 3 floor(A/2)) is proved from the port identification (ToricConicOpt.TaitCapBound.card_le_nTait, PR 14165); conditional only on the saturation choice (the ground state attains the cap; attainment proved for A = 4, 5, 6, 8, 12) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "dd_mirror_split_fcc": ("Conditional", COLLISION_NET, "dq_dd_qou_fcc_mev",
                            "positive mirror sign Q(d+d->t+p) > Q(d+d->3He+n) and 2:1 ratio with 3He+3He vs t+t "
                            "derived; MeV magnitude evaluated conditionally on uniform-sphere r_0^{FCC} geometry"),
    "dd_mirror_split_watson_fcc": ("Conditional", WATSON_FCC_LEAN, "class WatsonFccThomsonBlobCoulombClass",
                                   "positive mirror sign Q(d+d->t+p) > Q(d+d->3He+n) and 2:1 ratio derived; MeV magnitude "
                                   "evaluated conditionally on WatsonFccThomsonBlobCoulombClass (d_Bor = 8 G_q hbar c / m_p + q_0^{-2} blob)"),
    "nn_scatt_sign_dichotomy": ("Conditional", COLLISION_NET, "nn_scattering_length_dichotomy",
                                "opposite signs a_t > 0 (confined bridge-rewrite bound state) vs a_s < 0 "
                                "(Pauli-blocked sub-saddle virtual state) derived; fm scale open; conditional: a_t > 0 is assumed (Category6Cal3PionScaleMap.lean:144) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "nn_1s0_rebound_sign": ("Conditional", CUSHION_LEAN, "theorem resolvent_convex",
                            "grazing attraction U'_eff(0) < 0 to hard-core repulsion F_rebound(y) > 0 sign flip "
                            "derived from resolvent_convex; laboratory MeV crossover open; conditional: rests on the ansatz choice in ElectricalCollisionSaddle (lines 730, 747); resolvent_convex does not state the sign flip [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "high_energy_folding_rebound": ("Conditional", FOLDING_REBOUND_LEAN, "theorem qTetrahedron_hinge_yekutieli_stokes",
                                    "q-tetrahedron hinge-fold non-abelian Yekutieli Stokes energy "
                                    "DeltaE_hinge(q) = 128(q - q^-1)^2/(q + q^-1)^4, directional stiffening "
                                    "(S_perp = 3/2, S_wing = 4/3, S_par = 1), and two-stage fold-then-rebound "
                                    "dichotomy e_fold^2 = 1 - DeltaE_fold/E_cm derived; MeV fold unit open; conditional on the folding choices in ElectricalFoldingRebound.lean (line 1061) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "proton_polarizability_signs": ("Conditional", COLLISION_NET, "proton_polarizabilities",
                                    "positivity of inward graph electric compliance -R'(0) > 0 and Tellegen gyrator "
                                    "inductance L_eff = gamma(q_0)^2 C > 0 derived; fm^3 spatial scale open; conditional on hypotheses in Category6Cal3PionScaleMap.lean:226 [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "be8_wkb_width": ("Conditional", COLLISION_NET, "be8_quasibound_resonance_width",
                      "zero-parameter Gamow-Gurney-Condon WKB width from Form-B alpha_EM(q_0) and r_0^{FCC} "
                      "conditional on measured Q_alpha^{AME} input and S_{alpha alpha} = 1"),
    "network_cycle_rank_jump": ("Conditional", CUSHION_LEAN, "theorem cushion_oneport_nogo",
                                "passive Kirchhoff concavity ceiling (<=2, <=3) and non-abelian TL cycle-rank "
                                "amplification [2]_q^3 > 8 derived; exact 12-strand K_4 weight-state ratio open; conditional: the passive no-go cushion_oneport_nogo is proved; the TL cycle-rank amplification is not [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "deconfinement_thresholds": ("Conditional", COLLISION_NET, "q_N_nucleon_deconfinement_exact",
                                 "single-nucleon Reading-3 deconfinement edge q_N (h^2 = sqrt(3)-1), golden QGP "
                                 "degeneration q_gold = phi^{-2}, and universal electron chi_(2,1)(Delta_3)=0 "
                                 "derived; q_D < q_N proved from h^2 = x and x_D < x_N (QOU.Observations.DeconfinementRootOrderFromHSq, PR 14165); thermal q_eff(T) thermometer scale open; conditional only on the comparison q_0 < q_D (hypothesis in Category6Cal3PionScaleMap.lean) [relabelled from Derived 2026-12-13, owner card; audit docs/audits/2026-12-13-derived-vs-conditional-audit.md]"),
    "ew_cartan_sin2tw_boundary": ("Conditional", CLUSTER2BC_LEAN, "theorem ew_cartan_sin2tw_boundary_full_discharge",
                                  "FULL ALGEBRAIC DISCHARGE in Cluster2BCQEDKashaevAndStructuralDischargeBridge: "
                                  "15-state trace Tr(Y^2) = 120 y_Q^2, exact sin^2(theta_W)(M_U) = 3/8 and GUT normalization "
                                  "k_Y = 5/3 from 6 y_Q = 1 (N46), and 5D A_4* Cartan trace lock 8*(1/2) = 3*(4/3) are proved "
                                  "unconditionally; formal zero-global-instance leaf ElectroweakUnificationScaleLeaf states the "
                                  "boundary identification alpha_1(M_U) = alpha_2(M_U) defining M_U"),
}


# Owner card 2027-01-01 16:52:05Z ("Yes, all five, one PR each", bean qou-tcnr): conj:decay-energy-scale
# posited its scale, so under the one-rule ruling of 2027-01-01 it is the definition
# def:decay-energy-scale, and the rows that rest on it are Selected (rule of 2026-12-10: one selected
# ingredient makes the estimate selected). No number moved.
for _rid in ("q_beta_free_neutron", "m_n", "delta_m_np"):
    _old = ROWS[_rid]
    assert _old[0] == "Conditional", (_rid, _old[0])
    ROWS[_rid] = ("Selected", RULINGS, "Fifth of the five one-rule PRs",
                  "rests on the chosen nucleon mass-split scale def:decay-energy-scale (owner card 2027-01-01; "
                  "also on def:weak-amplitude-weight-trace and def:bridge-a-factorizable-action); before that: "
                  + _old[3])

# Conditional row -> the paper conjectures it rests on (owner, 2026-12-04: "condtional needs
# conjecture in a paper and llinked in things like accuracy dashboard... conditonallity should be
# clear"). Each label must be a conj: block in the folio whose lean.ref names its class. A
# Conditional row with no entry, or with fewer conjectures than hypotheses (NOT_YET), is shown on
# the scorecard and dashboard as "no paper conjecture yet" for the missing part.
# Owner card 2026-12-14 "Add both, list them on the rows": def:bridge-a-factorizable-action on
# every row computed through the Hecke/Markov tower (audit 2026-12-07-bridge-a-one-postulate.md §6,
# Tier 1); def:weak-amplitude-weight-trace on the neutron rows.
CONJECTURES: dict[str, list[str]] = {
    "binding_pauli_ladder": ["conj:three-strand-port-cap", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    # binding_one_cell_edge_share left this map on 2026-12-17 (Selected; it named conj:one-cell-edge-share-rule and the production conjectures)
    # binding_turnback_bulk_share left this map on 2026-12-17 (Selected); it named: ["conj:closed-edge-carries-turnback", "conj:three-strand-port-cap", "conj:linear-spectral-measure"],
    "binding_light_full_bond_share": ["conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:strong-charge-symmetric"],
    "binding_projector_bond_share": ["conj:bond-share-is-projector-trace", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    "binding_two_ended_projector_share": ["conj:bond-energy-counts-both-ends", "conj:bond-share-is-projector-trace", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    "binding_quartet_cell_law_h": ["conj:quartet-cell-term", "conj:coulomb-radius-law-h", "conj:one-nuclear-density", "conj:bond-share-is-contact-count", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:folded-yukawa-shell-term", "def:bridge-a-factorizable-action"],
    "binding_quartet_loop_law_h": ["conj:quartet-bonds-close-loop", "def:closes-only-on-zero-weight", "conj:bond-energy-counts-both-ends", "conj:bond-share-is-projector-trace", "conj:coulomb-radius-law-h", "conj:one-nuclear-density", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:folded-yukawa-shell-term", "def:bridge-a-factorizable-action"],
    "binding_quartet_loop_law_l2": ["conj:quartet-bonds-close-loop", "def:closes-only-on-zero-weight", "conj:bond-energy-counts-both-ends", "conj:bond-share-is-projector-trace", "conj:coulomb-radius-law-l2", "conj:one-nuclear-density", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:folded-yukawa-shell-term", "def:bridge-a-factorizable-action"],
    "binding_quartet_cell_law_l2": ["conj:quartet-cell-term", "conj:coulomb-radius-law-l2", "conj:one-nuclear-density", "conj:bond-share-is-contact-count", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:folded-yukawa-shell-term", "def:bridge-a-factorizable-action"],
    "binding_pauli_ladder_edge_share": ["conj:edge-share-markov-power-uncapped", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    "q_beta_pauli_ladder": ["conj:three-strand-port-cap", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    "q_beta_pauli_pairing": ["conj:t1-interface-pairing", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    "rank_two_fermi_hop_qbeta": ["conj:annular-blob-coulomb-and-sylvester-decay", "conj:fcc-discrete-poisson-coulomb"],
    "sylvester_blob_qbeta_qalpha": ["conj:annular-blob-coulomb-and-sylvester-decay", "conj:watson-fcc-thomson-blob-coulomb"],
    "tetrahedral_3d_simplicial": ["conj:bond-share-is-contact-count", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:folded-yukawa-shell-term", "def:bridge-a-factorizable-action"],
    "nuclear_rest_mass_3d": ["conj:bond-share-is-contact-count", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:folded-yukawa-shell-term", "def:bridge-a-factorizable-action"],
    "binding_min_port_budget": ["conj:per-nucleon-port-budget", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    "kashaev_hbar_readout": ["conj:hbar-derivative-reading"],
    "binding_contact_budget": ["conj:bond-share-is-contact-count", "conj:strong-charge-symmetric", "conj:three-strand-port-cap", "conj:linear-spectral-measure", "def:bridge-a-factorizable-action"],
    # q_beta_free_neutron left this map on 2027-01-01 (Selected; def:decay-energy-scale); it named: ["conj:decay-energy-scale", "conj:weak-amplitude-weight-trace", "def:bridge-a-factorizable-action"]
    # m_n left this map on 2027-01-01 (Selected; def:decay-energy-scale); it named: ["conj:decay-energy-scale", "conj:weak-amplitude-weight-trace", "def:bridge-a-factorizable-action"]
    # delta_m_np left this map on 2027-01-01 (Selected; def:decay-energy-scale); it named: ["conj:decay-energy-scale", "conj:weak-amplitude-weight-trace", "def:bridge-a-factorizable-action"]
    # Owner tap 2026-12-04 ("Form C; Form B as its truncation"): Form B is Form C with c2 = 0
    # (formB_formC_exclusive), scored as Form C's one-loop truncation, not a separate conjecture.
    # Owner tap 2026-12-04 ("Relabel both"): the proton assembly is the q0 calibration; the muon
    # row tests the lepton relation.
    # m_mu left this map on 2027-01-01 (Selected); it named conj:muon-lepton-relation,
    # now def:muon-lepton-relation.
    # m_tau_over_m_e left this map on 2027-01-01 (Selected); it named conj:lepton-equipartition, now def:lepton-equipartition.
    "neutrino_seesaw_2loop_nh2": ["ident:bring-a4-seesaw-pmns-weinberg-lock"],
    # ckm_vub_vus_framed left this map on 2027-01-02 (Selected); it named conj:common-scale-skew-cayley-ckm-texture.
    "theta_h2s": ["rem:core-valence-koszul-hybridization-and-bond-angles-comparison"],
    "delta_m_np_strong_type_b": ["ident:type-b-higgs-pole-split"],
    "m_n_borromean_quadrupole": ["ident:borromean-diquark-quadrupole-split"],
    "delta_m_np_borromean_quadrupole": ["ident:borromean-diquark-quadrupole-split"],
    "q_beta_borromean_quadrupole": ["ident:borromean-diquark-quadrupole-split"],
    "gamma_p_kms": ["conj:baryon-number-superselection"],
    "tau_n_inner_sym3": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                    "rem:neutron-lifetime-weak-bridge", "rem:neutron-outer-radiative-dressing",
                    "rem:inner-gamma-w-radiative-box-beta-shift"],
    "tau_n_inner_sharedg": ["ident:electroweak-vev-fixed-point", "prop:shared-g-within-large-nc-band",
                    "rem:neutron-lifetime-weak-bridge", "rem:neutron-outer-radiative-dressing",
                    "rem:inner-gamma-w-radiative-box-beta-shift"],
    "tau_n_outer": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                    "rem:neutron-lifetime-weak-bridge", "rem:neutron-outer-radiative-dressing"],
    "ruled_trace_2h": ["conj:ruled-trace-deuteron-bond", "def:bridge-a-factorizable-action"],
    "deuteron_counit_skein": ["conj:deuteron-counit-skein-binding", "def:bridge-a-factorizable-action"],
    "dd_mirror_split_fcc": ["conj:uniform-sphere-fcc-charge"],
    "be8_wkb_width": ["conj:uniform-sphere-fcc-charge", "conj:alpha-preformation-unity"],
    # mirror_coulomb_cell_q0sq left this map on 2026-12-17 (Selected); it named: ["conj:coulomb-cell-fibre-steps"],
    "mirror_coulomb": ["conj:site-packed-charge", "conj:coulomb-cell-fibre-steps"],
    "coulomb_3h_3he_watson_fcc": ["conj:watson-fcc-thomson-blob-coulomb"],
    "coulomb_3h_3he_fcc_poisson": ["conj:fcc-discrete-poisson-coulomb"],
    "h_lamb_derived_chain": ["conj:lamb-self-energy-real-state"],
    "h_lamb_all_orders": ["conj:lamb-self-energy-real-state"],
    "mirror_coulomb_site_sum": ["conj:site-packed-charge"],
    "binding_one_density": ["conj:one-nuclear-density", "conj:site-packed-charge", "def:bridge-a-factorizable-action"],
    "binding_one_density_octahedral": ["conj:one-nuclear-density", "conj:site-packed-charge", "def:bridge-a-factorizable-action"],
    "binding_one_density_octahedral_tf": ["conj:one-nuclear-density", "conj:site-packed-charge", "def:bridge-a-factorizable-action"],
    "binding_one_density_octahedral_tf_ladder": ["conj:one-nuclear-density", "conj:site-packed-charge", "def:bridge-a-factorizable-action"],
    "mirror_coulomb_watson_fcc": ["conj:watson-fcc-thomson-blob-coulomb"],
    "dd_mirror_split_watson_fcc": ["conj:watson-fcc-thomson-blob-coulomb"],
    # q_beta_nine_strand also rests on def:nine-strand-saddle-factorises (a choice since 2027-01-01, owner card
    # "Yes, the eight, one PR each"); the row is Selected, see _ONE_RULE_CHOICES_2027_01_01.
    "q_beta_nine_strand": ["rem:nine-strand-hopf-quantum",
                           "conj:nine-strand-electron-anchor"],
    # q_beta_tritium_15_strand left this map on 2026-12-17 (Selected; it named def:weyl-balanced-finite-qdilog-scale, conj:tritium-mirror-coulomb-closure)
    "v_weak": ["ident:electroweak-vev-fixed-point"],
    "sin2_thetaw_msbar_kappa_hat": ["def:wz-carrier-fibre-surface-mass", "ident:electroweak-higgs-torus-link-triplet"],
    "g_a_zero": ["def:weak-axial-cabibbo-cayley"],
    "v_ud_cayley": ["def:weak-axial-cabibbo-cayley"],
    # mu_p_mu_n left this map on 2026-12-23 (owner): it uses the undeformed operator, not def:shared-spin-isospin-element; see NOT_YET
    "g_a_shared_g": ["prop:shared-g-within-large-nc-band"],
    "tau_n_bare": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                   "rem:neutron-lifetime-weak-bridge"],
    "tau_n_coulomb": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                      "rem:neutron-lifetime-weak-bridge"],
    # beta_tm_rows left this map on 2027-01-01 (Selected; def:beta-transfer-matrix-per-quark-scale); it named: ["conj:beta-transfer-matrix-per-quark-scale"]
    "beta_3d_sylvester_rows": ["def:composite-beta-fns-and-3d-benchmark-qbeta"],
    "ft_00_superallowed": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                           "rem:fcc-gamow-teller-halflife-selection"],
    "t_half_3h_mirror": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                         "rem:fcc-gamow-teller-halflife-selection"],
    "t_half_137cs_1u": ["ident:electroweak-vev-fixed-point", "def:weak-axial-cabibbo-cayley",
                        "rem:fcc-gamow-teller-halflife-selection"],
}
# Hypotheses a row names that have no paper conjecture yet (shown as such, never hidden).
# Owner card 2027-01-01 18:23:13Z ("Yes, the eight, one PR each", bean qou-wk5c): the axial depletion and
# the Cayley channel assignment are choices, def:weak-axial-cabibbo-cayley, so every Conditional row that
# named it is Selected (rule of 2026-12-10). No number moved.
for _rid in [r for r, labs in list(CONJECTURES.items()) if "def:weak-axial-cabibbo-cayley" in labs]:
    _old = ROWS[_rid]
    assert _old[0] == "Conditional", (_rid, _old[0])
    _labs = CONJECTURES.pop(_rid)
    ROWS[_rid] = ("Selected", "folio/meqou-empirics/observations/weak-axial-cabibbo-cayley.md",
                  "This definition records a choice of the model",
                  "rests on the chosen axial and Cabibbo values def:weak-axial-cabibbo-cayley (owner card 2027-01-01)"
                  + "".join("; also " + l for l in _labs if l != "def:weak-axial-cabibbo-cayley")
                  + "; before that: " + _old[3])
# Owner card 2027-01-01 18:23:13Z ("Yes, the eight, one PR each", bean qou-78fk): the crossing
# energy 3c = hbar_q m_e is a choice, def:beta-transfer-matrix-per-quark-scale, so the rows that rest on
# it are Selected (rule of 2026-12-10). No number moved.
_old_tm = ROWS["beta_tm_rows"]
assert _old_tm[0] == "Conditional", _old_tm[0]
ROWS["beta_tm_rows"] = ("Selected", "folio/meqou-empirics/observations/beta-transfer-matrix-per-quark-scale.md",
                        "This definition records a choice of the model",
                        "rests on the chosen crossing energy def:beta-transfer-matrix-per-quark-scale (owner card "
                        "2027-01-01); before that: " + _old_tm[3])


NOT_YET: dict[str, str] = {
    "neutrino_seesaw_2loop_nh2": "minimal N_H = 2 vacuum-ratio leaf SeesawTwoLoopThresholdRGQuarantinePremise (zero global instances)",
    "mb_twostage_sweedler": "two-stage Sweedler doublet-rung leaf in FlavorAndKaonClosureQuarantinePremise (zero global instances)",
    "vsepr": "Row-2 Coulson-Bent core-valence leaf Row3CoreValenceOrthogonalityPremise (zero global instances)",
    "mu_p_mu_n": "formal Lean leaf NucleonMagneticCurrentLeaf (Cluster2BCQEDKashaevAndStructuralDischargeBridge; one-body q-CG + Miyazawa MEC bypass proved)",
    "binding_one_density_octahedral": "the reading that every complete FCC octahedron carries a cell weight b rho^4 (Lean class OctahedralCellTerm)",
    "binding_one_density_octahedral_tf_ladder": "the octahedral cell weight (OctahedralCellTerm) and the TF edge share (Lean class EdgeShareLogAffineInClosure)",
    "binding_one_density_octahedral_tf": "the octahedral cell weight (OctahedralCellTerm) and the TF edge share, log-affine in the closed-dihedral fraction (Lean class EdgeShareLogAffineInClosure)",
    # The weak-amplitude reading is def:weak-amplitude-weight-trace (owner card 2026-12-14).
    "rank_two_fermi_hop_qbeta": "continuum Fermi-gas Wigner-Seitz screening and the 3 w_tet surface-damped coupling reading (evaluated on the measured free-neutron Q_beta baseline)",
    # 2026-12-31 (W12 #22175): formal Lean zero-global-instance leaf carriers created for mu_p_mu_n and ew_cartan_sin2tw_boundary.
    "bbn_mass5_gap": "the saturation choice: the ground state attains the Tait cap nTait = min(C(A,2), 3 floor(A/2)) (the cap itself is proved, TaitCapBound.card_le_nTait)",
    "bbn_mass8_gap": "the saturation choice: the ground state attains the Tait cap nTait = min(C(A,2), 3 floor(A/2)) (the cap itself is proved, TaitCapBound.card_le_nTait)",
    "fusion_li6_sign": "the saturation choice: the ground state attains the Tait cap nTait = min(C(A,2), 3 floor(A/2)) (the cap itself is proved, TaitCapBound.card_le_nTait)",
    "fusion_12rxn_signs": "the saturation choice: the ground state attains the Tait cap nTait = min(C(A,2), 3 floor(A/2)) (the cap itself is proved, TaitCapBound.card_le_nTait)",
    "nn_scatt_sign_dichotomy": "the sign a_t > 0 (assumed in Category6Cal3PionScaleMap)",
    "nn_1s0_rebound_sign": "the collision-saddle ansatz (ElectricalCollisionSaddle)",
    "high_energy_folding_rebound": "the fold choices of ElectricalFoldingRebound",
    "proton_polarizability_signs": "the hypotheses of the Category-6 polarizability statement",
    "network_cycle_rank_jump": "the TL cycle-rank amplification step (the passive no-go is proved)",
    "deconfinement_thresholds": "the comparison q_0 < q_D (q_D < q_N is proved, DeconfinementRootOrderFromHSq)",
    "ew_cartan_sin2tw_boundary": "formal Lean leaf ElectroweakUnificationScaleLeaf (alpha_1(M_U) = alpha_2(M_U) defining M_U; sin^2(theta_W) = 3/8 & k_Y = 5/3 fully discharged)",
}

# Mass and binding conditionals inventory (owner, 2026-12-07 07:51Z: "update accuracy.md w' all
# conditionals"). Source: docs/audits/2026-12-07-mass-binding-conditionals-inventory.md (PR #12784),
# with the same day's results. Each item: (class or reading, where it lives, where it stands on
# 2026-12-07). Labels only: nothing here moves a number. Paths are under
# folio/quantum-observable-universe/lean/ unless they say otherwise.
INVENTORY: dict[str, tuple[str, str, str]] = {
    "A1": ("`ThreeStrandPortCap`: bond share cap3Strand d = min(1, 3/d)", "`QOU/Nuclear/ProductionBindingHypotheses.lean`",
           "PR #12800 (merged): derived from three placement premises, P1 one strand pair per bond, P2 saturation (min(3, d) pairs), "
           "P3 permutation invariance (premise class `SymmetricSaturatedStrandPlacement`, no instance). The production "
           "geometric-mean edge rule is not a joint occupancy when the end caps differ (`geomean_not_joint`)."),
    "A2": ("`LinearSpectralMeasure`: pair weight m_e·q·M₁(q⁻¹)·b₁", "`QOU/Nuclear/ProductionBindingHypotheses.lean`",
           "PR #12800 (merged): holds exactly when the per-strand weight is q⁻¹ (`linearSpectralMeasure_rayleigh_iff`); "
           "one first-order 𝒟 step derives it, one 𝒟² step refutes it. The 1/ħ_q³ pole is proved."),
    "A3": ("`BondShareIsContactCount`: share 1/2 at every contact", "`QOU/Nuclear/ContactDependentBudgetConjecture.lean`",
           "Open. The lone-edge share 1/2 (the Markov parameter at q = 1) is derived; the bulk share is not."),
    "A4": ("`ShellTerm` (with `CrossingStrandBondRangeHypothesis`, `RadialSpinOrbitReductionHypothesis`)",
           "`QOU/Nuclear/FoldedYukawaShellTerm.lean`, `QOU/MassTheory/FramingSpinOrbitDiracScale.lean`",
           "Open. Wired by owner card 2026-12-04 (\"Switch, as a Conditional row\"). As stated the class has a trivial "
           "instance; PR #12799 (merged) restates it with its data as parameters (owner card 2026-12-07 07:46Z)."),
    "A5": ("`EdgeShareLogAffineInClosure`: TF edge share, log-affine in the closed-dihedral fraction",
           "`QOU/Nuclear/EdgeLinkClosureShare.lean`",
           "Open. Its Conditional row (one density + octahedra + TF edges) merged in PR #12792."),
    "A6": ("`OctahedralCellTerm`: every complete octahedron carries b·ρ⁴ × its cap", "`QOU/Nuclear/OctahedralCellTerm.lean`",
           "Open. PR #12802 (merged): no-go, the face and tetrahedron pattern does not force b·ρ⁴ (per-vertex rule class "
           "`PerVertexKenyonFactor` gives ρ⁴, per-dimension `PerDimensionKenyonFactor` gives ρ²; no instances); "
           "under `ShellingProductWeight` (no instance) the octahedron is forced to b·ρ⁴."),
    "A7": ("`ClosedLinkShareIsFramedAndMirrorInvariant`: closed-link share is framed and mirror invariant",
           "`QOU/Nuclear/ClosedLinkMirrorShare.lean` (PR #12776)",
           "Open; the balanced case t·u = 1 is proved. An instance from the turnback trace E = q − g is on a branch, "
           "resting on the reading that the closed share is tr E (no PR yet)."),
    "A8": ("G5, isospin energy reads the bond tree: `TwistGroundState` (G5a, G5b), `SpinReadingPShellPair`",
           "`QOU/Nuclear/IsospinGroundBlock.lean`, `QOU/Nuclear/SpinReadingSWaveIsospin.lean`",
           "Open. Open PR #12786: the bond reading is exact at first order in every isospin sector and fails at full "
           "order (`sector_cut_defect`); G5 stays open (owner card 2026-12-07 07:34Z)."),
    "A9": ("`UqSU4CasimirOfFullTwist`: the U_q(su4) Casimir is pinned to the full-twist eigenvalue",
           "`QOU/Nuclear/UqSU4CasimirFromFullTwist.lean`",
           "Restated (owner card 2026-12-11, PR #13400): ⟨λ, λ+2ρ⟩ is proved to be the only instance, and the "
           "full-twist eigenvalue q^(2c(λ)) on every Hecke block is proved (`seminormalRep_gamma_pow`). "
           "Open: identifying the Hecke full twist with the U_q(gl₄) ribbon twist on V^⊗n is cited (Jimbo; Drinfeld), "
           "not proved. The old class `UqSU4CasimirOfYoungShape` (vacuous) is in fsh-guts."),
    "A10": ("`StrongChargeSymmetric`: strong part equal for mirror nuclei (the better-bound of the two placements)",
            "`QOU/Nuclear/MirrorPlacementSymmetry.lean`",
            "Charge symmetry is proved for weight-space readouts (`StrongChargeSymmetryFromWeightMirror.lean`); what remains "
            "is an identification (the strong part is a readout). The side of the placement is not a choice: since "
            "2027-01-01 production takes the better-bound of the two (`StrongPlacementMirror.lean`), "
            "which gives a nucleus and its mirror the same strong part."),
    "A11": ("`FermiSpacing`: Pauli-ladder spacing", "`QOU/Nuclear/PauliLadderFermiSpacing.lean`",
            "Open. PR #12799 (merged): 3A·d = 8ε from the 3D Weyl count (`FermiSpacingFromWeylCount.lean`); class "
            "restated with its data as parameters (it had a trivial instance)."),
    "A12": ("`PairBonus`: one like-pair bonus from the T = 1 interface", "`QOU/Nuclear/T1InterfacePairing.lean`",
            "Open. As stated it had a trivial instance; restated in PR #12799 (merged)."),
    "A13": ("`OneDensity`, `SitePackedCharge`: one density for Coulomb, shell and ladder; site spacing d = (3/2)λ̄_π",
            "`QOU/Nuclear/OneDensityThreeReadings.lean`, `QOU/Nuclear/CoulombSiteSum.lean`",
            "Open. PR #12799 (merged): the site sum's pair density has mean radius exactly 3a, so 2d = 3λ̄_π under the "
            "reading that the spacing is the mean; both classes restated (they had trivial instances)."),
    "A14": ("Edge-share alternatives: `EdgeShareIsMarkovPowerOfCellsUncapped`, `OneCellEdgeShareRule`, "
            "`PerNucleonPortBudget`",
            "`QOU/Transcendental/Nuclear/…Uncapped.lean`, `QOU/Core/OneCellEdgeShareRule.lean`, "
            "`QOU/Nuclear/NuclearBindingConjectures.lean`",
            "Open; settled together with A3 and A5."),
    "A15": ("Odd-odd N = Z sign (T → P label in the ladder)", "`docs/audits/2026-12-07-odd-odd-nz-sign.md`",
            "Open; derive the label from the isospin channel."),
    "A16": ("Symmetry term a_kin/(1+κA^(-1/3))·[D² + D(D+4)]/A, D = |N − Z| (production Q_β/Q_α and #13355 arms)",
            "`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`; `QOU/Nuclear/PauliKineticSymmetryShape.lean` (#13413)",
            "D² half derived: kinetic a_kin = ε_F/3 = 11.6732 MeV at r₀^FCC (#13387); Pauli filling gives pure D². "
            "D(D+4) = 4T(T+2) half: shape and coefficient Reading (virial), not derived (owner card 2026-12-11)."),
    "A17": ("`SitePackedCharge` in production: Coulomb for A ≥ 5 is the FCC site sum, spacing d = (3/2)λ̄_π, range λ̄_π/2 "
            "(A ≤ 4 keeps the 0s q-Hankel ball at c = q₀², `CellFibreSteps`)",
            "`QOU/Nuclear/CoulombSiteSum.lean`, `computations/coulomb_energy.py`",
            "Open: d not derived; owner card 2026-12-07, issue #12889."),
    "A18": ("`BondShareIsProjectorTrace`: a bond's share is tr P0 = 1/[2]^2, the trace of its j = 0 channel projector",
            "`QOU/Nuclear/ProjectorBondShare.lean`",
            "Open (Reading). Proved under it: partition of unity tr P0 + tr P1 = 1 and the port bound 4s <= 1 for every q (PR 15460)."),
    "A19": ("`BondEnergyCountsBothEnds`: a bond's share is the sum of its two ends' occupancies",
            "`QOU/Nuclear/TwoEndedProjectorShare.lean`",
            "Open (Reading). Proved under it: the P1 + P2 end budget 3 is the bond budget 6 (W6); with A18 the share 2/[2]^2 <= 1/2, equality only at q^2 = 1."),
    "A20": ("`QuartetCellTerm`: each complete spin-isospin quartet carries a cell energy of half its 6 bonds' pair energy, 2 w4 = (4 + 2 w_like) b_pair",
            "`QOU/Nuclear/QuartetK4Share.lean`",
            "Open (Reading, not blind). Proved: it cannot be a port share (w4_breaks_bulk_budget, quartet_reallocation_lt_w4); why the cell is exactly half the bond energy is not derived."),
    "A21": ("`CoulombRadiusLawH` / `CoulombRadiusLawL2`: the Coulomb radius coefficient runs from q0^2 (light) to c_fcc (heavy)",
            "`QOU/Nuclear/QuartetK4Share.lean`; `computations/probes/one_radius_law/`",
            "Open; choosing H or L2 for production changes the Coulomb cell and is not made here. Neither is wired into production."),
    "A22": ("`QuartetBondsCloseLoop`: inside a complete quartet a bond end sees the closed cup-cap e (tr e = 1/[2]), elsewhere P0 (tr P0 = 1/[2]^2)",
            "`QOU/Nuclear/QuartetLoopHalf.lean`; `QOU/Nuclear/QuartetSingletClosure.lean`",
            "Open (Reading). Proved: the increment is 1/2 exactly at q = 1; only a complete quartet reaches the vacuum ring (centre Schur step); routing through the cell's object is the remaining premise."),
    "B1": ("Mass tower chart R̂_k uses the centre average E_Z, which is not a trace; the per-bond sum is a definition",
           "`QOU/MassTheory/MTower/ChainChartFactorisation.lean`, `ChainChartRecursion.lean`",
           "Open (`const_of_deficit_zero`, `exists_deficit_ne_zero`: it cannot be derived as is). Not on a scored row."),
    "B2": ("Colour k ≥ 2: the k-cabled trace is a braided Markov tower", "same", "Open. Not on a scored row."),
    "B3": ("Hecke relation and Ocneanu expectation wired for every tower instance",
           "`HeckeTemperleyLieb/OcneanuExpectationHecke.lean`, `QOU/MassTheory/MTower/ColourWeightFromTrace.lean`",
           "Closed (derived) for the Hecke towers: OcneanuExpectationHecke constructs the Ocneanu expectation on the "
           "Iwahori–Hecke colimit for any Markov trace family; used by hecke_colour_cable_cut; laurent_colour_cable_cut "
           "holds with no hypothesis on the built Laurent tower. The k-cabled tower is B2 (open). Not on a scored row."),
    "B4": ("Jones–Wenzl sorted-word rule τ_k = [k+1]/[2]ᵏ used as an input",
           "`QOU/MassTheory/MTower/ColourWeightFromTrace.lean`, `QOU/MassTheory/MTower/TauJWSl2.lean`; "
           "`docs/audits/2026-12-07-colour-weight-from-trace.md`",
           "Closed (derived). Hecke side: [2]^(k+1)·tr(Sym_k) = [k+2]·c_k with Sym_k² = c_k·Sym_k, so the "
           "normalised projector has tr = τ_(k+1), equal to the sorted-word sum (`tr_sym_conventionD`, "
           "`sym_mul_sym`, `tr_sym_sorted_words`; instance on the built Laurent tower `laurent_tr_sym`). "
           "Temperley–Lieb side: [2]ᵏ·tr(p_k) = [k+1] for the Jones–Wenzl object of Karoubi(TL) under every "
           "Markov trace with δε = 1 (`tau_jw_sl2`, `tau_jw_sorted_words`; instance: the Jimbo trace at q = 2). "
           "Not on a scored row."),
    "B5": ("E_Z not invariant under Markov stabilisation (M5)", "ruling 2026-12-04 (b = L)", "Open; same as B1."),
    "B6": ("Verma origin: slot additivity (principle 2) and P+ (principle 5); N18 slot-level half not reached",
           "`prop:mtower-verma-origin` (PR #11621), `ClusterLocality` (PR #12694)", "Open."),
    "C1": ("`DeuteronCounitSkeinBinding`: 3B_d = m_e[3][4](q² − 1 + q⁻²)", "`QOU/MassTheory/DeuteronConwaySkeinJet.lean`",
           "Open. The skein reading matches none of the other deuteron producers (+2.45 %, +6.8 %, −99.7 %)."),
    "C2": ("`RuledTraceDeuteronBond`", "`QOU/Nuclear/NuclearBindingConjectures.lean`", "Open."),
    "C3": ("Coulomb for ³He–³H and mirror pairs: `CellFibreSteps`, `WatsonFccThomsonBlobCoulombClass`, "
           "`FccDiscretePoissonCoulombClass`, `UniformSphereFccCharge`",
           "`QOU/Nuclear/CoulombCellFibreSteps.lean`, `KashiwaraCrystalAndA3D3RootLattice.lean`, "
           "`FccDiscretePoissonCoulomb.lean`, `NuclearBindingConjectures.lean`",
           "Open; shares A13's site spacing (PR #12799, merged)."),
    "D1": ("C3 `NucleonSplitScale` (reading R2, owner 2026-12-07): m_n − m_p = |ε|·Λ, so Q_β = |ε|·Λ − m_e", "`QOU/Nuclear/NucleonSplitScale.lean`", "Open."),
    "D2": ("Neutron offset: [2]/2 per strand, [2]⁶, loop release", "PR #12778 (passes 6–7), pass 8 merged",
           "Open: [2]⁶ is not a normalisation double count; one cause on the doubled space is being tested."),
    "D3": ("One-sided vertex `OneSidedVertexNormalised` / `TwoVertexOneSided`", "`QOU/Nuclear/ScoredSplitExcludesCorrections.lean`",
           "Refuted on Q under D1: `one_sided_exponent_zero` forces vertex count 0; the conjecture is retired. "
           "A factor on the decay rate (tau_n) is a different statement, not made by any block."),
    "D4": ("`EMInsertionAddsToQ`: all-pairs charge insertion adds to Q_β", "`QOU/Nuclear/ScoredSplitExcludesCorrections.lean`",
           "Refuted under D1 for 1 < q, q² ≤ 2: `em_insertion_excluded`; the conjecture and its comparison row are retired."),
    "D5": ("n above p: the u/d split of the nucleon word", "PR #10488, `computations/probes/np_ordering/`",
           "PR #10488 (merged): every word has equal trace on p and n (`WeightSpaceWordIsospin.word_trace_eq`); the split "
           "is the pivot q^{2T³} forced by the ruled pivotal convention (owner card 2026-12-07 07:21Z, \"Derive u/d from the J4 label\")."),
    "D6": ("`MuonLeptonRelation`: m_μ = m_e·Vol(4₁)/ħ_q² (a choice of the model, `def:muon-lepton-relation`)",
           "`QOU/MassTheory/MuonLawFromThreeChoices.lean`, `QOU/MassTheory/ProtonTwelveAndMuonUnconditionalClosureBridge.lean`",
           "Equivalent, given the two-letter dressing, to an undressed mass m_e·Vol(4₁) (`relation_iff_unit`), which is not derived; "
           "false for the ring masses of the two words (`not_muonLeptonRelation_ringMass`); "
           "the +211.21 ppb residual is open; an eta factor on the law is not a separate choice (MuonEtaFactorForced): an additive mass forces it to be 1."),
    "D7": ("Proton identity: m_p/m_e = 2(Vol/ħ_q²)F_Bor − 12 (Gauss-law colour-singlet discharge of ProtonKoszulAugmentationPremise)",
           "`QOU/MassTheory/ProtonTwelveAndMuonUnconditionalClosureBridge.lean`, `QOU/MassTheory/ProtonTwelveKoszulAugmentationBridge.lean`",
           "Subtractive -12, (1-p)^2 cancellation, q_0-independence, r_W in {0,3} uniqueness, and Gauss-law colour-singlet projection are proved; "
           "ProtonKoszulAugmentationPremise is constructively discharged, leaving minimal leaf F31UnitWeightPremise inside MinimalResidualSubstrateBridge."),
    "D8": ("`HbarDerivativeCarrier`: the ħ-derivative of the stripped log-mass is Vol/ħ²",
           "`QOU/StandardModel/Cluster2BCQEDKashaevAndStructuralDischargeBridge.lean`",
           "O(delta^2) central-difference, raw-prefactor excess, and variable-mismatch algebra discharged; "
           "minimal identification leaf KashaevHbarVariableIdentificationLeaf remains open."),
}
# Owner cards 2027-01-01 (one rule; relabel blocks and rows together), Coulomb lattice blocks, epic
# qou-dtg2. Two blocks are choices of the model (sites or sphere for the nuclear charge). Two more are
# readings that fix a length of the lattice; a chosen length is a selected ingredient, so the rows that
# rest on them are Selected too (rule of 2026-12-10). No number moved.
# row id -> the block(s), formerly conjectures, that the row rests on.
_COULOMB_LATTICE_CHOICES_2027_01_01: dict[str, list[str]] = {
    "dd_mirror_split_fcc": ["def:uniform-sphere-fcc-charge"],
    "be8_wkb_width": ["def:uniform-sphere-fcc-charge"],
    "mirror_coulomb": ["def:site-packed-charge", "def:coulomb-cell-fibre-steps"],
    "mirror_coulomb_site_sum": ["def:site-packed-charge"],
    "binding_one_density": ["def:site-packed-charge"],
    "binding_one_density_octahedral": ["def:site-packed-charge"],
    "binding_one_density_octahedral_tf": ["def:site-packed-charge"],
    "binding_one_density_octahedral_tf_ladder": ["def:site-packed-charge"],
    "coulomb_3h_3he_watson_fcc": ["rem:watson-fcc-thomson-blob-coulomb"],
    "mirror_coulomb_watson_fcc": ["rem:watson-fcc-thomson-blob-coulomb"],
    "dd_mirror_split_watson_fcc": ["rem:watson-fcc-thomson-blob-coulomb"],
    "sylvester_blob_qbeta_qalpha": ["rem:watson-fcc-thomson-blob-coulomb"],
    "coulomb_3h_3he_fcc_poisson": ["rem:fcc-discrete-poisson-coulomb"],
    "rank_two_fermi_hop_qbeta": ["rem:fcc-discrete-poisson-coulomb"],
}
# What each relabelled row was Conditional on before, kept for the record.
COULOMB_LATTICE_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid, _blocks in _COULOMB_LATTICE_CHOICES_2027_01_01.items():
    if _rid in CONJECTURES:
        _old = ROWS[_rid]
        assert _old[0] == "Conditional", (_rid, _old[0])
        ROWS[_rid] = ("Selected", RULINGS, "every accuracy row that rests on one is Selected",
                      "rests on a choice of the model, stated in " + ", ".join(_blocks)
                      + " (owner cards 2027-01-01); before that: " + _old[3])
        COULOMB_LATTICE_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Owner card 2027-01-01 (one rule): the single density, the two radius laws, the quartet cell and the
# unit formation probability are choices of the model, now definitions. No number changes.
_NUCLEAR_DENSITY_CHOICES_2027_01_01: dict[str, list[str]] = {
    "binding_quartet_cell_law_h": ["def:quartet-cell-term", "def:coulomb-radius-law-h"],
    "binding_quartet_cell_law_l2": ["def:quartet-cell-term", "def:coulomb-radius-law-l2"],
    "binding_quartet_loop_law_h": ["def:coulomb-radius-law-h"],
    "binding_quartet_loop_law_l2": ["def:coulomb-radius-law-l2"],
}
NUCLEAR_DENSITY_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid, _blocks in _NUCLEAR_DENSITY_CHOICES_2027_01_01.items():
    if _rid in CONJECTURES:
        _old = ROWS[_rid]
        assert _old[0] == "Conditional", (_rid, _old[0])
        ROWS[_rid] = ("Selected", RULINGS, "every accuracy row that rests on one is Selected",
                      "rests on a choice of the model, stated in " + ", ".join(_blocks)
                      + " (owner cards 2027-01-01); before that: " + _old[3])
        NUCLEAR_DENSITY_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Owner card 2027-01-01 19:55Z ("Yes, all twelve"): the W and Z carrier masses and the one spin-isospin
# element read by both channels are choices of the model, now definitions. SM axioms fix neither. No
# number changes.
_ELECTROWEAK_AXIAL_CHOICES_2027_01_01: dict[str, list[str]] = {
    "sin2_thetaw_msbar_kappa_hat": ["def:wz-carrier-fibre-surface-mass"],
    "g_a_shared_g": ["def:shared-spin-isospin-element"],
    "tau_n_inner_sharedg": ["def:shared-spin-isospin-element"],
}
ELECTROWEAK_AXIAL_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid, _blocks in _ELECTROWEAK_AXIAL_CHOICES_2027_01_01.items():
    if _rid in CONJECTURES:
        _old = ROWS[_rid]
        assert _old[0] == "Conditional", (_rid, _old[0])
        ROWS[_rid] = ("Selected", RULINGS, "every accuracy row that rests on one is Selected",
                      "rests on a choice of the model, stated in " + ", ".join(_blocks)
                      + " (owner cards 2027-01-01); before that: " + _old[3])
        ELECTROWEAK_AXIAL_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Owner card 2027-01-01 17:26:50Z ("Yes, a definition"): the unit of the generator mode is a choice of the
# model, now def:linear-spectral-measure. Every row that still rested on it is Selected. No number changes.
GENERATOR_MODE_UNIT_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid in [r for r, c in CONJECTURES.items() if "conj:linear-spectral-measure" in c]:
    _old = ROWS[_rid]
    assert _old[0] == "Conditional", (_rid, _old[0])
    ROWS[_rid] = ("Selected", RULINGS, "every accuracy row that rests on one is Selected",
                  "rests on a choice of the model, stated in def:linear-spectral-measure"
                  " (owner cards 2027-01-01); before that: " + _old[3])
    GENERATOR_MODE_UNIT_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Owner card 2027-01-02 09:27:09Z ("Yes, all three, one PR"): the per-nucleon port budget, the
# connected-channel deuteron readout and the ruled-trace deuteron bond are choices of the model, now
# definitions. The rows that rest on them are Selected (rule of 2026-12-10). No number changes.
_NUCLEAR_BOND_CHOICES_2027_01_02: dict[str, list[str]] = {
    "binding_min_port_budget": ["def:per-nucleon-port-budget"],
    "ruled_trace_2h": ["def:ruled-trace-deuteron-bond"],
    "deuteron_counit_skein": ["def:deuteron-counit-skein-binding"],
}
NUCLEAR_BOND_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid, _blocks in _NUCLEAR_BOND_CHOICES_2027_01_02.items():
    if _rid in CONJECTURES:
        _old = ROWS[_rid]
        assert _old[0] == "Conditional", (_rid, _old[0])
        ROWS[_rid] = ("Selected", RULINGS, "every accuracy row that rests on one is Selected",
                      "rests on a choice of the model, stated in " + ", ".join(_blocks)
                      + " (owner cards 2027-01-02); before that: " + _old[3])
        NUCLEAR_BOND_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Owner card 2027-01-01 18:26:31Z ("Relabel all 24, one PR"): PR 22538 made the nuclear-interactions
# programmes definitions under the one-rule ruling of 2027-01-01 (renamedFrom keeps the old conj: labels).
# The rows that rested on them are Selected (rule of 2026-12-10: one selected ingredient makes the
# estimate selected). No number changes.
_NUCLEAR_PROGRAMME_CHOICES_2027_01_01: dict[str, list[str]] = {
    "lvap_h2o_zerofit": ["def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis"],
    "beta_3d_sylvester_rows": ["def:composite-beta-fns-and-3d-benchmark-qbeta"],
}
NUCLEAR_PROGRAMME_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid, _blocks in _NUCLEAR_PROGRAMME_CHOICES_2027_01_01.items():
    if _rid in CONJECTURES:
        _old = ROWS[_rid]
        assert _old[0] == "Conditional", (_rid, _old[0])
        ROWS[_rid] = ("Selected", RULINGS, "every accuracy row that rests on one is Selected",
                      "rests on a choice of the model, stated in " + ", ".join(_blocks)
                      + " (owner cards 2027-01-01); before that: " + _old[3])
        NUCLEAR_PROGRAMME_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Owner cards 2027-01-01 ("A Yes, one rule (Recommended)"; "B Relabel both together"): a conjecture
# block that states a choice of the model became a definition, and every row that rested on one is
# Selected (rule of 2026-12-10: one selected ingredient makes the estimate selected). No number moved.
# row id -> the definition block(s), formerly conjectures, that the row rests on.
_ONE_RULE_CHOICES_2027_01_01: dict[str, list[str]] = {
    "binding_projector_bond_share": ["def:bond-share-is-projector-trace"],
    "binding_two_ended_projector_share": ["def:bond-energy-counts-both-ends", "def:bond-share-is-projector-trace"],
    "binding_quartet_cell_law_h": ["def:bond-share-is-contact-count"],
    "binding_quartet_loop_law_h": ["def:bond-energy-counts-both-ends", "def:bond-share-is-projector-trace"],
    "binding_quartet_loop_law_l2": ["def:bond-energy-counts-both-ends", "def:bond-share-is-projector-trace"],
    "binding_quartet_cell_law_l2": ["def:bond-share-is-contact-count"],
    "binding_pauli_ladder_edge_share": ["def:edge-share-markov-power-uncapped"],
    "tetrahedral_3d_simplicial": ["def:bond-share-is-contact-count"],
    "nuclear_rest_mass_3d": ["def:bond-share-is-contact-count"],
    "binding_contact_budget": ["def:bond-share-is-contact-count"],
    "mirror_coulomb": ["def:coulomb-cell-fibre-steps"],
    "q_beta_nine_strand": ["def:nine-strand-electron-anchor", "def:nine-strand-saddle-factorises"],
    # Owner card tap 2027-01-02 10:12:37Z, "Relabel all three, choices as clauses": Form C is a
    # definition with c2 as its choice, and the zero mode is the leading-order clause of Form B.
    "alpha_form_c": ["def:alpha-em-two-loop-bloch-schwinger", "def:em-coupling-bring-zero-mode"],
    "alpha_form_b": ["def:em-coupling-form-b-additive", "def:em-coupling-bring-zero-mode"],
}
_ONE_RULE_EXCERPT = "a conjecture block that states a choice of the model becomes a definition, and every accuracy row that rests on one is Selected"
# What each relabelled row was Conditional on before, kept for the record (the map below holds
# Conditional rows only).
ONE_RULE_FORMER_CONJECTURES: dict[str, list[str]] = {}
for _rid, _defs in _ONE_RULE_CHOICES_2027_01_01.items():
    _old = ROWS[_rid]
    if _rid not in CONJECTURES:  # already Selected through another choice: name this one too
        assert _old[0] == "Selected", (_rid, _old[0])
        ROWS[_rid] = _old[:3] + ("rests on a choice of the model, stated as " + ", ".join(_defs)
                                 + "; also " + _old[3],)
        continue
    assert _old[0] == "Conditional", (_rid, _old[0])
    ROWS[_rid] = ("Selected", RULINGS, _ONE_RULE_EXCERPT,
                  "rests on a choice of the model, stated as " + ", ".join(_defs)
                  + " (owner cards 2027-01-01); before that: " + _old[3])
    ONE_RULE_FORMER_CONJECTURES[_rid] = CONJECTURES.pop(_rid)

# Production binding: every scored binding and rest-mass row passes through these. A10 (mirror
# placement, StrongChargeSymmetric) is wired in `strong_contact_budget_mev` (PR #12717). A17 is the
# production Coulomb (FCC site sum, owner card 2026-12-07, issue #12889).
_PROD = ["A1", "A2", "A3", "A4", "A10", "A17"]
# Mass and binding rows (calibration pins included, so their status shows), in scorecard order, with
# the inventory items each rests on beyond the conjectures in CONJECTURES.
RESTS_ON: dict[str, list[str]] = {
    "m_p": ["D7"],
    "m_mu": ["D6", "D7"],
    "m_n": ["D1", "D2", "D5", "D7"],
    "delta_m_np": ["D1", "D2", "D5"],
    "delta_m_np_strong_type_b": ["D7"],
    "m_n_borromean_quadrupole": ["D7"],
    "delta_m_np_borromean_quadrupole": ["D7"],
    "q_beta_borromean_quadrupole": ["D7"],
    "q_beta_free_neutron": ["D1", "D2", "D5"],
    "kashaev_hbar_readout": ["D8"],
    "deuteron_counit_skein": ["C1"],
    "ruled_trace_2h": ["C2"],
    "tetrahedral_3d_simplicial": _PROD + ["A8", "A9", "A15"],
    "nuclear_rest_mass_3d": _PROD + ["A8", "A9", "A15", "D1", "D7"],
    "binding_contact_budget": ["A1", "A2", "A3"],
    "binding_min_port_budget": ["A2", "A14"],
    "binding_one_cell_edge_share": ["A1", "A2", "A14"],
    "binding_light_full_bond_share": ["A1", "A2"],
    "binding_turnback_bulk_share": ["A1", "A2", "A7"],
    "binding_projector_bond_share": ["A2", "A18"],
    "binding_two_ended_projector_share": ["A2", "A18", "A19"],
    "binding_quartet_loop_law_h": ["A2", "A8", "A9", "A15", "A18", "A19", "A21", "A22"],
    "binding_quartet_loop_law_l2": ["A2", "A8", "A9", "A15", "A18", "A19", "A21", "A22"],
    "binding_quartet_cell_law_h": _PROD + ["A8", "A9", "A15", "A20", "A21"],
    "binding_quartet_cell_law_l2": _PROD + ["A8", "A9", "A15", "A20", "A21"],
    "binding_pauli_ladder": _PROD + ["A11"],
    "binding_pauli_ladder_edge_share": ["A1", "A2", "A4", "A11", "A14"],
    "q_beta_pauli_ladder": _PROD + ["A11"],
    "q_beta_pauli_pairing": _PROD + ["A11", "A12"],
    "binding_one_density": _PROD + ["A13"],
    "binding_one_density_octahedral": _PROD + ["A13", "A6", "A7"],
    "binding_one_density_octahedral_tf": ["A1", "A2", "A4", "A13", "A6", "A7", "A5"],
    "binding_one_density_octahedral_tf_ladder": ["A1", "A2", "A4", "A13", "A6", "A7", "A5", "A11"],
    "coulomb_3h_3he_watson_fcc": ["C3"],
    "coulomb_3h_3he_fcc_poisson": ["C3"],
    "mirror_coulomb_cell_q0sq": ["C3"],
    "mirror_coulomb_site_sum": ["C3", "A13"],
    "mirror_coulomb": ["C3", "A17"],
    "mirror_coulomb_watson_fcc": ["C3"],
}

# Row -> the other scorecard rows its value or status is built on (owner, 2026-12-05: "If something is
# conditional on another entry in a table it should say so"). Each entry is (row, verified, note). A
# dependency is verified when the depending row's own gloss above names the other quantity; one that
# was inferred from a quantity's definition and not from a gloss is marked unverified and says so on
# the scorecard. These are row-to-row edges only; conjectures are in CONJECTURES and named choices
# are in the register (intro-named-choices).
DEPENDS_ON: dict[str, list[tuple[str, bool, str]]] = {
    "m_mu": [("m_p", True, "the proton calibration fixes the base point q0")],
    "delta_m_np_strong_type_b": [("m_p", True, "proton mass multiplies the fourth-order (3,1) pole character")],
    "delta_m_np_borromean_quadrupole": [("m_p", True, "proton calibration fixes q0 and sets the hadronic rest-mass scale")],
    "m_n_borromean_quadrupole": [("m_p", True, "neutron mass is proton mass plus the Borromean diquark-quadrupole split"),
                                 ("delta_m_np_borromean_quadrupole", True, "adds the Borromean diquark-quadrupole nucleon mass split")],
    "q_beta_borromean_quadrupole": [("delta_m_np_borromean_quadrupole", True, "free-neutron Q-value is the Borromean diquark-quadrupole split minus the electron mass"),
                                    ("m_e", True, "subtracts the electron rest mass")],
    "m_tau_over_m_e": [("m_e", True, "welded to the electron mass"), ("m_mu", True, "welded to the model muon mass")],
    "m_k": [("mk_over_mpi", True, "kaon mass is the kaon-to-pion ratio times the pion mass"), ("m_pi", True, "the pion mass is the multiplier")],
    "m_n": [("m_p", True, "proton mass plus electron mass plus the beta-decay Q-value"), ("m_e", True, "proton mass plus electron mass plus the beta-decay Q-value"),
            ("q_beta_free_neutron", True, "inherits the conditional beta-decay Q-value")],
    "delta_m_np": [("q_beta_free_neutron", True, "inherits the conditional beta-decay Q-value")],
    "q_alpha_he4_pairing_dropped": [],
    "q_alpha_deformed_level_pairing": [("binding_deformed_level_pairing", True, "Q_alpha computed on the deformed-level pairing binding")],
    "q_beta_deformed_level_pairing": [("binding_deformed_level_pairing", True, "two-mass Q_beta computed on the deformed-level pairing binding")],
    "q_beta_pauli_ladder": [("binding_pauli_ladder", True, "composite Q-value computed on the Pauli-ladder binding")],
    "q_beta_pauli_pairing": [("q_beta_pauli_ladder", True, "adds one isospin-one pair bonus to the Pauli-ladder composite")],
    "binding_pauli_ladder": [("tetrahedral_3d_simplicial", True, "production binding minus the ladder energy")],
    "binding_one_cell_edge_share": [("tetrahedral_3d_simplicial", True, "production binding with bond share the Markov parameter on edges in at most one tetrahedron and 1/2 on the others")],
    "binding_turnback_bulk_share": [("binding_one_cell_edge_share", True, "same one-cell rule with the bulk 1/2 replaced by tr E = 1/[2]")],
    "binding_projector_bond_share": [("tetrahedral_3d_simplicial", True, "production binding with the bond share 1/2 replaced by tr P0 = 1/[2]^2 on every edge")],
    "binding_two_ended_projector_share": [("tetrahedral_3d_simplicial", True, "production binding with the bond share 1/2 replaced by 2 tr P0 = 2/[2]^2 on every edge")],
    "binding_quartet_loop_law_h": [("tetrahedral_3d_simplicial", True, "two-ended projector share plus n_q closed-loop quartet cells, Coulomb at law H")],
    "binding_quartet_loop_law_l2": [("tetrahedral_3d_simplicial", True, "two-ended projector share plus n_q closed-loop quartet cells, Coulomb at law L2")],
    "binding_quartet_cell_law_h": [("tetrahedral_3d_simplicial", True, "production binding plus n_q quartet cells w4, Coulomb at law H")],
    "binding_quartet_cell_law_l2": [("tetrahedral_3d_simplicial", True, "production binding plus n_q quartet cells w4, Coulomb at law L2")],
    "binding_light_full_bond_share": [("tetrahedral_3d_simplicial", True, "production binding with bond share 1 (the cap3Strand occupancy) on every A<=4 edge")],
    "binding_pauli_ladder_edge_share": [("tetrahedral_3d_simplicial", True, "production binding with bond share Markov parameter to the power n_t/n_e and minus the ladder energy")],
    "alpha_form_b": [("alpha_form_c", True, "rival zero-defect statement of Form C")],
    "rydberg_form_b": [("alpha_form_b", True, "uses the Form B alpha")],
    "rydberg_form_c": [("alpha_form_c", True, "uses the Form C alpha")],
    "lvap_h2o_zerofit": [("m_e", True, "electron mass sets the Rydberg energy unit"),
                         ("alpha_form_c", True, "Form-C fine-structure constant fixes E_Ry")],
    "be8_wkb_width": [("alpha_form_c", True, "uses the Form C fine-structure constant (moved from Form B, owner tap 2026-12-26)")],
    "q_beta_tritium_15_strand": [("q_beta_free_neutron", True, "tritium Q-value is the neutron Q-value minus a Coulomb term"),
                                 ("coulomb_3h_3he_watson_fcc", False, "the Coulomb term is presumed to be this row; the basis does not name it")],
    "v_weak": [("m_p", False, "the paper table gives the scale as a multiple of the proton mass; the row gloss does not name it")],
    "tau_n_bare": [("v_weak", True, "Fermi constant from the Bring-Schwinger fixed point"), ("g_a_zero", True, "axial coupling at the base point"),
                   ("v_ud_cayley", True, "Cabibbo matrix element at the base point")],
    "tau_n_coulomb": [("v_weak", True, "Fermi constant from the Bring-Schwinger fixed point"), ("g_a_zero", True, "axial coupling at the base point"),
                      ("v_ud_cayley", True, "Cabibbo matrix element at the base point")],
    "tau_n_inner_sym3": [("tau_n_outer", True, "the outer-corrected lifetime divided by (1 + Delta_R^V), with the photon factor on g_A")],
    "tau_n_inner_sharedg": [("tau_n_outer", True, "the outer-corrected lifetime divided by (1 + Delta_R^V), with the photon factor on g_A"),
                    ("g_a_shared_g", True, "the shared-G axial coupling")],
    "tau_n_outer": [("tau_n_coulomb", True, "the Coulomb-phase-space lifetime divided by the outer correction"),
                    ("alpha_form_c", True, "outer correction uses the Form C alpha (moved from Form B, owner tap 2026-12-26)")],
    "ft_00_superallowed": [("v_weak", True, "Fermi constant from the Bring-Schwinger fixed point"),
                           ("v_ud_cayley", True, "Cabibbo matrix element at the base point")],
    "t_half_3h_mirror": [("v_weak", True, "Fermi constant from the Bring-Schwinger fixed point"),
                         ("g_a_zero", True, "axial coupling at the base point"),
                         ("v_ud_cayley", True, "Cabibbo matrix element at the base point"),
                         ("alpha_form_c", True, "Dirac-Coulomb phase space uses the Form C alpha (moved from Form B, owner tap 2026-12-26)")],
    "t_half_137cs_1u": [("v_weak", True, "Fermi constant from the Bring-Schwinger fixed point"),
                        ("g_a_zero", True, "axial coupling at the base point"),
                        ("v_ud_cayley", True, "Cabibbo matrix element at the base point"),
                        ("alpha_form_c", True, "Behrens-Buhring 1u Dirac-Coulomb phase space uses the Form C alpha (moved from Form B, owner tap 2026-12-26)")],
    "mu_p_mu_n": [("g_a_zero", True, "shares the coupling G with the axial coupling")],
    "nuclear_rest_mass_3d": [("m_p", True, "Z proton masses plus N neutron masses minus the 3D binding"), ("m_n", True, "Z proton masses plus N neutron masses minus the 3D binding"),
                             ("tetrahedral_3d_simplicial", False, "the 3D binding is presumed to be this row; the basis does not name it")],
}
# Plain names for the rows that appear in DEPENDS_ON (no math: they become glossary terms in the paper).
NAMES: dict[str, str] = {
    "m_e": "electron mass", "m_p": "proton-to-electron mass ratio", "m_pi": "charged-pion mass",
    "m_mu": "muon mass", "m_tau_over_m_e": "tau-to-electron mass ratio",
    "lvap_h2o_zerofit": "water enthalpy of vaporization, zero-fit Wedderburn and Koszul",
    "mk_over_mpi": "kaon-to-pion mass ratio", "m_k": "charged-kaon mass", "m_n": "neutron mass",
    "delta_m_np": "neutron-proton mass difference", "delta_m_np_strong_type_b": "strong neutron-proton mass split, Type-B boundary pole", "q_beta_free_neutron": "neutron beta-decay Q-value",
    "m_n_borromean_quadrupole": "neutron mass, Borromean diquark-quadrupole split",
    "delta_m_np_borromean_quadrupole": "neutron-proton mass difference, Borromean diquark-quadrupole split",
    "q_beta_borromean_quadrupole": "neutron beta-decay Q-value, Borromean diquark-quadrupole split",
    "binding_deformed_level_pairing": "binding with pairing on deformed levels",
    "q_alpha_deformed_level_pairing": "alpha-decay Q-values with pairing on deformed levels",
    "q_alpha_he4_pairing_dropped": "alpha-decay Q-values, helium-4 pairing term dropped",
    "q_beta_deformed_level_pairing": "beta-decay Q-values with pairing on deformed levels",
    "q_beta_pauli_ladder": "beta-decay Q-values with Pauli ladder",
    "q_beta_pauli_pairing": "beta-decay Q-values with Pauli ladder and pairing",
    "binding_pauli_ladder": "binding with Pauli ladder", "binding_pauli_ladder_edge_share": "binding with Pauli ladder and edge share", "binding_one_cell_edge_share": "binding with one-cell edge share", "binding_light_full_bond_share": "binding with full bond share on A<=4", "binding_turnback_bulk_share": "binding with turnback bulk share", "binding_projector_bond_share": "binding with projector bond share", "binding_two_ended_projector_share": "binding with two-ended projector share", "binding_quartet_cell_law_h": "binding with quartet cell, Coulomb law H", "binding_quartet_loop_law_h": "binding with closed-loop quartet cell, Coulomb law H", "binding_quartet_loop_law_l2": "binding with closed-loop quartet cell, Coulomb law L2", "binding_quartet_cell_law_l2": "binding with quartet cell, Coulomb law L2", "tetrahedral_3d_simplicial": "3D tetrahedral production binding",
    "kashaev_hbar_readout": "Kashaev hbar-derivative readout of the muon relation",
    "alpha_form_b": "fine-structure constant, Form B", "alpha_form_c": "fine-structure constant, Form C",
    "rydberg_form_b": "Rydberg energy, Form B", "rydberg_form_c": "Rydberg energy, Form C",
    "be8_wkb_width": "beryllium-8 width", "q_beta_tritium_15_strand": "tritium beta-decay Q-value",
    "coulomb_3h_3he_watson_fcc": "helium-3 to tritium Coulomb split", "coulomb_3h_3he_fcc_poisson": "helium-3 to tritium Coulomb split, FCC discrete Poisson", "h_lamb_derived_chain": "hydrogen Lamb shift, derived chain", "h_lamb_all_orders": "hydrogen Lamb shift, all orders", "v_weak": "electroweak scale", "sin2_thetaw_msbar_kappa_hat": "MS-bar weak mixing angle (kappa-hat route)",
    "g_a_zero": "nucleon axial coupling", "g_a_shared_g": "nucleon axial coupling, shared-G form", "v_ud_cayley": "Cabibbo matrix element", "tau_n_bare": "neutron lifetime, bare phase space",
    "tau_n_coulomb": "neutron lifetime, Coulomb phase space", "tau_n_outer": "neutron lifetime with outer correction", "tau_n_inner_sym3": "neutron lifetime with inner box, 5/3 arm", "tau_n_inner_sharedg": "neutron lifetime with inner box, shared-G arm",
    "mu_p_mu_n": "proton-to-neutron moment ratio", "nuclear_rest_mass_3d": "nuclear rest masses",
}


def _unescape(s: str) -> str:
    try:
        return json.loads(f'"{s}"')
    except json.JSONDecodeError:
        return s


_MEQOU_PAPERS = (
    "meqou-foundations",
    "meqou-geometry-and-mass",
    "meqou-standard-model",
    "meqou-empirics",
    "meqou-annexes",
)


def _conjecture_index() -> dict[str, dict[str, str]]:
    """conj:/ident:/rem: label -> {md, lean_ref, title} for every conjecture or identification block,
    and every remark that records a reading with a Lean class (one-rule ruling, owner card 2027-01-01:
    a physical reading becomes a remark marked as a reading; a row that rests on it stays Conditional).
    A model choice that became a definition (PR 22538) is indexed too: its rows keep their present label
    until the owner has seen the list of rows."""
    import re
    out: dict[str, dict[str, str]] = {}
    ts_files = []
    for paper in _MEQOU_PAPERS:
        pdir = REPO / "folio" / paper
        if pdir.is_dir():
            ts_files.extend(sorted(pdir.glob("*/*.ts")))
    for ts in ts_files:
        txt = ts.read_text(encoding="utf-8")
        if not any(k in txt for k in ("conjecture(", "identification(", "remark(", "definition(")):
            continue
        lab = re.search(r'label:\s*"((?:conj|ident|rem|def):[^"]+)"', txt)
        if not lab:
            continue
        ref = re.search(r'ref:\s*"([^"]+)"', txt)
        title = re.search(r'title:\s*\n?\s*"((?:[^"\\]|\\.)*)"', txt)
        out[lab.group(1)] = {"md": str(ts.with_suffix(".md").relative_to(REPO)),
                             "lean_ref": ref.group(1) if ref else "",
                             "title": _unescape(title.group(1)) if title else lab.group(1)}
    return out


def concept_of(status: str) -> str:
    """Slug of a status in the glossary: lower case, spaces as hyphens."""
    return status.lower().replace(" ", "-")


def _basis_contains_excerpt(p: Path, excerpt: str, contrib_mods: dict[str, Path]) -> bool:
    txt = p.read_text(encoding="utf-8")
    if excerpt in txt:
        return True
    if p.suffix == ".lean":
        import re
        for mod in re.findall(r"^\s*import\s+(MathlibContrib\.\S+)", txt, re.M):
            target = contrib_mods.get(mod)
            if target is not None and target.is_file() and excerpt in target.read_text(encoding="utf-8"):
                return True
    return False


def main() -> int:
    sys.path.insert(0, str(REPO / "scripts" / "lib"))
    import mathlib_contrib_src  # noqa: PLC0415
    contrib_mods = mathlib_contrib_src.modules(REPO)

    failures: list[str] = []
    rows_out: dict[str, dict[str, str]] = {}
    for rid, (status, basis, excerpt, gloss) in ROWS.items():
        if status not in STATUSES:
            failures.append(f"{rid}: unknown status {status!r}")
        p = REPO / basis
        if basis in GENERATED:
            failures.append(f"{rid}: basis {basis} is a generated output (circular)")
        elif not p.is_file():
            failures.append(f"{rid}: basis file missing: {basis}")
        elif not _basis_contains_excerpt(p, excerpt, contrib_mods):
            failures.append(f"{rid}: basis {basis} no longer contains {excerpt!r}")
        concept = concept_of(status)
        rows_out[rid] = {"status": status, "derivation_status": concept,
                         "derivation_status_iri": f"{SKOS_SCHEME}/{concept}",
                         "basis": basis, "basis_excerpt": excerpt, "gloss": gloss}
    for rid, (axioms, note) in SM_AXIOMS.items():
        if rid not in rows_out or rows_out[rid]["status"] != "SM axioms":
            failures.append(f"{rid}: SM axiom map on a row that is not labelled SM axioms")
        elif not axioms or any(a not in ("S0", "S1", "S2") for a in axioms):
            failures.append(f"{rid}: unknown Standard Model axiom in {axioms}")
        else:
            rows_out[rid]["sm_axioms"] = list(axioms)
            rows_out[rid]["sm_axioms_note"] = note
    for rid, r in rows_out.items():
        if r["status"] == "SM axioms" and "sm_axioms" not in r:
            failures.append(f"{rid}: labelled SM axioms but names none")
    conj_index = _conjecture_index()
    missing: list[str] = []
    for rid, labels in CONJECTURES.items():
        if rid not in rows_out:
            failures.append(f"{rid}: conjecture map names an unknown row")
            continue
        if rows_out[rid]["status"] != "Conditional":
            failures.append(f"{rid}: conjecture map on a {rows_out[rid]['status']} row")
    for rid, r in rows_out.items():
        if r["status"] != "Conditional":
            continue
        conj = []
        for lab in CONJECTURES.get(rid, []):
            c = conj_index.get(lab)
            if c is None:
                failures.append(f"{rid}: {lab} is not a conjecture, identification, reading or definition block in the folio")
            elif not c["lean_ref"]:
                failures.append(f"{rid}: {lab} has no lean.ref (a Conditional row needs a Lean class)")
            else:
                conj.append({"label": lab, **c})
        r["conjectures"] = conj
        if not conj:
            r["conjecture_missing"] = NOT_YET.get(rid, "every hypothesis")
            missing.append(rid)
        elif rid in NOT_YET:
            r["conjecture_missing"] = NOT_YET[rid]
    for rid, deps in DEPENDS_ON.items():
        if rid not in rows_out:
            failures.append(f"{rid}: depends-on map names an unknown row")
            continue
        for dep, verified, note in deps:
            if dep not in rows_out:
                failures.append(f"{rid}: depends on unknown row {dep}")
            if dep not in NAMES:
                failures.append(f"{rid}: dependency {dep} has no plain name in NAMES")
        rows_out[rid]["depends_on"] = [{"row": d, "verified": v, "note": n} for d, v, n in deps]
    for rid, ids in RESTS_ON.items():
        if rid not in rows_out:
            failures.append(f"{rid}: inventory map names an unknown row")
            continue
        for i in ids:
            if i not in INVENTORY:
                failures.append(f"{rid}: unknown inventory item {i}")
        rows_out[rid]["rests_on"] = list(ids)
    # Identification: a Conditional row whose every named hypothesis is an ident: block, with no
    # missing conjecture, no inventory item, and only Calibration/Derived/Identification rows
    # under it. Iterate to a fixed point so a chain of such rows is promoted together.
    _settled = ("Calibration", "Derived", "Identification", "SM axioms")
    changed = True
    while changed:
        changed = False
        for rid, r in rows_out.items():
            labs = CONJECTURES.get(rid, [])
            if (r["status"] == "Conditional" and labs and all(lab.startswith("ident:") for lab in labs)
                    and "conjecture_missing" not in r and not r.get("rests_on")
                    and all(rows_out.get(d["row"], {}).get("status") in _settled for d in r.get("depends_on", []))):
                r["status"], r["derivation_status"] = "Identification", "identification"
                r["derivation_status_iri"] = f"{SKOS_SCHEME}/identification"
                changed = True
    for rid in NAMES:
        if rid not in rows_out:
            failures.append(f"NAMES names an unknown row {rid}")
        else:
            rows_out[rid]["name"] = NAMES[rid]
    for f in failures:
        print("FAIL", f)

    counts = {s: sum(1 for r in rows_out.values() if r["status"] == s) for s in STATUSES}
    wb = WitnessBuilder("scorecard-epistemic-status", engine="python (no arithmetic)", output_dir=HERE)
    wb.set_description(
        "Per-row derivation status (Calibration / Derived / Selected / Conditional / Identification / SM axioms / Unclassified), "
        "the first of two axes of the estimate-status SKOS scheme; the second, agreement, is read off "
        "each row's pull by the rule in data.vocabulary.agreement_rule. "
        "for ACCURACY.md, each with a basis file and a verbatim excerpt that must still occur in it. "
        "Owner dispatch 2026-11-27. Consumed by scripts/generate-accuracy-scorecard.py.")
    wb.add_data("statuses", list(STATUSES))
    wb.add_data("vocabulary", {
        "scheme": SKOS_SCHEME,
        "source": SKOS_SOURCE,
        "derivation_statuses": [concept_of(s) for s in STATUSES],
        "agreements": list(AGREEMENTS),
        "agreement_rule": AGREEMENT_RULE,
        "open": "agreement = discrepant; read off the axes, never stored",
    })
    wb.add_data("rows", rows_out)
    wb.add_data("counts", counts)
    wb.add_data("conditional_without_paper_conjecture", missing)
    wb.add_data("mass_binding_inventory", {
        "source": "docs/audits/2026-12-07-mass-binding-conditionals-inventory.md (PR #12784), as of 2026-12-07",
        "items": {k: {"item": a, "where": b, "status": c} for k, (a, b, c) in INVENTORY.items()},
        "rows": list(RESTS_ON),
    })
    wb.add_assertion("every_basis_present_and_quoting", computed=str(len(failures)), expected="0",
                     tolerance="0", source="each basis file exists and contains its excerpt")
    wb.save({"q0Anchor": "independent",
             "q0AnchorReason": "labels only: reads no q0 and computes no number"})
    print(f"{len(rows_out)} rows; {counts}; failures {len(failures)}")
    return 0 if not failures else 1


if __name__ == "__main__":
    raise SystemExit(main())
