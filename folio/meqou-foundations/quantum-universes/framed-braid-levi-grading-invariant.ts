import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framed-braid-levi-grading-invariant",
  renamedFrom: ["conj:sm-hypercharge-invariant", "conj:framed-braid-levi-grading-invariant"],
  lean: { ref: "qou:QOU.StandardModel.HyperchargeIsWritheDegeneracy.hypercharge_exists_iff" },
  title: "A second charge beside the writhe exists exactly when two orbits share a writhe",
  proofs: ["prf:framed-braid-levi-grading-invariant"],
  uses: [
    "def:gauge-action-groupoid",
    "def:writhe-character",
    "def:per-strand-framing-datum",
  ],
  cites: ["bilson-thompson2005", "finkelstein2008", "baez-huerta2010", "todorov2018"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_weinberg_gim_neutral_current_probe.py",
    witness:
      "computations/standard_model/sm_weinberg_gim_neutral_current_probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["levi-grading", "writhe-character", "framing", "proved"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Proved; was conj:framed-braid-levi-grading-invariant (bean qou-q377). The old statement assumed condition 2 and asked for condition 1; the equivalence is QOU.StandardModel.HyperchargeIsWritheDegeneracy.hypercharge_exists_iff. The open part, a charge with I_3 fixed independently and the observed spectrum, is in the text and is not claimed." },
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Annex C conj:sm-hypercharge-invariant (tracked by bean qou-q377; audit P0 notes unconstrained I_3 makes the minimal class satisfiable whenever two groupoid orbits share a writhe).",
    },
  ],
});
