import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutron-proton-isospin-two-row-em-bridge",
  of: "prop:neutron-proton-isospin-two-row-em-bridge",
  title:
    "Proof of classical $q = 1$ isospin restoration, two-row plus modified-trace Wedderburn decomposition, and intra-nucleon electromagnetic split",
  uses: [
    "prop:neutron-proton-isospin-two-row-em-bridge",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "def:typed-crossing-operator",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.NeutronProtonIsospinTwoRowBridge.neutron_proton_isospin_two_row_and_em_bridge_full_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved item-by-item in `QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean` (`0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`): Item 1 via `isospin_restoration_at_h_zero`, `universal_leading_slope_h_factorization`, and `chi21H_deltaS_eq_zero`; Item 2 via `chi21H_mulNF_comm`, `unit_pow3_mul_chi111_eq_scaled`, `trM_cleared_wedderburn_sum`, `w111Factor_conventionD_eq_zero`, `trM_conventionD_cleared_twoRow_sum`, and `trM_gpmt_cleared_threeBlock_sum`; Item 3 via `four_mul_chi21H_nuc11_diff`, `four_q_mul_chi3_nuc11_diff`, `four_q_pow5_mul_chi111_nuc11_diff`, `borromeanV3_twoRow_weightTrace_eq_neg_polyPV3`, `c1_v3_flavour_cap_three_quarters_orderedRing`, and `spectator_twoRow_cancels_in_kms_log_ratio`; Item 4 via `quarkPair_neutron_minus_proton_cleared`, `pion_compton_em_cancels_hc`, and `fcc_vs_pion_compton_sixth_power_cleared`.",
    },
  ],
});
