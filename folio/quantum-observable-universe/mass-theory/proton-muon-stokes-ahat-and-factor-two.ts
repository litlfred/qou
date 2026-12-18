import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:proton-muon-stokes-ahat-and-factor-two",
  lean: {
    ref: "qou:QOU.MassTheory.proton_muon_stokes_ahat_and_factor_two",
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
    "cal-q",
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
      date: "2026-12-18",
      body:
        "Item 1 restated for a generic offset $k_{\\mathrm{sub}}$ through `massProtonWithSub` (owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMGjrhJNHM5HpneatLH67Tuf, 2026-12-18 17:38Z, verbatim: \"Item 1 is restated for a generic offset k via massProtonWithSub; core massProton is untouched. Separate small math PR.\"). The ring-first core is `two_mul_residual_mul_eq_kSub_sub_kReq` (`[CommRing R]`); the field forms are `two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq` and `muon_rel_error_eq_kSub_sub_kReq_div`. The selected instance $k_{\\mathrm{sub}} = 12$ (fitted, bean `qou-694w`) is `rem:proton-muon-subtraction-offset-twelve-instance`. Core `QOU.Core.MassInRing.massProton` unchanged. Superseded Item-1 wording in fsh-guts `deprecated/superseded-wording/2026-12-18-proton-offset-generic/`.",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Lean, sorry-free with zero transcendental imports (`[CommRing R]`, `[Field F]`, `PowerSeries ℚ`): `QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean` (`heckeStepUnit_eq_q_add_one_mul_hbarQUnit`, `q_mul_hbarQUnit_sq_eq_symmChordUnit`, `half_step_sq_eq_q_mul_hbarQUnit_sq`, `two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq`, `muon_rel_error_eq_kSub_sub_kReq_div`, `q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq`, `stokes_to_discrete_carrier_series_identity`, `coeff_ahatInvSqSeries_low`, `coeff_ahatSqSeries_low`, `ahat_divided_power_cleared_denom_order8`, `siteIncidentSum_eq_two_mul_unorderedBondSum`, `borromean_octahedral_and_crossing_pairing`, `h3_iwahori_plancherel_sum_eq_one`, `plancherelSignIwahori_inv_eq_triv`, `plancherelSign_candidates_at_one`), addressing beans `qou-9lew`, `qou-2002`, and `qou-wp3h`. Certified 85-dps proton-pinned numerical evaluation: `computations/probes/proton_muon_stokes_carrier_and_counterterm_probe.py` and `computations/probes/proton-muon-stokes-carrier-and-counterterm-probe.witness.json`.",
    },
  ],
});
