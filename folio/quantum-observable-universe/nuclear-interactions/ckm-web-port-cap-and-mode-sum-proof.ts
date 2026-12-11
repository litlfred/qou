import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ckm-web-port-cap-and-mode-sum",
  of: "prop:ckm-web-port-cap-and-mode-sum",
  title: "Proof of the CKM web port-cap, $S_3/S_4$ invariance, and $\\mathrm{Li}_{-2}$ mode-sum proposition",
  uses: [
    "prop:ckm-web-port-cap-and-mode-sum",
    "def:aether-parameter",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.CKMWebPortCapAndModeSum.ckm_discharges_three_strand_port_cap",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Machine-checked in `QOU/Nuclear/CKMWebPortCapAndModeSum.lean` (`0` `sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]` only): Item 1 via `ckm_ket_vs_density_port_cap`, `siteIncidentSum_eq_two_mul_unorderedBondSum`, `mul_cap3Strand_le_three`, and `ckm_discharges_three_strand_port_cap`; Item 2 via `qTwo_sq_sub_qThree`, `ckmCircleTrace_eq_qThree`, `ckmTadpoleTrace_eq_zero`, `ckmBigonGen_sq`, `ckm_elliptic_square_reduction`, `perm_cards_and_braid_ordering_count`, `sphericalCompleteWeb_perm_invariant`, `port_det_perm_invariant`, and `mps_s3_s4_k3_k4_invariance`; Item 3 via `orbitalModeSum_finite_identity`, `one_sub_X_cubed_mul_invSeries`, `polylogNegTwoSeries_identities`, `modeSumMultiplierM1_closed`, `shiftedModeSum_mono`, and `modeSumMultiplierM1_proton_bracket`.",
    },
  ],
});
