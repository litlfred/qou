import { remark } from "../../schema/builders";

export default remark({
  label: "rem:type-b-higgs-pole-split-comparison",
  title:
    "Strong $n\\text{--}p$ isospin splitting, proton--muon Type-B boundary counterterm, and dimensional unit verification at the comparison boundary",
  interprets: "meqou-standard-model:prop:type-b-higgs-pole-split",
  uses: [
    "meqou-standard-model:prop:type-b-higgs-pole-split",
    "meqou-standard-model:prop:neutron-proton-isospin-two-row-em-bridge",
    "rem:neutron-proton-cottingham-kms-comparison",
  ],
  cites: ["borsanyi-et-al-2015", "cottingham1963", "codata2022"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/type_b_higgs_pole_split_probe.py",
    witness:
      "computations/probes/type-b-higgs-pole-split-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "type-b-hecke",
    "isospin",
    "lattice-qcd",
    "muon-mass",
    "unit-audit",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-anchored comparison witness (`computations/probes/type-b-higgs-pole-split-probe.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64) packaging the conditional hypothesis `TypeBHiggsPoleSplitClass` (`QOU/Nuclear/TypeBHiggsPoleSplit.lean` and `ident:type-b-higgs-pole-split`) across Gap 4 (`Delta m_np^strong = +2.72065 MeV` vs BMW lattice `+2.52 +- 0.17 +- 0.24 MeV`) and Gap 6 (`Delta E_pole = +0.229873 keV` on `Lambda_q = 8 G m_e`, moving `m_mu` from `+211.206 ppb` to `-1.025 ppb`, `-0.047 sigma`, with explicit factor-1000 keV-vs-MeV unit audit), addressing beans `qou-v3oz`, `qou-694w`, and `qou-sd9s`.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 Higgs 9-channel decay integration (PR #22119; 135/130/85-dps dual-engine witness, 2.16e-129 parity across 61 quantities, 0 quadrature, fake_retirements = 0): generic-(r_V, N_g) color-rank probe Gamma_bb/Gamma_tautau = 9.031, +52.5 sigma LHC exclusion of N_g = 4 via 9x gluon fusion, +22.5 sigma exclusion of wrong-sign top kappa_t = -1 via destructive W-t interference, and zero-fit 9-channel Higgs suite Gamma_H = 3.98157 MeV.",
    },
  ],
});
