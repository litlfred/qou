import { proof } from "../../schema/builders";

export default proof({
  label: "prf:proton-muon-stokes-ahat-and-factor-two",
  of: "prop:proton-muon-stokes-ahat-and-factor-two",
  title:
    "Proof of formal $\\widehat{A}$-genus carrier factorization, $H_3(q)$ Plancherel partition, and site-versus-bond handshaking",
  uses: [
    "prop:proton-muon-stokes-ahat-and-factor-two",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge.proton_muon_stokes_ahat_and_factor_two_bridge",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Lean, sorry-free by item in `QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean`: Item 1 (`heckeStepUnit_eq_q_add_one_mul_hbarQUnit`, `q_mul_hbarQUnit_sq_eq_symmChordUnit`, `half_step_sq_eq_q_mul_hbarQUnit_sq`, `two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq`, `muon_rel_error_eq_kSub_sub_kReq_div`); Item 2 (`q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq`, `coeff_ahatInvSqSeries_low`, `coeff_ahatSqSeries_low`, `ahat_divided_power_cleared_denom_order8`); Item 3 (`siteIncidentSum_eq_two_mul_unorderedBondSum`, `regular_site_load_eq_two_mul_unorderedBondSum`, `borromean_octahedral_and_crossing_pairing`); Item 4 (`h3_iwahori_plancherel_sum_eq_one`, `plancherelSignIwahori_inv_eq_triv`, `plancherelSign_candidates_at_one`).",
    },
  ],
});
