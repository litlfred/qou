import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutron-proton-isospin-two-row-em-bridge",
  lean: {
    ref: "qou:QOU.Nuclear.NeutronProtonIsospinTwoRowBridge.neutron_proton_isospin_two_row_and_em_bridge_full_package",
    validation: "leanok",
  },
  title:
    "Classical $q = 1$ isospin restoration, two-row $(2,1)$ plus modified-trace $(1^3)$ Wedderburn decomposition, and intra-nucleon electromagnetic split",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "def:typed-crossing-operator",
  ],
  cites: [
    "wenzl1988",
    "aiston-morton-1997",
    "geer-patureau-mirand-turaev-2009",
    "cottingham1963",
    "borsanyi-et-al-2015",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/neutron_proton_two_row_and_em_bridge_probe.py",
    witness:
      "computations/probes/neutron-proton-two-row-and-em-bridge-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:neutron-proton-isospin-two-row-em-bridge"],
  tags: [
    "beta-decay",
    "isospin",
    "hecke-algebra",
    "wedderburn",
    "modified-trace",
    "cottingham",
    "pion-compton",
    "coulomb",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved over arbitrary `[CommRing R]` and ordered `[CommRing S]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`[Field]` imports, `outside boundary: 0`) in `QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean` (`gen_mul_invGen_eq_one`, `invGen_mul_gen_eq_one`, `weighted_jetD_pow_sector_split_at_one_eq_zero`, `isospin_restoration_at_h_zero`, `universal_leading_slope_h_factorization`, `chi21H_mulNF_comm`, `trM_cleared_wedderburn_sum`, `trM_conventionD_cleared_twoRow_sum`, `trM_gpmt_cleared_threeBlock_sum`, `chi21H_deltaS_eq_zero`, `four_mul_chi21H_nuc9_diff`, `nuc9_chi21H_ratio_cleared`, `four_mul_chi21H_nuc11_diff`, `four_mul_chi21H_nuc11Grouped_diff`, `four_q_mul_chi3_nuc11_diff`, `four_q_pow5_mul_chi111_nuc11_diff`, `borromeanV3_twoRow_weightTrace_eq_neg_polyPV3`, `c1_v3_flavour_cap_three_quarters_orderedRing`, `quarkPair_neutron_minus_proton_cleared`, `pion_compton_em_cancels_hc`, `fcc_vs_pion_compton_sixth_power_cleared`, `spectator_twoRow_cancels_in_kms_log_ratio`, `cottingham_kms_hopf_vs_closure_dichotomy`, and `neutron_proton_isospin_two_row_and_em_bridge_package`), addressing beans `qou-v3oz`, `qou-mbfv`, `qou-az9l`, and `qou-xwur`. Certified 85-dps proton-pinned evaluation: `computations/probes/neutron_proton_two_row_and_em_bridge_probe.py` and `computations/probes/neutron-proton-two-row-and-em-bridge-probe.witness.json`.",
    },
  ],
});
