import { identification } from "../../schema/builders";

export default identification({
  label: "ident:bring-a4-seesaw-pmns-weinberg-lock",
  title:
    "Weinberg-locked $\\Lambda^0 K^5$ Type-I seesaw scale identification and Bring-$A_4$ trimaximal ($\\mathrm{TM}_2$) PMNS column",
  lean: {
    ref: "qou:QOU.StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass",
  },
  uses: [
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "prop:even-strand-generation",
    "ident:electroweak-vev-fixed-point",
  ],
  cites: [
    "minkowski1977",
    "harrison2002",
    "albright-rodejohann2009",
    "lam2008-horizontal-symmetry",
    "esteban-nufit2024",
    "pdg2024",
  ],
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
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Clause 2 restated as A4 trimaximal TM2 (owner card 2026-12-18, verbatim option 'Restate as A4 trimaximal (TM2)'): A4 forces only the democratic column, not tribimaximal mixing (Lam 2008; probe computations/probes/pmns_bring_residual_symmetry/, Lean QOU/StandardModel/BringA4SeesawPMNSAudit.lean). The TBM and arm-C3 numerical predictions were moved out of the statement into the comparison remark. Old wording in fsh-guts retired-wording/2026-12-18-pmns-tm2-restatement. Follow-up: the class BringA4SeesawPMNSClass still carries the 1-2 charged-lepton parametrisation (t1, t2), which preserves the TM2 column only at t1 = 0; a TM2-only class is to be filed under qou-w6s6. Clause 1 waits on the Delta Lk = 2 derivation-or-no-go (owner card 2026-12-18, 'Try derivation or no-go first'); audit docs/audits/2026-12-18-sm-conditional-pmns.md.",
    },
  ],
});
