import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:proton-muon-stokes-ahat-and-factor-two",
  lean: {
    ref: "qou:QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge.proton_muon_stokes_ahat_and_factor_two_bridge",
    validation: "leanok",
  },
  title:
    "Formal $\\widehat{A}$-genus carrier factorization, $H_3(q)$ Plancherel partition, and site-versus-bond factor-$2$ handshaking",
  uses: [
    "def:aether-parameter",
  ],
  cites: [
    "andersen-kashaev2014",
    "dimofte-garoufalidis-2013",
    "pandey-wong-2023",
    "arxiv-2208.14188v2",
    "ame2020",
    "codata2022",
  ],
  computation: {
    engine: "python",
    script:
      "computations/probes/proton_muon_stokes_carrier_and_counterterm_probe.py",
    witness:
      "computations/probes/proton-muon-stokes-carrier-and-counterterm-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:proton-muon-stokes-ahat-and-factor-two"],
  tags: [
    "cal-2",
    "muon",
    "proton",
    "stokes",
    "ahat-genus",
    "plancherel",
    "nuclear-binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Lean, sorry-free with zero transcendental imports (`[CommRing R]`, `[Field F]`, `PowerSeries ℚ`): `QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean` (`heckeStepUnit_eq_q_add_one_mul_hbarQUnit`, `q_mul_hbarQUnit_sq_eq_symmChordUnit`, `half_step_sq_eq_q_mul_hbarQUnit_sq`, `muon_rel_error_eq_twelve_sub_kReq_div`, `q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq`, `stokes_to_discrete_carrier_series_identity`, `coeff_ahatInvSqSeries_low`, `coeff_ahatSqSeries_low`, `ahat_divided_power_cleared_denom_order8`, `siteIncidentSum_eq_two_mul_unorderedBondSum`, `borromean_octahedral_and_crossing_pairing`, `h3_iwahori_plancherel_sum_eq_one`, `plancherelSignIwahori_inv_eq_triv`, `plancherelSign_candidates_at_one`), addressing beans `qou-9lew`, `qou-2002`, and `qou-wp3h`. Certified 85-dps proton-pinned numerical evaluation: `computations/probes/proton_muon_stokes_carrier_and_counterterm_probe.py` and `computations/probes/proton-muon-stokes-carrier-and-counterterm-probe.witness.json`.",
    },
  ],
});
