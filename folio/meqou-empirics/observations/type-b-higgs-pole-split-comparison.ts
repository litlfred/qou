import { remark } from "../../schema/builders";

export default remark({
  label: "rem:type-b-higgs-pole-split-comparison",
  title:
    "Strong $n\\text{--}p$ isospin splitting, proton--muon Type-B boundary counterterm, and dimensional unit audit at the comparison boundary",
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
  ],
});
