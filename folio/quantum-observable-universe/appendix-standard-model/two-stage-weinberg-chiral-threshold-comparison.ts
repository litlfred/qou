import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-stage-weinberg-chiral-threshold-comparison",
  title:
    "Two-stage Left--Right chiral and hook-doublet threshold resolution of the minimal-SM $\\alpha_s(M_Z)$ desert offset and locked bottle-vs-beam free-neutron lifetime $\\tau_n^\\star$ discriminator",
  interprets: "thm:two-stage-weinberg-chiral-threshold-rg",
  uses: [
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "prop:magnetic-axial-joint-closure",
    "conj:weinberg-angle-categorical",
  ],
  cites: [
    "amaldi-deboer-furstenau1991",
    "pati-salam1974",
    "senjanovic-mohapatra1975",
    "mohapatra-senjanovic1980",
    "sirlin1980",
    "hardy-towner2020",
    "yue-dewey-gilliam2013",
    "gonzalez-ucntau2021",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py",
    witness:
      "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "left-right-symmetry",
    "neutron-lifetime",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-anchored comparison witness (`computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `selected = none`) for Wave-5 Phase 5C bean `qou-w5e5`: compares single-desert `N_H in {1, 2}` running against two-stage Left-Right braided parity `SU(2)_L x SU(2)_R x U(1)_{B-L}` + Type-B `N_H = 2` running across pre-existing derived QOU scales (`sin^2 theta_W(M_Z) = 0.231142` [-0.034%] at 1-loop, `0.232458` [+0.536%] at 2-loop leading-log, and `alpha_s(M_Z) = 0.11617` [-1.55%] at 2-loop leading-log vs single-desert `0.0761`), and records the locked zero-parameter bottle-vs-beam free-neutron lifetime discriminator `tau_n^*(q_0) = 882.65 s` inside `(878.4 s, 887.7 s)`.",
    },
  ],
});
