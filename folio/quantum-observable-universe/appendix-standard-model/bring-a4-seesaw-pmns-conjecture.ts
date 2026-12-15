import { identification } from "../../schema/builders";

export default identification({
  label: "ident:bring-a4-seesaw-pmns-weinberg-lock",
  title:
    "Weinberg-locked $\\Lambda^0 K^5$ Type-I seesaw scale identification and Georgi--Jarlskog charged-lepton $U_e^\\dagger U_{\\mathrm{TBM}}$ PMNS mixing assignment",
  lean: {
    ref: "qou:QOU.StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass",
  },
  uses: [
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "prop:even-strand-generation",
    "ident:electroweak-vev-fixed-point",
  ],
  cites: ["minkowski1977", "harrison2002", "esteban-nufit2024", "pdg2024"],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/seesaw_pmns_weinberg_lock_probe.py",
    witness: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "neutrino",
    "seesaw",
    "pmns-mixing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w6s6: packages the zero-instance hypothesis class `QOU.StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass` (constructive integer consistency `bringA4SeesawPMNS_consistent` over `ℤ`, `selected = none`) in `QOU/StandardModel/BringA4SeesawPMNS.lean` and 85-dps witness `computations/standard_model/seesaw-pmns-weinberg-lock.witness.json`.",
    },
  ],
});
